-- This script functions as a centralized command and control for theater anti submarine operations

TASWC = {}
local taswc = {}
local loopDelay = 10
local contactLostTime = 1200 -- twenty minutes
local contactFadeTime = 300 -- five minutes
local visualSearchRange = 5000 --5km to the horizon 
local defaultSonarRange = 12000
local costalDefenceAircraftCooldown = 600 -- ten minutes
local reservedMarkIds = 200
local reservedMarkIndex = 1

local reservedMarks = {}

taswc.contactIdCounters = {
    [1] = 1,
    [2] = 1
}

taswc.lastAirSent = {
    [1] = -1,
    [2] = -1
}

taswc.playerGroups = {
    [1] = {},
    [2] = {}
}

taswc.prosecutorGroups = {
    [1] = {

    },
    [2] = {

    }
}

taswc.patrolGroups = {
    [1] = {},
    [2] = {}
}

taswc.ashGroupNames = FIXEDWINGANTISHIPGROUPS

taswc.contactIds = {
    [1] = {},
    [2] = {}
}

taswc.contacts = {
    [1] = {},
    [2] = {}
}

taswc.messages = {
    [1] = "",
    [2] = ""
}
taswc.messageBoxIds = {
    [1] = 0,
    [2] = 0
}

taswc.markups = {
    [1] = {},
    [2] = {}
}

taswc.frequences = {
    [1] = {
        freq = 100,
        range = "MHz"
    },
    [2] = {
        freq = 2.8,
        range = "MHz"
    }
}

taswc.colors = {
     [0] = {.5,.5,.5,1},
    [1] = {1,0,0,1},
    [2] = {0,0,1,1},
}

taswc.playerCancelRequests = {

}
local taswcEvents = {}



function TASWC.addPlayerGroupCommands(playerCoalition, playerGroupName, playerGroupId)
    if playerCoalition and playerCoalition ~= 0 and playerGroupName and playerGroupId then
        local playerGroup = Group.getByName(playerGroupName)
        if playerGroup then
            local taswcMenu = missionCommands.addSubMenuForGroup(playerGroupId, "TASWC Vectoring", nil)
            taswc.playerGroups[playerCoalition][playerGroupId] = {playerGroupName = playerGroupName, playerGroupId = playerGroupId, playerCoalition = playerCoalition, playerTaswcMenu = taswcMenu}
            taswc.updatePlayerGroupMenus(playerCoalition)
        end
    end
end

function taswc.updatePlayerGroupMenus(coalitionId)
    for playerGroupId, playerInfo in pairs(taswc.playerGroups[coalitionId]) do
        missionCommands.removeItemForGroup(playerGroupId, playerInfo.playerTaswcMenu)
        local taswcMenu = missionCommands.addSubMenuForGroup(playerGroupId, "TASWC Vectoring", nil)
        --missionCommands.addCommandForGroup(playerGroupId, "Test TASWC Vector", taswcMenu, TASWC.guidanceLoop, {coalitionId = playerInfo.playerCoalition, playerName = playerInfo.playerGroupName, groupId = playerGroupId, contactName = contactName})
        local contactsAdded = 0
        for contactName, contactInfo in pairs(taswc.contacts[coalitionId]) do
            local contactId = taswc.contactIds[coalitionId][contactName]
            if contactId and contactsAdded < 11 then
                missionCommands.addCommandForGroup(playerGroupId, "Vector to contact " .. contactId, taswcMenu, TASWC.guidanceLoop, {coalitionId = playerInfo.playerCoalition, playerName = playerInfo.playerGroupName, groupId = playerGroupId, contactName = contactName})
                contactsAdded = contactsAdded + 1
            end
        end
        missionCommands.addCommandForGroup(playerGroupId, "Cancel TASWC Guidance", taswcMenu, taswc.playerCancelSet, playerInfo.playerGroupName)
    end
end

function taswc.playerCancelSet(playerGroupName)
    taswc.playerCancelRequests[playerGroupName] = true
end

