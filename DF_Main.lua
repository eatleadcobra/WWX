local sunsetNotified = false
local deliveredCargos = {
}
local troopTutoriald = {}
local respawnGroupMapping = {}
DFS = {}
DFS.supplyType = {
    FUEL = 1,
    AMMO = 2,
    EQUIPMENT = 3,
    GUN = 4,
    MORTAR_SQUAD = 5,
    SF = 6,
    RECON = 7,
    JTAC = 8
}
DFS.resupplyTypes = {
    [1] = 1,
    [2] = 2,
    [3] = 3,
    [4] = 3,
    [5] = 3,
    [6] = 3,
    [7] = 3,
    [8] = 3,
}
DFS.troopSupplyTypes = {
    [5] = true,
    [6] = true,
    [7] = true,
    [8] = true,
}
DFS.slungResupModifier = 2
DFS.supplyNames = {
    [1] = "Fuel",
    [2] = "Ammo",
    [3] = "Equipment",
    [4] = "Equipment",
    [5] = "Mortar Squad",
    [6] = "Special Forces",
    [7] = "Recon Troops",
    [8] = "JTAC"
}
DFS.cargoMasses = {
    [1] = 900,
    [2] = 500,
    [3] = 600,
    [5] = 850,
    [6] = 500,
    [7] = 400,
    [8] = 250,
}
DFS.cargoVolumes = {
    [1] = 5,
    [2] = 5,
    [3] = 5,
    [5] = 8,
    [6] = 6,
    [7] = 2,
    [8] = 2,
}
DFS.internalCargo = {

}
DFS.deployedGroups = {
    [1] = {},
    [2] = {}
}
DFS.madAircraft = {
    ["Mi-8MT"] = 1,
    ["Mi-24P"] = 2,
    ["MosquitoFBMkVI"] = 3,
    ["C-101CC"] = 4,
    ["P-51D"] = 5,
    ["TF-51D"] = 6,
    ["P-47D-30bl1"] = 7,
    ["P-47D-40"] = 8,
    ["Yak-52"] = 9,
    ["C-130J-30"] = 10,
}
DFS.reapers = {
    ["OH58D"] = 1
}
DFS.heloCapacities = {
    ["AV8BNA"] = {
        types = {
            ["Recon Troops"] = 7,
        },
        volume = 5,
    },
    ["Mi-8MT"] = {
        types = {
            ["Mortar Squad"] = 5,
            ["Special Forces"] = 6,
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 25,
        seats = 24
    },
    ["Mi-24P"] = {
        types = {
            ["Mortar Squad"] = 5,
            ["Special Forces"] = 6,
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 8,
        seats = 8
    },
    ["UH-1H"] = {
        types = {
            ["Mortar Squad"] = 5,
            ["Special Forces"] = 6,
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 14,
        seats = 14
    },
    ["C-130J-30"] = {
        types = {
            ["Special Forces"] = 6,
        },
        volume = 65,
        seats = 30
    },
    ["SA342L"] = {
        types = {
            ["Special Forces"] = 6,
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 6,
        seats = 6
    },
    ["OH58D"] = {
        types = {
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 2,
        seats = 2
    },
    ["SA342Minigun"] = {
        types = {
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 2,
        seats = 2
    },
    ["Yak-52"] = {
        types = {
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 2,
        seats = 2
    },
    ["CH-47Fbl1"] = {
        types = {
            ["Mortar Squad"] = 5,
            ["Special Forces"] = 6,
            ["Recon Troops"] = 7,
            ["JTAC"] = 8,
        },
        volume = 42,
        seats = 30
    }
}
DFS.helos = {
    ["example"] = {
        id = 1,
        typeName = nil,
        addedMass = 0,
        cargo = {
            carrying = false,
            volumeUsed = 0,
            manifest = {},
        }
    }
}
DFS.raidedShips = {

}
DFS.supplyDrawing = {
    counterWidth = 1800,
    counterHeight = 7200,
    rearCounterHeight = 9600,
    counterOffeset = 2400,
    colors = {
        fill = {
            [1] = {1,0,0,1},
            [2] = {0,0,1,1},
        }
    },
    fillIds = {
        front = {
            [1] = {},
            [2] = {},
        },
        rear = {
            [1] = {},
            [2] = {},
        },
        pirate = {
            [1] = {},
            [2] = {},
        },
        healthbars = {
            [1] = -1,
            [2] = -1,
        }
    }
}
DFS.templates = {
    [1] = {
        ["big"] = {
            ["mass"] = 1800,
            ["heading"] = 0,
            ["shape_name"] = "fueltank_cargo",
            ["canCargo"] = true,
            ["type"] = "fueltank_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
        ["small"] = {
            ["mass"] = 900,
            ["heading"] = 0,
            ["shape_name"] = "ab-212_cargo",
            ["canCargo"] = true,
            ["type"] = "uh1h_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        }
    },
    [2] = {
        ["big"] = {
            ["mass"] = 1000,
            ["heading"] = 0,
            ["shape_name"] = "ammo_box_cargo",
            ["canCargo"] = true,
            ["type"] = "ammo_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
        ["small"] = {
            ["mass"] = 500,
            ["heading"] = 0,
            ["shape_name"] = "ammo_box_cargo",
            ["canCargo"] = true,
            ["type"] = "ammo_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
    },
    [3] = {
        ["big"] = {
            ["mass"] = 1400,
            ["heading"] = 0,
            ["shape_name"] = "iso_container_small_cargo",
            ["canCargo"] = true,
            ["type"] = "iso_container_small",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
        ["small"] = {
            ["mass"] = 600,
            ["heading"] = 0,
            ["shape_name"] = "ab-212_cargo",
            ["canCargo"] = true,
            ["type"] = "uh1h_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
    },
    [4] = {
        ["big"] = {
            ["mass"] = 1800,
            ["heading"] = 0,
            ["shape_name"] = "l118_cargo",
            ["canCargo"] = true,
            ["type"] = "l118",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
        ["small"] = {
            ["mass"] = 1600,
            ["heading"] = 0,
            ["shape_name"] = "bw_container_cargo",
            ["canCargo"] = true,
            ["type"] = "container_cargo",
            ["name"] = "",
            ["category"] = "Cargos",
            ["y"] = 0,
            ["x"] = 0,
        },
    },
}
DFS.groupNames = {
    [1] = {
        frontline = {
            [1] = 'Red-Frontline-1',
            [2] = 'Red-Frontline-2',
            [3] = 'Red-Frontline-3',
            [4] = 'Red-Frontline-4',
        },
        artillery = "Red-Art",
        depot = "Red-Depot",
        reardepot = "Red-Depot",
        strike = "Red-Strike",
        cargoplane = "Red-AirCargo",
        convoy = {
            [1] = "Red-Fuel-Convoy-",
            [2] = "Red-Ammo-Convoy-",
            [3] = "Red-Equipment-Convoy-",
        },
    },
    [2] = {
        frontline = {
            [1] = 'Blue-Frontline-1',
            [2] = 'Blue-Frontline-2',
            [3] = 'Blue-Frontline-3',
            [4] = 'Blue-Frontline-4',
        },
        artillery = "Blue-Art",
        depot = "Blue-Depot",
        reardepot = "Blue-Depot",
        strike = "Blue-Strike",
        cargoplane = "Blue-AirCargo",
        convoy = {
            [1] = "Blue-Fuel-Convoy-",
            [2] = "Blue-Ammo-Convoy-",
            [3] = "Blue-Equipment-Convoy-",
        },
    }
}
DFS.spawnNames = {
    [1] = {
        frontline = "RedSpawn-Front-",
        artillery = "RedSpawn-Art-",
        depot = "Red-FrontDepot-",
        train = "Red-Train-Start",
        trainDeliver = "Red-Train-Deliver",
        cargoPlaneDeliver = "Red-Air-Deliver",
        reardepot = "Red-RearDepot-",
        convoyStart = "RedConvoySpawn",
        pirate = "RedPirateShip",
        deliver = 'Red-Front-Deliver-',
        frontSupplyDrawing = "Red-FrontCounter",
        rearSupplyDrawing = "Red-RearCounter",
        pirateSupplyDrawing = "Red-PirateCounter",
        healthbar = "Red-Healthbar",
    },
    [2] = {
        frontline = "BlueSpawn-Front-",
        artillery = "BlueSpawn-Art-",
        depot = "Blue-FrontDepot-",
        train = "Blue-Train-Start",
        trainDeliver = "Blue-Train-Deliver",
        cargoPlaneDeliver = "Blue-Air-Deliver",
        reardepot = "Blue-RearDepot-",
        convoyStart = "BlueConvoySpawn",
        pirate = "BluePirateShip",
        deliver = 'Blue-Front-Deliver-',
        frontSupplyDrawing = "Blue-FrontCounter",
        rearSupplyDrawing = "Blue-RearCounter",
        pirateSupplyDrawing = "Blue-PirateCounter",
        healthbar = "Blue-Healthbar",
    }
}
DFS.pickUpZones = {
    [1] = {
        [1] = "Red-Pickup-RD",
        [2] = "Red-Pickup-Sea",
        [3] = "RedPiratePickup",
        [4] = "Red-Pickup-Hub",
        [5] = "Red-FrontDepot-1",
        [6] = "Red-FrontDepot-2",
        [7] = "Red-FrontDepot-3",
        [8] = "Red-FrontDepot-4",
    },
    [2] = {
        [1] = "Blue-Pickup-RD",
        [2] = "Blue-Pickup-Sea",
        [3] = "BluePiratePickup",
        [4] = "Blue-Pickup-Hub",
        [5] = "Blue-FrontDepot-1",
        [6] = "Blue-FrontDepot-2",
        [7] = "Blue-FrontDepot-3",
        [8] = "Blue-FrontDepot-4",
    }
}
DFS.status = {
    maxHealth = 250,
    --bombers
    bomberInterval = 1800,
    missileboatInterval = 7200,
    fighterInterval = 599,
    bomberCoalition = 1,
    bomberTarget = 1,
    missileboatCoalition = 2,
    --nfs
    noFlyRadius = 4000,
    noFlyCeiling = 6000,
    noFlyPointDist = 3500,
    --artillery
    artilleryRadius = 350,
    artilleryQty = 10,
    validArtRange = 25000,
    validBombardmentRange = 70000,
    --delays and intervals
    upgradeInterval = 900,
    gunInterval = 10799,
    shellsInterval = 2699,
    frontSpawnDelay = 180,
    artSpawnDelay = 1200,
    fdSpawnDelay = 2699,
    rdSpawnDelay = 3599,
    trainSpawnDelay = 900,
    airCargoInterval = 1200,
    convoyBaseTime = 2099,
    convoySeparationTime = 89,
    convoyTimeout = 480,
    newConvoySeparationTime = 359,
    shipConvoyInterval = 3599,
    submarineInterval = 2399,
    submarineMaxDelayLim = 900,
    submarinePlayerCountReduction = 540,
    submarineMinTime = 600,
    subLifeTime = 7199,
    supplyMissionTimeout = 40,
    cargoTickerInterval = 20,
    --resupply amts
    convoyResupplyAmts = {
        [1] = 40,
        [2] = 75,
        [3] = 12,
    },
    shippingResupplyAmts = {
        [1] = 180,
        [2] = 500,
        [3] = 68,
    },
    playerResupplyAmts = {
        [1] = {
            big = 25,
            small = 8
        },
        [2] = {
            big = 60,
            small = 20
        },
        [3] = {
            big = 6,
            small = 2
        },
        [4] = {
            big = 3,
            small = 3
        },
        [5] = {
            big = 0,
            small = 0
        },
        [6] = {
            big = 0,
            small = 0
        },
        [7] = {
            big = 0,
            small = 0
        },
        [8] = {
            big = 0,
            small = 0
        },
    },
    --totals
    maxSuppliesFront = {
        [1] = 60,
        [2] = 160,
        [3] = 18,
    },
    maxSuppliesRear = {
        [1] = 540,
        [2] = 1440,
        [3] = 216,
    },
    maxSuppliesPirate = {
        [1] = 80,
        [2] = 180,
        [3] = 36,
    },
    frontSpawnTotal = 12,
    artSpawnTotal = 2,
    fdSpawnTotal = FDCount,
    rdSpawnTotal = 1,
    rdSpawnSubDepots = RDSubcount,
    pickupDistance = 1000,
    cargoId = 1020,
    cargoExpireTime = 7200,
    playerDeliverRadius = 3000,
    --costs
    frontBaseCost = 5,
    artCost = 10,
    depotCost = 20,
    assignedArtGroups = {},
    targetMarks = {},
    bombardmentMarks = {},
    bombingMarks = {},
    stalledConvoys = {
        [1] = {
            [1] = 0,
            [2] = 0,
            [3] = 0,
            [4] = 0
        },
        [2] = {
            [1] = 0,
            [2] = 0,
            [3] = 0,
            [4] = 0
        },
    },
    [1] = {
        health = 0,
        front = {},
        anyConvoyTime = 0,
        lastGunTime = 0,
        lastShellsTime = 0,
        lastFighterTime = 0,
        lastConvoyTimes = {
            [1] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [2] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [3] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [4] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
        },
        industrialModifier = 1,
        lastShipTime = 0,
        supply = {
            -- 0 - 100
            front = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            rear = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            pirate = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            frontsurplus = {
                [1] = 0,
                [2] = 0,
                [3] = 0,
            },
            rearsurplus = {
                [1] = 0,
                [2] = 0,
                [3] = 0,
            },
        },
        spawns = {
            -- groupname + zone number 
            front = {},
            artillery = {},
            fd = {},
            rd = {},
            train = {},
        },
        casCounter = 0,
    },
    [2] = {
        health = 0,
        front = {},
        anyConvoyTime = 0,
        lastGunTime = 0,
        lastShellsTime = 0,
        lastConvoyTimes = {
            [1] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [2] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [3] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            [4] = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
        },
        lastShipTime = 0,
        industrialModifier = 1,
        supply = {
            -- 0 - 100
            front = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            rear = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            pirate = {
                [1] = 0,
                [2] = 0,
                [3] = 0
            },
            frontsurplus = {
                [1] = 0,
                [2] = 0,
                [3] = 0,
            },
            rearsurplus = {
                [1] = 0,
                [2] = 0,
                [3] = 0,
            },
        },
        spawns = {
            -- groupname + zone number 
            front = {},
            artillery = {},
            fd = {},
            rd = {},
            train = {}
        },
        casCounter = 0,
    }
}
DfcMissionEnd = false
local dfc = {}
function DFS.decreaseFrontSupply(param)
    dfc.decreaseFrontSupply(param)
end
local debug = false
MissionOver = false
local redSupply = lfs.writedir() .. [[Logs/]] .. 'redSupply.lua'
local blueSupply = lfs.writedir() .. [[Logs/]] .. 'blueSupply.lua'
local redFbs = lfs.writedir() .. [[Logs/Firebases/]] .. 'redFbs.txt'
local blueFbs = lfs.writedir() .. [[Logs/Firebases/]] .. 'blueFbs.txt'
local deployedGroupsFile = lfs.writedir() .. [[Logs/]] .. 'deployedGroups.txt'
--Global event listener
local dfcEvents = {}
function dfcEvents:onEvent(event)
    --on kill
    if (event.id == world.event.S_EVENT_KILL) then
        if event and event.initiator and event.target then
            if SUBTYPE and (event.target:getTypeName() == SUBTYPE[1] or event.target:getTypeName() == SUBTYPE[2]) and event.initiator.getPlayerName then
                local playerName = event.initiator:getPlayerName()
                if playerName and WWEvents then
                    WWEvents.playerDestroyedSubmarine(playerName, event.initiator:getCoalition(), "killed a submarine!")
                end
            end
        end
    end
    --on birth
    if (event.id == world.event.S_EVENT_BIRTH) then
        if event.initiator and event.initiator.getGroup then
            local group = event.initiator:getGroup()
            local playerName = event.initiator:getPlayerName()
            if playerName and group then
                dfc.addRadioCommandsForGroup(event.initiator:getGroup():getName(), event.initiator:getDesc().category == 0 )
                if DFS.heloCapacities[event.initiator:getTypeName()] then
                    local dropMenu, troopsMenu = dfc.addRadioCommandsForCargoGroup(event.initiator:getGroup():getName())
                    dfc.addGroupToCargoList(event.initiator:getGroup():getName(), dropMenu, troopsMenu)
                end
                if SUBS and DFS.madAircraft[event.initiator:getTypeName()] then
                    dfc.addRadioCommandsForMADGroup(event.initiator:getGroup():getName())
                end
                if TASWC then
                    TASWC.addPlayerGroupCommands(event.initiator:getGroup():getCoalition(), event.initiator:getGroup():getName(), event.initiator:getGroup():getID())
                end
                if REAPER and DFS.reapers[event.initiator:getTypeName()] then
                    Reaper.addRadioCommandsForReaperGroup(event.initiator:getGroup():getName())
                end
            end
        end
    end
    --on slot out
    if (event.id == world.event.S_EVENT_PLAYER_LEAVE_UNIT) then
        if event.initiator and event.initiator.getGroup then
            local group = event.initiator:getGroup()
            if group ~= nil then
                local ID = group:getID()
                if ID ~= nil then
                    missionCommands.removeItemForGroup(ID, nil)
                    if Sonobuoys then Sonobuoys.removeRadioCommandsForGroup(ID) end
                    if MAD then MAD.removeRadioCommandsForGroup(ID) end
                    if CSB then CSB.removeCsarRadioCommandsForGroup(ID) end
                end
            end
        end
    end
    --on death
    if event.id == world.event.S_EVENT_PILOT_DEAD or event.id == world.event.S_EVENT_EJECTION then
        if  event.initiator and event.initiator.getGroup then
            local group = event.initiator:getGroup()
            if group ~= nil then
                local ID = group:getID()
                if ID ~= nil then
                    missionCommands.removeItemForGroup(ID, nil)
                    if Sonobuoys then Sonobuoys.removeRadioCommandsForGroup(ID) end
                    if MAD then MAD.removeRadioCommandsForGroup(ID) end
                    if CSB then CSB.removeCsarRadioCommandsForGroup(ID) end
                end
            end
        end
    end
end
function dfc.getMission()
    local missionName = env.mission["theatre"] .. env.mission["date"]["Year"]
    if missionName ~= nil then
        redSupply = lfs.writedir() .. [[Logs/]] .. 'redSupply' .. missionName..'.lua'
        blueSupply = lfs.writedir() .. [[Logs/]] .. 'blueSupply' .. missionName..'.lua'
        redFbs = lfs.writedir() .. [[Logs/Firebases/]] .. 'redFbs'..missionName..'.lua'
        blueFbs = lfs.writedir() .. [[Logs/Firebases/]] .. 'blueFbs'..missionName..'.lua'
        deployedGroupsFile = lfs.writedir() .. [[Logs/]] .. 'deployedGroups'..missionName..'.txt'
    end
end
function dfc.fileExists(file)
    local f = io.open(file, 'rb')
    if f then f:close() end
    return f ~= nil
end
function dfc.getData()
    if dfc.fileExists(blueFbs) == false or dfc.fileExists(redFbs) == false then
        lfs.mkdir(lfs.writedir() .. [[Logs/Firebases/]])
    end
    if dfc.fileExists(redSupply) and dfc.fileExists(blueSupply) then
        DFS.status[1].supply = dofile(redSupply)
        DFS.status[2].supply = dofile(blueSupply)
        if dfc.fileExists(deployedGroupsFile) then
            DFS.deployedGroups = dofile(deployedGroupsFile)
        end
    else
        dfc.initSupply()
    end
end
function dfc.saveLoop()
    if MissionOver == false then
        dfc.saveData()
        timer.scheduleFunction(dfc.saveLoop, nil, timer.getTime() + 20)
    end
end
function dfc.saveData()
    trigger.action.setUserFlag("RED_HEALTH", DFS.status[1].health)
    trigger.action.setUserFlag("RED_FRONT_FUEL", DFS.status[1].supply.front[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("RED_FRONT_AMMO", DFS.status[1].supply.front[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("RED_FRONT_EQUIPMENT", DFS.status[1].supply.front[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("RED_REAR_FUEL", DFS.status[1].supply.rear[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("RED_REAR_AMMO", DFS.status[1].supply.rear[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("RED_REAR_EQUIPMENT", DFS.status[1].supply.rear[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("RED_STOLEN_FUEL", DFS.status[1].supply.pirate[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("RED_STOLEN_AMMO", DFS.status[1].supply.pirate[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("RED_STOLEN_EQUIPMENT", DFS.status[1].supply.pirate[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("BLUE_HEALTH", DFS.status[2].health)
    trigger.action.setUserFlag("BLUE_FRONT_FUEL", DFS.status[2].supply.front[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("BLUE_FRONT_AMMO", DFS.status[2].supply.front[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("BLUE_FRONT_EQUIPMENT", DFS.status[2].supply.front[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("BLUE_REAR_FUEL", DFS.status[2].supply.rear[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("BLUE_REAR_AMMO", DFS.status[2].supply.rear[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("BLUE_REAR_EQUIPMENT", DFS.status[2].supply.rear[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("BLUE_STOLEN_FUEL", DFS.status[2].supply.pirate[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("BLUE_STOLEN_AMMO", DFS.status[2].supply.pirate[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("BLUE_STOLEN_EQUIPMENT", DFS.status[2].supply.pirate[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("WWX_SIDE_MAXHEALTH", DFS.status.maxHealth)
    trigger.action.setUserFlag("FRONT_AMMO_MAX", DFS.status.maxSuppliesFront[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("REAR_AMMO_MAX", DFS.status.maxSuppliesRear[DFS.supplyType.AMMO])
    trigger.action.setUserFlag("FRONT_FUEL_MAX", DFS.status.maxSuppliesFront[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("REAR_FUEL_MAX", DFS.status.maxSuppliesRear[DFS.supplyType.FUEL])
    trigger.action.setUserFlag("FRONT_EQUIPMENT_MAX", DFS.status.maxSuppliesFront[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("REAR_EQUIPMENT_MAX", DFS.status.maxSuppliesRear[DFS.supplyType.EQUIPMENT])
    trigger.action.setUserFlag("MISSION_RUNTIME", 0)
    if RUNTIME then trigger.action.setUserFlag("MISSION_RUNTIME", RUNTIME) end

    local f = io.open(redSupply, 'w')
    f:write("return " .. Utils.saveToString(DFS.status[1].supply))
    f:close()
    f = io.open(blueSupply, 'w')
    f:write("return " .. Utils.saveToString(DFS.status[2].supply))
    f:close()

    for c = 1,2 do
        local fbFile = redFbs
        if c == 2 then fbFile = blueFbs end
        f = io.open(fbFile, 'w')
        local fbData = {}
        for i = 1, #FirebaseIds[c] do
            local saveFb = {
                location = Firebases[FirebaseIds[c][i]].positions.location,
                guns = #Firebases[FirebaseIds[c][i]].contents.groups,
                ammo = Firebases[FirebaseIds[c][i]].contents.ammo,
                fbType = Firebases[FirebaseIds[c][i]].fbType
            }
            table.insert(fbData, saveFb)
        end
        f:write("return " .. Utils.saveToString(fbData))
        f:close()
    end
    f = io.open(deployedGroupsFile, 'w')
    f:write("return " .. Utils.saveToString(DFS.deployedGroups))
    f:close()
end
function dfc.blankData()
    dfc.initSupply()
    dfc.saveData()
    dfc.emptyFirebases()
    CpyControl.wipeCompanies()
    BattleControl.endMission()
    if PERSISTENTDEATH then
        SBLOCKER.clearPersistance()
    end
end
function DFS.endMission(coalitionId)
    dfc.endMission(coalitionId)
end
function dfc.endMission(coalitionId)
    MissionOver = true
    DfcMissionEnd = true
    local winningTeam = 'Red Team'
    if coalitionId == 2 then winningTeam = 'Blue Team' end
    if WWEvents then WWEvents.campaignCompleted(coalitionId) end
    trigger.action.outText(winningTeam..' has won the battle! Mission will restart in 2 minutes.', 120)
    dfc.blankData()
end
--INIT FUNCS
function dfc.emptyFirebases()
    if dfc.fileExists(redFbs) and dfc.fileExists(blueFbs) then
        for c = 1,2 do
            local fbFile = redFbs
            if c == 2 then fbFile = blueFbs end
            f = io.open(fbFile, 'w')
            f:write("return {}")
            f:close()
        end
    end
end
function dfc.initSupply()
    for c = 1,2 do

        DFS.status[c].supply.front[DFS.supplyType.FUEL] = DFS.status.maxSuppliesFront[DFS.supplyType.FUEL]
        DFS.status[c].supply.front[DFS.supplyType.AMMO] = DFS.status.maxSuppliesFront[DFS.supplyType.AMMO]
        DFS.status[c].supply.front[DFS.supplyType.EQUIPMENT] = DFS.status.maxSuppliesFront[DFS.supplyType.EQUIPMENT]

        DFS.status[c].supply.rear[DFS.supplyType.FUEL] = math.floor(DFS.status.maxSuppliesRear[DFS.supplyType.FUEL]/2)
        DFS.status[c].supply.rear[DFS.supplyType.AMMO] = math.floor(DFS.status.maxSuppliesRear[DFS.supplyType.AMMO]/2)
        DFS.status[c].supply.rear[DFS.supplyType.EQUIPMENT] = math.floor(DFS.status.maxSuppliesRear[DFS.supplyType.EQUIPMENT]/2)

        DFS.status[c].supply.pirate[DFS.supplyType.FUEL] = 0
        DFS.status[c].supply.pirate[DFS.supplyType.AMMO] = 0
        DFS.status[c].supply.pirate[DFS.supplyType.EQUIPMENT] = 0
    end
end
function dfc.initSpawns()
    local testBlueRearDepotTemplate = Group.getByName("Blue-RearDepot")
    local testRedRearDepotTemplate = Group.getByName("Red-RearDepot")
    if testBlueRearDepotTemplate and testRedRearDepotTemplate then
        DFS.groupNames[1].reardepot ="Red-RearDepot"
        DFS.groupNames[2].reardepot ="Blue-RearDepot"
    end
    local shippingMethods = 0
    if TRAINS then shippingMethods = shippingMethods + 1 end
    if SHIPPING then shippingMethods = shippingMethods + 1 end
    if AIRCARGO then shippingMethods = shippingMethods + 1 end
    if AIRCARGOINTERVAL then DFS.status.airCargoInterval = AIRCARGOINTERVAL end
    if shippingMethods == 0 then shippingMethods = 1 end
    DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL] = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL]/shippingMethods)
    DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO] = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO]/shippingMethods)
    DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT] = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT]/shippingMethods)
    if SUBS and SUBTYPE then
        if COALITIONSHIPPINGMETHODS == nil or (COALITIONSHIPPINGMETHODS and COALITIONSHIPPINGMETHODS[2].shipping) then
            DFSubs.initSub({coalitionId = 1, subType = SUBTYPE[1]})
        end
        if COALITIONSHIPPINGMETHODS == nil or (COALITIONSHIPPINGMETHODS and COALITIONSHIPPINGMETHODS[1].shipping) then
            DFSubs.initSub({coalitionId = 2, subType = SUBTYPE[2]})
        end
    elseif SUBS then
        trigger.action.outText("MISSION CONFIG ERROR: NO SUBMARINE TYPE SPECIFIED IN OVERRIDES FILE", 180, false)
        env.info("MISSION CONFIG ERROR: NO SUBMARINE TYPE SPECIFIED IN OVERRIDES FILE", false)
    end
    if dfc.fileExists(redFbs) and dfc.fileExists(blueFbs) then
        for c = 1,2 do
            local fbFile = redFbs
            if c == 2 then fbFile = blueFbs end
            local fbData = dofile(fbFile)
            if fbData and #fbData > 0 then
                for i = 1, #fbData do
                    local firebaseData = fbData[i]
                    dfc.respawnArtilleryGroup({coalitionId = c, spawnPoint = firebaseData.location, type = firebaseData.fbType, guns = firebaseData.guns, ammo = firebaseData.ammo})
                end
            else
                for i = 1, DFS.status.artSpawnTotal do
                    dfc.respawnArtilleryGroup({coalitionId = c, spawnPoint = trigger.misc.getZone(DFS.spawnNames[c].artillery..i).point, type = "HOWITZER", spawnZone = i})
                end
            end
        end
    else
        for i = 1, DFS.status.artSpawnTotal do
            dfc.respawnArtilleryGroup({coalitionId = 1, spawnPoint = trigger.misc.getZone(DFS.spawnNames[1].artillery..i).point, type = "HOWITZER", spawnZone = i})
            dfc.respawnArtilleryGroup({coalitionId = 2, spawnPoint = trigger.misc.getZone(DFS.spawnNames[2].artillery..i).point, type = "HOWITZER", spawnZone = i})
        end
    end
    for i = 1, DFS.status.fdSpawnTotal do
        dfc.respawnFrontDepot({coalitionId = 1, spawnZone = i})
        dfc.respawnFrontDepot({coalitionId = 2, spawnZone = i})
    end
    for i = 1, DFS.status.rdSpawnTotal do
        for j = 1, DFS.status.rdSpawnSubDepots do
            dfc.respawnRearDepot({coalitionId = 1, spawnZone = i, subDepot = j})
            dfc.respawnRearDepot({coalitionId = 2, spawnZone = i, subDepot = j})
        end
    end
    if CAP then
        dfc.spawnFighter(1)
        dfc.spawnFighter(2)
    end
end

function dfc.initConvoys()
    for a = 1, 2 do
        DFS.status[a].anyConvoyTime = timer.getTime() - DFS.status.newConvoySeparationTime
        for i = 1, DFS.status.fdSpawnTotal do
            DFS.status[a].lastConvoyTimes[i][DFS.supplyType.FUEL] = timer.getTime() - DFS.status.convoyBaseTime
            DFS.status[a].lastConvoyTimes[i][DFS.supplyType.AMMO] = timer.getTime() - DFS.status.convoyBaseTime
            DFS.status[a].lastConvoyTimes[i][DFS.supplyType.EQUIPMENT] = timer.getTime() - DFS.status.convoyBaseTime
        end
    end
end
function dfc.respawnArtilleryGroup(param)
    local groups = {
        [1] = {type = "m249", point = param.spawnPoint},
    }
    local groupName = FirebaseGroups.spawnCustomGroup(param.spawnPoint, groups, param.coalitionId, 0)
    Firebases.deploy(groupName, param.type, param.ammo, param.guns)
    Group.getByName(groupName):destroy()
end
function dfc.respawnFrontDepot(param)
    local spawnPoint = trigger.misc.getZone(DFS.spawnNames[param.coalitionId].depot..param.spawnZone).point
    local removeJunkPoint = { x = spawnPoint.x, y = land.getHeight({x = spawnPoint.x, y = spawnPoint.z}), z = spawnPoint.z}
    local junkSphere = {
    id = world.VolumeType.SPHERE,
        params = {
            point = removeJunkPoint,
            radius = 1200
        }
    }
    world.removeJunk(junkSphere)
    table.insert(DFS.status[param.coalitionId].spawns.fd, {groupName = DF_UTILS.spawnGroupExact(DFS.groupNames[param.coalitionId].depot,spawnPoint,'clone'), spawnZone = param.spawnZone})
end
function dfc.respawnRearDepot(param)
    local spawnPoint = trigger.misc.getZone(DFS.spawnNames[param.coalitionId].reardepot..param.spawnZone .. '-' .. param.subDepot).point
    local removeJunkPoint = { x = spawnPoint.x, y = land.getHeight({x = spawnPoint.x, y = spawnPoint.z}), z = spawnPoint.z}
    local junkSphere = {
    id = world.VolumeType.SPHERE,
        params = {
            point = removeJunkPoint,
            radius = 1200
        }
    }
    --world.removeJunk(junkSphere)
    timer.scheduleFunction(world.removeJunk, junkSphere, timer:getTime() + 300)
    table.insert(DFS.status[param.coalitionId].spawns.rd, {groupName = DF_UTILS.spawnGroupExact(DFS.groupNames[param.coalitionId].reardepot, spawnPoint, 'clone'), spawnZone = param.spawnZone, subDepot = param.subDepot})
end
-- HEALTH CHECK FUNCS

function dfc.checkArtHealth()
    for c = 1, 2 do
        local gunBase = nil
        local ammoBase = nil
        for i = 1, DFS.status.artSpawnTotal do
            local checkingBase = Firebases[FirebaseIds[c][i]]
            if checkingBase ~= nil then
                if gunBase == nil then
                    gunBase = checkingBase
                elseif #checkingBase.contents.groups < #gunBase.contents.groups then
                    gunBase = checkingBase
                end
                if ammoBase == nil then
                    ammoBase = checkingBase
                elseif checkingBase.contents.ammo <= ammoBase.contents.ammo then
                    ammoBase = checkingBase
                end
            end
        end
        if gunBase then
            local maxSpawns = #gunBase.positions.spawnPoints.groups
            local currentGroups = #gunBase.contents.groups
            if currentGroups < maxSpawns and (timer:getTime() - DFS.status[c].lastGunTime > DFS.status.gunInterval) then
                if DFS.status[c].supply.front[DFS.supplyType.EQUIPMENT] > 3 then
                    dfc.decreaseFrontSupply({coalitionId = c, amount = 3, type = DFS.supplyType.EQUIPMENT})
                    Firebases.addGroupToFirebase(gunBase, gunBase.fbType)
                    DFS.status[c].lastGunTime = timer:getTime()
                end
            end
        end
        if ammoBase then
            if ammoBase.contents.ammo < ammoBase.contents.maxAmmo and (timer:getTime() - DFS.status[c].lastShellsTime > DFS.status.shellsInterval) then
                if DFS.status[c].supply.front[DFS.supplyType.AMMO] > Firebases.firebaseSupplyAmts["SHELLS"] then
                    dfc.decreaseFrontSupply({coalitionId = c, amount = Firebases.firebaseSupplyAmts["SHELLS"], type = DFS.supplyType.AMMO})
                    Firebases.resupplyFirebase(ammoBase, Firebases.firebaseSupplyAmts["SHELLS"])
                    DFS.status[c].lastShellsTime = timer:getTime()
                end
            end
        end
    end
end

function dfc.checkFDHealth()
    for a = 1, 2 do
        for i = 1, #DFS.status[a].spawns.fd do
            local group = DFS.status[a].spawns.fd[i]
            if group == nil then break end
            local depotGroup = Group.getByName(group.groupName)
            local groupDead = false
            if depotGroup == nil then
                groupDead = true
            elseif depotGroup:getSize()/depotGroup:getInitialSize() <= 0.2 then
                groupDead = true
            else
                local groupSize = depotGroup:getSize()
                local aaCount = 0
                if groupSize then
                    for j = 1, groupSize do
                        local unit = depotGroup:getUnit(j)
                        if unit then
                            if unit:hasAttribute("AAA") then
                                aaCount = aaCount + 1
                            end
                        end
                    end
                end
                if groupSize - aaCount <= 0 then
                    groupDead = true
                end
            end
            if groupDead then
                if depotGroup then
                    depotGroup:destroy()
                end
                local spawnZone = DFS.status[a].spawns.fd[i].spawnZone
                local ownerString = "Red"
                local enemyCoalition = 2
                if a == 2 then
                    ownerString = "Blue"
                    enemyCoalition = 1
                end
                if WWEvents then WWEvents.frontDepotDestroyed(enemyCoalition) end
                if STATS then
                    STATS.addStat(enemyCoalition, STATS.statID["FRONT_DEPOTS_DESTROYED"])
                end
                trigger.action.outText(ownerString .. " front depot " .. spawnZone .. " has been destroyed! ".. ownerString.." team has lost 1/"..DFS.status.fdSpawnTotal .. " of their front supplies.", 30, false)
                table.remove(DFS.status[a].spawns.fd, i)
                timer.scheduleFunction(dfc.respawnFrontDepot, {coalitionId = a, spawnZone = spawnZone}, timer.getTime() + DFS.status.fdSpawnDelay)
                if #DFS.status[a].spawns.fd > 0  then
                    local decreaseFuelAmt = math.floor(DFS.status[a].supply.front[DFS.supplyType.FUEL] / DFS.status.fdSpawnTotal)
                    local decreaseEquipmentAmt = math.floor(DFS.status[a].supply.front[DFS.supplyType.EQUIPMENT] / DFS.status.fdSpawnTotal)
                    local decreaseAmmoAmt = math.floor(DFS.status[a].supply.front[DFS.supplyType.AMMO] /DFS.status.fdSpawnTotal)
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseFuelAmt, type = DFS.supplyType.FUEL})
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseEquipmentAmt, type = DFS.supplyType.EQUIPMENT})
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseAmmoAmt, type = DFS.supplyType.AMMO})
                else
                    local decreaseFuelAmt = DFS.status[a].supply.front[DFS.supplyType.FUEL]
                    local decreaseEquipmentAmt = DFS.status[a].supply.front[DFS.supplyType.EQUIPMENT]
                    local decreaseAmmoAmt = DFS.status[a].supply.front[DFS.supplyType.AMMO]
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseFuelAmt, type = DFS.supplyType.FUEL})
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseEquipmentAmt, type = DFS.supplyType.EQUIPMENT})
                    dfc.decreaseFrontSupply({coalitionId = a, amount = decreaseAmmoAmt, type = DFS.supplyType.AMMO})
                end
            end
        end
    end
end
function dfc.checkRDHealth()
    for a = 1, 2 do
        for i = 1, #DFS.status[a].spawns.rd do
            local group = DFS.status[a].spawns.rd[i]
            if group == nil then break end
            local depotGroup = Group.getByName(group.groupName)
            local groupDead = false
            if depotGroup == nil then
                groupDead = true
            elseif depotGroup:getSize()/depotGroup:getInitialSize() < 0.2 then
                groupDead = true
            else
                local groupSize = depotGroup:getSize()
                local aaCount = 0
                if groupSize then
                    for j = 1, groupSize do
                        local unit = depotGroup:getUnit(j)
                        if unit then
                            if unit:hasAttribute("AAA") then
                                aaCount = aaCount + 1
                            end
                        end
                    end
                end
                if groupSize - aaCount <= 0 then
                    groupDead = true
                end
            end
            if groupDead then
                if depotGroup then
                    depotGroup:destroy()
                end
                local spawnZone = DFS.status[a].spawns.rd[i].spawnZone
                local subDepot = DFS.status[a].spawns.rd[i].subDepot
                table.remove(DFS.status[a].spawns.rd, i)
                timer.scheduleFunction(dfc.respawnRearDepot, {coalitionId = a, spawnZone = spawnZone, subDepot = subDepot}, timer.getTime() + DFS.status.rdSpawnDelay)
                local ownerString = "Red"
                local enemyCoalition = 2
                if a == 2 then
                    ownerString = "Blue"
                    enemyCoalition = 1
                end
                if STATS then
                    STATS.addStat(enemyCoalition, STATS.statID["REAR_DEPOTS_DESTROYED"])
                end
                if WWEvents then WWEvents.rearDepotDestroyed(enemyCoalition) end
                trigger.action.outText(ownerString .. " rear depot " .. spawnZone .."-"..subDepot.. " has been destroyed! ".. ownerString.." team has lost 1/"..DFS.status.rdSpawnTotal*DFS.status.rdSpawnSubDepots .. " of their rear supplies.", 30, false)

                if #DFS.status[a].spawns.rd > 0  then
                    local decreaseFuelAmt = math.floor((DFS.status[a].supply.rear[DFS.supplyType.FUEL]/2)/ (DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))
                    local decreaseEquipmentAmt = math.floor((DFS.status[a].supply.rear[DFS.supplyType.EQUIPMENT]/2)/ (DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))
                    local decreaseAmmoAmt = math.floor((DFS.status[a].supply.rear[DFS.supplyType.AMMO]/2)/ (DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseFuelAmt, type = DFS.supplyType.FUEL})
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseEquipmentAmt, type = DFS.supplyType.EQUIPMENT})
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseAmmoAmt, type = DFS.supplyType.AMMO})
                else
                    local decreaseFuelAmt = DFS.status[a].supply.rear[DFS.supplyType.FUEL]
                    local decreaseEquipmentAmt = DFS.status[a].supply.rear[DFS.supplyType.EQUIPMENT]
                    local decreaseAmmoAmt = DFS.status[a].supply.rear[DFS.supplyType.AMMO]
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseFuelAmt, type = DFS.supplyType.FUEL})
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseEquipmentAmt, type = DFS.supplyType.EQUIPMENT})
                    dfc.decreaseRearSupply({coalitionId = a, amount = decreaseAmmoAmt, type = DFS.supplyType.AMMO})
                end
            end
        end
    end
end
function dfc.checkDeployedGroups()
    if Companies then
        for c = 1, 2 do
            for groupName, data in pairs(DFS.deployedGroups[c]) do
                local deployedGroupCpy = Companies[data.cpyId]
                if deployedGroupCpy then
                    if groupName ~= deployedGroupCpy.groupName then
                        DFS.deployedGroups[c][groupName] = nil
                        DFS.deployedGroups[c][deployedGroupCpy.groupName] = {groupName = deployedGroupCpy.groupName, type = data.type, point = data.point, cpyId = data.cpyId}
                        return
                    else
                        DFS.deployedGroups[c][groupName].point = deployedGroupCpy.point
                    end
                else
                    DFS.deployedGroups[c][groupName] = nil
                    return
                end
            end
        end
    end
end
function dfc.isItSunset()
    local missionTime = timer:getAbsTime()
    if sunsetNotified == false and missionTime >= SUNSET then
        trigger.action.outText("it is sunset my dudes", 10, false)
        WWEvents.sunsetDetected()
        sunsetNotified = true
    else
        timer.scheduleFunction(dfc.isItSunset, nil, timer:getTime() + 30)
    end
end
--params coalitionId, amount, type
function DFS.IncreaseFrontSupply(param)
    dfc.increaseFrontSupply(param)
end
--params coalitionId, amount, type
function dfc.increaseFrontSupply(param)
    local frontSupply = DFS.status[param.coalitionId].supply.front[param.type]
    if frontSupply == "-nan(ind)" then
        DFS.status[param.coalitionId].supply.front[param.type] = 0
    end

    local headRoom = DFS.status.maxSuppliesFront[param.type] - DFS.status[param.coalitionId].supply.front[param.type]
    local surplus = 0
    if param.amount > headRoom then
        surplus = param.amount - headRoom
        param.amount = headRoom
    end
    DFS.status[param.coalitionId].supply.front[param.type] = DFS.status[param.coalitionId].supply.front[param.type] + param.amount
    if DFS.status[param.coalitionId].supply.front[param.type] > math.floor(DFS.status.maxSuppliesFront[param.type] * (#DFS.status[param.coalitionId].spawns.fd / DFS.status.fdSpawnTotal)) then
        local surplusAmt = DFS.status[param.coalitionId].supply.front[param.type] - (math.floor(DFS.status.maxSuppliesFront[param.type] * (#DFS.status[param.coalitionId].spawns.fd / DFS.status.fdSpawnTotal)))
        dfc.increaseRearSupply({coalitionId = param.coalitionId, amount = surplusAmt, type = param.type})
        DFS.status[param.coalitionId].supply.front[param.type] = math.floor(DFS.status.maxSuppliesFront[param.type] * (#DFS.status[param.coalitionId].spawns.fd / DFS.status.fdSpawnTotal))
    end
    if DFS.status[param.coalitionId].supply.front[param.type] > (DFS.status.maxSuppliesFront[param.type] * 0.15) then
        WWEvents.latches[param.coalitionId].front[param.type] = false
    end
    if surplus > 0 and param.playerDeliver then
        DFS.status[param.coalitionId].supply.frontsurplus[param.type] = DFS.status[param.coalitionId].supply.frontsurplus[param.type] + surplus
        if DFS.status[param.coalitionId].supply.frontsurplus[param.type] >= (DFS.status.maxSuppliesFront[param.type]/4) then
            DFS.status[param.coalitionId].supply.frontsurplus[param.type] = (DFS.status.maxSuppliesFront[param.type]/4)
        end
    end
    dfc.updateSupplyDrawings("FRONT", param.coalitionId)
    --trigger.action.outTextForCoalition(param.coalitionId, 'Front ' ..supplyString..': ' .. DFS.status[param.coalitionId].supply.front[param.type], 5)
end
function dfc.decreaseFrontSupply(param)
    --params coalitionId, amount
    DFS.status[param.coalitionId].supply.front[param.type] = DFS.status[param.coalitionId].supply.front[param.type] - param.amount
    if DFS.status[param.coalitionId].supply.front[param.type] < 0 then
        DFS.status[param.coalitionId].supply.front[param.type] = 0
    end
    if DFS.status[param.coalitionId].supply.front[param.type] > math.floor(DFS.status.maxSuppliesFront[param.type] * (#DFS.status[param.coalitionId].spawns.fd / DFS.status.fdSpawnTotal)) then
        DFS.status[param.coalitionId].supply.front[param.type] = math.floor(DFS.status.maxSuppliesFront[param.type] * (#DFS.status[param.coalitionId].spawns.fd / DFS.status.fdSpawnTotal))
    end
    if WWEvents and WWEvents.latches[param.coalitionId].front[param.type] == false and DFS.status[param.coalitionId].supply.front[param.type] < (DFS.status.maxSuppliesFront[param.type] * 0.1) then
        WWEvents.criticalSupplyLevel(param.coalitionId, param.type, DFS.supplyNames[param.type], "front depots")
        WWEvents.latches[param.coalitionId].front[param.type] = true
    end
    if DFS.status[param.coalitionId].supply.frontsurplus[param.type]  > 0 then
        dfc.increaseFrontSupply{coalitionId = param.coalitionId, type = param.type, amount = DFS.status[param.coalitionId].supply.frontsurplus[param.type]}
        DFS.status[param.coalitionId].supply.frontsurplus[param.type] = 0
    end
    dfc.updateSupplyDrawings("FRONT", param.coalitionId)
end
function dfc.increaseRearSupply(param)
    --params coalitionId, amount
    -- I can't believe I'm nil checking this it makes no sense
    local maxSupplyofType = DFS.status.maxSuppliesRear[param.type]
    local currentSupplyofType = DFS.status[param.coalitionId].supply.rear[param.type]
    if not maxSupplyofType then
        env.info("Missing maxSuppliesRear for type " .. param.type, false)
        return
    end
    if not currentSupplyofType then
        env.info("Missing rear supply for type " .. param.type, false)
        return
    end
    local headRoom = maxSupplyofType - currentSupplyofType
    local surplus = 0
    if param.amount > headRoom then
        surplus = param.amount - headRoom
        param.amount = headRoom
    end
    DFS.status[param.coalitionId].supply.rear[param.type] = DFS.status[param.coalitionId].supply.rear[param.type] + param.amount
    if DFS.status[param.coalitionId].supply.rear[param.type] > math.floor((DFS.status.maxSuppliesRear[param.type])*(#DFS.status[param.coalitionId].spawns.rd/(DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))) then
        DFS.status[param.coalitionId].supply.rear[param.type] = math.floor(((DFS.status.maxSuppliesRear[param.type])*(#DFS.status[param.coalitionId].spawns.rd/(DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))))
    end
    if DFS.status[param.coalitionId].supply.rear[param.type] > (DFS.status.convoyResupplyAmts[param.type]*1.05) then
        WWEvents.latches[param.coalitionId].rear[param.type] = false
    end
    if surplus > 0 then
        DFS.status[param.coalitionId].supply.rearsurplus[param.type] = DFS.status[param.coalitionId].supply.rearsurplus[param.type] + surplus
        if DFS.status[param.coalitionId].supply.rearsurplus[param.type] > (math.floor(DFS.status.maxSuppliesRear[param.type]/4)) then
            DFS.status[param.coalitionId].supply.rearsurplus[param.type] = math.floor(DFS.status.maxSuppliesRear[param.type]/4)
        end
    end
    dfc.updateSupplyDrawings("REAR", param.coalitionId)
end
function dfc.decreaseRearSupply(param)
    --params coalitionId, amount
    DFS.status[param.coalitionId].supply.rear[param.type] = DFS.status[param.coalitionId].supply.rear[param.type] - param.amount
    if DFS.status[param.coalitionId].supply.rear[param.type] < 0 then
        DFS.status[param.coalitionId].supply.rear[param.type] = 0
    end
    if DFS.status[param.coalitionId].supply.rear[param.type] > math.floor((DFS.status.maxSuppliesRear[param.type])*(#DFS.status[param.coalitionId].spawns.rd/(DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))) then
        DFS.status[param.coalitionId].supply.rear[param.type] = math.floor(((DFS.status.maxSuppliesRear[param.type])*(#DFS.status[param.coalitionId].spawns.rd/(DFS.status.rdSpawnSubDepots*DFS.status.rdSpawnTotal))))
    end
    if WWEvents and WWEvents.latches[param.coalitionId].rear[param.type] == false and DFS.status[param.coalitionId].supply.rear[param.type] <= (DFS.status.convoyResupplyAmts[param.type]) then
        WWEvents.criticalSupplyLevel(param.coalitionId, param.type, DFS.supplyNames[param.type], "rear depot")
        WWEvents.latches[param.coalitionId].rear[param.type] = true
    end
    if DFS.status[param.coalitionId].supply.rearsurplus[param.type]  > 0 then
        dfc.increaseRearSupply{coalitionId = param.coalitionId, type = param.type, amount = DFS.status[param.coalitionId].supply.rearsurplus[param.type]}
        DFS.status[param.coalitionId].supply.rearsurplus[param.type] = 0
    end
    dfc.updateSupplyDrawings("REAR", param.coalitionId)
end
function dfc.increasePirateSupply(param)
    --params coalitionId, amount
    DFS.status[param.coalitionId].supply.pirate[param.type] = DFS.status[param.coalitionId].supply.pirate[param.type] + param.amount
    if DFS.status[param.coalitionId].supply.pirate[param.type] > DFS.status.maxSuppliesPirate[param.type] then
        DFS.status[param.coalitionId].supply.pirate[param.type] = DFS.status.maxSuppliesPirate[param.type]
    end
    dfc.updateSupplyDrawings("PIRATE", param.coalitionId)
end
function dfc.decreasePirateSupply(param)
    --params coalitionId, amount
    DFS.status[param.coalitionId].supply.pirate[param.type] = DFS.status[param.coalitionId].supply.pirate[param.type] - param.amount
    if DFS.status[param.coalitionId].supply.pirate[param.type] < 0 then
        DFS.status[param.coalitionId].supply.pirate[param.type] = 0
    end
    if DFS.status[param.coalitionId].supply.pirate[param.type] > DFS.status.maxSuppliesPirate[param.type] then
        DFS.status[param.coalitionId].supply.pirate[param.type] = DFS.status.maxSuppliesPirate[param.type]
    end
    dfc.updateSupplyDrawings("PIRATE", param.coalitionId)
end
function dfc.createSupplyDrawings()
    for c = 1,2 do
        local drawingOriginFrontZone = trigger.misc.getZone(DFS.spawnNames[c].frontSupplyDrawing)
        if drawingOriginFrontZone then
            local drawingOriginFront = drawingOriginFrontZone.point
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginFront.x, y = drawingOriginFront.y, z = drawingOriginFront.z - (DFS.supplyDrawing.counterOffeset*i)}
                local boxTop = {x = boxOrigin.x + DFS.supplyDrawing.counterHeight, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                local supplyBoxId = DrawingTools.newMarkId()
                trigger.action.rectToAll(-1, supplyBoxId, boxTop, boxOrigin, {0,0,0,1}, {0,0,0,0.3}, 1, true, nil)
                local surplusBoxId = DrawingTools.newMarkId()
                local surplusBoxOrigin = {x = boxOrigin.x + DFS.supplyDrawing.counterHeight, y = boxOrigin.y, z = drawingOriginFront.z - (DFS.supplyDrawing.counterOffeset*i)}
                local surplusBoxTop = {x = boxOrigin.x + (DFS.supplyDrawing.counterHeight) + (DFS.supplyDrawing.counterHeight/4), y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                trigger.action.rectToAll(-1, surplusBoxId, surplusBoxTop, surplusBoxOrigin, {0,0,0,1}, {1,1,1,0.3}, 1, true, nil)
                for j = 1, 3 do
                    local xOffset = (j*(DFS.supplyDrawing.counterHeight/4))/DFS.supplyDrawing.counterHeight * DFS.supplyDrawing.counterHeight
                    local lineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxTop.z}
                    local dashLength = DFS.supplyDrawing.counterWidth/3
                    if (j*(DFS.supplyDrawing.counterHeight/4))/DFS.supplyDrawing.counterHeight == 0.5 then
                        dashLength = DFS.supplyDrawing.counterWidth/2
                    end
                    local lineEnd = {x = lineStart.x, y = lineStart.y, z = lineStart.z + dashLength}
                    trigger.action.lineToAll(-1, DrawingTools.newMarkId(), lineStart, lineEnd, {1,1,1,1}, 1, true, nil)
                end
                local iconOrigin = {x = boxOrigin.x - DFS.supplyDrawing.counterWidth/3, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth/2}
                if i == DFS.supplyType.EQUIPMENT then
                    DrawingTools.drawPackage(iconOrigin, 3, false, -1, true)
                elseif i == DFS.supplyType.AMMO then
                    DrawingTools.drawAmmo(iconOrigin, -1)
                elseif i == DFS.supplyType.FUEL then
                    DrawingTools.drawFuel(iconOrigin, -1)
                end
            end
        end
        local drawingOriginRearZone = trigger.misc.getZone(DFS.spawnNames[c].rearSupplyDrawing)
        if drawingOriginRearZone then
            local drawingOriginRear = drawingOriginRearZone.point
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginRear.x, y = drawingOriginRear.y, z = drawingOriginRear.z - (DFS.supplyDrawing.counterOffeset*i)}
                local boxTop = {x = boxOrigin.x + DFS.supplyDrawing.rearCounterHeight, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                local supplyBoxId = DrawingTools.newMarkId()
                trigger.action.rectToAll(-1, supplyBoxId, boxTop, boxOrigin, {0,0,0,1}, {0,0,0,0.3}, 1, true, nil)
                local surplusBoxId = DrawingTools.newMarkId()
                local surplusBoxOrigin = {x = boxOrigin.x + DFS.supplyDrawing.rearCounterHeight, y = boxOrigin.y, z = drawingOriginRear.z - (DFS.supplyDrawing.counterOffeset*i)}
                local surplusBoxTop = {x = boxOrigin.x + (DFS.supplyDrawing.rearCounterHeight) + (DFS.supplyDrawing.rearCounterHeight/4), y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                trigger.action.rectToAll(-1, surplusBoxId, surplusBoxTop, surplusBoxOrigin, {0,0,0,1}, {1,1,1,0.3}, 1, true, nil)
                for j = 1, 5 do
                    local xOffset = (j*(DFS.supplyDrawing.rearCounterHeight/6))/DFS.supplyDrawing.rearCounterHeight * DFS.supplyDrawing.rearCounterHeight
                    local lineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxTop.z}
                    local dashLength = DFS.supplyDrawing.counterWidth/3
                    if (j*(DFS.supplyDrawing.rearCounterHeight/6))/DFS.supplyDrawing.rearCounterHeight == 0.5 then
                        dashLength = DFS.supplyDrawing.counterWidth/2
                    end
                    local lineEnd = {x = lineStart.x, y = lineStart.y, z = lineStart.z + dashLength}
                    trigger.action.lineToAll(-1, DrawingTools.newMarkId(), lineStart, lineEnd, {1,1,1,1}, 1, true, nil)
                end
                local iconOrigin = {x = boxOrigin.x - DFS.supplyDrawing.counterWidth/3, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth/2}
                if i == DFS.supplyType.EQUIPMENT then
                    DrawingTools.drawPackage(iconOrigin, 3, false, -1, true)
                elseif i == DFS.supplyType.AMMO then
                    DrawingTools.drawAmmo(iconOrigin, -1)
                elseif i == DFS.supplyType.FUEL then
                    DrawingTools.drawFuel(iconOrigin, -1)
                end
            end
        end
        local drawingOriginPirateZone = trigger.misc.getZone(DFS.spawnNames[c].pirateSupplyDrawing)
        if drawingOriginPirateZone then
            local drawingOriginPirate = drawingOriginPirateZone.point
            local pirateWidth = DFS.supplyDrawing.counterWidth/2
            local pirateOffset = DFS.supplyDrawing.counterOffeset/2
            local pirateHeight = DFS.supplyDrawing.counterHeight/2
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginPirate.x, y = drawingOriginPirate.y, z = drawingOriginPirate.z - (pirateOffset*i)}
                local boxTop = {x = boxOrigin.x + pirateHeight, y = boxOrigin.y, z = boxOrigin.z - pirateWidth}
                local supplyBoxId = DrawingTools.newMarkId()
                trigger.action.rectToAll(-1, supplyBoxId, boxTop, boxOrigin, {0,0,0,1}, {0,0,0,0.3}, 1, true, nil)
                for j = 1, 3 do
                    local xOffset = (j*(pirateHeight/4))/pirateHeight * pirateHeight
                    local lineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxTop.z}
                    local dashLength = pirateWidth/3
                    if (j*(pirateHeight/4))/pirateHeight == 0.5 then
                        dashLength = pirateWidth/2
                    end
                    local lineEnd = {x = lineStart.x, y = lineStart.y, z = lineStart.z + dashLength}
                    trigger.action.lineToAll(-1, DrawingTools.newMarkId(), lineStart, lineEnd, {1,1,1,1}, 1, true, nil)
                end
                local iconOrigin = {x = boxOrigin.x - pirateWidth/3, y = boxOrigin.y, z = boxOrigin.z - pirateWidth/2}
                if i == DFS.supplyType.EQUIPMENT then
                    DrawingTools.drawPackage(iconOrigin, 1, false, -1, true)
                elseif i == DFS.supplyType.AMMO then
                    DrawingTools.drawAmmo(iconOrigin, -1, true)
                elseif i == DFS.supplyType.FUEL then
                    DrawingTools.drawFuel(iconOrigin, -1, true)
                end
            end
        end
        dfc.updateSupplyDrawings("FRONT", c)
        dfc.updateSupplyDrawings("REAR", c)
    end
end
function dfc.updateSupplyDrawings(depot, coalitionId)
    if depot == "REAR" then
        local drawingOriginRearZone = trigger.misc.getZone(DFS.spawnNames[coalitionId].rearSupplyDrawing)
        if drawingOriginRearZone then
            local drawingOriginRear = drawingOriginRearZone.point
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginRear.x, y = drawingOriginRear.y, z = drawingOriginRear.z - (DFS.supplyDrawing.counterOffeset*i)}
                if DFS.supplyDrawing.fillIds.rear[coalitionId][i] and DFS.supplyDrawing.fillIds.rear[coalitionId][i] > 0 then
                    trigger.action.setMarkupPositionStart(DFS.supplyDrawing.fillIds.rear[coalitionId][i], {x = boxOrigin.x + (DFS.supplyDrawing.rearCounterHeight * ((DFS.status[coalitionId].supply.rear[i]+DFS.status[coalitionId].supply.rearsurplus[i])/DFS.status.maxSuppliesRear[i])), y = boxOrigin.y, z = boxOrigin.z})
                    trigger.action.setMarkupPositionEnd(DFS.supplyDrawing.fillIds.rear[coalitionId][i], {x = boxOrigin.x + (DFS.supplyDrawing.rearCounterHeight * ((DFS.status[coalitionId].supply.rear[i]+DFS.status[coalitionId].supply.rearsurplus[i])/DFS.status.maxSuppliesRear[i])), y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth})
                else
                    --local boxTop = {x = boxOrigin.x + DFS.supplyDrawing.counterWidth/4, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                    local xOffset = (DFS.supplyDrawing.rearCounterHeight * ((DFS.status[coalitionId].supply.rear[i]+DFS.status[coalitionId].supply.rearsurplus[i])/DFS.status.maxSuppliesRear[i]))
                    local supplyCounterLineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z}
                    local supplyCounterLineEnd = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                    local fillId = DrawingTools.newMarkId()
                    --trigger.action.rectToAll(-1, fillId, boxTop, boxOrigin, {0,0,0,1}, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    trigger.action.lineToAll(-1, fillId, supplyCounterLineStart, supplyCounterLineEnd, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    table.insert(DFS.supplyDrawing.fillIds.rear[coalitionId], fillId)
                end
            end
        end
    elseif depot == "PIRATE" then
        local drawingOriginPirateZone = trigger.misc.getZone(DFS.spawnNames[coalitionId].pirateSupplyDrawing)
        if drawingOriginPirateZone then
            local pirateWidth = DFS.supplyDrawing.counterWidth/2
            local pirateHeight = DFS.supplyDrawing.counterHeight/2
            local pirateOffset = DFS.supplyDrawing.counterOffeset/2
            local drawingOriginPirate = drawingOriginPirateZone.point
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginPirate.x, y = drawingOriginPirate.y, z = drawingOriginPirate.z - (pirateOffset*i)}
                if DFS.supplyDrawing.fillIds.pirate[coalitionId][i] and DFS.supplyDrawing.fillIds.pirate[coalitionId][i] > 0 then
                    trigger.action.setMarkupPositionStart(DFS.supplyDrawing.fillIds.pirate[coalitionId][i], {x = boxOrigin.x + (pirateHeight * (DFS.status[coalitionId].supply.rear[i]/DFS.status.maxSuppliesPirate[i])), y = boxOrigin.y, z = boxOrigin.z})
                    trigger.action.setMarkupPositionEnd(DFS.supplyDrawing.fillIds.pirate[coalitionId][i], {x = boxOrigin.x + (pirateHeight * (DFS.status[coalitionId].supply.rear[i]/DFS.status.maxSuppliesPirate[i])), y = boxOrigin.y, z = boxOrigin.z - pirateWidth})
                else
                    --local boxTop = {x = boxOrigin.x + DFS.supplyDrawing.counterWidth/4, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                    local xOffset = (pirateHeight * (DFS.status[coalitionId].supply.pirate[i]/DFS.status.maxSuppliesPirate[i]))
                    local supplyCounterLineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z}
                    local supplyCounterLineEnd = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z - pirateWidth}
                    local fillId = DrawingTools.newMarkId()
                    --trigger.action.rectToAll(-1, fillId, boxTop, boxOrigin, {0,0,0,1}, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    trigger.action.lineToAll(-1, fillId, supplyCounterLineStart, supplyCounterLineEnd, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    table.insert(DFS.supplyDrawing.fillIds.pirate[coalitionId], fillId)
                end
            end
        end
    else
        local drawingOriginFrontZone = trigger.misc.getZone(DFS.spawnNames[coalitionId].frontSupplyDrawing)
        if drawingOriginFrontZone then
            local drawingOriginFront = drawingOriginFrontZone.point
            for i = 1, 3 do
                local boxOrigin = {x = drawingOriginFront.x, y = drawingOriginFront.y, z = drawingOriginFront.z - (DFS.supplyDrawing.counterOffeset*i)}
                if DFS.supplyDrawing.fillIds.front[coalitionId][i] and DFS.supplyDrawing.fillIds.front[coalitionId][i] > 0 then
                    trigger.action.setMarkupPositionStart(DFS.supplyDrawing.fillIds.front[coalitionId][i], {x = boxOrigin.x + (DFS.supplyDrawing.counterHeight * ((DFS.status[coalitionId].supply.front[i]+DFS.status[coalitionId].supply.frontsurplus[i])/DFS.status.maxSuppliesFront[i])), y = boxOrigin.y, z = boxOrigin.z})
                    trigger.action.setMarkupPositionEnd(DFS.supplyDrawing.fillIds.front[coalitionId][i], {x = boxOrigin.x + (DFS.supplyDrawing.counterHeight * ((DFS.status[coalitionId].supply.front[i]+DFS.status[coalitionId].supply.frontsurplus[i])/DFS.status.maxSuppliesFront[i])), y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth})
                else
                    --local boxTop = {x = boxOrigin.x + DFS.supplyDrawing.counterWidth/4, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                    local xOffset = (DFS.supplyDrawing.counterHeight * ((DFS.status[coalitionId].supply.front[i]+DFS.status[coalitionId].supply.frontsurplus[i])/DFS.status.maxSuppliesFront[i]))
                    local supplyCounterLineStart = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z}
                    local supplyCounterLineEnd = {x = boxOrigin.x + xOffset, y = boxOrigin.y, z = boxOrigin.z - DFS.supplyDrawing.counterWidth}
                    local fillId = DrawingTools.newMarkId()
                    --trigger.action.rectToAll(-1, fillId, boxTop, boxOrigin, {0,0,0,1}, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    trigger.action.lineToAll(-1, fillId, supplyCounterLineStart, supplyCounterLineEnd, DFS.supplyDrawing.colors.fill[coalitionId], 1, true, nil)
                    table.insert(DFS.supplyDrawing.fillIds.front[coalitionId], fillId)
                end
            end
        end
    end
end
--CONVOY AND SHIPPING FUNCS
function dfc.newConvoyLoop()
    for ctln = 1, 2 do
        local depotPct = 0
        local i = 1
        for j = 1, DFS.status.rdSpawnSubDepots do
            for k = 1, #DFS.status[ctln].spawns.rd do
                local currentGroup = DFS.status[ctln].spawns.rd[k]
                if currentGroup == nil then break end
                if currentGroup.spawnZone == i and currentGroup.subDepot == j then
                    local subDepotGroup = Group.getByName(currentGroup.groupName)
                    if subDepotGroup then
                        depotPct = depotPct + ((subDepotGroup:getSize() / subDepotGroup:getInitialSize())*100 / DFS.status.rdSpawnSubDepots)
                    end
                end
            end
        end
        if depotPct > 1 then
            local activeFDs = { }
            for depotCount = 1, FDCount do
                activeFDs[depotCount] = depotCount
            end
            for fd = 1, #activeFDs do
                if not dfc.depotActive(({coalitionId = ctln, zone = activeFDs[fd]})) then
                    for afd = 1, #activeFDs do
                        if activeFDs[afd] == activeFDs[fd] then
                            table.remove(activeFDs, afd)
                            break
                        end
                    end
                end
            end
            if #activeFDs < 1 then
                break
            end
            local deliverZone = activeFDs[math.random(#activeFDs)]
            local fueltime = timer.getTime() - DFS.status[ctln].lastConvoyTimes[1][DFS.supplyType.FUEL] > DFS.status.convoyBaseTime
            local ammotime = timer.getTime() - DFS.status[ctln].lastConvoyTimes[1][DFS.supplyType.AMMO] > DFS.status.convoyBaseTime
            local equiptime = timer.getTime() - DFS.status[ctln].lastConvoyTimes[1][DFS.supplyType.EQUIPMENT] > DFS.status.convoyBaseTime
            local hasConvoyFuel = DFS.status[ctln].supply.rear[DFS.supplyType.FUEL] > 1
            local needsAmmo = DFS.status[ctln].supply.front[DFS.supplyType.AMMO] < DFS.status.maxSuppliesFront[DFS.supplyType.AMMO]
            local hasAmmoAmt = DFS.status[ctln].supply.rear[DFS.supplyType.AMMO] > DFS.status.convoyResupplyAmts[DFS.supplyType.AMMO]
            local needsFuel = DFS.status[ctln].supply.front[DFS.supplyType.FUEL] < DFS.status.maxSuppliesFront[DFS.supplyType.FUEL]
            local hasFuelAmt = DFS.status[ctln].supply.rear[DFS.supplyType.FUEL] > (DFS.status.convoyResupplyAmts[DFS.supplyType.FUEL]+2)
            local needsEquipment = DFS.status[ctln].supply.front[DFS.supplyType.EQUIPMENT] < DFS.status.maxSuppliesFront[DFS.supplyType.EQUIPMENT]
            local hasEquipmentAmt = DFS.status[ctln].supply.rear[DFS.supplyType.EQUIPMENT] > DFS.status.convoyResupplyAmts[DFS.supplyType.EQUIPMENT]
            local anytime = timer.getTime() - DFS.status[ctln].anyConvoyTime > DFS.status.newConvoySeparationTime
           --fuel check
            if deliverZone and anytime and fueltime and hasConvoyFuel and needsFuel and hasFuelAmt then
                dfc.decreaseRearSupply({coalitionId = ctln,  amount = (DFS.status.convoyResupplyAmts[DFS.supplyType.FUEL]+2), type = DFS.supplyType.FUEL})
                dfc.startConvoy({coalitionId = ctln, startFrom = i, deliverZone = deliverZone, type = DFS.supplyType.FUEL})
                anytime = timer.getTime() - DFS.status[ctln].anyConvoyTime > DFS.status.newConvoySeparationTime
            end
            --ammo check
            if deliverZone and anytime and ammotime and hasConvoyFuel and needsAmmo and hasAmmoAmt then
                dfc.decreaseRearSupply({coalitionId = ctln,  amount = (DFS.status.convoyResupplyAmts[DFS.supplyType.AMMO]), type = DFS.supplyType.AMMO})
                dfc.decreaseRearSupply({coalitionId = ctln,  amount = 2, type = DFS.supplyType.FUEL})
                dfc.startConvoy({coalitionId = ctln, startFrom = i, deliverZone = deliverZone, type = DFS.supplyType.AMMO})
                anytime = timer.getTime() - DFS.status[ctln].anyConvoyTime > DFS.status.newConvoySeparationTime
            end
            --equipment check 
            if deliverZone and anytime and equiptime and hasConvoyFuel and needsEquipment and hasEquipmentAmt then
                dfc.decreaseRearSupply({coalitionId = ctln,  amount = (DFS.status.convoyResupplyAmts[DFS.supplyType.EQUIPMENT]), type = DFS.supplyType.EQUIPMENT})
                dfc.decreaseRearSupply({coalitionId = ctln,  amount = 2, type = DFS.supplyType.FUEL})
                dfc.startConvoy({coalitionId = ctln, startFrom = i, deliverZone = deliverZone, type = DFS.supplyType.EQUIPMENT})
                anytime = timer.getTime() - DFS.status[ctln].anyConvoyTime > DFS.status.newConvoySeparationTime
            end
        end
    end
end
function dfc.destroyGroup(name)
    local destroyGroup = Group.getByName(name)
    if destroyGroup and destroyGroup.destroy then
        destroyGroup:destroy()
    end
end
function dfc.destroyStatic(name)
    local destroyStatic = StaticObject.getByName(name)
    if destroyStatic and destroyStatic.destroy then
        destroyStatic:destroy()
    end
end
function dfc.startConvoy(param)
    local startPoint = trigger.misc.getZone(DFS.spawnNames[param.coalitionId].convoyStart).point
    local endPoint = trigger.misc.getZone(DFS.spawnNames[param.coalitionId].deliver..param.deliverZone).point
    local checkConvoyParam = {convoyName = "", deliverZone = param.deliverZone, type = param.type, coalitionId = param.coalitionId}
    CpyControl.newConvoy(param.coalitionId, param.type, startPoint, endPoint, checkConvoyParam, NAVALCONVOY[param.coalitionId])
    DFS.status[param.coalitionId].lastConvoyTimes[1][param.type] = timer.getTime()
    DFS.status[param.coalitionId].anyConvoyTime = timer.getTime()
end
function DFS.checkConvoy(param)
    dfc.checkConvoy(param)
end
function dfc.checkConvoy(param)
    local convoyGroup = Group.getByName(param.convoyName)
    if convoyGroup ~= nil then
        local convoyLead = convoyGroup:getUnit(1)
        if convoyLead ~= nil  then
            local convoyLeadPos = convoyGroup:getUnit(1):getPoint()
            if convoyLeadPos ~= nil then
                local coalitionId = convoyGroup:getCoalition()
                local convoyDestinationZone = trigger.misc.getZone(DFS.spawnNames[coalitionId].deliver..param.deliverZone)
                local distanceToDestination = Utils.PointDistance(convoyLeadPos, convoyDestinationZone.point)
                if distanceToDestination < convoyDestinationZone.radius and dfc.depotActive({coalitionId = coalitionId, zone = param.deliverZone}) then
                    dfc.increaseFrontSupply({coalitionId = coalitionId, amount = math.floor(DFS.status.convoyResupplyAmts[param.type] * (convoyGroup:getSize() / convoyGroup:getInitialSize())), type = param.type})
                    trigger.action.outTextForCoalition(coalitionId, "Convoy Supplies Delivered!", 10, false)
                    convoyGroup:destroy()
                    return
                elseif distanceToDestination > convoyDestinationZone.radius then
                    local firstCheck = false
                    if param.previousPoint == nil then
                        param.previousPoint = convoyLeadPos
                        param.stalledCount = 0
                        param.stalledTime = 0
                        firstCheck = true
                    end
                    if not firstCheck then
                        if Utils.PointDistance(param.previousPoint, convoyLeadPos) < 1 then
                            env.info("Convoy " .. param.convoyName .. " is outside of delivery radius and not moving", false)
                            param.stalledCount = param.stalledCount + 1
                            param.stalledTime = param.stalledTime + 10
                        end
                    end
                    if param.stalledTime > DFS.status.convoyTimeout then
                        env.info("Convoy " .. param.convoyName .. " has not moved for " .. DFS.status.convoyTimeout .. " seconds. Destroying.", false)
                        convoyGroup:destroy()
                        DFS.status.stalledConvoys[coalitionId][param.deliverZone] = DFS.status.stalledConvoys[coalitionId][param.deliverZone] + 1
                        env.info("Convoy stall info dump: " .. Utils.dump(DFS.status.stalledConvoys), false)
                    end
                    param.previousPoint = convoyLeadPos
                end
            end
        else
            return
        end
        timer.scheduleFunction(dfc.checkConvoy, param, timer.getTime() + 10)
    else
        if param.coalitionId then
            local enemyCoalition = 2
            if param.coalitionId == 2 then enemyCoalition = 1 end
            if WWEvents then WWEvents.convoyDestroyed(enemyCoalition) end
            if STATS then STATS.addStat(enemyCoalition, STATS.statID["CONVOYS_DESTROYED"]) end
        end
    end
end
function DFS.checkShip(param)
    dfc.checkShipping(param)
end
function dfc.checkShipping(param)
    local convoyGroup = Group.getByName(param.convoyName)
    if convoyGroup ~= nil then
        local convoyLead = convoyGroup:getUnit(1)
        if convoyLead ~= nil then
            local convoyLeadPos = convoyGroup:getUnit(1):getPoint()
            if convoyLeadPos ~= nil then
                local convoyCoalition = convoyGroup:getCoalition()
                local destinationZoneString = "Red-Rear-Deliver"
                if convoyCoalition == 2 then destinationZoneString = "Blue-Rear-Deliver" end
                local convoyDestinationZone = trigger.misc.getZone(destinationZoneString)
                local distanceToDestination = Utils.PointDistance(convoyLeadPos, convoyDestinationZone.point)
                local healthPct = math.floor((convoyLead:getLife()/convoyLead:getLife0()) * 100)
                if healthPct < 30 then
                    env.info("Health for ship below 30pct, triggering explosion on: ".. param.convoyName .. " - " .. convoyLead:getName(), false)
                    trigger.action.explosion(convoyLeadPos, 600)
                elseif healthPct < 80 then
                    env.info("Health for ship below 80pct, disabling AI controller: ".. param.convoyName .. " - " .. convoyLead:getName(), false)
                    local convoyController = convoyGroup:getController()
                        if convoyController then
                            convoyController:setOnOff(false)
                        end
                elseif distanceToDestination > 7500 then
                    CpyControl.checkEvasion(param.cpyId, convoyLead)
                end
                if healthPct > 29 and distanceToDestination < convoyDestinationZone.radius then
                    if convoyLead:hasAttribute("Unarmed ships") then
                        if param.loading then
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL] * (param.loading/100)), type = DFS.supplyType.FUEL})
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO] * (param.loading/100)), type = DFS.supplyType.AMMO})
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT] * (param.loading/100)), type = DFS.supplyType.EQUIPMENT})
                        else
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL]), type = DFS.supplyType.FUEL})
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO]), type = DFS.supplyType.AMMO})
                            dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT]), type = DFS.supplyType.EQUIPMENT})
                        end
                        trigger.action.outTextForCoalition(convoyCoalition, "Ship Cargo Delivered!", 15, false)
                        env.info(convoyCoalition.."- Ship Cargo Delivered!", false)
                        local convoyController = convoyGroup:getController()
                        if convoyController then
                            convoyController:setOnOff(false)
                        end
                        timer.scheduleFunction(dfc.destroyGroup, param.convoyName, timer:getTime() + 60)
                        if param.escortName then
                            local escortGroup = Group.getByName(param.escortName)
                            if escortGroup then
                                local escortController = escortGroup:getController()
                                if escortController then
                                    escortController:setOnOff(false)
                                end
                                timer.scheduleFunction(dfc.destroyGroup, param.escortName, timer:getTime() + 60)
                            end
                        end
                    else
                        local convoyController = convoyGroup:getController()
                        if convoyController then
                            convoyController:setOnOff(false)
                        end
                        timer.scheduleFunction(dfc.destroyGroup, param.convoyName, timer:getTime() + 60)
                    end
                    return
                end
            end
        end
        timer.scheduleFunction(dfc.checkShipping, param, timer.getTime() + 40)
    else
        if param.escortName then
            local escortGroup = Group.getByName(param.escortName)
            if escortGroup then
                local escortController = escortGroup:getController()
                if escortController then
                    escortController:setOnOff(false)
                end
                timer.scheduleFunction(dfc.destroyGroup, param.escortName, timer:getTime() + 60)
            end
        end
        if param.coalitionId then
            local enemyCoalition = 2
            if param.coalitionId == 2 then enemyCoalition = 1 end
            if WWEvents then WWEvents.convoyDestroyed(enemyCoalition) end
            if STATS then
                STATS.addStat(enemyCoalition, STATS.statID["SHIPS_SUNK"])
            end
        end
    end
end
--shipName
function dfc.checkPirate(param)
    local convoyGroup = Group.getByName(param.convoyName)
    if convoyGroup ~= nil then
        local convoyLead = convoyGroup:getUnit(1)
        if convoyLead ~= nil  then
            local convoyLeadPos = convoyGroup:getUnit(1):getPoint()
            if convoyLeadPos ~= nil then
                local convoyCoalition = convoyGroup:getCoalition()
                local destinationZoneString = "Red-Rear-Deliver"
                if convoyCoalition == 2 then destinationZoneString = "Blue-Rear-Deliver" end
                local convoyDestinationZone = trigger.misc.getZone(destinationZoneString)
                local distanceToDestination = Utils.PointDistance(convoyLeadPos, convoyDestinationZone.point)
                if distanceToDestination < convoyDestinationZone.radius then
                    dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL]/4), type = DFS.supplyType.FUEL})
                    dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO]/4), type = DFS.supplyType.AMMO})
                    dfc.increaseRearSupply({coalitionId = convoyCoalition, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT]/4), type = DFS.supplyType.EQUIPMENT})
                    trigger.action.outTextForCoalition(convoyCoalition, "Stolen Cargo Delivered to rear depot!", 10, false)
                    if WWEvents then
                        WWEvents.playerStoleCargo(param.playerName, param.boardingCoalition, param.playerName .. "'s stolen cargo was delivered!")
                    end
                    convoyGroup:destroy()
                end
            end
        else
            convoyGroup:destroy()
            return
        end
        timer.scheduleFunction(dfc.checkPirate, param, timer.getTime() + 60)
    end
end
local nshipCounter = 1
function dfc.shippingLoop()
    local boatSent = false
    for c = 1,2 do
        if COALITIONSHIPPINGMETHODS == nil or (COALITIONSHIPPINGMETHODS and COALITIONSHIPPINGMETHODS[c].shipping) then
            if timer:getTime() - DFS.status[c].lastShipTime > (DFS.status.shipConvoyInterval) or DFS.status[c].lastShipTime == 0 then
                CpyControl.newShip(c, nil)
                boatSent = true
                DFS.status[c].lastShipTime = timer:getTime()
                if DFS.status[c].lastShipTime == 0 then DFS.status[c].lastShipTime = 1 end
            end
        end
    end
    if boatSent then
        if NEUTRALSHIPS and NEUTRALSHIPROUTES then
            CpyControl.newNeutralShip(nshipCounter)
            nshipCounter = nshipCounter + 1
            if nshipCounter > NEUTRALSHIPROUTES then
                nshipCounter = 1
            end
        end
    end
    timer.scheduleFunction(dfc.shippingLoop, nil, timer.getTime() + 60)
end
local trainLoopInterval = 10
function dfc.runtrains()
    env.info("Running trains...", false)
    for c = 1, 2 do
        if COALITIONSHIPPINGMETHODS == nil or (COALITIONSHIPPINGMETHODS and COALITIONSHIPPINGMETHODS[c].trains) then
            if DFS.status[c].spawns.train.name == nil then
                dfc.spawnTrain(c)
                dfc.trackTrain(c)
            end
        end
    end
end
function dfc.trackTrain(coalitionId)
    local trainName = DFS.status[coalitionId].spawns.train.name
    local trainDead = false
    if trainName then
        local trainGroup = Group.getByName(trainName)
        if trainGroup then
            local loco = trainGroup:getUnit(1)
            if loco then
                local point = loco:getPoint()
                local velo = loco:getVelocity()
                local health = loco:getLife()
                if point and velo and health and health > 0 then
                    local speed = (velo.x^2 + velo.y^2 + velo.z^2)^0.5
                    if speed and speed > 0 then
                        if DFS.status[coalitionId].spawns.train.lastPoint == nil or DFS.status[coalitionId].spawns.train.lastPoint ~= point then
                            DFS.status[coalitionId].spawns.train.lastPoint = point
                        end
                        if DFS.status[coalitionId].spawns.train.loaded == true then
                            local deliveryPointZoneName = DFS.spawnNames[coalitionId].trainDeliver
                            local deliverPoint = trigger.misc.getZone(deliveryPointZoneName).point
                            local deliverDist = (speed * trainLoopInterval) + 500
                            local distanceToGo = Utils.PointDistance(point, deliverPoint)
                            if distanceToGo < deliverDist then
                                env.info("Unloading train " .. trainName, false)
                                trigger.action.outTextForCoalition(coalitionId, "Train cargo delivered to rear depot!", 15, false)
                                dfc.unloadTrain(coalitionId)
                            end
                        elseif DFS.status[coalitionId].spawns.train.loaded == false then
                            local deliveryPointZoneName = DFS.spawnNames[coalitionId].train
                            local deliverPoint = trigger.misc.getZone(deliveryPointZoneName).point
                            local deliverDist = (speed * trainLoopInterval) + 500 --for train length running in reverse
                            local distanceToGo = Utils.PointDistance(point, deliverPoint)
                            if distanceToGo < deliverDist then
                                env.info("Reloading train " .. trainName, false)
                                DFS.status[coalitionId].spawns.train.loaded = true
                            end
                        end
                    else
                       trainDead = true
                    end
                else
                    trainDead = true
                end
            else
                trainDead = true
            end
        else
            trainDead = true
        end
    else
        trainDead = true
    end
    if trainDead then
        DFS.status[coalitionId].spawns.train.name = nil
        timer.scheduleFunction(dfc.spawnTrain, coalitionId, timer:getTime() + DFS.status.trainSpawnDelay)
    else
        timer.scheduleFunction(dfc.trackTrain, coalitionId, timer:getTime() + trainLoopInterval)
    end
end
function dfc.unloadTrain(coalitionId)
    DFS.status[coalitionId].spawns.train.loaded = false
    dfc.increaseRearSupply({coalitionId = coalitionId, amount = DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL], type = DFS.supplyType.FUEL})
    dfc.increaseRearSupply({coalitionId = coalitionId, amount = DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO], type = DFS.supplyType.AMMO})
    dfc.increaseRearSupply({coalitionId = coalitionId, amount = DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT], type = DFS.supplyType.EQUIPMENT})
end
function dfc.spawnTrain(coalitionId)
    env.info("Spawning train for coalition " .. coalitionId, false)
    local locomotives = TRAIN_TYPES or {
        [1] = "Locomotive", -- Red
        [2] = "ES44AH", -- Blue
        ["wagons"] = "wagon-gruz"
    }
    env.info("Train locomotives: " .. locomotives[coalitionId] .. " and " .. locomotives["wagons"], false)
    DFS.status[coalitionId].spawns.train.loaded = true
    DFS.status[coalitionId].spawns.train.name = nil
    local startPoint = trigger.misc.getZone(DFS.spawnNames[coalitionId].train).point
    local endPoint = trigger.misc.getZone(DFS.spawnNames[coalitionId].trainDeliver).point
    local locoType = locomotives[coalitionId]
    local groupWaypoints = SpawnFuncs.createWPListFromPoints({[1] = startPoint, [2] = endPoint}, 100)
    local cpyGroupTable = SpawnFuncs.createGroupTableFromListofUnitTypes(1, 4, {[1] = "Train"}, groupWaypoints)
    cpyGroupTable["units"][1]["wagons"][1] = locoType
    cpyGroupTable["units"][1]["wagons"][#cpyGroupTable["units"][1]["wagons"]] = locoType
    if #cpyGroupTable["units"][1]["wagons"] > 2 then
        for i = 2, #cpyGroupTable["units"][1]["wagons"]-1 do
            cpyGroupTable["units"][1]["wagons"][i] = locomotives["wagons"]
        end
    end
    coalition.addGroup(80+(2-coalitionId), 4, cpyGroupTable)
    DFS.status[coalitionId].spawns.train.name = cpyGroupTable["name"]
    env.info("Spawned train " .. DFS.status[coalitionId].spawns.train.name, false)
end
function dfc.depotActive(param)
    local depotActive = false
    for i=1, #DFS.status[param.coalitionId].spawns.fd do
        local depot = DFS.status[param.coalitionId].spawns.fd[i]
        if depot ~= nil then
            if depot.spawnZone == param.zone then depotActive = true end
        end
    end
    return depotActive
end
function DFS.depotActive(coalitionId, depotZoneNum)
    return dfc.depotActive({coalitionId = coalitionId, zone = depotZoneNum})
end

function dfc.missileboatLoop()
    local coalitionId = DFS.status.missileboatCoalition
    dfc.spawnMissileboat(coalitionId)
    DFS.status.missileboatCoalition = DFS.status.missileboatCoalition + 1
    if DFS.status.missileboatCoalition > 2 then
        DFS.status.missileboatCoalition = 1
    end
    timer.scheduleFunction(dfc.missileboatLoop, nil, timer.getTime() + DFS.status.missileboatInterval)
end
--BOMBERS AND CAP FUNCS
function dfc.bomberLoop()
    local coalitionId = DFS.status.bomberCoalition
    local targetNum = DFS.status.bomberTarget
    dfc.spawnBomber({coalitionId = coalitionId, targetNum = targetNum})
    DFS.status.bomberCoalition = DFS.status.bomberCoalition + 1
    if DFS.status.bomberCoalition > 2 then
        DFS.status.bomberCoalition = 1
        DFS.status.bomberTarget = DFS.status.bomberTarget + 1
        if DFS.status.bomberTarget > 2 then
            DFS.status.bomberTarget = 1
        end
    end
    timer.scheduleFunction(dfc.bomberLoop, nil, timer.getTime() + DFS.status.bomberInterval)
end
function dfc.airCargo()
    for c = 1,2 do
        if COALITIONSHIPPINGMETHODS == nil or (COALITIONSHIPPINGMETHODS and COALITIONSHIPPINGMETHODS[c].aircargo) then
            dfc.spawnAirCargo(c)
        end
    end
    timer.scheduleFunction(dfc.airCargo, nil, timer.getTime() + DFS.status.airCargoInterval)
end
--coalitionId, targetNum
function dfc.spawnMissileboat(coalitionId)
    local groupName = ''
    local enemyCoalition = 2
    if coalitionId == 2 then
        enemyCoalition = 1
    end
    if coalitionId == 1 then
        groupName = mist.cloneGroup('Red-MissileBoats', true).name
    elseif coalitionId == 2 then
        groupName = mist.cloneGroup('Blue-MissileBoats', true).name
    end
    trigger.action.outTextForCoalition(coalitionId, 'Friendly missile boats are entering the shipping area!', 15)
    trigger.action.outTextForCoalition(enemyCoalition, 'Enemy missile boats are entering the shipping area! Destroy them and protect our transports!', 15)
end
--coalitionId, groupName
function dfc.trackCargoPlane(param)
    local group = Group.getByName(param.groupName)
    if group ~= nil then
        local destinationZone = trigger.misc.getZone(DFS.spawnNames[param.coalitionId].cargoPlaneDeliver)
        if destinationZone then
            local destinationPoint = destinationZone.point
            local destinationRadius = destinationZone.radius
            local cargoPlane = group:getUnit(1)
            if cargoPlane then
                local planePoint = cargoPlane:getPoint()
                local distanceToDest = Utils.PointDistance(destinationPoint, planePoint)
                if distanceToDest < destinationRadius then
                    env.info(param.coalitionId .. " air cargo delivered.", false)
                    trigger.action.outTextForCoalition(param.coalitionId, "Air cargo delivered to rear depot!", 15, false)
                    local groupPct = group:getSize()/group:getInitialSize()
                    dfc.increaseRearSupply({coalitionId = param.coalitionId, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.FUEL] * groupPct), type = DFS.supplyType.FUEL})
                    dfc.increaseRearSupply({coalitionId = param.coalitionId, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.AMMO] * groupPct), type = DFS.supplyType.AMMO})
                    dfc.increaseRearSupply({coalitionId = param.coalitionId, amount = math.floor(DFS.status.shippingResupplyAmts[DFS.supplyType.EQUIPMENT] * groupPct), type = DFS.supplyType.EQUIPMENT})
                else
                    timer.scheduleFunction(dfc.trackCargoPlane, param, timer.getTime() + 2)
                end
            end
        end
    end
end
function dfc.spawnAirCargo(coalitionId)
    local groupName = mist.cloneGroup(DFS.groupNames[coalitionId].cargoplane, true).name
    dfc.trackCargoPlane({coalitionId = coalitionId, groupName = groupName})
end
--coalitionId, targetNum
function dfc.spawnBomber(param)
    local groupName = ''
    local enemyCoalition = 2
    if param.coalitionId == 2 then
        enemyCoalition = 1
    end
    if param.coalitionId == 1 then
        groupName = mist.cloneGroup('Red Bombers-' .. param.targetNum, true).name
        if DOUBLEBOMBERS then
            if param.targetNum == 1 then param.targetNum = 2 else param.targetNum = 1 end
            mist.cloneGroup('Red Bombers-' .. param.targetNum, true)
        end
    elseif param.coalitionId == 2 then
        groupName = mist.cloneGroup('Blue Bombers-' .. param.targetNum, true).name
        if DOUBLEBOMBERS then
            if param.targetNum == 1 then param.targetNum = 2 else param.targetNum = 1 end
            groupName = mist.cloneGroup('Blue Bombers-' .. param.targetNum, true).name
        end
    end
    trigger.action.outTextForCoalition(param.coalitionId, 'Friendly bomber flight enroute! Requesting escort!', 15)
    trigger.action.outTextForCoalition(enemyCoalition, 'Enemy bomber flight spotted! En route to our rear depots', 15)
    timer.scheduleFunction(dfc.despawnBomber, groupName, timer.getTime() + DFS.status.bomberInterval-20)
end
function dfc.despawnBomber(groupName)
    local bomberGroup = Group.getByName(groupName)
    if bomberGroup ~= nil then bomberGroup:destroy() end
end
function dfc.spawnFighter(coalitionId)
    local cloneGroupName = 'Red-CAP'
    if coalitionId == 2 then cloneGroupName = 'Blue-CAP' end
    local groupName = mist.cloneGroup(cloneGroupName, true).name
    DFS.status[coalitionId].lastFighterTime = timer:getTime()
    DFS.status[coalitionId].capGroup = groupName
    dfc.checkFighter({groupName = groupName, coalitionId = coalitionId, taking_off = true})
end
function dfc.checkFighter(param)
    local group = Group.getByName(param.groupName)
    if group ~= nil then
        if group:getSize() == 0 or group:getUnit(1) == nil or (group:getUnit(1):inAir() == false and not param.taking_off) then
            group:destroy()
            timer.scheduleFunction(dfc.spawnFighter, param.coalitionId, timer:getTime() + DFS.status.fighterInterval)
        else
            if param.taking_off and group:getUnit(1) and group:getUnit(1):inAir() then
                param.taking_off = false
            end
            timer.scheduleFunction(dfc.checkFighter, param, timer:getTime() + 30)
        end
    else
        timer.scheduleFunction(dfc.spawnFighter, param.coalitionId, timer:getTime() + DFS.status.fighterInterval)
    end
end
--ARTILLERY AND CAS FUNCS
function dfc.illuminate(point)
    if point then
        trigger.action.illuminationBomb({x=point.x, y = land.getHeight({x = point.x, y = point.z})+700, z = point.z}, 8000)
    end
end
function DFS.smokeGroup(groupName, smokeColor)
    local missionGroup = Group.getByName(groupName)
    if missionGroup then
        local missionUnit = missionGroup:getUnit(1)
        if missionUnit then
            local missionPos = missionUnit:getPoint()
            if missionPos then
                missionPos = Utils.VectorAdd(missionPos, Utils.ScalarMult(atmosphere.getWind(missionPos), 10 + math.random(5)))
                missionPos.y = land.getHeight({x = missionPos.x, y = missionPos.z})
                trigger.action.smoke(missionPos, smokeColor, groupName.."_smk")
                timer.scheduleFunction(trigger.action.effectSmokeStop, groupName.."_smk", timer:getTime()+295)
            end
        end
    end
end
function dfc.mainLoop()
    --check front health
    if MissionOver then
        return
    else
        dfc.checkArtHealth()
        dfc.checkFDHealth()
        dfc.checkRDHealth()
        dfc.checkDeployedGroups()
        dfc.newConvoyLoop()
        dfc.checkNoFlyZones()
        timer.scheduleFunction(dfc.mainLoop, nil, timer.getTime() + 10)
    end
end
function dfc.populateRespawnTemplate()
    for groupName, _ in pairs(RESPAWNGROUPS) do
        respawnGroupMapping[groupName] = groupName
    end
end
function dfc.respawnLoop()
    if PERSISTENTDEATH and SBLOCKER then
        SBLOCKER.run()
    end
    for groupName, respawnTime in pairs(RESPAWNGROUPS) do
        local checkgroup = Group.getByName(groupName)
        local groupDead = false
        if checkgroup then
            if checkgroup:getSize()/checkgroup:getInitialSize() <= 0.5 then
                groupDead = true
            end
        else
            groupDead = true
        end
        if groupDead then
            env.info("Respawn group " .. groupName .. " is dead, respawn time is " .. respawnTime, false)
            if not SBLOCKER then
                timer.scheduleFunction(dfc.respawnRespawnGroup, {groupName = groupName, respawnTime = respawnTime}, timer:getTime() + respawnTime)
                RESPAWNGROUPS[groupName] = nil
            elseif not SBLOCKER.blockedGroups[groupName] then
                env.info("blockedGroups: " .. Utils.dump(SBLOCKER.blockedGroups), false)
                timer.scheduleFunction(dfc.respawnRespawnGroup, {groupName = groupName, respawnTime = respawnTime}, timer:getTime() + respawnTime)
                RESPAWNGROUPS[groupName] = nil
            end
        end
    end
    timer.scheduleFunction(dfc.respawnLoop, nil, timer:getTime() + 10)
end
--groupName, respawnTime
function dfc.respawnRespawnGroup(param)
    local templateGroup = respawnGroupMapping[param.groupName]
    local newGroupName = nil
    if PERSISTENTDEATH then
        if not SBLOCKER.blockedGroups[param.groupName] then
            newGroupName = mist.respawnGroup(templateGroup, true).name
            if PERSISTENTDEATH[param.groupName] then
                if not SBLOCKER.originalGroups[param.groupName] then -- do not remove the original group name (needed for restart)
                    PERSISTENTDEATH[param.groupName] = nil
                    env.info("Respawn group " .. param.groupName .. " removed from persistent death groups", false)
                end
                PERSISTENTDEATH[newGroupName] = true
                env.info("Respawn group " .. newGroupName .. " added to persistent death groups", false)
            end
        end
        env.info("blocking this respawn as the group has been entirely destoyed", false)
    else
        newGroupName = mist.respawnGroup(templateGroup, true).name
        local carrier = dfc.getRespawnGroupIsCarrier(templateGroup)
        if carrier then
            timer.scheduleFunction(DSM.setupAirbaseByName, carrier, timer:getTime() + 10)
        end
        if PROSECUTORS and PROSECUTORS[newGroupName] then
            TASWC.addProsecutor(PROSECUTORS[newGroupName].coalition, newGroupName, PROSECUTORS[newGroupName].engagementTypes)
        end
        if PATROLS and PATROLS[newGroupName] then
            TASWC.addPatrol(PATROLS[newGroupName].coalition, newGroupName, PATROLS[newGroupName].searchRange, PATROLS[newGroupName].sonarEnabled, PATROLS[newGroupName].sonarRange)
        end
    end
end
function dfc.getRespawnGroupIsCarrier(groupName)
    for c = 1,2 do
        for name, _ in pairs(Carriers[c]) do
            if string.find(name, groupName) then
                return name
            end
        end
    end
    return false
end
function dfc.checkNoFlyZones()
    dfc.checkNoFlyZone(1)
    dfc.checkNoFlyZone(2)
end
function dfc.checkNoFlyZone(coalitionId)
    local zone = trigger.misc.getZone('No Fly Zone Red')
    local findCoalition = 2
    if coalitionId == 2 then
        zone = trigger.misc.getZone('No Fly Zone Blue')
        findCoalition = 1
    end
    local units = {}
    local volS = {
        id = world.VolumeType.SPHERE,
        params = {
            point = zone.point,
            radius = zone.radius
        }
    }
    local ifFound = function(foundItem, val)
        if foundItem:getCoalition() == findCoalition then
            units[#units + 1] = foundItem:getName()
        end
        return true
    end
    world.searchObjects(Object.Category.UNIT, volS, ifFound)
    for i = 1, #units do
        local unit = Unit.getByName(units[i])
        if unit ~= nil then
            local unitPoint = unit:getPoint()
            if unitPoint ~= nil then
                trigger.action.explosion(unitPoint, 50)
            end
        end
    end
end
function dfc.unitMustDie(unitPoint, protectionPoint)
    local mustDie = false
    if unitPoint.y < DFS.status.noFlyCeiling and (Utils.PointDistance(unitPoint, protectionPoint) < DFS.status.noFlyPointDist ) then
        mustDie = true
    end
    return mustDie
end
function dfc.drawSupplyMarks()
    if DrawingTools then
       for a = 1,2 do
            for i = 1, 4 do
                local pickupZone = trigger.misc.getZone(DFS.pickUpZones[a][i])
                if pickupZone then
                    local pickupPoint = pickupZone.point
                    DrawingTools.drawPackage(pickupPoint, 1, true, a)
                end
            end
            for i = 1, DFS.status.fdSpawnTotal do
                local fdZone = trigger.misc.getZone(DFS.spawnNames[a].depot..i)
                if fdZone then
                    local fdPoint = fdZone.point
                    DrawingTools.drawPackage(fdPoint, 1, false, a)
                end
            end
            for i = 1, DFS.status.rdSpawnTotal do
                local rdZone = trigger.misc.getZone(DFS.spawnNames[a].reardepot .. "1-" ..i)
                if rdZone then
                    local rdPoint = rdZone.point
                    DrawingTools.drawPackage(rdPoint, 1, false, a)
                end
            end
       end
    end
end
--type, groupName
function dfc.spawnSupply(param)
    local transporterGroup = Group.getByName(param.groupName)
    if transporterGroup then
        local transporterUnit = transporterGroup:getUnit(1)
        local transporterCoalition = transporterUnit:getCoalition()
        if transporterUnit then
            local pickupLocation = transporterUnit:getPoint()
            local pickUpZone = dfc.findPickupZone(pickupLocation, transporterCoalition)
            if pickUpZone then
                local frontPickup = string.find(pickUpZone, "FrontDepot")
                local piratePickup = string.find(pickUpZone, 'Pirate')
                local canSpawnCargo = dfc.canSpawnCargo(param.type, transporterCoalition, frontPickup, param.modifier, piratePickup)
                local seaPickup = false
                local hubPickup = false
                if string.find(pickUpZone, 'Sea') or string.find(pickUpZone, 'Hub') then
                    seaPickup = true
                    if string.find(pickUpZone, 'Hub') then
                        hubPickup = true
                    end
                end
                if seaPickup or canSpawnCargo then
                    local pickupPoint = trigger.misc.getZone(pickUpZone).point
                    if frontPickup then
                        pickupPoint.x = pickupPoint.x + 20
                        pickupPoint.z = pickupPoint.z + 20
                    end
                    local cargo = dfc.spawnStatic(param.type, pickupPoint, transporterUnit:getCountry(), param.modifier)
                    if piratePickup then
                        local decreaseType = param.type
                        if param.type == DFS.supplyType.GUN then decreaseType = DFS.supplyType.EQUIPMENT end
                        dfc.decreasePirateSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                    elseif not seaPickup and not frontPickup then
                        local decreaseType = param.type
                        if param.type == DFS.supplyType.GUN then decreaseType = DFS.supplyType.EQUIPMENT end
                        dfc.decreaseRearSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                    elseif frontPickup then
                        local decreaseType = param.type
                        if param.type == DFS.supplyType.GUN then decreaseType = DFS.supplyType.EQUIPMENT end
                        dfc.decreaseFrontSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                    end
                    dfc.trackCargo({coalition = transporterCoalition, cargo = cargo, supplyType = param.type, spawnTime = timer:getTime(), seaPickup = seaPickup, hubPickup = hubPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), isSlung = true, modifier = param.modifier, groupName = param.groupName, successfulDeployChecks = 0})
                    if SBS then
                        SBS.watchCargo({coalition = param.coalition, cargo = cargo, supplyType = param.type, spawnTime = timer:getTime(), seaPickup = param.seaPickup, frontPickup = param.frontPickup, groupId = param.groupId, isSlung = nil, modifier = "small", groupName = param.groupName, successfulDeployChecks = 0})
                    end
                else
                    trigger.action.outTextForGroup(transporterGroup:getID(), "This depot does not have enough " .. DFS.supplyNames[param.type].. " to create a crate!", 5, false)
                    if frontPickup then
                        trigger.action.outTextForGroup(transporterGroup:getID(), "Front depots only allow pickup for ammo and artillery.", 10, false)
                    end
                end
            else
                trigger.action.outTextForGroup(transporterGroup:getID(), "You are not close enough to a supply pickup location!", 5, false)
            end
        end
    end
end
-- spawn multiple of the same cargo
function dfc.spawnMultipleSupply(param)
    local count = param.count or 3 -- this should NOT be called without a count but just in case some crazy fella gets a little too wild this should help them not RUIN my afternoon (i hope, lol)
    if count < 1 then return end
    for i = 1, count do
        timer.scheduleFunction(dfc.spawnSupply, {type = param.type, groupName = param.groupName, modifier = param.modifier}, timer:getTime() + (i * 0.2))
    end
end
--vehicleType, groupName
function dfc.spawnVehicle(param)
    local transporterGroup = Group.getByName(param.groupName)
    if transporterGroup then
        local transporterUnit = transporterGroup:getUnit(1)
        local transporterCoalition = transporterUnit:getCoalition()
        if transporterUnit then
            local pickupLocation = transporterUnit:getPoint()
            local pickUpZone = dfc.findPickupZone(pickupLocation, transporterCoalition)
            if pickUpZone then
                local frontPickup = string.find(pickUpZone, "FrontDepot")
                local piratePickup = string.find(pickUpZone, 'Pirate')
                local canSpawnCargo = dfc.canSpawnCargo(DFS.supplyType.EQUIPMENT, transporterCoalition, frontPickup, param.modifier, piratePickup)
                local seaPickup = false
                    if string.find(pickUpZone, 'Sea') or string.find(pickUpZone, 'Hub') then
                        seaPickup = true
                    end
                if seaPickup or canSpawnCargo then
                    local pickupPoint = trigger.misc.getZone(pickUpZone).point
                    if frontPickup then
                        pickupPoint.x = pickupPoint.x + 20
                        pickupPoint.z = pickupPoint.z + 20
                    end
                    local spawnPoints = {}
                    spawnPoints[1] = pickupPoint
                    local groups = {
                        [1] = {type = param.vehicleType, point = spawnPoints[1]}
                    }
                    FirebaseGroups.spawnCustomGroupDisperse(pickupPoint, groups, transporterCoalition, 0)
                    if piratePickup then
                        dfc.decreasePirateSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT][param.modifier]), type = DFS.supplyType.EQUIPMENT})
                    elseif not seaPickup and not frontPickup then
                        dfc.decreaseRearSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT][param.modifier]), type = DFS.supplyType.EQUIPMENT})
                    elseif frontPickup then
                        dfc.decreaseFrontSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT][param.modifier]), type = DFS.supplyType.EQUIPMENT})
                    end
                else
                    trigger.action.outTextForGroup(transporterGroup:getID(), "This depot does not have enough " .. DFS.supplyNames[DFS.supplyType.EQUIPMENT].. " to create a vehicle!", 5, false)
                    if frontPickup then
                        trigger.action.outTextForGroup(transporterGroup:getID(), "Front depots only allow pickup for ammo and artillery.", 10, false)
                    end
                end
            else
                trigger.action.outTextForGroup(transporterGroup:getID(), "You are not close enough to a supply pickup location!", 5, false)
            end
        end
    end
