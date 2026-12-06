local cm = {}
cm.status = {
    [0] = "Inactive",
    [1] = "Moving",
    [2] = "Defending",
    [3] = "Under Attack",
    [4] = "Defeated"
}

cm.casFreqs = {
    [1] = 45,
    [2] = 155,
}
cm.casModulation = {
    [1] = 1,
    [2] = 0,
}
if CAS then
    cm.casFreqs[1] = REDCASFREQ
    cm.casModulation[1] = REDCASMOD
    cm.casFreqs[2] = BLUECASFREQ
    cm.casModulation[2] = BLUECASMOD
end
Company = {
    id = 0,
    coalitionId = 0,
    status = nil,
    statusChangedTime = 0,
    point = {},
    heading = 0,
    units = {},
    waypoints = {},
    groupName = "",
    markUps = {
        marker = 0,
        destination = 0
    },
    deployedGroupNames = {},
    deployableGroups = {},
    deployableGuns = {},
    arrived = false,
    onRoad = false,
    speed = nil,
    isDeployed = false,
    bp = 0,
    playerControllable = false,
    isConvoy = false,
    isShip = false,
    casTracked = false,
    cpyType = nil,
    convoyParam = {},
    groupType = 2,
    spawnTime = 0,
}
function Company.newCustomPlt(coalitionId, persistent, units, onRoad, convoy, ship, convoyParam, navalUnit, closeDeploy, cpyType, insertPoint)
    local newCpy = Company:deepcopy()
    newCpy.id = Utils.uuid()
    newCpy.coalitionId = coalitionId
    if navalUnit then
        newCpy.groupType = 3
    end
    if cpyType then
        newCpy.cpyType = cpyType
    end
    if convoy then
        newCpy.isConvoy = true
        newCpy.convoyParam = convoyParam
    elseif ship then
        newCpy.isShip = true
        newCpy.convoyParam = convoyParam
        newCpy.convoyParam.cpyId = newCpy.id
    end
    if onRoad == nil or onRoad == false then
        newCpy.onRoad = false
    else
        newCpy.onRoad = true
    end
    newCpy.units = units
    newCpy.initUnits = newCpy.units
    if closeDeploy then
        newCpy.closeDeploy = true
    end
    if persistent then
        Companies[newCpy.id] = newCpy
        table.insert(CompanyIDs[newCpy.coalitionId], newCpy.id)
    end
    newCpy.insertPoint = insertPoint
    return newCpy
end

function Company.new(coalitionId, persistent, platoons, onRoad, convoy, ship, convoyParam, navalUnit, neutral)
    local newCpy = Company:deepcopy()
    newCpy.id = Utils.uuid()
    newCpy.coalitionId = coalitionId
    newCpy.neutral = neutral
    if navalUnit then
        newCpy.groupType = 3
    end
    if convoy then
        newCpy.isConvoy = true
        newCpy.convoyParam = convoyParam
    elseif ship then
        newCpy.isShip = true
        newCpy.convoyParam = convoyParam
        newCpy.convoyParam.cpyId = newCpy.id
    end
    if onRoad == nil or onRoad == false then
        newCpy.onRoad = false
    else
        newCpy.onRoad = true
    end
    for i = 1, #platoons do
        local pltUnits = Company.deepcopy(Platoons[coalitionId][PlatoonTypes[platoons[i]]])
        if pltUnits == nil then
            env.info("error, nil platoon. Attempted type " ..platoons[i], false)
            return nil
        end
        for j = 1, #pltUnits do
            table.insert(newCpy.units, pltUnits[j])
            if PlatoonUnitCarrierTypeNames[pltUnits[j]] then
                table.insert(newCpy.deployableGroups, Platoons[coalitionId]["DeployedInf"])
            elseif PlatoonGunCarrierTypeNames and PlatoonGunCarrierTypeNames[pltUnits[j]] then
                table.insert(newCpy.deployableGuns, Platoons[coalitionId]["DeployedGun"])
            end
        end
    end
    newCpy.initUnits = newCpy.units
    if persistent then
        Companies[newCpy.id] = newCpy
        table.insert(CompanyIDs[newCpy.coalitionId], newCpy.id)
    end
    return newCpy