function taswcEvents:onEvent(event)
    --on mark change
    if (event.id == world.event.S_EVENT_MARK_CHANGE) then
        if event.text then
            local vidMatch = false
            local identString = string.sub(event.text,1,3)
            if string.find(string.upper(identString), "VID") then
                vidMatch = true
            end
            if vidMatch then
                local playerName = nil
                local playerCoalition = nil
                local debug = false
                if event.initiator ~= nil then
                    playerName = event.initiator:getPlayerName()
                    playerCoalition = event.initiator:getCoalition()
                else
                    debug = true
                end
                if playerName and playerCoalition and event.pos or debug then
                    local coId = tonumber( string.sub(event.text,4,4))
                    if coId and coId >= 0 and coId < 3 then
                        if not debug then
                            local contactToId = taswc.findNearbyContact(playerCoalition, event.pos)
                            if contactToId then
                                TASWC.idContact(playerCoalition, contactToId, coId)
                            end
                        elseif DEBUG then -- only failover to debug when running locally
                            local contactToId = taswc.findNearbyContact(2, event.pos)
                            if contactToId then
                                TASWC.idContact(2, contactToId, coId)
                            end
                        end
                    else
                        local coIdString = string.upper(string.sub(event.text,4,#event.text):gsub("%s+", ""))
                        if coIdString == "RED" then
                            coId = 1
                        elseif coIdString == "BLUE" then
                            coId = 2
                        end
                        if not debug then
                            local contactToId = taswc.findNearbyContact(playerCoalition, event.pos)
                            if contactToId then
                                TASWC.idContact(playerCoalition, contactToId, coId)
                            end
                        elseif DEBUG then -- only failover to debug when running locally
                            local contactToId = taswc.findNearbyContact(2, event.pos)
                            if contactToId then
                                TASWC.idContact(2, contactToId, coId)
                            end
                        end
                    end
                    trigger.action.removeMark(event.idx)
                end
            else
                identString = string.sub(event.text,1,4)
                if string.find(string.upper(identString), "SPOT") then
                    local playerName = nil
                    local playerCoalition = nil
                    local debug = false
                    if event.initiator ~= nil then
                        playerName = event.initiator:getPlayerName()
                        playerCoalition = event.initiator:getCoalition()
                    else
                        debug = true
                    end
                    if playerName and playerCoalition and event.pos or debug then
                        if not debug then
                            local contactToAdd, contactType = taswc.findNearbyUnit(playerCoalition, event.pos)
                            if contactToAdd and contactType then
                                TASWC.addContact(playerCoalition, contactToAdd, contactType)
                                taswc.updateContacts()
                                trigger.action.removeMark(event.idx)
                            end
                        elseif DEBUG then  -- only failover to debug when running locally
                            local contactToAdd, contactType = taswc.findNearbyUnit(2, event.pos)
                            if contactToAdd and contactType then
                                TASWC.addContact(2, contactToAdd, contactType)
                                taswc.updateContacts()
                                trigger.action.removeMark(event.idx)
                            end
                        end
                    end
                end
            end
        end
    end
end

function TASWC.addProsecutor(coalitionId, prosecutorGroupName, targetTypes, range)
    local prosecutorGroup = Group.getByName(prosecutorGroupName)
    if prosecutorGroup then
       local prosecutorLeadUnit = prosecutorGroup:getUnit(1)
       if prosecutorLeadUnit then
            local prosecutorPoint = prosecutorLeadUnit:getPoint()
            if prosecutorPoint then
                taswc.prosecutorGroups[coalitionId][prosecutorGroupName] = {groupName = prosecutorGroupName, point = prosecutorPoint, targetTypes = targetTypes, range = range, assigned = false}
            end
       end
    end
end

function TASWC.addPatrol(coalitionId, patrolGroupName, surfaceRange, sonarEnabled, sonarRange)
    local patrolGroup = Group.getByName(patrolGroupName)
    if patrolGroup then
       local patrolLeadUnit = patrolGroup:getUnit(1)
       if patrolLeadUnit then
            local patrolPoint = patrolLeadUnit:getPoint()
            if patrolPoint then
                local patrolSurfaceRange = visualSearchRange
                if surfaceRange then patrolSurfaceRange = surfaceRange*1000 end
                local patrolSonarEnabled = false
                if sonarEnabled then
                    patrolSonarEnabled = true
                end
                local patrolSonarRange = defaultSonarRange
                if sonarRange then
                    patrolSonarRange = sonarRange
                end
                taswc.patrolGroups[coalitionId][patrolGroupName] = {groupName = patrolGroupName, point = patrolPoint, sonarEnabled = patrolSonarEnabled, searchRange = patrolSurfaceRange, sonarRange = patrolSonarRange}
            end
       end
    end
end

function TASWC.inPatrolShipRange(point, coalitionId)
    local inRange = false
    for pGroupName, info in pairs(taswc.patrolGroups[coalitionId]) do
        local pGroup = Group.getByName(pGroupName)
        if pGroup then
            local leadUnit = pGroup:getUnit(1)
            if leadUnit then
                local leadUnitPoint = leadUnit:getPoint()
                if leadUnitPoint then
                    if Utils.PointDistance(point, leadUnitPoint) < 100 then
                        inRange = true
                    end
                end
            end
        end
    end
    return inRange
end

function TASWC.addContact(coalitionId, contactName, contactType)
    if not taswc.contactIds[coalitionId][contactName] then
        taswc.contactIds[coalitionId][contactName] = taswc.contactIdCounters[coalitionId]
        taswc.contactIdCounters[coalitionId] = taswc.contactIdCounters[coalitionId] + 1
    end
    if taswc.contacts[coalitionId][contactName] then
        taswc.contacts[coalitionId][contactName].spottedTime = timer.getTime()
    else
        taswc.contacts[coalitionId][contactName] = {contactName = contactName, markups = {}, point = nil, heading = 0, speed = 0, vid = 0, contactType = contactType, engaged = false, engagedBy = "", spottedTime = timer:getTime()}
        timer.scheduleFunction(taswc.updateContactLoop, {coalitionId = coalitionId, contactName = contactName}, timer:getTime() + math.random(1,10))
    end
end

function TASWC.idContact(coalitionId, contactName, vid)
    if taswc.contacts[coalitionId][contactName] then
        taswc.contacts[coalitionId][contactName].vid = vid
        taswc.updateContacts()
    end
end

function taswc.updateContacts()
    for c = 1, 2 do
        taswc.messages[c] = "  TASWC NOTICE  \n  Known Contacts:  \n"
        for contactName, contactInfo in pairs(taswc.contacts[c]) do
            if contactInfo.point then
                local groupLat, groupLong, groupAlt = coord.LOtoLL(contactInfo.point)
                local groupMGRS = coord.LLtoMGRS(groupLat, groupLong)
                local eastingString = tostring(groupMGRS.Easting)
                local northingString = tostring(groupMGRS.Northing)
                for i = 1, 5 - #eastingString do
                    eastingString = tostring(0)..eastingString
                end
                for i = 1, 5 - #northingString do
                    northingString = tostring(0)..northingString
                end
                local locationMGRSString = groupMGRS.MGRSDigraph .." " .. eastingString:sub(1,2).. " " .. northingString:sub(1,2)
                local vidString = "Unknown"
                if contactInfo.vid == c then
                    vidString = "Friendly "
                elseif contactInfo.vid ~= 0 and contactInfo.vid ~= c then
                    vidString = "Hostile  "
                end
                local contactMessage = "  Contact " .. taswc.contactIds[c][contactName] .. " | " .. vidString .. " | " .. locationMGRSString .." | BRG: ".. contactInfo.heading .." | Age:  ".. math.floor(contactInfo.age/60) .."m\n"
                taswc.messages[c] = taswc.messages[c] .. contactMessage
                if contactInfo.vid ~= 0 and contactInfo.vid ~= c then
                    if contactInfo.contactType == "surface" or contactInfo.point.y > -0.5 then
                        if not contactInfo.engaged then
                            local engagedSurface = taswc.prosecuteTargetSurface(c, contactInfo)
                            if not engagedSurface then
                                taswc.prosecuteTargetAir(c, contactInfo)
                            end
                        end
                    end
                end
            end
        end
        taswc.updatePlayerGroupMenus(c)
        taswc.updateNotice(c)
    end
end

--coalitionId, contactName
function taswc.updateContactLoop(param)
    local contact = taswc.contacts[param.coalitionId][param.contactName]
    if contact then
        local contactLost = false
        local contactUpdated = false
        local contactUnit = Unit.getByName(param.contactName)
        contact.age = timer:getTime() - contact.spottedTime
        if contact.age > contactLostTime then
            contactLost = true
        end
        if contact.age <= contactFadeTime then
            contactUpdated = true
        end
        if contactUnit then
            local contactPoint = contactUnit:getPoint()
            local contactPosition = contactUnit:getPosition()
            local contactVelocity = contactUnit:getVelocity()
            local contactTrueCoalition = contactUnit:getCoalition()
            if contactTrueCoalition == param.coalitionId and contact.vid ~= param.coalitionId then
                TASWC.idContact(param.coalitionId, param.contactName, contactTrueCoalition)
            end
            if contactPoint and contactPosition then
                if contactUpdated then
                    -- for i = 1, #contact.markups do
                    --     trigger.action.removeMark(contact.markups[i])
                    -- end
                    contact.point = contactPoint
                    contact.heading = math.floor(Utils.getDegBearingFromPosition(contactPosition))
                    contact.speed = (contactVelocity.x^2 + contactVelocity.y^2 + contactVelocity.z^2)^0.5
                    taswc.drawContact(param.coalitionId, param.contactName, contact.contactType)
                end
            end
        else
            contactLost = true
        end
        if contactLost then
            trigger.action.outTextForCoalition(param.coalitionId, "Contact " .. taswc.contactIds[param.coalitionId][param.contactName] .. " lost.", 15, false)
            for i = 1, #contact.markups do
                trigger.action.removeMark(contact.markups[i])
            end
            taswc.contacts[param.coalitionId][param.contactName] = nil
        end
        timer.scheduleFunction(taswc.updateContactLoop, param, timer:getTime() + 20)
    end
end

function taswc.prosecuteTargetSurface(coalitionId, contactInfo)
    local targetUnit = Unit.getByName(contactInfo.contactName)
    local engaged = false
    if targetUnit then
        local targetUnitId = targetUnit:getID()
        if targetUnitId then
            local proesecutorGroupName = taswc.getProsecutorGroupName(coalitionId, contactInfo.contactType, contactInfo.point)
            if proesecutorGroupName then
                local proesecutorGroup = Group.getByName(proesecutorGroupName)
                if proesecutorGroup then
                    local proesecutorGroupController = proesecutorGroup:getController()
                    if proesecutorGroupController then
                        local newWaypoints = SpawnFuncs.createWPListFromPoints({[1] = contactInfo.point}, 99)
                        local newMission = SpawnFuncs.createMission(newWaypoints)
                        proesecutorGroupController:setTask(newMission)
                        local prosecuteTask = {
                            id = 'AttackUnit',
                            params = {
                                unitId = targetUnitId
                            }
                        }
                        proesecutorGroupController:setTask(prosecuteTask)
                        taswc.contacts[coalitionId][contactInfo.contactName].engaged = true
                        taswc.prosecutorGroups[coalitionId][proesecutorGroupName].assigned = true
                        taswc.prosecutorGroups[coalitionId][proesecutorGroupName].target = contactInfo.contactName
                        engaged = true
                        trigger.action.outTextForCoalition(coalitionId, "Surface group " .. proesecutorGroupName .. " is engaging hostile target track " .. taswc.contactIds[coalitionId][contactInfo.contactName], 30, false)
                    end
                end
            end
        end
    end
    return engaged
end

function taswc.prosecuteTargetAir(coalitionId, contactInfo)
    local targetUnit = Unit.getByName(contactInfo.contactName)
    if targetUnit then
        local targetGroup = targetUnit:getGroup()
        if targetGroup then
            local targetGroupId = targetGroup:getID()
            if targetGroupId then
                local airDefZone = trigger.misc.getZone(coalitionId.."-coastaldefence")
                if airDefZone then
                    local airDefPoint = airDefZone.point
                    local airDefRadius = airDefZone.radius
                    if airDefPoint and airDefRadius then
                        if Utils.PointDistance(contactInfo.point, airDefPoint) <= airDefRadius then
                            if taswc.lastAirSent[coalitionId] < 0 or (timer.getTime() - taswc.lastAirSent[coalitionId] > costalDefenceAircraftCooldown) then
                                local attackPlaneGroupName = mist.cloneGroup(taswc.ashGroupNames[coalitionId], true).name
                                timer.scheduleFunction(taswc.assignAttackPlane, {attackGroupName = attackPlaneGroupName, targetId = targetGroupId, coalitionId = coalitionId, contactName = contactInfo.contactName}, timer:getTime() + FIXEDWINGANTISHIPGROUPTARGETDELAY[coalitionId])
                                taswc.contacts[coalitionId][contactInfo.contactName].engaged = true
                                trigger.action.outTextForCoalition(coalitionId, "Our anti-ship aircraft are engaging hostile target track " .. taswc.contactIds[coalitionId][contactInfo.contactName], 30, false)
                            end
                        end
                    end
                end
            end
        end
    end
end

function taswc.checkProsecutors()
    for c = 1,2 do
        for pGroupName, pGroupInfo in pairs(taswc.prosecutorGroups[c]) do
            local pGroup = Group.getByName(pGroupName)
            if pGroup then
                local pUnit = pGroup:getUnit(1)
                if pUnit then
                    local pPoint = pUnit:getPoint()
                    if pPoint then
                        taswc.prosecutorGroups[c][pGroupName].point = pPoint
                    end
                end
                if pGroupInfo.assigned then
                    if pGroupInfo.target then
                        local targetUnit = Unit.getByName(pGroupInfo.target)
                        if not targetUnit then
                            taswc.prosecutorGroups[c][pGroupName].assigned = false
                            taswc.prosecutorGroups[c][pGroupName].target = nil
                        end
                    else
                        taswc.prosecutorGroups[c][pGroupName].assigned = false
                    end
                end
            else
                if pGroupInfo.assigned and pGroupInfo.target then
                    if taswc.contacts[c][pGroupInfo.target] then
                        taswc.contacts[c][pGroupInfo.target].engaged = false
                    end
                end
                taswc.prosecutorGroups[c][pGroupName] = nil
            end
        end
    end
end

function taswc.checkPatrols()
    for c = 1,2 do
        for pGroupName, pGroupInfo in pairs(taswc.patrolGroups[c]) do
            local pGroup = Group.getByName(pGroupName)
            if pGroup then
                 local pUnit = pGroup:getUnit(1)
                if pUnit then
                    local pPoint = pUnit:getPoint()
                    if pPoint then
                        taswc.patrolGroups[c][pGroupName].point = pPoint
                        local nearbyUnits = taswc.findNearbyUnits(c, pPoint, pGroupInfo.searchRange, pGroupInfo.sonarEnabled, pGroupName, pGroupInfo.sonarRange)
                        for i = 1, #nearbyUnits do
                            TASWC.addContact(c, nearbyUnits[i].unitName, nearbyUnits[i].contactType)
                            if Utils.PointDistance(pPoint, nearbyUnits[i].contactPoint) < (pGroupInfo.searchRange*1/2) or nearbyUnits[i].contactType == "sub" then
                                TASWC.idContact(c,nearbyUnits[i].groupName, nearbyUnits[i].coalitionId)
                            end
                        end
                        local pController = pGroup:getController()
                        if pController then
                            local detectedEnemies = pController:getDetectedTargets(Controller.Detection.VISUAL,Controller.Detection.OPTIC, Controller.Detection.RADAR)
                            for i = 1, #detectedEnemies do
                                local detectedUnit = detectedEnemies[i].object
                                if detectedUnit then
                                    TASWC.addContact(c, detectedUnit:getName(), "surface")
                                    TASWC.idContact(c,detectedUnit:getName(), detectedUnit:getCoalition())
                                end
                            end
                        end
                    end
                end
            else
                taswc.patrolGroups[c][pGroupName] = nil
            end
        end
    end
end

-- attackGroupName, targetId
function taswc.assignAttackPlane(param)
    local attackPlaneGroup = Group.getByName(param.attackGroupName)
    if attackPlaneGroup then
        local attackPlaneGroupController = attackPlaneGroup:getController()
        if attackPlaneGroupController then
            local prosecuteTask = {
                id = 'AttackGroup',
                params = {
                    groupId = param.targetId,
                    groupAttack = true,
                }
            }
            attackPlaneGroupController:setTask(prosecuteTask)
        end
    end
end

function taswc.getProsecutorGroupName(coalitionId, contactType, contactPoint)
    local pGroupname = ""
    local closestCapablePGroupDist = -1
    for prosecutorGroupName, info in pairs(taswc.prosecutorGroups[coalitionId]) do
        if not info.assigned and info.targetTypes[contactType] then
            local pPoint = info.point
            if pPoint and contactPoint then
                local pDistance = Utils.PointDistance(pPoint, contactPoint)
                if pDistance <= (info.range * 1000) then
                    if closestCapablePGroupDist == -1 or pDistance < closestCapablePGroupDist then
                        closestCapablePGroupDist = pDistance
                        pGroupname = prosecutorGroupName
                    end
                end
            end
        end
    end
    if closestCapablePGroupDist > -1 then
        return pGroupname
    end
end

function taswc.findNearbyContact(coalitionId, searchPoint)
    local closestDistance = -1
    local closestContactName = nil
    for contactName, contactInfo in pairs(taswc.contacts[coalitionId]) do
        local contactPoint = contactInfo.point
        if contactPoint then
            local distanceToContact = Utils.PointDistance(searchPoint, contactPoint)
            if distanceToContact < 3000 then
                if closestDistance == -1 or distanceToContact < closestDistance then
                    closestDistance = distanceToContact
                    closestContactName = contactName
                end
            end
        end
    end
    if closestContactName then
        return closestContactName
    end
end

function taswc.findNearbyGroup(coalitionId, searchPoint, searchRadius)
    local closestDistance = -1
    local findSearchRadius = 2000
    if searchRadius then findSearchRadius = searchRadius end
    local closestContactName = nil
    local closestContactType = "surface"
    local volS = {
        id = world.VolumeType.SPHERE,
        params = {
            point = searchPoint,
            radius = findSearchRadius
        }
    }
    local ifFound = function(foundItem, val)
        if foundItem:getDesc().category == 3 and foundItem:isExist() and foundItem:isActive() and foundItem:getCoalition() ~= coalitionId then
            local foundPoint = foundItem:getPoint()
            if foundPoint ~= nil then
                local distance = Utils.PointDistance(searchPoint, foundPoint)
                if distance ~= nil then
                    if closestDistance == -1 or distance < closestDistance then
                        closestDistance = distance
                        closestContactName = foundItem:getGroup():getName()
                        if SUBTYPE and (foundItem:getTypeName() == SUBTYPE[1] or foundItem:getTypeName() == SUBTYPE[2]) then
                            closestContactType = "sub"
                        end
                    end
                end
            end
        end
    end
    world.searchObjects(Object.Category.UNIT, volS, ifFound)

    if closestContactName then
        return closestContactName, closestContactType
    end
end

function taswc.findNearbyUnit(coalitionId, searchPoint, searchRadius)
    local closestDistance = -1
    local findSearchRadius = 2000
    if searchRadius then findSearchRadius = searchRadius end
    local closestContactName = nil
    local closestContactType = "surface"
    local volS = {
        id = world.VolumeType.SPHERE,
        params = {
            point = searchPoint,
            radius = findSearchRadius
        }
    }
    local ifFound = function(foundItem, val)
        if foundItem:getDesc().category == 3 and foundItem:isExist() and foundItem:isActive() and foundItem:getCoalition() ~= coalitionId then
            local foundPoint = foundItem:getPoint()
            if foundPoint ~= nil then
                local distance = Utils.PointDistance(searchPoint, foundPoint)
                if distance ~= nil then
                    if closestDistance == -1 or distance < closestDistance then
                        closestDistance = distance
                        closestContactName = foundItem:getName()
                        if SUBTYPE and (foundItem:getTypeName() == SUBTYPE[1] or foundItem:getTypeName() == SUBTYPE[2]) then
                            closestContactType = "sub"
                        end
                    end
                end
            end
        end
    end
    world.searchObjects(Object.Category.UNIT, volS, ifFound)

    if closestContactName then
        return closestContactName, closestContactType
    end
end

function taswc.findNearbyUnits(coalitionId, searchPoint, searchRadius, sonarEnabled, searchingGroup, sonarRange)
    local findSearchRadius = 5000
    if searchRadius then findSearchRadius = searchRadius end
    local foundUnits = {}
    local volS = {
        id = world.VolumeType.SPHERE,
        params = {
            point = searchPoint,
            radius = findSearchRadius
        }
    }
    local ifFound = function(foundItem, val)
        if foundItem:getDesc().category == 3 and foundItem:isExist() and foundItem:isActive() and foundItem:getCoalition() ~= coalitionId then
            local foundPoint = foundItem:getPoint()
            if foundPoint ~= nil then
                local distance = Utils.PointDistance(searchPoint, foundPoint)
                if distance <= searchRadius or distance <= sonarRange then
                    local contactType = "surface"
                    local isFriendly = (foundItem:getCoalition() == coalitionId)
                    if SUBTYPE and (foundItem:getTypeName() == SUBTYPE[1] or foundItem:getTypeName() == SUBTYPE[2]) then
                        contactType = "sub"
                    end
                    if not searchingGroup or (searchingGroup and searchingGroup ~= foundItem:getGroup():getName()) then
                        if (contactType == "sub" and sonarEnabled and distance <= sonarRange) or contactType == "surface" then
                            table.insert(foundUnits,  {unitName = foundItem:getName(), contactType = contactType, friendly = isFriendly, contactPoint = foundPoint, coalitionId = foundItem:getCoalition()})
                        end
                    end
                end
            end
        end
    end
    world.searchObjects(Object.Category.UNIT, volS, ifFound)
    return foundUnits
end

function taswc.findNearbyGroups(coalitionId, searchPoint, searchRadius, sonarEnabled, searchingGroup)
    local findSearchRadius = 2000
    if searchRadius then findSearchRadius = searchRadius end
    local foundGroups = {}
    local volS = {
        id = world.VolumeType.SPHERE,
        params = {
            point = searchPoint,
            radius = findSearchRadius
        }
    }
    local ifFound = function(foundItem, val)
        if foundItem:getDesc().category == 3 and foundItem:isExist() and foundItem:isActive() and foundItem:getCoalition() ~= coalitionId then
            local foundPoint = foundItem:getPoint()
            if foundPoint ~= nil then
                local distance = Utils.PointDistance(searchPoint, foundPoint)
                if distance <= searchRadius then
                    local contactType = "surface"
                    local isFriendly = (foundItem:getCoalition() == coalitionId)
                    if SUBTYPE and (foundItem:getTypeName() == SUBTYPE[1] or foundItem:getTypeName() == SUBTYPE[2]) then
                        contactType = "sub"
                    end
                    if not searchingGroup or (searchingGroup and searchingGroup ~= foundItem:getGroup():getName()) then
                        if (contactType == "sub" and sonarEnabled) or contactType == "surface" then
                            table.insert(foundGroups,  {groupName = foundItem:getGroup():getName(), contactType = contactType, friendly = isFriendly, contactPoint = foundPoint, coalitionId = foundItem:getCoalition()})
                        end
                    end
                end
            end
        end
    end
    world.searchObjects(Object.Category.UNIT, volS, ifFound)
    return foundGroups
end

function TASWC.getContactNameFromId(coalitionId, contactId)
    local returncontactname = nil
    for contactName, foundContactId in pairs(taswc.contactIds[coalitionId]) do
        if contactId == foundContactId then
            returncontactname = contactName
        end
    end
    return returncontactname
end
--- TASWC Vectoring
function TASWC.guidanceLoop(param)
    if not taswc.playerCancelRequests[param.playerName] then
        if param.contactName then
            local playerGroup = Group.getByName(param.playerName)
            if playerGroup then
                local playerUnit = playerGroup:getUnit(1)
                if playerUnit then
                    local playerPoint = playerUnit:getPoint()
                    if playerPoint then
                        local contact = taswc.contacts[param.coalitionId][param.contactName]
                        if contact then
                            local contactAlive = Unit.getByName(contact.contactName)
                            if contactAlive then
                                local contactPoint = contact.point
                                if contactPoint then
                                    local braaParam = {
                                        fromPoint = playerPoint,
                                        toPoint = contactPoint
                                    }
                                    local bearingInDeg, distanceToTargetStringM, distanceToTargetStringI = DF_UTILS.calculateBRAAFromPoints(braaParam)
                                    local braString = "Contact: " .. taswc.contactIds[param.coalitionId][param.contactName] .. "\nBR: " .. string.format("%.0f", bearingInDeg) .. "° for " .. distanceToTargetStringM .. "km / " .. distanceToTargetStringI .."nmi"
                                    trigger.action.outTextForGroup(param.groupId, braString, 4, false)
                                    timer.scheduleFunction(TASWC.guidanceLoop, param, timer:getTime()+5)
                                end
                            else
                                trigger.action.outTextForGroup(param.groupId, "Target lost", 15, false)
                            end
                        end
                    end
                end
            end
        end
    else
        if taswc.playerCancelRequests[param.playerName] then
            trigger.action.outTextForGroup(param.groupId, "Guidance cancelled.", 15, false)
            taswc.playerCancelRequests[param.playerName] = nil
        end
    end
end
---END TASWC Vectoring



local contactBaseleglength = 800
local contactLineWidth = 100
local contactDotRadius = 100

function taswc.drawContact(coalitionId, contactName, contactType)
    local contactInfo = taswc.contacts[coalitionId][contactName]
    if contactInfo then
        local contactPoint = contactInfo.point
        if contactPoint then
            if not contactInfo.markups or #contactInfo.markups < 1 then
                local circleId = DrawingTools.newMarkId()
                trigger.action.circleToAll(coalitionId, circleId, contactPoint, contactBaseleglength, {0,0,0,1},{taswc.colors[contactInfo.vid][1],taswc.colors[contactInfo.vid][2],taswc.colors[contactInfo.vid][3],0.3}, 1, true, nil)
                local numberId = DrawingTools.newMarkId()
                trigger.action.textToAll(coalitionId, numberId, {x = contactPoint.x + 1.2*contactDotRadius, y = 0, z = contactPoint.z + 1.2*contactDotRadius}, {0,0,0,1}, {0,0,0,0}, 13, true, taswc.contactIds[coalitionId][contactName] .. " | Age: " .. math.floor(contactInfo.age/60))
                table.insert(contactInfo.markups, circleId)
                table.insert(contactInfo.markups, numberId)
            elseif contactInfo.markups[1] and contactInfo.markups[2] then
                trigger.action.setMarkupPositionStart(contactInfo.markups[1], contactPoint)
                trigger.action.setMarkupColorFill(contactInfo.markups[1], {taswc.colors[contactInfo.vid][1],taswc.colors[contactInfo.vid][2],taswc.colors[contactInfo.vid][3],0.3})
                trigger.action.setMarkupPositionStart(contactInfo.markups[2], {x = contactPoint.x + 1.2*contactDotRadius, y = 0, z = contactPoint.z + 1.2*contactDotRadius})
            end
            if contactInfo.age > contactFadeTime then
                for i = 1, #contactInfo.markups do
                    trigger.action.setMarkupColorFill(contactInfo.markups[i], {taswc.colors[contactInfo.vid][1],taswc.colors[contactInfo.vid][2],taswc.colors[contactInfo.vid][3],0.1})
                end
            end
        end
    end
end
function taswc.drawSubsurfaceEnemy(coalitionId, contactInfo) -- half diamond
    local contactPoint = contactInfo.point
    local dotId = DrawingTools.newMarkId()
    local chevronId = DrawingTools.newMarkId()
    local lowerI = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z}
    local lowerO = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z}
    local leftI = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength}
    local leftO = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}
    local rightI = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength}
    local rightO = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}

    table.insert(contactInfo.markups, dotId)
    table.insert(contactInfo.markups, chevronId)
    trigger.action.circleToAll(coalitionId, dotId, contactPoint, contactDotRadius, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
    trigger.action.markupToAll(7, coalitionId, chevronId, leftI, lowerI, rightI, rightO, lowerO, leftO, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
end
function taswc.drawSubsurfaceContact(coalitionId, contactInfo) -- half square
    local contactPoint = contactInfo.point
    local dotId = DrawingTools.newMarkId()
    local bracketId = DrawingTools.newMarkId()

    local topLO = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}
    local topLI = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength}
    local centerL = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z - contactBaseleglength}
    local centerR = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z + contactBaseleglength}
    local topRO = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}
    local topRI = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength}
    local bottomR = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}
    local bottomL = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}

    table.insert(contactInfo.markups, dotId)
    table.insert(contactInfo.markups, bracketId)

    trigger.action.circleToAll(coalitionId, dotId, contactPoint, contactDotRadius, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
    trigger.action.markupToAll(7, coalitionId, bracketId, topLI, centerL, centerR, topRI, topRO, bottomR, bottomL, topLO, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
end
function taswc.drawSurfaceEnemy(coalitionId, contactInfo) -- diamond
    local contactPoint = contactInfo.point
    local dotId = DrawingTools.newMarkId()
    local diamondId = DrawingTools.newMarkId()
    local lowerI = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z}
    local lowerO = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z}
    local leftI = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength}
    local leftO = {x = contactPoint.x, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}
    local upperI1 = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z+0.1}
    local upperO1 = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z+0.1}
    local upperI2 = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z-0.1}
    local upperO2 = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z-0.1}
    local rightI = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength}
    local rightO = {x = contactPoint.x, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}

    table.insert(contactInfo.markups, dotId)
    table.insert(contactInfo.markups, diamondId)

    trigger.action.circleToAll(coalitionId, dotId, contactPoint, contactDotRadius, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
    trigger.action.markupToAll(7, coalitionId, diamondId, upperO1, rightO, lowerO, leftO, upperO2, upperI2, leftI, lowerI, rightI, upperI1, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)

end
function taswc.drawSurfaceContact(coalitionId, contactInfo) -- square
    local contactPoint = contactInfo.point
    local dotId = DrawingTools.newMarkId()
    local squareId = DrawingTools.newMarkId()
    local centerI1 = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z+0.1}
    local centerO1 = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z+0.1}
    local centerI2 = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z-0.1}
    local centerO2 = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z-0.1}
    local topRO = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}
    local topRI = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z + contactBaseleglength}
    local bottomRO = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z + contactBaseleglength + contactLineWidth}
    local bottomRI = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z + contactBaseleglength}
    local bottomLO = {x = contactPoint.x - contactBaseleglength - contactLineWidth, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}
    local bottomLI = {x = contactPoint.x - contactBaseleglength, y = 0, z = contactPoint.z - contactBaseleglength}
    local topLO = {x = contactPoint.x + contactBaseleglength + contactLineWidth, y = 0, z = contactPoint.z - contactBaseleglength - contactLineWidth}
    local topLI = {x = contactPoint.x + contactBaseleglength, y = 0, z = contactPoint.z - contactBaseleglength}

    table.insert(contactInfo.markups, dotId)
    table.insert(contactInfo.markups, squareId)

    trigger.action.circleToAll(coalitionId, dotId, contactPoint, contactDotRadius, taswc.colors[contactInfo.vid], taswc.colors[contactInfo.vid], 1, true, nil)
    trigger.action.markupToAll(7, coalitionId, squareId, centerO1, topRO, bottomRO, bottomLO, topLO, centerO2, centerI2, topLI, bottomLI, bottomRI, topRI, centerI1, {0,0,0,1}, taswc.colors[contactInfo.vid], 1, true, nil)