end
--type, groupName
function dfc.loadInternalCargo(param)
    local transporterGroup = Group.getByName(param.groupName)
    if transporterGroup then
        local transporterUnit = transporterGroup:getUnit(1)
        local transporterCoalition = transporterUnit:getCoalition()
        local transporterTable = DFS.helos[param.groupName]
        if transporterUnit and transporterTable then
            if transporterTable.cargo.volumeUsed + DFS.cargoVolumes[param.type] <= DFS.heloCapacities[transporterUnit:getTypeName()].volume and DFS.heloCapacities[transporterUnit:getTypeName()].types[DFS.supplyNames[param.type]] and dfc.canLoad(transporterCoalition, transporterUnit, param.type == DFS.supplyType.MORTAR_SQUAD) then
                local pickupLocation = transporterUnit:getPoint()
                local pickUpZone = dfc.findPickupZone(pickupLocation, transporterCoalition)
                if pickUpZone then
                    local frontPickup = string.find(pickUpZone, "FrontDepot")
                    local piratePickup = string.find(pickUpZone, 'Pirate')
                    local canSpawnCargo = dfc.canSpawnCargo(param.type, transporterCoalition, frontPickup, param.modifier, piratePickup)
                    local seaPickup = false
                    if string.find(pickUpZone, 'Sea') or string.find(pickUpZone, 'Hub') then
                        seaPickup = true
                    end
                    if seaPickup or canSpawnCargo then
                        transporterTable.cargo.cargoType = param.type
                        transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed + DFS.cargoVolumes[param.type] --todo: make table for volume lookup
                        transporterTable.addedMass = transporterTable.addedMass + DFS.cargoMasses[param.type]
                        trigger.action.setUnitInternalCargo(transporterUnit:getName(), transporterTable.addedMass)
                        if transporterTable.cargo.manifest == nil then
                            transporterTable.cargo.manifest = {}
                        end
                        table.insert(transporterTable.cargo.manifest, param.type)
                        local menuForDrop = transporterTable.dropMenu
                        if dfc.isTroops(param.type) then menuForDrop = transporterTable.troopsMenu end
                        if param.type == DFS.supplyType.SF then
                            if not troopTutoriald[param.groupName] then
                                trigger.action.outTextForGroup(transporterGroup:getID(), "You have loaded a SOF squad.\nWhen unloaded, SOF squads move to the closest Battle Position within 3km.\nTo send them to a specific point, place a map marker on the F10 map with the text 'SOF'.\nYou must unload them within 6km of this point for it to work.", 30, false)
                                troopTutoriald[param.groupName] = true
                            end
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Begin Fast Rope (60s)", {}, FR.ropeLoop, {groupName = param.groupName, startTime = 0})
                        end
                        if param.type == DFS.supplyType.RECON then
                            if not troopTutoriald[param.groupName] then
                                trigger.action.outTextForGroup(transporterGroup:getID(), "You have loaded a Recon squad.\nRecon squads move to the closest ENEMY Battle Position within 18km, then return to where you unloaded them.\nWhile traveling, recon troops mark every spotted enemy on the map with a + icon.\nRecon troop communicate on the CAS frequency, but do not create smoke or radio markers.\nTo send them to a specific point place a map marker on the F10 map with the text 'RECON'.\nYou must unload them within 18km of this point for it to work.\nRecon troops will not be engaged by the enemy but they are not invulnerable.", 30, false)
                                troopTutoriald[param.groupName] = true
                            end
                        end
                        if param.type == DFS.supplyType.JTAC then
                            if not troopTutoriald[param.groupName] then
                                trigger.action.outTextForGroup(transporterGroup:getID(), "You have loaded a JTAC.\nTo send them to a specific point place a map marker on the F10 map with the text 'JTAC'.\nYou must unload them within 6km of this point for it to work.", 30, false)
                                troopTutoriald[param.groupName] = true
                            end
                        end
                        missionCommands.addCommandForGroup(transporterGroup:getID(), "Drop " .. DFS.supplyNames[param.type], menuForDrop, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = param.type, country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Drop " .. DFS.supplyNames[param.type], carrierTypeName = param.carrierTypeName})
                        if transporterTable.cargo.carrying == false then
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = "ALL", country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Unload All Troops", carrierTypeName = param.carrierTypeName})
                        else
                            missionCommands.removeItemForGroup(transporterGroup:getID(), {[1] = "Unload All Troops"})
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = "ALL", country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Unload All Troops", carrierTypeName = param.carrierTypeName})
                        end
                        transporterTable.cargo.carrying = true
                        local decreaseType = param.type
                        if param.type == DFS.supplyType.GUN then decreaseType = DFS.supplyType.EQUIPMENT end
                        if dfc.isTroops(param.type) then decreaseType = DFS.supplyType.EQUIPMENT end
                        if piratePickup then
                            dfc.decreasePirateSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                        elseif not seaPickup and not frontPickup then
                            dfc.decreaseRearSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                        elseif frontPickup then
                            dfc.decreaseFrontSupply({coalitionId = transporterCoalition,  amount = (DFS.status.playerResupplyAmts[param.type][param.modifier]), type = decreaseType})
                        end
                        trigger.action.outTextForGroup(transporterGroup:getID(), "Loaded " .. DFS.supplyNames[param.type],5, false)
                    else
                        trigger.action.outTextForGroup(transporterGroup:getID(), "This depot does not have enough " .. DFS.supplyNames[param.type].. " to create a crate!", 5, false)
                        if frontPickup then
                            trigger.action.outTextForGroup(transporterGroup:getID(), "Front depots only allow pickup for ammo, troops, and artillery.", 10, false)
                        end
                    end
                else
                    if param.type == DFS.supplyType.MORTAR_SQUAD then
                        local closestFbIdx = Firebases.getClosestFirebase(pickupLocation, transporterCoalition)
                        if closestFbIdx ~= -1 then
                            local closestFb = Firebases[closestFbIdx]
                            if closestFb and closestFb.fbType == "MORTAR" then
                                if Utils.PointDistance(pickupLocation, closestFb.positions.location) < 200 then
                                    if #closestFb.contents.groups > 0 then
                                        dfc.reloadMortarBase(transporterGroup:getName(), closestFbIdx, transporterCoalition)
                                    else
                                        trigger.action.outTextForGroup(transporterGroup:getID(), "This base has no units to load!", 5, false)
                                    end
                                else
                                    trigger.action.outTextForGroup(transporterGroup:getID(), "No mortar team in range to pick up!", 5, false)
                                end
                            end
                        end
                    elseif param.type == DFS.supplyType.SF then
                        transporterTable.cargo.cargoType = param.type
                        transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed + DFS.cargoVolumes[param.type] --todo: make table for volume lookup
                        transporterTable.addedMass = transporterTable.addedMass + DFS.cargoMasses[param.type]
                        trigger.action.setUnitInternalCargo(transporterUnit:getName(), transporterTable.addedMass)
                        if transporterTable.cargo.manifest == nil then
                            transporterTable.cargo.manifest = {}
                        end
                        table.insert(transporterTable.cargo.manifest, param.type)
                        local menuForDrop = transporterTable.dropMenu
                        if dfc.isTroops(param.type) then menuForDrop = transporterTable.troopsMenu end
                        if param.type == DFS.supplyType.SF then
                            if not troopTutoriald[param.groupName] then
                                trigger.action.outTextForGroup(transporterGroup:getID(), "You have loaded a SOF squad.\nWhen unloaded, SOF squads move to the closest Battle Position within 3km.\nTo send them to a specific point, place a map marker on the F10 map with the text 'SOF'.\nYou must unload them within 6km of this point for it to work.", 30, false)
                                troopTutoriald[param.groupName] = true
                            end
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Begin Fast Rope (60s)", {}, FR.ropeLoop, {groupName = param.groupName, startTime = 0})
                        end
                        missionCommands.addCommandForGroup(transporterGroup:getID(), "Drop " .. DFS.supplyNames[param.type], menuForDrop, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = param.type, country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Drop " .. DFS.supplyNames[param.type], carrierTypeName = param.carrierTypeName})
                        if transporterTable.cargo.carrying == false then
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = "ALL", country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Unload All Troops", carrierTypeName = param.carrierTypeName})
                        else
                            missionCommands.removeItemForGroup(transporterGroup:getID(), {[1] = "Unload All Troops"})
                            missionCommands.addCommandForGroup(transporterGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupLocation.x + 6, y = pickupLocation.y, z = pickupLocation.z + 6}, groupName = param.groupName, type = "ALL", country = transporterUnit:getCountry(), seaPickup = seaPickup, frontPickup = frontPickup, groupId = transporterGroup:getID(), coalition = transporterCoalition, removeCommand = "Unload All Troops", carrierTypeName = param.carrierTypeName})
                        end
                        transporterTable.cargo.carrying = true
                        trigger.action.outTextForGroup(transporterGroup:getID(), "Loaded " .. DFS.supplyNames[param.type],5, false)

                    else
                        trigger.action.outTextForGroup(transporterGroup:getID(), "You are not close enough to a pickup zone to load cargo!", 5, false)
                    end
                end
            elseif DFS.heloCapacities[transporterUnit:getTypeName()].types[DFS.supplyNames[param.type]] == nil then
                trigger.action.outTextForGroup(transporterGroup:getID(), "This helicopter cannot carry " .. DFS.supplyNames[param.type].." internally!", 5, false)
            elseif transporterTable.cargo.volumeUsed + DFS.cargoVolumes[param.type] > DFS.heloCapacities[transporterUnit:getTypeName()].volume then
                trigger.action.outTextForGroup(transporterGroup:getID(), "Cannot fit any more internal cargo!", 5, false)
            end
        end
    end