end
function Company.newFromTable(cpyData)
    local newCpy = Company:deepcopy()
    newCpy.id = cpyData.id
    newCpy.coalitionId = cpyData.coalitionId
    newCpy.status = cpyData.status
    newCpy.statusChangedTime = cpyData.statusChangedTime
    newCpy.point = cpyData.point
    newCpy.heading = cpyData.heading
    newCpy.initUnits = cpyData.initUnits
    newCpy.units = cpyData.units
    newCpy.waypoints = cpyData.waypoints
    newCpy.groupName = cpyData.groupName
    newCpy.deployedGroupNames = {}
    newCpy.deployableGroups = cpyData.deployableGroups
    newCpy.deployableGuns = cpyData.deployableGuns
    newCpy.arrived = cpyData.arrived
    newCpy.onRoad = cpyData.onRoad
    newCpy.speed = cpyData.speed
    newCpy.bp = cpyData.bp
    newCpy.isConvoy = cpyData.isConvoy
    newCpy.isShip = cpyData.isShip
    newCpy.cpyType = cpyData.cpyType
    newCpy.convoyParam = cpyData.convoyParam
    newCpy.groupType = cpyData.groupType
    newCpy.playerControllable = cpyData.playerControllable
    newCpy.spawnTime = 0
    newCpy.insertPoint = cpyData.insertPoint
    newCpy.neutral = cpyData.neutral
    return newCpy
end
function Company.setWaypoints(self, waypoints, bp, speed)
    self.point = waypoints[1]
    self.waypoints = waypoints
    self.bp = bp
    local vector = Utils.VecNormalize({x = self.waypoints[2].x - self.waypoints[1].x, y = self.waypoints[2].y - self.waypoints[1].y, z = self.waypoints[2].z - self.waypoints[1].z})
    ---@diagnostic disable-next-line: deprecated
    local bearing = math.atan2(vector.z, vector.x)
    if bearing < 0 then bearing = bearing + (2 * math.pi) end
    self.heading = bearing
    if speed then self.speed = speed end
    if self.isShip then env.info("set new waypoints for ship: " .. self.groupName, false) end
