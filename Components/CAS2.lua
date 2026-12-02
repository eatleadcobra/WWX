-- track a group, allow configuration of what kind of coordinator is present (none v jtac) and what designation is available (none, pave penny, LGB guidance)-- function to follow a group

CAS = {}
CAS.JTACType = {
    NONE = 1,
    JTAC = 2,
    JTAC_DESIGNATOR = 3,
}
local cas = {}
local isWW2 = false
if ISWW2 then isWW2 = true end
local casGroups = {
    [1] = {},
    [2] = {},
}
local reconTargets = {

}
local groups = {

}
local stoppedGroups = {

}
local smokeColors = {
    [1] = 0,
    [2] = 2,
    [3] = 3,
}
local smokeNames = {
    [0] = " green ",
    [2] = " white ",
    [3] = " orange "
}
local stackZones = {
    [1] = "RedCas",
    [2] = "BlueCas"
}
local stackPoints = {
    [1] = {},
    [2] = {}
}
local targetKillers = {}

cas.loopInterval = 5
cas.battleLoopInterval = 9
cas.engagementDistance = 2500
cas.dangerClose = 1200
cas.casHeight = 1000
cas.casRadius = 4000


local casEvents = {}
function casEvents:onEvent(event)
    if event then
        -- on kill
        if (event.id == world.event.S_EVENT_KILL) then
            env.info("Kill event", false)
            local eventInit = event.initiator
            local eventTgt = event.target
            if eventInit and eventTgt then
                env.info("initiator and target", false)
                if eventInit.getPlayerName then
                local casPlayerName = eventInit:getPlayerName()
                    env.info("has player name", false)
                    if casPlayerName then
                        env.info("Player kill: " .. Utils.dump(eventInit), false)
                        local targetName = eventTgt:getName()
                        local isCasTarget = false
                        local groupDefended = nil
                        for k,v in pairs(groups) do
                            local targets = v.targetGroups
                            if targets then
                                for groupName, groupInfo in pairs(targets) do
                                    if string.find(targetName, groupName) then
                                        env.info("Kill matched. Unit: " ..targetName .. " Group: " ..groupName, false)
                                        isCasTarget = true
                                        groupDefended = k
                                    end
                                end
                            end
                        end
                        if isCasTarget and groupDefended then
                            env.info("Valid CAS Kill", false)
                            if targetKillers[groupDefended] == nil then
                                targetKillers[groupDefended] = {}
                            end
                            targetKillers[groupDefended][casPlayerName] = true
                            env.info("Kill event done", false)
                        end
                    end
                end
            end
        end
    end
end
--world.addEventHandler(casEvents)

function CAS.followGroup(coalitionId, groupName, callsign, jtacType, frequency, modulation)
    groups[groupName] = { currentPoint = {}, heading = 0, coalitionId = coalitionId, groupName = groupName, callsign = callsign, jtacType = jtacType, followStartTime = timer:getTime(), inContact = false, contactStartTime = -1, isMoving = false, targetGroups = {}, smokeTime = -1, smokeColor = -1, markups = {radio = {}, bearings = {}}, lasers = {}}
    local follwingGroup = Group.getByName(groupName)
    if follwingGroup then
        local followingController = follwingGroup:getController()
        if followingController and frequency and modulation then
            local cmd = {}
            cmd.id = "SetFrequency"
            cmd.params = {}
            cmd.params.frequency = tonumber(frequency) * 1000000
            cmd.params.modulation = modulation
            cmd.params.power = 120
            followingController:setCommand(cmd)
        end
    end
end
function CAS.followReconGroup(coalitionId, groupName, callsign, jtacType, frequency, modulation, band)
    groups[groupName] = { currentPoint = {}, heading = 0, coalitionId = coalitionId, groupName = groupName, callsign = callsign, jtacType = jtacType, followStartTime = timer:getTime(), inContact = false, contactStartTime = -1, isMoving = false, targetGroups = {}, smokeTime = -1, smokeColor = -1, markups = {radio = {}, bearings = {}}, lasers = {}, isRecon = true}
    local follwingGroup = Group.getByName(groupName)
    local bandMult = 1000000
    if band == "KHz" then
        bandMult = 1000
    end
    if follwingGroup then
        local followingController = follwingGroup:getController()
        if followingController and frequency and modulation then
            local cmd = {}
            cmd.id = "SetFrequency"
            cmd.params = {}
            cmd.params.frequency = tonumber(frequency) * bandMult
            cmd.params.modulation = modulation
            cmd.params.power = 120
            followingController:setCommand(cmd)
        end
    end