end
function dfc.loadInternalCargoMultiples(param)
    local count = param.count or 3 -- this should NOT be called without a count but just in case some crazy fella gets a little too wild this should help them not RUIN my afternoon (i hope, lol)
    if count < 1 then return end
    for i = 1, count do
        dfc.loadInternalCargo({type = param.type, groupName = param.groupName, modifier = param.modifier})
    end
end
function dfc.unloadInternalCargo(param)
    local transporterGroup = Group.getByName(param.groupName)
    if transporterGroup then
        local transporterUnit = transporterGroup:getUnit(1)
        if dfc.landed(param.groupName) and transporterUnit and transporterUnit:getPoint() then
            local unloadPoint = transporterUnit:getPoint()
            unloadPoint.x = unloadPoint.x + 8
            unloadPoint.z = unloadPoint.z + 9
            local transporterTable = DFS.helos[param.groupName]
            if param.type == "ALL" then
                local manifestCopy = Utils.deepcopy(transporterTable.cargo.manifest)
                for i = 1, #manifestCopy do
                    if dfc.isTroops(manifestCopy[i]) then
                        dfc.unloadInternalCargo({groupName = param.groupName, type = manifestCopy[i], country = transporterUnit:getCountry(), seaPickup = param.seaPickup, frontPickup = param.frontPickup, groupId = transporterGroup:getID(), coalition = param.coalition, removeCommand = "Drop " ..  DFS.supplyNames[manifestCopy[i]]})
                    end
                end
                if param.removeCommand == "Unload All Troops" then
                    missionCommands.removeItemForGroup(param.groupId, {[1] = param.removeCommand})
                else
                    missionCommands.removeItemForGroup(param.groupId, {[1] = "Cargo and Troop Transport", [2] = "Troop Transportation", [3] = param.removeCommand})
                end
            else
                transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed - DFS.cargoVolumes[param.type]
                for i = 1, #transporterTable.cargo.manifest do
                    if transporterTable.cargo.manifest[i] == param.type then
                        table.remove(transporterTable.cargo.manifest, i)
                        break
                    end
                end
                if transporterTable.cargo.volumeUsed < 0 then transporterTable.cargo.volumeUsed = 0 end
                transporterTable.addedMass = transporterTable.addedMass - DFS.cargoMasses[param.type]
                if transporterTable.addedMass < 0 then transporterTable.addedMass = 0 end
                trigger.action.setUnitInternalCargo(transporterUnit:getName(), transporterTable.addedMass)
                if dfc.isTroops(param.type) then
                    dfc.troopUnload(param.groupName, param.type, param.ammo)
                else
                    local cargo = dfc.spawnStatic(param.type, unloadPoint, param.country, "small")
                    dfc.trackCargo({coalition = param.coalition, cargo = cargo, supplyType = param.type, spawnTime = timer:getTime(), seaPickup = param.seaPickup, hubPickup = param.hubPickup, frontPickup = param.frontPickup, groupId = param.groupId, isSlung = nil, modifier = "small", groupName = param.groupName, successfulDeployChecks = 0})
                end
                local secondLevel = "Virtual Cargo"
                if dfc.isTroops(param.type) then
                    secondLevel = "Troop Transportation"
                end
                if param.removeCommand == "Unload All Troops" then
                    missionCommands.removeItemForGroup(param.groupId, {[1] = param.removeCommand})
                else
                    missionCommands.removeItemForGroup(param.groupId, {[1] = "Cargo and Troop Transport", [2] = "Troop Transportation", [3] = param.removeCommand})
                end
                if param.type == DFS.supplyType.SF then
                    missionCommands.removeItemForGroup(param.groupId, {[1] = "Begin Fast Rope (60s)"})
                end
            end
        end
    end
