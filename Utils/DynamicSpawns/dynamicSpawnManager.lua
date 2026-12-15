DSM = {}
local dsm = {}

local dsmEvents = {}
function dsmEvents:onEvent(event)
    if event.id == world.event.S_EVENT_BASE_CAPTURED then
        env.info("Airbase Capture event fired", false)
        local capturedAirbase =  event.place
        dsm.setupAirbase(capturedAirbase)
    end
end
world.addEventHandler(dsmEvents)

function dsm.loop()
    local airbaseList = world.getAirbases()
    for i = 1, #airbaseList do
        local airbase = airbaseList[i]
        dsm.setupAirbase(airbase)
    end
end
function DSM.setupAirbaseByName(airbaseName)
    local airbase = dsm.getAirbaseByName(airbaseName)
    if airbase then
        dsm.setupAirbase(airbase)
    end
end
function dsm.getAirbaseByName(airbaseName)
    local airbaseList = world.getAirbases()
    for i = 1, #airbaseList do
        local airbase = airbaseList[i]
        if airbase and airbase:getName() and airbase:getName() == airbaseName then
            env.info("[Dynamic Spawn Manager]: Found airbase " .. airbaseName .. " by name!", false)
            return airbase
        end
    end
    env.info("[Dynamic Spawn Manager]: Failed to find airbase " .. airbaseName .. " in world.getAirbases!", false)
end
function dsm.setupAirbase(airbase)
    if airbase and airbase:isExist() then
        local airframeslist = airbase:getWarehouse():getInventory().aircraft
        local airbaseCoalition = airbase:getCoalition()
        local airbaseName = airbase:getName()
        local airbaseCategory = airbase:getDesc().category
        --removing planes that should not be present
        if airbaseCoalition == 1 or airbaseCoalition == 2 then
            if IgnoreAirbases[airbaseName] == nil then
                env.info("Managing airfield: " .. airbaseName, false)
                env.info("Airfield category: " .. tostring(airbaseCategory), false)
                if airbaseCategory == 0 and ForwardAirbases[airbaseCoalition][airbaseName] == nil and FARPAirfields[airbaseCoalition][airbaseName] == nil then
                    env.info("Main Airbase", false)
                end
                if ForwardAirbases[airbaseCoalition][airbaseName] then
                    env.info("Forward Airbase", false)
                end
                if (airbaseCategory == 1 or (airbaseCategory == 2 and not Carriers[airbaseCoalition][airbaseName])) or (airbaseCategory == 0 and FARPAirfields[airbaseCoalition][airbaseName]) then
                    env.info("FARP", false)
                end
                if (airbaseCategory == 2 and Carriers[airbaseCoalition][airbaseName]) then
                    env.info("Carrier", false)
                end
                for k,v in pairs(airframeslist) do
                    if v > 0 then
                        env.info("Blanking airframe count for " ..  k, false)
                        airbase:getWarehouse():setItem(k, 0)
                    end
                end
                -- adding planes that should be present
                for c = 1, 2 do
                    if airbaseCoalition == c then
                        local coalitionString = "Red"
                        if airbaseCoalition == 2 then
                            coalitionString = "Blue"
                        end
                        if airbaseCategory == 0 and ForwardAirbases[airbaseCoalition][airbaseName] == nil and FARPAirfields[airbaseCoalition][airbaseName] == nil then
                            for name, number in pairs(Airframes[c].main) do
                                env.info(coalitionString .. " main airbase should have airframe: " .. name, false)
                                airbase:getWarehouse():setItem(name, 200)
                            end
                        elseif airbaseCategory == 0 and FARPAirfields[airbaseCoalition][airbaseName] == nil then
                            for name, number in pairs(Airframes[c].forward) do
                                env.info(coalitionString .. " forward airbase should have airframe: " .. name, false)
                                airbase:getWarehouse():setItem(name, 200)
                            end
                        elseif (airbaseCategory == 1 or (airbaseCategory == 2 and not Carriers[airbaseCoalition][airbaseName])) or (airbaseCategory == 0 and FARPAirfields[airbaseCoalition][airbaseName]) then
                            for name, number in pairs(Airframes[c].farp) do
                                env.info(coalitionString .. " FARP should have airframe: " .. name, false)
                                airbase:getWarehouse():setItem(name, 200)
                            end
                        elseif (airbaseCategory == 2 and Carriers[airbaseCoalition][airbaseName]) then
                            for name, number in pairs(Airframes[c].carrier) do
                                env.info(coalitionString ..  "carrier should have airframe: " .. name, false)
                                airbase:getWarehouse():setItem(name, 200)
                            end
                        end
                    end
                end
            else
                env.info("Ignoring airfield: " .. airbaseName, false)
            end
        end
    end
end
dsm.loop()