end
function CAS.checkGroup(groupName)
    local checkingGroup = Group.getByName(groupName)
    if checkingGroup then
        local checkingUnit = checkingGroup:getUnit(1)
        if checkingUnit then
            local checkingPoint = checkingUnit:getPoint()
            groups[groupName].isMoving = Utils.getSpeed(checkingUnit:getVelocity()) > 0.1
            if groups[groupName].isRecon then
                groups[groupName].targetGroups = {}
            end
            if checkingPoint then
                groups[groupName].currentPoint = checkingPoint
                local cgController = checkingGroup:getController()
                if cgController then
                    local detectedEnemies = cgController:getDetectedTargets(Controller.Detection.VISUAL,Controller.Detection.OPTIC)
                    local detectedGroups = {}
                    if #detectedEnemies > 0 then
                        for i = 1, #detectedEnemies do
                            local detectedObject = detectedEnemies[i].object
                            if detectedObject then
                                if detectedObject:getDesc().category == 2 and detectedObject:hasAttribute("Armed vehicles") then
                                    local detectedEnemyObject = detectedEnemies[i].object
                                    if detectedEnemyObject and detectedEnemyObject.getGroup then
                                        local detectedEnemyGroup = detectedEnemyObject:getGroup()
                                        if detectedEnemyGroup then
                                            detectedGroups[detectedEnemyGroup:getName()] = 1
                                        end
                                    end
                                end
                            end
                        end
                        for k,v in pairs(detectedGroups) do
                            local detectedGroup = Group.getByName(k)
                            if detectedGroup then
                                local leadDetectedUnit = detectedGroup:getUnit(1)
                                if leadDetectedUnit then
                                    local leadPoint = leadDetectedUnit:getPoint()
                                    local leadPos = leadDetectedUnit:getPosition()
                                    if leadPos then
                                        groups[groupName].heading = Utils.getDegBearingFromPosition(leadPos)
                                    end
                                    if leadPoint then
                                        local detectedDistance = Utils.PointDistance(checkingPoint, leadPoint)
                                        local bearingToTgt = Utils.GetBearingDeg(checkingPoint, leadPoint)
                                        if detectedDistance <= cas.engagementDistance then
                                            groups[groupName].targetGroups[k] = { distanceToTgt = detectedDistance, bearingToTgt = bearingToTgt, onRoad = (land.getSurfaceType({x = leadPoint.x, y = leadPoint.z}) == 4)}
                                            if not reconTargets[groupName] or not reconTargets[groupName][k] then
                                                if not reconTargets[groupName] then
                                                    reconTargets[groupName] = {}
                                                end
                                                reconTargets[groupName][k] = {tgtPoint = leadPoint}
                                                local xMarkId1, xMarkId2 = DrawingTools.drawX(checkingGroup:getCoalition(), leadPoint)
                                                timer.scheduleFunction(trigger.action.removeMark, xMarkId1, timer:getTime() + 1800)
                                                timer.scheduleFunction(trigger.action.removeMark, xMarkId2, timer:getTime() + 1800)
                                            end
                                            if detectedDistance < cas.dangerClose and not groups[groupName].isRecon then
                                                if stoppedGroups[groupName] == nil then
                                                    cas.stopGroup(groupName)
                                                    timer.scheduleFunction(cas.startGroup, groupName, timer:getTime() + 30)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
function CAS.cleanGroupMarkups(groupName)
    local casGroup = groups[groupName]
    if casGroup then
        if casGroup.markups.radio then
            for i = 1, #casGroup.markups.radio do
                trigger.action.removeMark(groups[groupName].markups.radio[i])
            end
            casGroup.markups.radio = {}
        end
    end
end
function CAS.cleanGroupMarkupTable(groupName)
    local casGroup = groups[groupName]
    if casGroup then
        if casGroup.markups then
            if casGroup.markups.radio then
                casGroup.markups.radio = {}
            end
        end
    end
end
function CAS.cleanGroupMarkupsDelay(groupName)
    local casGroup = groups[groupName]
    if casGroup then
        if casGroup.markups.radio then
            for i = 1, #casGroup.markups.radio do
                timer.scheduleFunction(trigger.action.removeMark, groups[groupName].markups.radio[i], timer:getTime() + 1800)
                timer.scheduleFunction(CAS.cleanGroupMarkupTable, groupName, timer:getTime() + 1800)
            end
        end
    end
end