end

--groupName
function dfc.loadNearestTroops(param)
    local pickupGroup = Group.getByName(param.groupName)
    if pickupGroup then
        local transporterTable = DFS.helos[param.groupName]
        local pickupCoalition = pickupGroup:getCoalition()
        local pickupUnit = pickupGroup:getUnit(1)
        if transporterTable and pickupUnit then
            local pickupPoint = pickupUnit:getPoint()
            if pickupPoint then
                local troops = DFS.deployedGroups[pickupCoalition]
                local closestGroup = nil
                local closestGroupDistance = -1
                for k,v in pairs(troops) do
                    local troopGroup = v
                    if troopGroup then
                        local troopPoint = troopGroup.point
                        local pickupDistance = Utils.PointDistance(pickupPoint, troopPoint)
                        if pickupDistance < 500 then
                            if pickupDistance < closestGroupDistance or closestGroupDistance == -1 then
                                closestGroup = k
                                closestGroupDistance = pickupDistance
                            end
                        end
                    end
                end
                if closestGroup ~= nil then
                    local pickupTroop = troops[closestGroup]
                    if pickupTroop then
                        local pickupTroopGroup = Group.getByName(pickupTroop.groupName)
                        if pickupTroopGroup then
                            local pickupTroopType = pickupTroop.type
                            if DFS.heloCapacities[pickupUnit:getTypeName()].types[DFS.supplyNames[pickupTroopType]] == nil then
                                trigger.action.outTextForGroup(pickupGroup:getID(), "This helicopter cannot carry " .. DFS.supplyNames[pickupTroopType].." internally!", 5, false)
                            elseif transporterTable.cargo.volumeUsed + DFS.cargoVolumes[pickupTroopType] > DFS.heloCapacities[pickupUnit:getTypeName()].volume then
                                trigger.action.outTextForGroup(pickupGroup:getID(), "Cannot fit any more internal cargo!", 5, false)
                            else
                                local menuForDrop = transporterTable.troopsMenu
                                if pickupTroopType == DFS.supplyType.SF then
                                    missionCommands.addCommandForGroup(pickupGroup:getID(), "Begin Fast Rope (60s)", {}, FR.ropeLoop, {groupName = param.groupName, startTime = 0})
                                end
                                missionCommands.addCommandForGroup(pickupGroup:getID(), "Drop " .. DFS.supplyNames[pickupTroopType], menuForDrop, dfc.unloadInternalCargo, {point = {x = pickupPoint.x + 6, y = pickupPoint.y, z = pickupPoint.z + 6}, groupName = param.groupName, type = pickupTroopType, country = pickupUnit:getCountry(), seaPickup = false, frontPickup = false, groupId = pickupGroup:getID(), coalition = pickupCoalition, removeCommand = "Drop " .. DFS.supplyNames[pickupTroopType]})
                                if transporterTable.cargo.carrying == false then
                                    missionCommands.addCommandForGroup(pickupGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupPoint.x + 6, y = pickupPoint.y, z = pickupPoint.z + 6}, groupName = param.groupName, type = "ALL", country = pickupUnit:getCountry(), seaPickup = false, frontPickup = false, groupId = pickupGroup:getID(), coalition = pickupCoalition, removeCommand = "Unload All Troops"})
                                else
                                    missionCommands.removeItemForGroup(pickupGroup:getID(), {[1] = "Unload All Troops"})
                                    missionCommands.addCommandForGroup(pickupGroup:getID(), "Unload All Troops", transporterTable.dropMenu, dfc.unloadInternalCargo, {point = {x = pickupPoint.x + 6, y = pickupPoint.y, z = pickupPoint.z + 6}, groupName = param.groupName, type = "ALL", country = pickupUnit:getCountry(), seaPickup = false, frontPickup = false, groupId = pickupGroup:getID(), coalition = pickupCoalition, removeCommand = "Unload All Troops"})
                                end
                                transporterTable.cargo.carrying = true
                                transporterTable.cargo.cargoType = pickupTroopType
                                transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed + DFS.cargoVolumes[pickupTroopType] --todo: make table for volume lookup
                                transporterTable.addedMass = transporterTable.addedMass + DFS.cargoMasses[pickupTroopType]
                                trigger.action.setUnitInternalCargo(pickupUnit:getName(), transporterTable.addedMass)
                                if transporterTable.cargo.manifest == nil then
                                    transporterTable.cargo.manifest = {}
                                end
                                table.insert(transporterTable.cargo.manifest, pickupTroopType)
                                pickupTroopGroup:destroy()
                                trigger.action.outTextForGroup(pickupGroup:getID(), "Loaded " .. DFS.supplyNames[pickupTroopType],5, false)
                            end
                        else
                            trigger.action.outTextForGroup(pickupGroup:getID(), "The group you're trying to load is DEAD",5, false)
                        end
                    end
                else
                    trigger.action.outTextForGroup(pickupGroup:getID(), "No friendly groups in pickup range! (500m)",5, false)
                end
            end
        end
    end