end
function Company.spawn(self, options)
    local playerControllable = (options and options.playerControllable) or false
    self.playerControllable = playerControllable
    self.spawnTime = timer.getTime()+1
    local points = {[1] = self.waypoints[1], [2] = self.waypoints[2]}
    if self.isShip then
        points = self.waypoints
    end
    if self.onRoad == false and self.arrived == false and self.isShip == false and self.cpyType ~= "INF" and self.cpyType ~= "RECON" and self.cpyType ~= "JTAC" then
        local vector = Utils.VecNormalize({x = self.waypoints[1].x - self.waypoints[2].x, y = self.waypoints[1].y - self.waypoints[2].y, z = self.waypoints[1].z - self.waypoints[2].z})
        local formPoint = Utils.VectorAdd(self.waypoints[2], Utils.ScalarMult(vector, 1000))
        local roadPointx, roadPointy = land.getClosestPointOnRoads("roads", formPoint.x, formPoint.z)
        local roadPoint = {x = roadPointx, y = 0, z = roadPointy}
        --create waypoint table from waypoints list
        points = {[1] = self.waypoints[1], [2] = roadPoint, [3] = formPoint, [4] = self.waypoints[2]}
        if COMPANIESIGNOREROADS then
            points = {[1] = self.waypoints[1], [2] = formPoint, [3] = self.waypoints[2]}
        end
        if EXTRACOMPANYROADS then
            local startRoadX, startRoadY = land.getClosestPointOnRoads("roads", self.waypoints[1].x, self.waypoints[1].z)
            local startRoadPoint = {x = startRoadX, y = 0, z = startRoadY}
            points = {[1] = self.waypoints[1], [2] = startRoadPoint, [3] = roadPoint, [4] = formPoint, [5] = self.waypoints[2]}
        end
    end
    local groupWaypoints = SpawnFuncs.createWPListFromPoints(points, self.speed)
    local cpyGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(Company.coalitionId, 2, self.units, groupWaypoints, playerControllable)
    if self.onRoad == false and self.isShip == false then
        for j = 1, #cpyGroupTable["units"] do
            local deployPoint = self.waypoints[1]
            cpyGroupTable["units"][j].x = deployPoint.x + (12*(j-1))
            cpyGroupTable["units"][j].y = deployPoint.z + (12*(j-1))
            cpyGroupTable["units"][j].heading = self.heading
        end
        if self.closeDeploy then
            for j = 1, #cpyGroupTable["units"] do
                local deployPoint = self.waypoints[1]
                cpyGroupTable["units"][j].x = deployPoint.x + (1*(j-1))
                cpyGroupTable["units"][j].y = deployPoint.z + (1*(j-1))
                cpyGroupTable["units"][j].heading = self.heading
            end
        end
        cpyGroupTable["route"]["points"][2].action = "On Road"
        cpyGroupTable["route"]["points"][#cpyGroupTable["route"]["points"]].action = "Rank"
        if EXTRACOMPANYROADS and #cpyGroupTable["route"]["points"] > 3 and self.onRoad == false and self.arrived == false and self.isShip == false and self.cpyType ~= "INF" and self.cpyType ~= "RECON" and self.cpyType ~= "JTAC" then
            cpyGroupTable["route"]["points"][3].action = "On Road"
        end
        if self.closeDeploy then
            cpyGroupTable["route"]["points"][2].action = "Cone"
            cpyGroupTable["route"]["points"][#cpyGroupTable["route"]["points"]].action = "Cone"
        end
    elseif self.isShip == false and self.isConvoy == true then
        cpyGroupTable["route"]["points"][1].action = "On Road"
        cpyGroupTable["route"]["points"][#cpyGroupTable["route"]["points"]].action = "On Road"
    elseif self.isShip then
        for j = 1, #cpyGroupTable["units"] do
            local deployPoint = self.waypoints[1]
            cpyGroupTable["units"][j].x = deployPoint.x + (math.random(-1,1)*math.random(200,400))
            cpyGroupTable["units"][j].y = deployPoint.z + (math.random(-1,1)*math.random(200,400))
            cpyGroupTable["units"][j].heading = self.heading
        end
    end
    self.groupName = cpyGroupTable["name"]
    --spawn group
    local spawnCountry = 80+(2-self.coalitionId)
    if self.neutral then spawnCountry = 82 end
    coalition.addGroup(spawnCountry, self.groupType, cpyGroupTable)
    if self.isConvoy then
        self.convoyParam.convoyName = self.groupName
        DFS.checkConvoy(self.convoyParam)
    elseif self.isShip then
        self.convoyParam.convoyName = self.groupName
        local loading = nil
        if self.convoyParam.loading then
            loading = self.convoyParam.loading
        end
        if loading == nil and (self.initUnits[1] == "HandyWind" or self.initUnits[1] == "Seawise_Giant" or self.initUnits[1] == "ELNYA") then
            loading = math.random(60, 140)
        end
        self.convoyParam.loading = loading
        if loading ~= nil then
            CpyControl.setShipCargo(self.groupName, loading)
        end
        DFS.checkShip(self.convoyParam)
    else
        if CAS and (self.cpyType == nil) then
            CAS.followGroup(self.coalitionId, self.groupName, cm.newCallsign(self.coalitionId), math.random(1,3), cm.casFreqs[self.coalitionId], cm.casModulation[self.coalitionId])
            self.casTracked = true
        elseif CAS and self.cpyType and self.cpyType == "RECON" then
            CAS.followReconGroup(self.coalitionId, self.groupName, cm.newReconCallsign(self.coalitionId), 3, cm.casFreqs[self.coalitionId], cm.casModulation[self.coalitionId])
            self.casTracked = true
            if DFS then
                timer.scheduleFunction(DFS.reconSetup, self.groupName, timer:getTime() + 1)
            end
        end
        if Companies[self.id] and JTAC and self.cpyType and self.cpyType == "JTAC" then
            env.info("Company manager Registering JTAC for group: " .. self.groupName, false)
            local cpyGroup = Group.getByName(self.groupName)
            if cpyGroup then
                local leadUnit = cpyGroup:getUnit(1)
                if leadUnit then
                    JTAC.registerJtac(leadUnit:getName(), self.coalitionId)
                end
            end
        end
    end
end
function Company.updateMission(self, listOfPoints, bp, speed)
    local cpyGroup = Group.getByName(self.groupName)
    if cpyGroup then
        self.bp = bp
        local cpyController = cpyGroup:getController()
        if cpyController then
            self.waypoints = listOfPoints
            local pointsLength = #listOfPoints
            local vector = Utils.VecNormalize({x = listOfPoints[pointsLength-1].x - listOfPoints[pointsLength].x, y = listOfPoints[pointsLength-1].y - listOfPoints[pointsLength].y, z = listOfPoints[pointsLength-1].z - listOfPoints[pointsLength].z})
            local formPoint = Utils.VectorAdd(listOfPoints[pointsLength], Utils.ScalarMult(vector, 200))
            local points = {}
            for i = 1, pointsLength do
                if i == pointsLength and bp ~= -1 then
                    points[pointsLength] = formPoint
                    points[pointsLength+1] = listOfPoints[pointsLength]
                else
                    points[i] = listOfPoints[i]
                end
            end
            local newWaypoints = SpawnFuncs.createWPListFromPoints(points, speed)
            local newMission = SpawnFuncs.createMission(newWaypoints)
            if self.isShip then env.info("About to set new task on cpy group: " .. self.groupName, false) end
            cpyController:setTask(newMission)
            self.spawnTime = timer.getTime()
        end
    end
end
function Company.deploy(self)
    self:undeploy()
    local cpyGroup = Group.getByName(self.groupName)
    local deployers = {}
    local anyDeployed = false
    for i = 1, #self.deployableGroups do
        local thisGroupDeployed = false
        for u = 1, cpyGroup:getSize() do
            if thisGroupDeployed == false then
                local unit = cpyGroup:getUnit(u)
                if unit then
                    if (PlatoonUnitCarrierTypeNames[unit:getTypeName()] == "APC" or PlatoonUnitCarrierTypeNames[unit:getTypeName()] == "IFV") then
                        if (deployers[unit:getName()] == nil) then
                            deployers[unit:getName()] = true
                            local pltUnits = {}
                            for p = 1, #self.deployableGroups[i] do
                                table.insert(pltUnits, self.deployableGroups[i][p])
                            end
                            local groupWaypoints = SpawnFuncs.createWPListFromPoints({[1] = unit:getPoint()})
                            local deployedGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(Company.coalitionId, 2, pltUnits, groupWaypoints)
                            for j = 1, #deployedGroupTable["units"] do
                                local deployPoint = Utils.VectorAdd(unit:getPoint(), Utils.ScalarMult(Utils.RotateVector(unit:getPosition().x, 0.52 + (0.14 * (j-1))), 8+(((j-1)/2))))
                                local heading = 0
                                local droppingPos = unit:getPosition()
                                if droppingPos then
                                    heading = math.atan2(droppingPos.x.z, droppingPos.x.x)
                                    if heading < 0 then heading = heading + (2 * math.pi) end
                                end
                                deployedGroupTable["units"][j].x = deployPoint.x
                                deployedGroupTable["units"][j].y = deployPoint.z
                                deployedGroupTable["units"][j].heading = heading
                            end
                            table.insert(self.deployedGroupNames, deployedGroupTable["name"])
                            --spawn group
                            coalition.addGroup(80+(2-self.coalitionId), 2, deployedGroupTable)
                            anyDeployed = true
                            thisGroupDeployed = true
                        end
                    end
                end
            end
        end
    end
    if self.deployableGuns then
        for i = 1, #self.deployableGuns do
            local thisGroupDeployed = false
            for u = 1, cpyGroup:getSize() do
                if thisGroupDeployed == false then
                    local unit = cpyGroup:getUnit(u)
                    if unit then
                        if (PlatoonGunCarrierTypeNames and PlatoonGunCarrierTypeNames[unit:getTypeName()] == "GUN") then
                            if (deployers[unit:getName()] == nil) then
                                deployers[unit:getName()] = true
                                local pltUnits = {}
                                for p = 1, #self.deployableGuns[i] do
                                    table.insert(pltUnits, self.deployableGuns[i][p])
                                end
                                local groupWaypoints = SpawnFuncs.createWPListFromPoints({[1] = unit:getPoint()})
                                local deployedGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(Company.coalitionId, 2, pltUnits, groupWaypoints)
                                for j = 1, #deployedGroupTable["units"] do
                                    local deployPoint = Utils.VectorAdd(unit:getPoint(), Utils.ScalarMult(Utils.RotateVector(unit:getPosition().x, 0.52 + (0.14 * (j-1))), 8+(((j-1)/2))))
                                    local heading = 0
                                    local droppingPos = unit:getPosition()
                                    if droppingPos then
                                        heading = math.atan2(droppingPos.x.z, droppingPos.x.x)
                                        if heading < 0 then heading = heading + (2 * math.pi) end
                                    end
                                    deployedGroupTable["units"][j].x = deployPoint.x
                                    deployedGroupTable["units"][j].y = deployPoint.z
                                    deployedGroupTable["units"][j].heading = heading
                                end
                                table.insert(self.deployedGroupNames, deployedGroupTable["name"])
                                --spawn group
                                coalition.addGroup(80+(2-self.coalitionId), 2, deployedGroupTable)
                                local deployedGunGroup = Group.getByName(deployedGroupTable["name"])
                                if deployedGunGroup then
                                    local gunGroupController = deployedGunGroup:getController()
                                    if gunGroupController then
                                        gunGroupController:setOption(28, 2)
                                    end
                                end
                                anyDeployed = true
                                thisGroupDeployed = true
                            end
                        end
                    end
                end
            end
        end
    end
    if self.cpyType and self.cpyType == "INF" then
        local leadUnit = cpyGroup:getUnit(1)
        if leadUnit then
            local deployPoint = leadUnit:getPoint()
            local deployPos = leadUnit:getPosition()
            if deployPoint and deployPos and Utils.getAGL(deployPoint) <= 0.5 and self.assigned then
                local groupWaypoints = SpawnFuncs.createWPListFromPoints({[1] = deployPoint})
                local deployedGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(Company.coalitionId, 2, {[1] = "2B11 mortar"}, groupWaypoints)
                for j = 1, #deployedGroupTable["units"] do
                    local mortarDeployPoint = Utils.VectorAdd(deployPoint, Utils.ScalarMult(Utils.RotateVector(deployPos.x, 0.52 + (0.14 * (j-1))), 4+(((j-1)/2))))
                    local heading = 0
                    heading = math.atan2(deployPos.x.z, deployPos.x.x)
                    if heading < 0 then heading = heading + (2 * math.pi) end
                    deployedGroupTable["units"][j].x = mortarDeployPoint.x
                    deployedGroupTable["units"][j].y = mortarDeployPoint.z
                    deployedGroupTable["units"][j].heading = heading
                end
                table.insert(self.deployedGroupNames, deployedGroupTable["name"])
                --spawn group
                coalition.addGroup(80+(2-self.coalitionId), 2, deployedGroupTable)
                anyDeployed = true
            end
        end
        local lastUnit = cpyGroup:getUnit(cpyGroup:getSize())
        if lastUnit then
            local deployPoint = lastUnit:getPoint()
            local deployPos = lastUnit:getPosition()
            if deployPoint and deployPos and Utils.getAGL(deployPoint) <= 0.5 and self.assigned then
                local groupWaypoints = SpawnFuncs.createWPListFromPoints({[1] = deployPoint})
                local deployedGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(Company.coalitionId, 2, {[1] = "2B11 mortar"}, groupWaypoints)
                for j = 1, #deployedGroupTable["units"] do
                    local mortarDeployPoint = Utils.VectorAdd(deployPoint, Utils.ScalarMult(Utils.RotateVector(deployPos.x, 0.52 + (0.14 * (j-1))), 4+(((j-1)/2))))
                    local heading = 0
                    heading = math.atan2(deployPos.x.z, deployPos.x.x)
                    if heading < 0 then heading = heading + (2 * math.pi) end
                    deployedGroupTable["units"][j].x = mortarDeployPoint.x
                    deployedGroupTable["units"][j].y = mortarDeployPoint.z
                    deployedGroupTable["units"][j].heading = heading
                end
                table.insert(self.deployedGroupNames, deployedGroupTable["name"])
                --spawn group
                coalition.addGroup(80+(2-self.coalitionId), 2, deployedGroupTable)
                anyDeployed = true
            end
        end
    end
    self.isDeployed = anyDeployed
end
function Company.undeploy(self)
    if self.isDeployed then
        self.deployableGroups = {}
        self.deployableGuns = {}
        for i = 1, #self.deployedGroupNames do
            local deployedGroup = Group.getByName(self.deployedGroupNames[i])
            if deployedGroup then
                local listOfUnits = {}
                local isGunUnit = false
                for j = 1, deployedGroup:getSize() do
                    local unit = deployedGroup:getUnit(j)
                    if unit then
                        local unitType = unit:getTypeName()
                        if PlatoonGunTypeNames and PlatoonGunTypeNames[unitType] then
                            isGunUnit = true
                        end
                        table.insert(listOfUnits, unit:getTypeName())
                    end
                end
                if isGunUnit then
                    table.insert(self.deployableGuns, listOfUnits)
                else
                    table.insert(self.deployableGroups, listOfUnits)
                end
                deployedGroup:destroy()
                self.deployedGroupName = nil
                self.isDeployed = false
            end
        end
        self.deployedGroupNames = {}
    end
end
function Company.updateUnits(self, listOfUnits)
    self.units = {}
    for i = 1, #listOfUnits do
        table.insert(self.units, listOfUnits[i]:getTypeName())
    end
end
function Company.getRemainingStrength(self)
    if self.units and self.initUnits then
        return math.floor((#self.units/#self.initUnits)*100)
    else
        return 100
    end
end
function Company.despawn(self)
    local cpyGroup = Group.getByName(self.groupName)
    if cpyGroup then
        self:savePosition()
        cpyGroup:destroy()
    end
end
function Company.savePosition(self)
    local cpyGroup = Group.getByName(self.groupName)
    if cpyGroup then
        local cpyLead = cpyGroup:getUnit(1)
        if cpyLead then
            local cpyPoint = cpyLead:getPoint()
            if cpyPoint then
                self.point = cpyPoint
                if self.cpyType and self.cpyType == "INF" then
                    self.point = cm.getAvgPoint(self.groupName)
                end
                self.waypoints[1] = cpyPoint
            end
        end
    end
end
function Company.updateMarks(self)
    if DrawingTools then
        if self.markUps.destination ~= 0 then
            trigger.action.setMarkupPositionStart(self.markUps.destination, self.point)
            trigger.action.setMarkupPositionEnd(self.markUps.destination, self.waypoints[#self.waypoints])
        else
            self.markUps.destination = DrawingTools.newMarkId()
            trigger.action.lineToAll(self.coalitionId, self.markUps.destination, self.point, self.waypoints[#self.waypoints], {0,0,0,0}, 1, true, nil)
        end
        if self.markUps.marker ~= 0 then
            trigger.action.setMarkupPositionStart(self.markUps.marker, self.point)
        else
            self.markUps.marker = DrawingTools.newMarkId()
            if self.isShip == false then
                trigger.action.circleToAll(self.coalitionId, self.markUps.marker, self.point, 75, {0,0,0,1}, {0,0,0,1}, 1, true, nil)
            else
                trigger.action.circleToAll(self.coalitionId, self.markUps.marker, self.point, 200, {0,0,0,1}, {0,0,0,0}, 1, true, nil)
            end
        end
    end
end

function Company.setStatus(self, status)
    self.status = status
end
function Company.deepcopy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in next, orig, nil do
            copy[Company.deepcopy(orig_key)] = Company.deepcopy(orig_value)
        end
        setmetatable(copy, Company.deepcopy(getmetatable(orig)))
    else
        copy = orig
    end
    return copy
end
function cm.newCallsign(coalitionId)
    local callsign = CASCALLSIGNS.alphanumerics[coalitionId][CASCALLSIGNS.counts[coalitionId].alpha] .. "-" .. CASCALLSIGNS.counts[coalitionId].number
    CASCALLSIGNS.counts[coalitionId].number = CASCALLSIGNS.counts[coalitionId].number + 1
    if CASCALLSIGNS.counts[coalitionId].number > CASCALLSIGNS.numberLimit then
        CASCALLSIGNS.counts[coalitionId].alpha = CASCALLSIGNS.counts[coalitionId].alpha + 1
        CASCALLSIGNS.counts[coalitionId].number = 1
        if CASCALLSIGNS.counts[coalitionId].alpha > #CASCALLSIGNS.alphanumerics[coalitionId] then
            CASCALLSIGNS.counts[coalitionId].alpha = 1
        end
    end
    return callsign
end
function cm.newReconCallsign(coalitionId)
    local callsign = "RECON-" .. CASCALLSIGNS.counts[coalitionId].number
    CASCALLSIGNS.counts[coalitionId].number = CASCALLSIGNS.counts[coalitionId].number + 1
    return callsign
end
function cm.getAvgPoint(groupName)
    local group = Group.getByName(groupName)
    local avgPoint = {x = 0, y = 0, z = 0}
    if group then
        local points = {}
        for i = 1, group:getSize() do
            local unit = group:getUnit(i)
            if unit then
                local unitPoint = unit:getPoint()
                if unitPoint then
                    table.insert(points, unitPoint)
                end
            end
        end
        for i = 1, #points do
            if i == 1 then
                avgPoint.x = points[i].x
                avgPoint.y = points[i].y
                avgPoint.z = points[i].z
            else
                avgPoint.x = avgPoint.x + points[i].x
                avgPoint.y = avgPoint.y + points[i].y
                avgPoint.z = avgPoint.z + points[i].z
            end
        end
        avgPoint.x = avgPoint.x / #points
        avgPoint.y = avgPoint.y / #points
        avgPoint.z = avgPoint.z / #points
    end
    return avgPoint
end