function CAS.designateGroup(groupName)
    local desGroup = groups[groupName]
    if desGroup then
        local casMessage = "This is " .. desGroup.callsign .. ". We are in contact with enemy forces!"
        local locationMessage = "\nWe are located "
        local closestBpId, distance, direction = DF_UTILS.closestBpToCAS(desGroup.currentPoint)
        if closestBpId and distance and direction then
            local unitString = "m "
            locationMessage = locationMessage .. distance .. unitString .. direction .. " of Battle Position " .. closestBpId
        end
        if desGroup.isMoving then
                locationMessage = locationMessage .. "\nWe are moving " .. Utils.degToCompass(desGroup.heading)
        end
        casMessage = casMessage .. locationMessage
        local groupCount = 0
        for group, targetInfo in pairs(desGroup.targetGroups) do
            local tgtGroup = Group.getByName(group)
            if tgtGroup then
                groupCount = groupCount + 1
                local bearingToTgt = math.floor(targetInfo.bearingToTgt)
                local compassBearingToTgt = Utils.degToCompass(bearingToTgt)
                local bearingString = tostring(bearingToTgt)
                if desGroup.jtacType == CAS.JTACType.NONE then bearingString = compassBearingToTgt end
                local distanceToTgt = targetInfo.distanceToTgt / 1000
                casMessage = casMessage .. "\nGroup " .. groupCount .. ": " .. bearingString .. " for " .. string.format("%.1f", distanceToTgt) .. "km"
                if targetInfo.onRoad then casMessage = casMessage .. " on the road." end
                if desGroup.isMoving == false and distanceToTgt < cas.dangerClose then
                    if desGroup.smokeColor == -1 then
                            desGroup.smokeColor = smokeColors[math.random(1,3)]
                    end
                    if not desGroup.isRecon then
                        casMessage = casMessage .. "\nEnemy is danger close! Our position is marked with".. smokeNames[desGroup.smokeColor] .."smoke."
                        if desGroup.smokeTime == -1 or timer:getTime() - desGroup.smokeTime > 300 then
                            trigger.action.smoke(Utils.VectorAdd(desGroup.currentPoint, Utils.ScalarMult(atmosphere.getWind(desGroup.currentPoint), 10 + math.random(5))), desGroup.smokeColor, groupName)
                            timer.scheduleFunction(trigger.action.effectSmokeStop, groupName, timer:getTime()+300)
                            desGroup.smokeTime = timer:getTime()
                        end
                    end
                end
                desGroup.inContact = true
            else
                groupCount = groupCount - 1
                casMessage = "Target destroyed!"
                if targetKillers[groupName] then
                    for playerName, groupId in pairs(targetKillers[groupName]) do
                        if WWEvents then
                            WWEvents.playerCasMissionCompleted(playerName, desGroup.coalitionId, " killed an enemy group in contact with " .. desGroup.callsign)
                        end
                        trigger.action.outTextForGroup(groupId, "You have destroyed an enemy group in contact with " .. desGroup.callsign .. "!", 15, false)
                    end
                else
                    env.info("No players killed enemies for this group: " .. groupName, false)
                end
                targetKillers[groupName] = nil
                desGroup.targetGroups[group] = nil
            end
        end
        if desGroup.inContact then
            if groupCount < 1 then desGroup.inContact = false end
            local casGroup = Group.getByName(groupName)
            if casGroup then
                if not desGroup.isRecon then
                    cas.groupMarkups(desGroup.currentPoint, groupName, desGroup.smokeColor)
                end
                local casController = casGroup:getController()
                if casController then
                    local msg = {
                        id = 'TransmitMessage',
                        params = {
                            duration = 30,
                            subtitle = casMessage,
                            loop = false,
                            file = "l10n/DEFAULT/Alert.ogg",
                        }
                    }
                    env.info("Starting CAS Radio Transmission from " .. groupName, false)
                    casController:setCommand(msg)
                    for groupName, active in pairs(casGroups[desGroup.coalitionId]) do
                        local group = Group.getByName(groupName)
                        if group then
                            local groupId = group:getID()
                            if groupId then
                                trigger.action.outTextForGroup(groupId, casMessage, 30, false)
                            end
                        else
                            casGroups[groupName] = nil
                        end
                    end
                end
            end
        else
            if groupName then
                env.info("Clean markups for out of contact group: " .. groupName, false)
                trigger.action.effectSmokeStop(groupName)
                CAS.cleanGroupMarkups(groupName)
            end
        end
    end
end


function cas.stopGroup(groupName)
    if stoppedGroups[groupName] == nil then
        local group = Group.getByName(groupName)
        if group then
           trigger.action.groupStopMoving(group)
           stoppedGroups[groupName] = true
        end
    end
end
function cas.startGroup(groupName)
    if stoppedGroups[groupName] == true then
        local group = Group.getByName(groupName)
        if group then
            trigger.action.groupContinueMoving(group)
            stoppedGroups[groupName] = nil
        end
    end