end
function dfc.isTroops(supplyType)
    return DFS.troopSupplyTypes[supplyType]
end
function dfc.internalCargoStatus(groupName)
    local statusGroup = Group.getByName(groupName)
    if statusGroup then
        local groupId = statusGroup:getID()
        local cargoTable = DFS.helos[groupName]
        if cargoTable then
            trigger.action.outTextForGroup(groupId, "Carrying " .. cargoTable.addedMass .. " kg\nUsing " .. math.floor((cargoTable.cargo.volumeUsed/DFS.heloCapacities[cargoTable.typeName].volume)*100) .."% capacity", 15)
        else
            --trigger.action.outTextForGroup(groupId, "This should not happen. Ping EatLeadCobra on the WWX discord please", 30)
        end
    end
end
function DFS.troopUnloadExternal(droppingGroupName, troopType, ammo)
    local transporterGroup = Group.getByName(droppingGroupName)
    if transporterGroup then
        local transporterUnit = transporterGroup:getUnit(1)
        if transporterUnit then
            local transporterTable = DFS.helos[droppingGroupName]
            transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed - DFS.cargoVolumes[troopType]
            for i = 1, #transporterTable.cargo.manifest do
                if transporterTable.cargo.manifest[i] == troopType then
                    table.remove(transporterTable.cargo.manifest, i)
                    break
                end
            end
            if transporterTable.cargo.volumeUsed < 0 then transporterTable.cargo.volumeUsed = 0 end
            transporterTable.addedMass = transporterTable.addedMass - DFS.cargoMasses[troopType]
            if transporterTable.addedMass < 0 then transporterTable.addedMass = 0 end
            trigger.action.setUnitInternalCargo(transporterUnit:getName(), transporterTable.addedMass)
            missionCommands.removeItemForGroup(transporterGroup:getID(), {[1] = "Cargo and Troop Transport", [2] = "Troop Transportation", [3] = "Drop " .. DFS.supplyNames[troopType]})
            dfc.troopUnload(droppingGroupName, troopType, ammo)
        end
    end