end

function taswc.updateNotice(coalitionId)
    if taswc.markups[coalitionId] and taswc.markups[coalitionId].notice then
        local noticeMarkId = taswc.markups[coalitionId].notice.markId
        trigger.action.setMarkupText(noticeMarkId, taswc.messages[coalitionId])
    end
end
function taswc.init()
    for c = 1,2 do
        local noticeZone = trigger.misc.getZone(c.."-taswc-notice")
        if noticeZone then
            taswc.markups[c].notice = {}
            taswc.markups[c].notice.point = noticeZone.point
            taswc.markups[c].notice.markId = DrawingTools.newMarkId()
            trigger.action.textToAll(c, taswc.markups[c].notice.markId, taswc.markups[c].notice.point, {0,0,0,1}, {0.8235, 0.7059, 0.5490, 0.8}, 14, true, "Init")
        end
    end
    if PROSECUTORS then
        for groupName, params in pairs(PROSECUTORS) do
            TASWC.addProsecutor(params.coalition, groupName, params.engagementTypes, params.range)
        end
    end
    if PATROLS then
        for groupName, params in pairs(PATROLS) do
            TASWC.addPatrol(params.coalition, groupName, params.searchRange, params.sonarEnabled, params.sonarRange)
        end
    end
end

function taswc.mainloop()
    taswc.updateContacts()
    taswc.checkProsecutors()
    taswc.checkPatrols()
    timer.scheduleFunction(taswc.mainloop, nil, timer:getTime() + loopDelay)
end
if FIXEDWINGANTISHIPGROUPS or PROSECUTORS then
    world.addEventHandler(taswcEvents)
    taswc.init()
    taswc.mainloop()
end