end
function cas.groupMarkups(point, groupName, smokeColor)
    if groups[groupName].markups then
        if groups[groupName].markups.radio and groups[groupName].markups.radioPoint and #groups[groupName].markups.radio > 0 then
            local screenMarkupId = groups[groupName].markups.radio[3]
            if isWW2 then screenMarkupId = groups[groupName].markups.radio[1] end
            local groupMovedDist = Utils.PointDistance(point, groups[groupName].markups.radioPoint)
            if groupMovedDist < 200 then
                env.info("Update radio color for group: " .. groupName, false)
                DrawingTools.updateRadioColor(screenMarkupId, smokeColor)
            else
                for i = 1, #groups[groupName].markups.radio do
                    trigger.action.removeMark(groups[groupName].markups.radio[i])
                end
                env.info("Move radio drawing for group: " .. groupName, false)
                groups[groupName].markups.radio = DrawingTools.drawRadio(groups[groupName].coalitionId, point, smokeColor, isWW2)
                groups[groupName].markups.radioPoint = point
                CAS.cleanGroupMarkupsDelay(groupName)
            end
        else
            for i = 1, #groups[groupName].markups.radio do
                trigger.action.removeMark(groups[groupName].markups.radio[i])
            end
            env.info("Drawing new radio for group: " .. groupName, false)
            groups[groupName].markups.radio = DrawingTools.drawRadio(groups[groupName].coalitionId, point, smokeColor, isWW2)
            groups[groupName].markups.radioPoint = point
            CAS.cleanGroupMarkupsDelay(groupName)
        end
    end
end
function cas.loadZones()
    local redZone = trigger.misc.getZone(stackZones[1])
    local blueZone = trigger.misc.getZone(stackZones[2])
    if redZone and blueZone then
        stackPoints[1] = {x=redZone.point.x, y = land.getHeight({x = redZone.point.x, y = redZone.point.z})+cas.casHeight, z = redZone.point.z}
        trigger.action.circleToAll(1, DrawingTools.newMarkId(), stackPoints[1], cas.casRadius, {1,0,0,0.6}, {0,0,0,0}, 4, true, nil)
        trigger.action.textToAll(1, DrawingTools.newMarkId(), stackPoints[1], {1,0,0,0.6}, {1,1,1,0.9}, 10, true, "CAS Stack")
        stackPoints[2] = {x=blueZone.point.x, y = land.getHeight({x = blueZone.point.x, y = blueZone.point.z})+cas.casHeight, z = blueZone.point.z}
        trigger.action.circleToAll(2, DrawingTools.newMarkId(), stackPoints[2], cas.casRadius, {0,0,1,0.6}, {0,0,0,0}, 4, true, nil)
        trigger.action.textToAll(2, DrawingTools.newMarkId(), stackPoints[2], {0,0,1,0.6}, {1,1,1,0.9}, 10, true, "CAS Stack")
        cas.stackLoop()
    end
end
function cas.stackLoop()
    cas.searchCasZones()
    cas.trackCas()
    timer.scheduleFunction(cas.stackLoop, nil, timer:getTime() + 25)
end
function cas.searchCasZones()
    for c = 1,2 do
        local volS = {
            id = world.VolumeType.SPHERE,
            params = {
                point = stackPoints[c],
                radius = cas.casRadius
            }
        }
        local ifFound = function(foundItem, val)
            if (foundItem:getDesc().category == 0 or foundItem:getDesc().category == 1) and foundItem:isExist() and foundItem:isActive() and foundItem:getCoalition() == c then
                local foundPlayerName = foundItem:getPlayerName()
                local playerCoalition = foundItem:getCoalition()
                local playerGroup = foundItem:getGroup()
                if playerGroup then
                    local playerGroupID = playerGroup:getID()
                    if foundPlayerName and playerCoalition and playerGroupID then
                        if casGroups[c][playerGroup:getName()] == nil then
                            casGroups[c][playerGroup:getName()] = true
                            trigger.action.outTextForGroup(playerGroupID, "You are checked in for CAS. You will receive messages from the ground coordinator for any groups needing support.", 15, false)
                            missionCommands.addCommandForGroup(playerGroupID, "CAS Check-out", {}, cas.checkout, {coalitionId = c, playerGroupName = playerGroup:getName(), playerGroupID = playerGroupID})
                        end
                    end
                end
            end
        end
        world.searchObjects(Object.Category.UNIT, volS, ifFound)
    end
end
--coalitionId, playerGroupName, playerGroupID
function cas.checkout(param)
    casGroups[param.coalitionId][param.playerGroupName] = nil
    missionCommands.removeItemForGroup(param.playerGroupID, {[1] = "CAS Check-out"})
end
function cas.trackCas()
    for c = 1, 2 do
        for groupName, active in pairs(casGroups[c]) do
            local casGroup = Group.getByName(groupName)
            if casGroup == nil then
                casGroups[c][groupName] = nil
            end
        end
    end
end