end
function dfc.troopUnloadDirect(param)
    dfc.troopUnload(param.droppingGroupName, param.troopType, nil, param.c130, true)
    local transporterGroup = Group.getByName(param.droppingGroupName)
    if transporterGroup and not troopTutoriald[param.droppingGroupName] then
        trigger.action.outTextForGroup(transporterGroup:getID(), "You have spawned an airborne infantry squad.\nWhen dropped, these squads move to the closest Battle Position within 3km.\nTo send them to a specific point, place a map marker on the F10 map AFTER LOADING with the text 'SOF'.\nYou must unload them within 6km of this point for it to work.", 30, false)
        troopTutoriald[param.droppingGroupName] = true
    end
end
function dfc.troopUnload(droppingGroupName, troopType, ammo, paratroopers, proximityOverride)
    local droppingGroup = Group.getByName(droppingGroupName)
    if droppingGroup then
        local droppingUnit = droppingGroup:getUnit(1)
        if droppingUnit then
            local droppingPos = droppingUnit:getPosition()
            local droppingPoint = droppingUnit:getPoint()
            if droppingPos and droppingPoint then
                local droppingPlayerName  = droppingUnit:getPlayerName()
                local heading = math.atan2(droppingPos.x.z, droppingPos.x.x)
                if heading < 0 then heading = heading + (2 * math.pi) end
                local closestDepot = dfc.findClosestDepot(droppingPoint, droppingGroup:getCoalition())
                local pickupZone = dfc.findPickupZone(droppingPoint, droppingGroup:getCoalition())
                if (closestDepot and closestDepot.distance < 150 or pickupZone) and not proximityOverride then
                    trigger.action.outTextForGroup(droppingGroup:getID(), "Troops returned.", 6, false)
                    local piratePickup = false
                    if pickupZone and string.find(pickupZone, 'Pirate') then
                        piratePickup = true
                    end
                    local deliverRearDepot = false
                    if closestDepot and closestDepot.isRear then
                        deliverRearDepot = true
                    end
                    dfc.deliverToDepot(deliverRearDepot, droppingGroup:getCoalition(), DFS.supplyType.SF, "small", piratePickup)
                else
                    if troopType == DFS.supplyType.MORTAR_SQUAD then
                        Firebases.deploy(droppingGroupName, "MORTAR", ammo)
                    elseif troopType == DFS.supplyType.SF then
                        local isWater = land.getSurfaceType({x = droppingPoint.x, y = droppingPoint.z})
                        local spawnPoints = {}
                            spawnPoints[1] = Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, 0.1), 20))
                            spawnPoints[2] = Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, 0.2), 20 + math.random(1,3)))
                            local platoonTable = {
                                [1] = "Paratrooper RPG-16",
                                [2] = "Paratrooper AKS-74",
                                [3] = "Paratrooper AKS-74",
                                [4] = "Soldier M249",
                                [5] = "Paratrooper AKS-74",
                                [6] = "Paratrooper AKS-74",
                            }
                            if CoalitionAirborne then
                                platoonTable = CoalitionAirborne[droppingUnit:getCoalition()]
                            end
                            if paratroopers then
                                local paraplatoonTable = {
                                    [1] = platoonTable[1],
                                    [2] = platoonTable[2],
                                    [3] = platoonTable[3],
                                    [4] = platoonTable[4],
                                    [5] = platoonTable[5],
                                    [6] = platoonTable[6],
                                    [7] = platoonTable[1],
                                    [8] = platoonTable[2],
                                    [9] = platoonTable[3],
                                    [10] = platoonTable[4],
                                    [11] = platoonTable[5],
                                    [12] = platoonTable[6],
                                    [13] = platoonTable[1],
                                    [14] = platoonTable[2],
                                    [15] = platoonTable[3],
                                    [16] = platoonTable[4],
                                    [17] = platoonTable[5],
                                    [18] = platoonTable[6],
                                }
                                platoonTable = paraplatoonTable
                            end
                            local newCpy = Company.newCustomPlt(droppingGroup:getCoalition(), true, platoonTable, false, false, false, nil, false, true, "INF")
                            local sfGroup = nil
                            if newCpy then
                                newCpy:setWaypoints({spawnPoints[1], spawnPoints[2]}, -1, 12)
                                newCpy:spawn()
                                sfGroup = newCpy.groupName
                                newCpy.droppingPlayerName = droppingPlayerName
                                newCpy.droppingGroupID = droppingGroup:getID()
                                --timer.scheduleFunction(dfc.embarkSet, sfGroup, timer:getTime() + 1)
                            end
                        if sfGroup then
                            if (isWater == 2 or isWater == 3) then
                                dfc.hvbss(sfGroup, droppingPoint, droppingGroup:getCoalition(), droppingGroup:getID(), droppingPlayerName)
                            else
                                DFS.deployedGroups[droppingGroup:getCoalition()][sfGroup] = {groupName = sfGroup, type = troopType, point = droppingPoint, cpyId = newCpy.id}
                            end
                        end
                    elseif troopType == "TRUCK" then
                        local spawnPoints = {}
                        spawnPoints[1] = Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, -0.9), 11))
                        local groups = {
                            [1] = {type = "TRUCK", point = spawnPoints[1]},
                        }
                        local truckGroup = FirebaseGroups.spawnCustomGroup(droppingPoint, groups, droppingGroup:getCoalition(), heading)
                        timer.scheduleFunction(dfc.destroyGroup, truckGroup, timer:getTime() + 135)
                    elseif troopType ==  DFS.supplyType.RECON then
                        local spawnPoints = {}
                        spawnPoints[1] = Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, 0.1), 20))
                        spawnPoints[2] = Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, 0.2), 20 + math.random(1,3)))
                        local platoonTable = {
                            [1] = "Soldier M4 GRG",
                            [2] = "Soldier M4 GRG",
                        }
                        local newCpy = Company.newCustomPlt(droppingGroup:getCoalition(), true, platoonTable, false, false, false, nil, false, true, "RECON", droppingPoint)
                        local reconGroup = nil
                        if newCpy then
                            newCpy:setWaypoints({spawnPoints[1], spawnPoints[2]}, -1, 12)
                            newCpy:spawn()
                            reconGroup = newCpy.groupName
                            newCpy.droppingPlayerName = droppingPlayerName
                            newCpy.droppingGroupID = droppingGroup:getID()
                            timer.scheduleFunction(DFS.reconSetup, reconGroup, timer:getTime() + 1)
                            DFS.deployedGroups[droppingGroup:getCoalition()][reconGroup] = {groupName = reconGroup, type = troopType, point = droppingPoint, cpyId = newCpy.id}
                        end
                    elseif troopType == DFS.supplyType.JTAC then
                        local jtacCpy = JTAC.spawnJtacAtPoint(Utils.VectorAdd(droppingPoint, Utils.ScalarMult(Utils.RotateVector(droppingPos.x, 0.1), 20)), droppingGroup:getCoalition(), true)
                        jtacCpy.droppingPlayerName = droppingPlayerName
                        jtacCpy.droppingGroupID = droppingGroup:getID()
                        timer.scheduleFunction(DFS.jtacSetup, jtacCpy.groupName, timer:getTime() + 1)
                    end
                end
            end
        end
    end
end
function dfc.embarkSet(groupName)
    local group = Group.getByName(groupName)
    if group then
        local groupController = group:getController()
        if groupController then
            local leadUnit = group:getUnit(1)
            if leadUnit then
               local leadUnitPoint = leadUnit:getPoint()
               if leadUnitPoint then
                    local EmbarkToTransport = {
                            id = "EmbarkToTransport",
                            params = {
                            x = leadUnitPoint.x,
                            y = leadUnitPoint.z,
                            zoneRadius = 150
                        }
                    }
                    groupController:pushTask(EmbarkToTransport)
               end
            end
        end
    end
end
function DFS.reconSetup(groupName)
    local group = Group.getByName(groupName)
    if group then
        local groupController = group:getController()
        if groupController then
            local leadUnit = group:getUnit(1)
            if leadUnit then
               local leadUnitPoint = leadUnit:getPoint()
               if leadUnitPoint then
                    local SetInvisible = {
                        id = 'SetInvisible',
                        params = {
                            value = true
                        }
                    }
                    groupController:setCommand(SetInvisible)
                    groupController:setOption(AI.Option.Ground.id.ROE, AI.Option.Ground.val.ROE.WEAPON_HOLD)
               end
            end
        end
    end
end
function DFS.jtacSetup(groupName)
    local group = Group.getByName(groupName)
    if group then
        local groupController = group:getController()
        if groupController then
            groupController:setOption(AI.Option.Ground.id.ROE, AI.Option.Ground.val.ROE.WEAPON_HOLD)
        end
    end
end
function dfc.canLoad(coalition, unit, isMortar)
    local canLoad = false
    local unitPoint = unit:getPoint()
    local unitVelo = unit:getVelocity()
    if unitPoint and unitVelo then
        local pickUpZone = dfc.findPickupZone(unitPoint, coalition)
        local inPatrolShipRange = TASWC.inPatrolShipRange(unitPoint, coalition)
        if (pickUpZone and dfc.landed(unit:getGroup():getName())) or (isMortar and dfc.landed(unit:getGroup():getName())) or (inPatrolShipRange and dfc.landed(unit:getGroup():getName()))then
            canLoad = true
        elseif pickUpZone == nil and isMortar == false then
            trigger.action.outTextForGroup(unit:getGroup():getID(), "You are not close enough to a pick up zone to load cargo!", 5)
        end
    end
    return canLoad
end
function dfc.landed(groupName)
    local landed = false
    local loadingGroup = Group.getByName(groupName)
    if loadingGroup then
        local loadingUnit = loadingGroup:getUnit(1)
        if loadingUnit then
            local velocity = loadingUnit:getVelocity()
            if velocity.x < 0.5 and velocity.z < 0.5 and velocity.y < 0.5 and dfc.getAGL(loadingUnit:getPoint()) <= 5  or not loadingUnit:inAir() then
                landed = true
            else
                trigger.action.outTextForGroup(loadingGroup:getID(), "Cannot load/unload cargo while moving!", 10)
            end
        end
    end
    return landed
end
function dfc.hvbss(boardingGroupName, dropPoint, boardingCoalition, droppingGroupID, droppingPlayerName)
    local boardingGroup = Group.getByName(boardingGroupName)
    if boardingGroup then
        local isOnShip = false
        for i = 1, boardingGroup:getSize() do
            local unit = boardingGroup:getUnit(i)
            if unit then
                if (unit:getPoint().y > 0) then
                    isOnShip = true
                end
            end
        end
        if isOnShip then
            local volS = {
                id = world.VolumeType.SPHERE,
                params = {
                    point = dropPoint,
                    radius = 200
                }
            }
            local closestShip = {}
            local ifFound = function(foundItem, val)
                if foundItem:isExist() and foundItem:isActive() and foundItem:getDesc().category == 3 and foundItem:getCoalition() ~= boardingCoalition and DFS.raidedShips[foundItem:getGroup():getName()] == nil then
                    local shipPoint = foundItem:getPoint()
                    local shipPos = foundItem:getPosition()
                    if shipPoint and shipPos then
                        local xDistance = math.abs(dropPoint.x - shipPoint.x)
                        local yDistance = math.abs(dropPoint.z - shipPoint.z)
                        local distance = math.sqrt(xDistance*xDistance + yDistance*yDistance)
                        if distance ~= nil then
                            if closestShip.distance == nil or distance < closestShip.distance then
                                closestShip.distance = distance
                                closestShip.point = shipPoint
                                closestShip.coalition = foundItem:getCoalition()
                                closestShip.groupName = foundItem:getGroup():getName()
                            end
                        end
                    end
                end
            end
            world.searchObjects(Object.Category.UNIT, volS, ifFound)
            if closestShip.distance ~= nil and closestShip.point ~= nil then
                local foundShip = Group.getByName(closestShip.groupName)
                if foundShip then
                    DFS.raidedShips[closestShip.groupName] = 1
                    foundShip:getController():setOnOff(false)
                    trigger.action.outTextForGroup(droppingGroupID, "Marines are taking control of the ship!", 30, false)
                    timer.scheduleFunction(dfc.destroyGroup, boardingGroupName, timer:getTime()+60)
                    local shipCpy = CpyControl.getCompanyByGroupName(closestShip.groupName)
                    if PIRACY and shipCpy then
                        timer.scheduleFunction(dfc.executePirateAction, {targetShipGroupname = closestShip.groupName, boardingCoalition = boardingCoalition, droppingPlayerName = droppingPlayerName}, timer:getTime() + 60)
                    else
                        trigger.action.outTextForGroup(droppingGroupID, "Ship is rigged to explode in 2 minutes!", 30, false)
                        timer.scheduleFunction(dfc.destroyShip, closestShip.groupName, timer:getTime() + 120)
                    end
                end
            else
                boardingGroup:destroy()
                trigger.action.outTextForGroup(droppingGroupID, "Your SOF troops were unloaded over water out of range of a capturable ship.\nThey are now dead.", 15, false)
            end
        end
    end
end

--targetShipGroupname, boardingCoalition, droppingPlayerName
function dfc.executePirateAction(param)
    local shipCpy = CpyControl.getCompanyByGroupName(param.targetShipGroupname)
    if shipCpy then
        local route = dfc.getPiracyRouteForCoaltion(param.boardingCoalition)
        shipCpy:updateMission(route, -1, 99)
        shipCpy:despawn()
        if shipCpy.coalitionId ~= 0 then
            shipCpy.units = {[1] = Platoons[shipCpy.coalitionId]["Shipping"][1]}
        end
        shipCpy.neutral = false
        shipCpy.coalitionId = param.boardingCoalition
        shipCpy:spawn()
        if WWEvents then
            WWEvents.playerCapturedShip(param.droppingPlayerName, param.boardingCoalition, " captured a cargo ship!")
        end
    end
end


function dfc.testPiracy(groupName)
    local closestShip = {}
    closestShip.groupName = groupName
    trigger.action.outText("Testing piracy on " .. groupName, 10, false)
    DFS.raidedShips[closestShip.groupName] = 1
    if PIRACY then
        local shipCpy = CpyControl.getCompanyByGroupName(closestShip.groupName)
        if shipCpy then
            local route = dfc.getPiracyRouteForCoaltion(1)
            shipCpy:updateMission(route, -1, 99)
            shipCpy:despawn()
            -- shipCpy.neutral = true
            shipCpy.units = {[1] = Platoons[shipCpy.coalitionId]["Shipping"][1]}
            shipCpy.coalitionId = 1
            shipCpy:spawn()
        end
    else
        timer.scheduleFunction(dfc.destroyShip, closestShip.groupName, timer:getTime() + 300)
    end
end

function dfc.destroyShip(shipName)
    local shipGroup = Group.getByName(shipName)
    if shipGroup then
        local shipUnit = shipGroup:getUnit(1)
        if shipUnit then
            local shipPoint = shipUnit:getPoint()
            if shipPoint then
                trigger.action.explosion(shipPoint, 550)
            end
        end
    end
end

function dfc.getPiracyRouteForCoaltion(coalitionId)
    local listOfPoints = {}
    for i = 1, 20 do
        local zone = trigger.misc.getZone(coalitionId.."-pwp-"..i)
        if zone and zone.point then
            table.insert(listOfPoints, zone.point)
        end
    end
    return listOfPoints
end
function dfc.startBoat(boatName)
    local pirateGroup = Group.getByName(boatName)
    if pirateGroup then
        pirateGroup:getController():setOnOff(true)
    end
end

function dfc.findPickupZone(location, coalition)
    for i = 1, #DFS.pickUpZones[coalition] do
        local pickUpZone = trigger.misc.getZone(DFS.pickUpZones[coalition][i])
        if pickUpZone then
            local pickUpZoneLoc = pickUpZone.point
            if pickUpZoneLoc then
                local distanceToZone = Utils.PointDistance(pickUpZoneLoc, location)
                if distanceToZone <= DFS.status.pickupDistance then
                    return DFS.pickUpZones[coalition][i]
                end
            end
        end
    end
    return nil
end
function dfc.canSpawnCargo(type, transporterCoalition, isFront, modifier, piratePickup)
    if type == DFS.supplyType["GUN"] or dfc.isTroops(type) then
        if isFront then
            return DFS.status[transporterCoalition].supply.front[DFS.supplyType.EQUIPMENT] >= DFS.status.playerResupplyAmts[type][modifier]
        elseif piratePickup then
            return DFS.status[transporterCoalition].supply.pirate[DFS.supplyType.EQUIPMENT] >= DFS.status.playerResupplyAmts[type][modifier]
        else
            return DFS.status[transporterCoalition].supply.rear[DFS.supplyType.EQUIPMENT] >= DFS.status.playerResupplyAmts[type][modifier]
        end
    else
        if isFront then
            if type == DFS.supplyType.AMMO then
                return DFS.status[transporterCoalition].supply.front[type] >= DFS.status.playerResupplyAmts[type][modifier]
            else
                return false
            end
        elseif piratePickup then
            return DFS.status[transporterCoalition].supply.pirate[DFS.supplyType.EQUIPMENT] > DFS.status.playerResupplyAmts[type][modifier]
        else
            return DFS.status[transporterCoalition].supply.rear[type] >= DFS.status.playerResupplyAmts[type][modifier]
        end
    end
end
function dfc.getAGL(point)
    local alt = point.y
    local land = land.getHeight({x = point.x, y = point.z}) or 0
    if land < 0 then land = 0 end
    alt = alt - land
    return alt
end
--coalition, country, spawnPoint, cargo, supplyType, spawnTime, seaPickup, frontPickup, isSlung, groupId, modifier, groupName
function DFS.spawnCargo(param)
    local newCargo = dfc.spawnStatic(param.supplyType, param.spawnPoint, param.country, "big")
    trigger.action.outTextForGroup(param.groupId, "Our records indicate that your slung load has been involved in a teleportation accident.\nA new replacement cargo is being spawned directly beneath your current position. Thank you for your passion and support", 30, false)
    dfc.trackCargo({coalition = param.coalition, cargo = newCargo, supplyType = param.supplyType, spawnTime = timer:getTime(), seaPickup = param.seaPickup, frontPickup = param.frontPickup, groupId = param.groupId, isSlung = true, modifier = param.modifier, groupName = param.groupName, successfulDeployChecks = 0})
end
--coalition, cargo, supplyType, spawnTime, seaPickup, frontPickup, isSlung, groupId, modifier, groupName, successfulDeployChecks
function dfc.trackCargo(param)
    local cargo = StaticObject.getByName(param.cargo)
    local pickupZone = DFS.pickUpZones[param.coalition][1]
    if param.seaPickup then
        pickupZone = DFS.pickUpZones[param.coalition][2]
        if param.hubPickup then
            pickupZone = DFS.pickUpZones[param.coalition][4]
        end
    end
    if cargo and cargo.getPoint and cargo:getPoint() then
        local cargoPoint = cargo:getPoint()
        if cargoPoint == nil then
            env.info("cargo " .. param.cargo .. " has no point! ERROR", false)
            return
        end
        local pickupZoneActual = trigger.misc.getZone(pickupZone)
        if pickupZoneActual == nil then
            env.info("cargo " .. param.cargo .. " has invalid pickup zone! ERROR", false)
            return
        end
        local closestDepotToCargo = dfc.findClosestDepot(cargoPoint, param.coalition)
        local closestFirebaseToCargo = nil
        local distanceToClosestFb =  nil
        if param.supplyType == DFS.supplyType.AMMO or param.supplyType == DFS.supplyType.GUN then
            closestFirebaseToCargo = Firebases.getClosestFirebase(cargoPoint, param.coalition)
            if closestFirebaseToCargo > 0 then
                distanceToClosestFb = Utils.PointDistance(Firebases[closestFirebaseToCargo].positions.location, cargoPoint)
            end
        end
        if closestDepotToCargo then
            if timer:getTime() - param.spawnTime > DFS.status.cargoExpireTime then
                if Utils.PointDistance(cargoPoint,trigger.misc.getZone(pickupZone).point) <= DFS.status.playerDeliverRadius then
                    dfc.deliverToDepot(closestDepotToCargo, param.coalition, param.supplyType, param.modifier)
                end
                if cargo and cargo:isExist() then
                    timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                end
            elseif timer:getTime() - param.spawnTime > 1800 and Utils.PointDistance(cargoPoint, trigger.misc.getZone(pickupZone).point) < 30 then
                if not param.seaPickup then
                    local reclaimType = param.supplyType
                    if reclaimType == 4 then reclaimType = 3 end
                    dfc.increaseRearSupply({coalitionId = param.coalition, amount = DFS.status.playerResupplyAmts[param.supplyType][param.modifier], type = reclaimType})
                end
                if cargo and cargo:isExist() then
                    timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                end
            else
                local velocity = cargo:getVelocity()
                local altitude = dfc.getAGL(cargo:getPoint())
                local chinookCargo = false
                local deliverGroup = Group.getByName(param.groupName)
                if deliverGroup then
                    local deliverUnit = deliverGroup:getUnit(1)
                    if deliverUnit then
                        chinookCargo = deliverUnit:getTypeName() == "CH-47Fbl1"
                    end
                end
                if cargoPoint then env.info("cargo (".. param.cargo .. ") location: " .. cargoPoint.x .. " y: " .. cargoPoint.y .. " z: " .. cargoPoint.z .. " AGL: " .. altitude, false) end
                if altitude < -100 then
                    env.info("cargo is more than 100 meters underground, destroying it to save the server!", false)
                    timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 1)
                end
                if (velocity.x < 0.01 and velocity.z < 0.01 and velocity.y < 0.01) and (altitude < 0.5 and altitude > -5) then
                   param.successfulDeployChecks = param.successfulDeployChecks + 1
                    if param.successfulDeployChecks > 1 then
                        if distanceToClosestFb then
                            env.info(param.cargo .. ": closest firebase distance: " .. distanceToClosestFb, false)
                        end
                        if distanceToClosestFb and distanceToClosestFb <= DFS.status.playerDeliverRadius and closestFirebaseToCargo and param.supplyType == DFS.supplyType["AMMO"] then
                            Firebases.resupplyFirebase(Firebases[closestFirebaseToCargo], DFS.status.playerResupplyAmts[param.supplyType][param.modifier])
                            env.info("Group: " .. param.groupId .. " delivered " .. param.cargo .. " to firebase", false)
                            if cargo and cargo:isExist() then
                                timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                            end
                            dfc.supplyEvent(param.groupName, param.supplyType, param.modifier, "FIREBASE")
                            return
                        elseif distanceToClosestFb and distanceToClosestFb <= DFS.status.playerDeliverRadius and closestFirebaseToCargo and param.supplyType == DFS.supplyType["GUN"] then
                            Firebases.addGroupToFirebase(Firebases[closestFirebaseToCargo], Firebases[closestFirebaseToCargo].fbType)
                            env.info("Group: " .. param.groupId .. " delivered " .. param.cargo .. " to firebase", false)
                            if cargo and cargo:isExist() then
                                timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                            end
                            dfc.supplyEvent(param.groupName, param.supplyType, param.modifier, "FIREBASE")
                            return
                        elseif (distanceToClosestFb == nil or (distanceToClosestFb and distanceToClosestFb > closestDepotToCargo.distance and (param.supplyType == DFS.supplyType["AMMO"] or param.supplyType == DFS.supplyType["GUN"]))) and (param.frontPickup == nil or param.frontPickup == false) and (((closestDepotToCargo.isRear == nil or closestDepotToCargo.isRear == false) and closestDepotToCargo.distance <= DFS.status.playerDeliverRadius) or (closestDepotToCargo.isRear and param.seaPickup and closestDepotToCargo.distance <= DFS.status.playerDeliverRadius)) then
                            env.info("Group: " .. param.groupId .. "-" .. param.groupName .. " delivered " .. param.cargo .. " to " .. closestDepotToCargo.depotName, false)
                            local deliverType = "FRONT"
                            if closestDepotToCargo.isRear then deliverType = "REAR" end
                            dfc.deliverToDepot(closestDepotToCargo.isRear, param.coalition, param.supplyType, param.modifier)
                            if cargo and cargo:isExist() then
                                timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                            end
                            dfc.supplyEvent(param.groupName, param.supplyType, param.modifier, deliverType)
                            return
                        elseif timer:getTime() - param.spawnTime > 29 and closestFirebaseToCargo == -1 and dfc.findPickupZone(cargo:getPoint(), param.coalition) == nil and param.supplyType == DFS.supplyType["GUN"] then
                            if SBS then
                                SBS.endWatch(cargo)
                            end
                            env.info("Group: " .. param.groupId .. " deployed howitzer firebase", false)
                            trigger.action.outTextForGroup(param.groupId, "You have deployed a firebase", 10, false)
                            Firebases.deployStatic(cargo:getName(), "HOWITZER")
                            if cargo and cargo:isExist() then
                                timer.scheduleFunction(dfc.destroyStatic, param.cargo, timer.getTime() + 60)
                            end
                        else
                            timer.scheduleFunction(dfc.trackCargo, param, timer:getTime() + 10)
                        end
                    else
                        timer.scheduleFunction(dfc.trackCargo, param, timer:getTime() + 10)
                    end
                else
                    param.successfulDeployChecks = 0
                    timer.scheduleFunction(dfc.trackCargo, param, timer:getTime() + 10)
                end
            end
        end
    end
end
function dfc.deliverToDepot(isRear, coalition, supplyType, modifier, piratePickup)
    if coalition and supplyType and modifier then
        local resupType = supplyType
        if supplyType == DFS.supplyType.GUN or dfc.isTroops(supplyType) then
            resupType = DFS.supplyType.EQUIPMENT
        end
        if isRear then
            dfc.increaseRearSupply({coalitionId = coalition, amount = math.floor(DFS.status.playerResupplyAmts[supplyType][modifier]), type = resupType, playerDeliver = true})
        elseif piratePickup then
            dfc.increasePirateSupply({coalitionId = coalition, amount = math.floor(DFS.status.playerResupplyAmts[supplyType][modifier]), type = resupType})
        else
            dfc.increaseFrontSupply({coalitionId = coalition, amount = math.floor(DFS.status.playerResupplyAmts[supplyType][modifier]), type = resupType, playerDeliver = true})
        end
    else
        env.info("Error delivering to depot. coalition nil: "..tostring(coalition==nil).." supplyType nil: "..tostring(supplyType==nil)" modifier nil: "..tostring(modifier==nil), false)
    end
end
function dfc.supplyEvent(deliverGroupName, supplyType, modifier, deliveryLocation)
    env.info("Supply event fired for " .. deliverGroupName, false)
    local deliverGroup = Group.getByName(deliverGroupName)
    if deliverGroup then
        local deliverUnit = deliverGroup:getUnit(1)
        if deliverUnit then
            local deliverPlayer = deliverUnit:getPlayerName()
            if deliverPlayer then
                local supplyTypeName = DFS.supplyNames[supplyType]
                if supplyType == DFS.supplyType.GUN then
                    supplyTypeName = "a gun"
                end
                local deliveryLocationMsg = "front depot"
                if deliveryLocation == "REAR" then
                    deliveryLocationMsg = "rear depot"
                elseif deliveryLocation == "FIREBASE" then
                    deliveryLocationMsg = "firebase"
                end
                dfc.updateSupplyMission({playerName = deliverPlayer, deliverGroup = deliverGroup, supplyType = supplyType, modifier = modifier, deliveryLocationMsg = deliveryLocationMsg})
            else
                env.info("No player found", false)
            end
        else
            env.info("No unit found", false)
        end
    else
        env.info("No group found", false)
    end
end
function dfc.updateSupplyMission(params)
    env.info("Updating supply mission", false)
    local deliverPlayer = params.playerName
    local deliverGroup = params.deliverGroup
    local supplyType = params.supplyType
    local modifier = params.modifier
    local deliveryLocation = params.deliveryLocationMsg
    local deliveryEventTime = timer:getTime()
    if deliveredCargos[deliverPlayer] == nil then
        env.info("Starting supply mission for player " .. deliverPlayer, false)
        trigger.action.outTextForGroup(deliverGroup:getID(), "We have received your cargo at the " .. deliveryLocation .. "!\nLogistics units are processing your delivery...", 15, false)
        deliveredCargos[deliverPlayer] = {deliveries = {}}
        local cpyTierBefore = BattleControl.getAvailableStrengthTableTier({coalitionId = deliverGroup:getCoalition()})
        timer.scheduleFunction(dfc.trackSupplyMission, {playerName = deliverPlayer, coalitionId = deliverGroup:getCoalition(), groupId = deliverGroup:getID(), cpyTierBefore = cpyTierBefore}, timer:getTime()+1)
    end
    if deliveredCargos[deliverPlayer].deliveries[deliveryLocation] == nil then
        env.info("Updating delivery location", false)
        deliveredCargos[deliverPlayer].deliveries[deliveryLocation] = {}
    end
    env.info("Checking deliveries", false)
    local currentCargos = deliveredCargos[deliverPlayer].deliveries[deliveryLocation][supplyType]
    if currentCargos == nil then currentCargos = {crates = 0, value = 0} end
    currentCargos.crates = currentCargos.crates + 1
    currentCargos.value = currentCargos.value + DFS.status.playerResupplyAmts[supplyType][modifier]
    deliveredCargos[deliverPlayer].deliveries[deliveryLocation][supplyType] = currentCargos
    deliveredCargos[deliverPlayer].lastDeliveryEvent = deliveryEventTime

    env.info("Player " .. deliverPlayer .. " delivered " .. DFS.supplyNames[supplyType] .. " to " .. deliveryLocation .. " at " .. deliveryEventTime, false)
end
function dfc.trackSupplyMission(params)
    env.info("Tracking supply mission for player " .. params.playerName, false)
    local playerName = params.playerName
    local coalitionId = params.coalitionId
    local groupId = params.groupId
    local cpyTierBefore = params.cpyTierBefore
    if deliveredCargos[playerName] then
        if timer:getTime() - deliveredCargos[playerName].lastDeliveryEvent < DFS.status.supplyMissionTimeout then
            local heartbeat = (DFS.status.supplyMissionTimeout / 2) - 2
            dfc.cargoHeartbeat({groupId = groupId, heartbeat = heartbeat})
            timer.scheduleFunction(dfc.cargoHeartbeat, {groupId = groupId, heartbeat = heartbeat}, timer:getTime() + DFS.status.supplyMissionTimeout /2 ) -- supply mission timeout is pretty long, this makes it feel like stuff hasn't failed
            timer.scheduleFunction(dfc.trackSupplyMission, {playerName = playerName, coalitionId = coalitionId, groupId = groupId, cpyTierBefore = cpyTierBefore}, timer:getTime() + DFS.status.supplyMissionTimeout)
        else
            dfc.completeSupplyMission({playerName = playerName, coalitionId = coalitionId, cpyTierBefore = cpyTierBefore})
        end
    end
end
function dfc.completeSupplyMission(params)
    env.info("Completing supply mission for player " .. params.playerName, false)
    local playerName = params.playerName
    local coalitionId = params.coalitionId
    local delivery = deliveredCargos[playerName].deliveries
    local cpyTierBefore = params.cpyTierBefore
    if delivery then
        trigger.action.outTextForCoalition(coalitionId, "Supply Mission Complete for " .. playerName .. "!", 15, false)
        local formatedCargoTotals = ""
        for location, locTable in pairs(delivery) do
            local allCargoTotal = 0
            for supplyType, cargoData in pairs(locTable) do
                local count = cargoData.crates
                local cargoValue = cargoData.value
                if supplyType ~= DFS.supplyType.GUN then
                    formatedCargoTotals = formatedCargoTotals .. tostring(count) .. " x " .. DFS.supplyNames[supplyType]  .. " crates " .. "(" .. cargoValue .. " supply)" .. ", "
                else
                    formatedCargoTotals = formatedCargoTotals .. tostring(count) .. " x Gun, "
                end
                allCargoTotal = allCargoTotal + count
            end
            if formatedCargoTotals ~= "" then
                formatedCargoTotals = formatedCargoTotals:sub(1, -3)
            end
            formatedCargoTotals = formatedCargoTotals .. " to a " .. location .. "\n"
            if allCargoTotal > 0 then
                local wweventMessage = playerName .. " has delivered " .. formatedCargoTotals:sub(1, -2)
                if WWEvents then WWEvents.playerCargoDelivered(playerName, coalitionId, allCargoTotal, location, wweventMessage) end
            end
        end
        formatedCargoTotals = formatedCargoTotals:sub(1, -2)
        trigger.action.outTextForCoalition(coalitionId, "Delivered Cargo Summary:\n" ..formatedCargoTotals, 15, false)
        local cpyTierAfter = BattleControl.getAvailableStrengthTableTier({coalitionId = coalitionId})
        if cpyTierAfter > cpyTierBefore then
            trigger.action.outTextForCoalition(coalitionId, "This delivery raised the quality of units that could be sent to the front.", 15, false)
        end
        trigger.action.outTextForCoalition(coalitionId, DF_UTILS.randomThanks({playerName = playerName}), 15, false)
        deliveredCargos[playerName] = nil
    end
end
function dfc.cargoHeartbeat(params)
    trigger.action.outTextForGroup(params.groupId, "Unpacking cargo...", params.heartbeat, false)
end
function dfc.findClosestDepot(location, coalition)
    local closestDepotZone = nil
    local closestDistance = nil
    local isRear = false
    for i = 1, #DFS.status[coalition].spawns.rd do
        local spawn = DFS.status[coalition].spawns.rd[i]
        if spawn then
            local depotGroup = Group.getByName(spawn.groupName)
            if depotGroup then
                local firstUnit = depotGroup:getUnit(1)
                if firstUnit then
                    local depotPoint = firstUnit:getPoint()
                    if depotPoint then
                        local distance = Utils.PointDistance(location, depotPoint)
                        if closestDistance == nil then
                            closestDistance = distance
                            closestDepotZone = spawn.spawnZone
                            isRear = true
                        end
                        if distance < closestDistance then
                            closestDistance = distance
                            closestDepotZone = spawn.spawnZone
                            isRear = true
                        end
                    end
                end
            end
        end
    end
    for i = 1, #DFS.status[coalition].spawns.fd do
        local spawn = DFS.status[coalition].spawns.fd[i]
        if spawn then
            local depotGroup = Group.getByName(spawn.groupName)
            if depotGroup then
                local firstUnit = depotGroup:getUnit(1)
                if firstUnit then
                    local depotPoint = firstUnit:getPoint()
                    if depotPoint then
                        local distance = Utils.PointDistance(location, depotPoint)
                        if closestDistance == nil then
                            closestDistance = distance
                            closestDepotZone = spawn.spawnZone
                            isRear = false
                        end
                        if distance < closestDistance then
                            closestDistance = distance
                            closestDepotZone = spawn.spawnZone
                            isRear = false
                        end
                    end
                end
            end
        end
    end
    if closestDistance == nil or closestDepotZone == nil then
        return nil
    else
        return {distance = closestDistance, depotName = closestDepotZone, isRear = isRear}
    end
end
function dfc.spawnStatic(type, point, country, modifier)
    local staticName = nil
    local id = DFS.status.cargoId
    DFS.status.cargoId = DFS.status.cargoId + 1
    local cargoPoint = point
    local staticTemplate = dfc.copyTemplate(DFS.templates[type][modifier])
    staticTemplate["name"] = DFS.supplyNames[type].."-"..country.."-"..id
    staticName = staticTemplate["name"]
    staticTemplate["y"] = cargoPoint.z + math.random(-5,5)
    staticTemplate["x"] = cargoPoint.x + math.random(-5,5)
    coalition.addStaticObject(country, staticTemplate)
    return staticName
end
function dfc.spawnStaticPrecise(type, point, country, modifier)
    local staticName = nil
    local id = DFS.status.cargoId
    DFS.status.cargoId = DFS.status.cargoId + 1
    local cargoPoint = point
    local staticTemplate = dfc.copyTemplate(DFS.templates[type][modifier])
    staticTemplate["name"] = DFS.supplyNames[type].."-"..country.."-"..id
    staticName = staticTemplate["name"]
    staticTemplate["y"] = cargoPoint.z
    staticTemplate["x"] = cargoPoint.x
    coalition.addStaticObject(country, staticTemplate)
    return staticName
end
function dfc.reloadMortarBase(groupName, baseIndex, coalitionId)
    local pickupGroup = Group.getByName(groupName)
    local closestBase = Firebases[baseIndex]
    if pickupGroup and closestBase then
        local transporterTable = DFS.helos[groupName]
        local pickupUnit = pickupGroup:getUnit(1)
        if pickupUnit then
            if transporterTable.cargo.volumeUsed + DFS.cargoVolumes[DFS.supplyType.MORTAR_SQUAD] <= DFS.heloCapacities[pickupUnit:getTypeName()].volume and DFS.heloCapacities[pickupUnit:getTypeName()].types[DFS.supplyNames[DFS.supplyType.MORTAR_SQUAD]] then
                transporterTable.cargo.cargoType = DFS.supplyType.MORTAR_SQUAD
                transporterTable.cargo.volumeUsed = transporterTable.cargo.volumeUsed + DFS.cargoVolumes[DFS.supplyType.MORTAR_SQUAD] --todo: make table for volume lookup
                transporterTable.addedMass = transporterTable.addedMass + DFS.cargoMasses[DFS.supplyType.MORTAR_SQUAD]
                trigger.action.setUnitInternalCargo(pickupUnit:getName(), transporterTable.addedMass)
                if transporterTable.cargo.manifest == nil then
                    transporterTable.cargo.manifest = {}
                end
                table.insert(transporterTable.cargo.manifest, DFS.supplyType.MORTAR_SQUAD)
                missionCommands.addCommandForGroup(pickupGroup:getID(), "Drop " .. DFS.supplyNames[DFS.supplyType.MORTAR_SQUAD], transporterTable.troopsMenu, dfc.unloadInternalCargo, {groupName = groupName, type = DFS.supplyType.MORTAR_SQUAD, country = pickupUnit:getCountry(), seaPickup = false, frontPickup = false, groupId = pickupGroup:getID(), coalition = coalitionId, removeCommand = "Drop " .. DFS.supplyNames[DFS.supplyType.MORTAR_SQUAD], ammo = closestBase.contents.ammo})
                trigger.action.outTextForGroup(pickupGroup:getID(), "Loaded " .. DFS.supplyNames[DFS.supplyType.MORTAR_SQUAD],5, false)
                Firebases.destroyFirebase(closestBase)
            else
                trigger.action.outTextForGroup(pickupGroup:getID(), "You do not have enough space to load a mortar squad!", 5, false)
            end
        end
    end
end
function dfc.copyTemplate(templateTable)
    local newTable = {}
    for k,v in pairs(templateTable) do
        if type(v) == "table" then
            newTable[k] = dfc.copyTemplate(v)
        else
            newTable[k] = v
        end
    end
    return newTable
end
function dfc.addRadioCommandsForGroup(groupName, fixedWing)
    local addGroup = Group.getByName(groupName)
    if addGroup then
        if SUBS and Sonobuoys then
            Sonobuoys.addRadioCommandsForFixedWingGroup(groupName)
        end
        if Recon and fixedWing then
            Recon.addRadioCommandsForGroup(groupName)
        end
    end
end
function dfc.addRadioCommandsForMADGroup(groupName)
    local addGroup = Group.getByName(groupName)
    if addGroup then
        if MAD then
            MAD.addCommand(groupName)
        end
    end
end
function dfc.addRadioCommandsForCargoGroup(groupName)
    local addGroup = Group.getByName(groupName)
    if addGroup then
        local addGroupID = addGroup:getID()
        if addGroupID then
            local cargoMenu = missionCommands.addSubMenuForGroup(addGroupID, "Cargo and Troop Transport", nil)
            local slingMenu = missionCommands.addSubMenuForGroup(addGroupID, "Cargo", cargoMenu)
            local fuelMenu = missionCommands.addSubMenuForGroup(addGroupID, "Fuel", slingMenu)
            local ammoMenu = missionCommands.addSubMenuForGroup(addGroupID, "Ammo", slingMenu)
            local equipmentMenu = missionCommands.addSubMenuForGroup(addGroupID, "Equipment", slingMenu)
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Fuel - Large " .. DFS.status.playerResupplyAmts[DFS.supplyType.FUEL].big, fuelMenu, dfc.spawnSupply, {type = DFS.supplyType.FUEL, groupName = groupName, modifier = "big"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Fuel - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.FUEL].small), fuelMenu, dfc.spawnSupply, {type = DFS.supplyType.FUEL, groupName = groupName, modifier = "small"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Ammo - Large " .. DFS.status.playerResupplyAmts[DFS.supplyType.AMMO].big, ammoMenu, dfc.spawnSupply, {type = DFS.supplyType.AMMO, groupName = groupName, modifier = "big"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Ammo - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.AMMO].small), ammoMenu, dfc.spawnSupply, {type = DFS.supplyType.AMMO, groupName = groupName, modifier = "small"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Equipment - Large " .. DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT].big, equipmentMenu, dfc.spawnSupply, {type = DFS.supplyType.EQUIPMENT, groupName = groupName, modifier = "big"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Equipment - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT].small), equipmentMenu, dfc.spawnSupply, {type = DFS.supplyType.EQUIPMENT, groupName = groupName, modifier = "small"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Howitzer", slingMenu, dfc.spawnSupply, {type = DFS.supplyType.GUN, groupName = groupName, modifier = "big"})
            missionCommands.addCommandForGroup(addGroup:getID(), "Transport Howitzer (Boxed)", slingMenu, dfc.spawnSupply, {type = DFS.supplyType.GUN, groupName = groupName, modifier = "small"})
            -- Spawn Multiple submenu: choose quantity then type
            local multipleCargoMenu = missionCommands.addSubMenuForGroup(addGroup:getID(), "Cargo (Multiples)", cargoMenu)
            local cargoQuantities = {2, 3, 4, 6, 10, 12, 20}
            for _, q in ipairs(cargoQuantities) do
                local qtyCargoMenu = missionCommands.addSubMenuForGroup(addGroup:getID(), tostring(q) .. " crates", multipleCargoMenu)
                missionCommands.addCommandForGroup(addGroup:getID(), "Transport Fuel - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.FUEL].small), qtyCargoMenu, dfc.spawnMultipleSupply, {type = DFS.supplyType.FUEL, groupName = groupName, modifier = "small", count = q})
                missionCommands.addCommandForGroup(addGroup:getID(), "Transport Ammo - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.AMMO].small), qtyCargoMenu, dfc.spawnMultipleSupply, {type = DFS.supplyType.AMMO, groupName = groupName, modifier = "small", count = q})
                missionCommands.addCommandForGroup(addGroup:getID(), "Transport Equipment - Small " .. math.floor(DFS.status.playerResupplyAmts[DFS.supplyType.EQUIPMENT].small), qtyCargoMenu, dfc.spawnMultipleSupply, {type = DFS.supplyType.EQUIPMENT, groupName = groupName, modifier = "small", count = q})
            end
            local troopsMenu = missionCommands.addSubMenuForGroup(addGroup:getID(), "Troop Transportation", cargoMenu)
            local addUnit = addGroup:getUnit(1)
            if addUnit then
                local addType = addUnit:getTypeName()
                if addType and addType == "C-130J-30" then
                    missionCommands.addCommandForGroup(addGroup:getID(), "Spawn Airborne Infantry Squad", troopsMenu, dfc.troopUnloadDirect, {droppingGroupName = groupName, troopType = DFS.supplyType.SF, c130 = true})
                else
                    missionCommands.addCommandForGroup(addGroup:getID(), "Internal Troop Status", troopsMenu, dfc.internalCargoStatus, groupName)
                    missionCommands.addCommandForGroup(addGroup:getID(), "Load Nearby Troops", troopsMenu, dfc.loadNearestTroops, {groupName = groupName})
                    missionCommands.addCommandForGroup(addGroup:getID(), "Carry Mortar Squad (Firebase)", troopsMenu, dfc.loadInternalCargo, {type = DFS.supplyType.MORTAR_SQUAD, groupName = groupName, modifier = "small"})
                    missionCommands.addCommandForGroup(addGroup:getID(), "Carry Special Forces Squad", troopsMenu, dfc.loadInternalCargo, {type = DFS.supplyType.SF, groupName = groupName, modifier = "small"})
                    if addType then
                        missionCommands.addCommandForGroup(addGroup:getID(), "Carry Recon Squad", troopsMenu, dfc.loadInternalCargo, {type = DFS.supplyType.RECON, groupName = groupName, modifier = "small", carrierTypeName = addType})
                        if JTACS and JTAC then
                            missionCommands.addCommandForGroup(addGroup:getID(), "Carry JTAC", troopsMenu, dfc.loadInternalCargo, {type = DFS.supplyType.JTAC, groupName = groupName, modifier = "small", carrierTypeName = addType})
                        end
                    end
                    -- Spawn Multiple Troops submenu: choose quantity then type
                    local multipleTroopMenu = missionCommands.addSubMenuForGroup(addGroup:getID(), "Troop Transportation (Multiples)", cargoMenu)
                    local troopQuantities = {2, 3, 6}
                    for _, q in ipairs(troopQuantities) do
                        local troopQtyMenu = missionCommands.addSubMenuForGroup(addGroup:getID(), tostring(q) .. " squads", multipleTroopMenu)
                        missionCommands.addCommandForGroup(addGroup:getID(), "Carry Special Forces Squad", troopQtyMenu, dfc.loadInternalCargoMultiples, {type = DFS.supplyType.SF, groupName = groupName, modifier = "small", count = q})
                        --missionCommands.addCommandForGroup(addGroup:getID(), "Carry Combat Eng. Squad (Landmine) - 0 Equipment", troopQtyMenu, dfc.loadInternalCargoMultiples, {type = DFS.supplyType.CE, groupName = groupName, modifier = "small", count = q})
                    end
                end
            end
            if not DISABLEF10CARGOSTATUS then
                dfc.radioCargoTickerManager({groupName = groupName, parentMenu = cargoMenu, prevRear = nil, prevFront = nil})
            end
            if CAVICS then
                if addUnit then
                    local addType = addUnit:getTypeName()
                    if addType and addType == "C-130J-30" then
                        local addCoaltion = addUnit:getCoalition()
                        local vehicleMenu = missionCommands.addSubMenuForGroup(addGroupID, "Combined Arms Vehicles", cargoMenu)
                        if addCoaltion == 1 or addCoaltion == 2 then
                            for i = 1, #CAVICS[addCoaltion] do
                                local vic = CAVICS[addCoaltion][i]
                                missionCommands.addCommandForGroup(addGroup:getID(), "Transport - " .. vic.text, vehicleMenu, dfc.spawnVehicle, {vehicleType = vic.typename, groupName = groupName, modifier = "big"})
                            end
                        end
                    end
                end
            end
            local internalCargoMenu = nil
            return internalCargoMenu, troopsMenu
        end
    end
end
function dfc.doNothing()
    return
end
function dfc.radioCargoTickerManager(params)
    local group = Group.getByName(params.groupName)
    local parentMenu = params.parentMenu
    local prevRear = params.prevRear
    local prevFront = params.prevFront
    if group and parentMenu then
        local coalitionId = group:getCoalition()
        local groupId = group:getID()
        if coalitionId and groupId then
            local supplyCurr = {
                front = {
                    fuel = DFS.status[group:getCoalition()].supply.front[DFS.supplyType.FUEL],
                    ammo = DFS.status[group:getCoalition()].supply.front[DFS.supplyType.AMMO],
                    equipment = DFS.status[group:getCoalition()].supply.front[DFS.supplyType.EQUIPMENT],
                },
                rear = {
                   fuel = DFS.status[group:getCoalition()].supply.rear[DFS.supplyType.FUEL],
                    ammo = DFS.status[group:getCoalition()].supply.rear[DFS.supplyType.AMMO],
                    equipment = DFS.status[group:getCoalition()].supply.rear[DFS.supplyType.EQUIPMENT],
                }
            }
            local supplyTot = {
                front = {
                    fuel = DFS.status.maxSuppliesFront[DFS.supplyType.FUEL],
                    ammo = DFS.status.maxSuppliesFront[DFS.supplyType.AMMO],
                    equipment = DFS.status.maxSuppliesFront[DFS.supplyType.EQUIPMENT]
                },
                rear = {
                    fuel = DFS.status.maxSuppliesRear[DFS.supplyType.FUEL],
                    ammo = DFS.status.maxSuppliesRear[DFS.supplyType.AMMO],
                    equipment = DFS.status.maxSuppliesRear[DFS.supplyType.EQUIPMENT]
                }
            }
            if prevFront then
                missionCommands.removeItemForGroup(groupId, prevFront)
            end
            if prevRear then
                missionCommands.removeItemForGroup(groupId, prevRear)
            end
            local front = missionCommands.addSubMenuForGroup(groupId, "\n    Forward depot supply state:\n      Equip: " .. supplyCurr.front.equipment .. "/" .. supplyTot.front.equipment .. "\n      Ammo:  " .. supplyCurr.front.ammo .. "/" .. supplyTot.front.ammo .. "\n      Fuel:  " .. supplyCurr.front.fuel .. "/" .. supplyTot.front.fuel .. "\n    ", parentMenu)
            local rear = missionCommands.addSubMenuForGroup(groupId, "\n    Rear depot supply state:\n      Equip: " .. supplyCurr.rear.equipment .. "/" .. supplyTot.rear.equipment .. "\n      Ammo:  " .. supplyCurr.rear.ammo .. "/" .. supplyTot.rear.ammo .. "\n      Fuel:  " .. supplyCurr.rear.fuel .. "/" .. supplyTot.rear.fuel .. "\n    ", parentMenu)
            timer.scheduleFunction(dfc.radioCargoTickerManager, {groupName = params.groupName, parentMenu = parentMenu, prevRear = rear, prevFront = front}, timer:getTime() + DFS.status.cargoTickerInterval)
        end
    end
end
function dfc.addGroupToCargoList(groupName, dropMenu, troopsMenu)
    local addGroup = Group.getByName(groupName)
    if addGroup then
        local addUnit = addGroup:getUnit(1)
        if addUnit then
            local heloTypeName = addUnit:getTypeName()
            if DFS.heloCapacities[heloTypeName] then
                local heloTable = {
                    id = #DFS.helos+1,
                    dropMenu = dropMenu,
                    troopsMenu = troopsMenu,
                    typeName = heloTypeName,
                    addedMass = 0,
                    cargo = {
                        carrying = false,
                        cargoType = DFS.supplyType.AMMO,
                        volumeUsed = 0
                    }
                }
                DFS.helos[groupName] = heloTable
                env.info("Added " .. groupName .. " to helo table", false)
            end
        end
    end
end
function dfc.makeAirfieldsNonCapturable()
    local airbases = world.getAirbases()
    for i = 1, #airbases do
        airbases[i]:autoCapture(false)
        if CAPTUREBASES then
            if CAPTUREBASES[airbases[i]:getName()] == true then
                airbases[i]:autoCapture(true)
            end
        end
    end
end
if debug then missionCommands.addCommand('End Mission', nil, dfc.endMission, 1) end

world.addEventHandler(dfcEvents)
if CAPTURE == false then
    dfc.makeAirfieldsNonCapturable()
end
dfc.getMission()
dfc.getData()
dfc.initSpawns()
dfc.createSupplyDrawings()
dfc.initConvoys()
timer.scheduleFunction(dfc.shippingLoop, nil, timer:getTime() + 30)
if BOMBERS then
    timer.scheduleFunction(dfc.bomberLoop, nil, timer.getTime()+DFS.status.bomberInterval)
end
if MISSILEBOATS then
    timer.scheduleFunction(dfc.missileboatLoop, nil, timer:getTime() + DFS.status.missileboatInterval)
end
if TRAINS then
    dfc.runtrains()
end
if AIRCARGO then
    timer.scheduleFunction(dfc.airCargo, nil, timer:getTime() + AIRCARGOINTERVAL)
end
if RESPAWNGROUPS then
    dfc.populateRespawnTemplate()
    dfc.respawnLoop()
end
dfc.mainLoop()
dfc.saveLoop()
if CARGO then
    dfc.drawSupplyMarks()
end
if TimeManager then
    TimeManager.startUp()
end
dfc.isItSunset()