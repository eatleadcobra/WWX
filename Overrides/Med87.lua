trigger.action.setUserFlag("MISSION_ID", 212) -- Auth 2, Map 3 (Syria), Mission 2
-- //enabled features//
-- //runtime//
SUNSET = 65130 -- 18:05:30 local time
RUNTIME = 39600 -- 11 hours runtime
-- //depots//
FDCount = 1
AACount = 6 --dont touch
RDSubcount = 1
-- //Arty//
--CUSTOM_ARTY = {
--    [1] = "LeFH_18-40-105", -- Red
--    [2] = "M2A1-105" -- Blue
--}
--NO_HELIPAD = true
-- //radios//
BLUECASFREQ = 275
REDCASFREQ = 277
BLUECASMOD = 0 --0 = AM, 1 = FM
REDCASMOD = 0
--//Bullsbot//
INTERCEPT = true
-- //AI Cargo//
SHIPPING = true
TRAINS = false
AIRCARGO = true
AIRCARGOINTERVAL = 3600
COALITIONSHIPPINGMETHODS = {
    [1] = {
        shipping = true,
        trains = false,
        aircargo = true,
    },
    [2] = {
        shipping = true,
        trains = false,
        aircargo = true,
    }
}
--TRAIN_TYPES = {
--    [1] = "DRG_Class_86", -- Red
--    [2] = "DRG_Class_86", -- Blue
--    ["wagons"] = "German_covered_wagon_G10"
--}
NAVALCONVOY = {
    [1] = true,
    [2] = false,
}
-- // AI Ground
EXTRACOMPANYROADS = false --cant both be true
COMPANIESIGNOREROADS = true --cant both be true
CONTROLLABLE_COMPANIES = false
-- //Subs//
SUBS = true
ACTIVETORP = true
SUBTYPE =
{
    [1] = "santafe",
    [2] = "santafe",
}
-- //Pirates//
PIRACY = false
-- //Bombers//
BOMBERS = true
DOUBLEBOMBERS = true
-- //CAP//
CAP = true
-- //Missile Boats//
MISSILEBOATS = true
-- //Interceptors//
INTERCEPTORS= {
    interval = 1800, --3600
    interceptLimit = 16,
    multipleZones = true,
    independantZones = true,
    linkedAirframes = {
        [1] = {[1] = 1, [2] = 2, [3] = 3},
        [2] = {[1] = 1, [2] = 2, [3] = 3},
        },
}
-- //Player Recon//
STRIKES = true
REAPER = false --doesnt work
-- //Player CAS//
CAS = true
CASAUTOENROLL = true
JTACS = {
    spawnOnBpCapture = true,
    spawnOnMissionStart = true,
--    avoidFrequencies = {}, --comment out if empty
--    callsignOverride = {}  --comment out if empty
}
CASCALLSIGNS = {
    --TODO move these to overrides
    alphanumerics = {
        [1] = {
            [1] = "ALPHA",
            [2] = "BRAVO",
            [3] = "CHARLIE",
            [4] = "DELTA",
            [5] = "ECHO",
            [6] = "FOXTROT",
        },
        [2] = {
            [1] = "ALPHA",
            [2] = "BRAVO",
            [3] = "CHARLIE",
            [4] = "DELTA",
            [5] = "ECHO",
            [6] = "FOXTROT"
        }
    },
    numberLimit = 5,
    counts = {
        [1] = {
            alpha = 1,
            number = 1,
        },
        [2] = {
            alpha = 1,
            number = 1,
        },
    }
}
-- //Player CSAR
CSAR = true
NAMED_CSAR_DROPZONES = true
CSARAUTOENROLL = false
CSARFreqs = {
    [1] = {
        ["NDB"] = {20,59},
        ["TACAN"] = {10,59}
    },
    [2] = {
        ["NDB"] = {60,99},
        ["TACAN"] = {61,110}
    }
}
CSARBases = {
    [1] = {
        [1] = "Red Forward Field Hospital-1",
		[2] = "Red Forward Field Hospital-2",
		[3] = "Red Forward Field Hospital-3"
    },
    [2] = {
        [1] = "Blue Forward Field Hospital-1",
		[2] = "Blue Forward Field Hospital-2",
		[3] = "Blue Forward Field Hospital-3",
		[4] = "Blue Forward Field Hospital-4",
		[5] = "Blue Forward Field Hospital-5",
		[6] = "Blue Forward Field Hospital-6",
		[7] = "Blue Forward Field Hospital-7",
		[7] = "Blue Forward Field Hospital-8"
    }
}
CSARFreqCollisions = {
    [1] = {
        ["NDB"] = {
            26,27,29,30,31,32,33,34,35,36,37,39,40,41,42,43,44,45
        },
        ["TACAN"] = {
            21,59,10,71
        }
    },
    [2] = {
        ["NDB"] = {
            26,27,29,30,31,32,33,34,35,36,37,39,40,41,42,43,44,45
        },
        ["TACAN"] = {
            21,59,10,71,79,84,85,106,107
        }
    }
}
CSARHunterOptions = {
    [1] = {
        [1] = "Infantry AK ver3",
        [2] = "Infantry AK ver3",
        [3] = "Infantry AK ver3",
        [4] = "Infantry AK ver3",
        [5] = "Infantry AK ver3",
    },
    [2] = {
        [1] = "Infantry AK ver3",
        [2] = "Infantry AK ver3",
        [3] = "Infantry AK ver3",
        [4] = "Infantry AK ver3",
        [5] = "Infantry AK ver3",
    }
}
CSARHunterEliteOptions = {
    [1] = {
        [1] = "LAV-25",
    },
    [2] = {
        [1] = "Cobra",
    }
}
CSARStackZones = {
    [1] = {
        [1] = "RedCsarStack",
    },
    [2] = {
        [1] = "BlueCsarStack",
    }
}
CSARCoverageZones = {
    [1] = {
        [1] = "RedCsarZone-1",
		[2] = "RedCsarZone-2"
    },
    [2] = {
        [1] = "BlueCsarZone-1",
		[2] = "RedCsarZone-2"
    }
}
RandomNames = {}
RandomNames.firstNames = {
    [1] = {
        [1] = {"Antonio","Manuel","Jose","Francisco","David","Juan","Javier","Jose Antonio","Daniel","Jose Luis","Carlos","Jesus","Alejandro","Miguel","Rafael","Pedro","Pablo","Angel","Fernando","Sergio","Luis","Jorge","Alberto","Alvaro","Diego","Adrian","Ramon","Enrique","Andres","Ruben","Vicente","Raul","Ivan","Oscar","Mario","Marcos","Julian","Eduardo","Salvador","Roberto","Guillermo","Gabriel","Emilio","Ignacio","Hugo","Mateo","Nicolas","Iker","Bruno","Gonzalo"},
    },
    [2] = {
        [1] = {"Andreas","Maria","Georgios","Eleni","Costas","Nicos","Panayiotis","Kyriacos","Christos","Charalambos","Anna","Christakis","Georgia","Panayiota","Androulla","Marios","Ioannis","Michalis","Christina","Savvas","Chrystalla","Antonis","Demetris","Elena","Michael","Stelios","Maroulla","Niki","Michalakis","Stella","Androula","Constantinos","Petros","Stavros","Yiannakis","Katerina","Irene","Christodoulos","Marina","Soteris","Despina","Kyriaki","George","Andri","Demetra","Ioanna","Elli","Panicos","Maroula","Pavlos","Anastasia","Demetrios","Andriani","Loizos","Theodora","Theodoros","Pantelis","Nicolas","Panagiota","Loucas","Elias","Costakis","Neophytos","Christoforos","Anastassia","Spyros","Yiannis","Takis","Vassos","Dora","Despo","Mary","Angeliki","Margarita","Sophia","Stavroulla","Eleftheria","Sofia","Giorgos","Kypros","Maro","Christiana","Paraskevi","Constantia","Yiannoula","Alexandros","Antonios","Charis","Philippos","Loukia","Olga","Stavroula","Antonia","Nitsa","Kyriakos","Antonakis","Iacovos","Chrysostomos","Eleftherios","Xenia","Katina","Evangelos","Alexandra","Athina","Panagiotis","Pantelitsa","Myrofora","Antigoni","Andriana","Evangelia","Marianna","Eftychia","Kalliopi","Koulla","Kyriacou","Angela","Leonidas","Lambros","John","Demetrakis","Elisavet","Evanthia","Artemis","Angelos","Nicolaos","Nikos","Gregoris","Evdokia","Adamos","Achilleas","Agathi","Elpida","David","Vasiliki","Zacharias","Chrysoulla","Evgenia","Ioulia","Yiannoulla","Vassiliki","Anastassis","Aristos","Lenia","Eva","Marinos","Stylianos","Kyriakou","Christofis","Elenitsa","Chryso","Athena","Thekla","Thomas","Paris","Soteroulla","Zoe","Varvara","Sophocles","Koula","Demos","Ourania","Androniki","Maritsa","Socrates","Anthoula","Froso","Vassilis","Chloe","Polyxeni","Phanos","Tassos","Anthoulla","Popi","Pambos","Photini","Aliki","Constantina","Paraskevas","Tasoula","Despoina","Myrianthi","Chrysanthos","Paraskevou","Nina","Militsa","Chariklia","Themis","Avgi","Evripides","Menelaos","Loucia","Yiannos","Martha","Chrysanthi","Efstathios","Charalambia","Nikolas","Louiza","Marcos","Emilia","Evi","Gavriel","Chrysoula","Soteroula","Anastassios","Stephanos","Tatiana","Emilios","Renos","Anthi","Doros","Aphrodite","Evridiki","Solon","Mikis","Tasos","Kostas","Alexia","Skevi","Evagoras","Yiangos","Ellada","Alexis","Flora","Susan","Miltiades","Konstantinos","Kallistheni","Victoria","Mamas","Peter","Elpiniki","Sotera","Theodoulos","Cleanthis","Zenon","Rena","Phivos","Margaret","Akis","Alecos","Efthymios","Frixos","Avraam","Kika","Amalia","Theophanis","Athanasia","Theognosia","Sylvia","Ntinos","Georgoula","Myria","Theocharis","Marilena","Photis","Apostolos","Pieris","Efthymia","Prodromos","Minas","Theodossis","Charoula","Katia","Eirini","Dimitris","Vassilios","Lefteris","Varnavas","Louis","Christothea","Tasoulla","Thalia","Lakis","Georgoulla","Loulla","Lazaros","Milia","Yianna","Natalia","Vera","Panikos","Annita","Vasilis","Heracles","Meropi","Patricia","Symeon","Charilaos","Irini","Herodotos","Vasos","Odysseas","Polycarpos","Natasa","Ekaterini","Iosif","Areti","Afroditi","Anastasios"},
    }
}
RandomNames.lastNames = {
    [1] = {
        [1] = {"Snocc","García","Rodríguez","González","Fernández","López","Martínez","Sánchez","Pérez","Gómez","Martín","Jiménez","Ruiz","Hernández","Díaz","Moreno","Muñoz","Álvarez","Romero","Alonso","Gutiérrez","Navarro","Torres","Domínguez","Vázquez","Ramos","Gil","Ramírez","Serrano","Blanco","Suárez","Molina","Morales","Ortega","Delgado","Castro","Ortiz","Rubio","Marín","Sanz","Iglesias","Medina","Garrido","Cortés","Castillo","Santos","Lozano","Guerrero","Cano","Prieto","Méndez"},
    },
    [2] = {
        [1] = {"Georgiou","Charalambous","Ioannou","Constantinou","Christodoulou","Demetriou","Michael","Nicolaou","Andreou","Antoniou","Kyriacou","Savva","Stylianou","Christou","Panayiotou","Petrou","Christoforou","Christofi","Vassiliou","Theodorou","Loizou","Stavrou","Neophytou","Panayi","Philippou","Michaelides","Pavlou","Chrysostomou","Alexandrou","Kyprianou","Louca","Papadopoulos","Panteli","Elia","Eleftheriou","Georgiades","Constantinides","Spyrou","Efstathiou","Ioannides","Demosthenous","Anastassiou","Chrysanthou","Soteriou","Gregoriou","Savvides","Socratous","Achilleos","Kyriakides","Sophocleous","Lambrou","Evangelou","Iacovou","Costa","Aristidou","Papageorgiou","Kyriakou","Nicolaides","Xenophontos","Theocharous","Solomou","Adamou","Nikolaou","Polycarpou","Evripidou","Theophanous","Paraskeva","Efthymiou","Antoniades","Hadjigeorgiou","Avraam","Theodoulou","Cleanthous","Neocleous","Argyrou","Christodoulides","Christofides","Heracleous","Themistocleous","Lazarou","Yiangou","Athanassiou","Sofroniou","Leonidou","Gavriel","Prodromou","Michaelidou","Papadopoulou","Menelaou","Theodossiou","Demetriades","Photiou","Symeou","Aristodemou","Marcou","Herodotou","Pericleous","Loizides","Agathocleous","Mina","Zenonos","Procopiou","Polydorou","Pieri","Economou","Charalambides","Papaioannou","Varnava","Economides","Konstantinou","Petrides","Stephanou","Thoma","Anastasiou","Tryfonos","Apostolou","Papamichael","Kokkinos","Panayides","Aristotelous","Mattheou","Constantinidou","Charalampous","Zachariou","Nicola","Eliades","Aresti","Avgousti","Damianou","Charilaou","Erotokritou","Yiannakou","Georgiadou","Miltiadous","Nearchou","Ioannidou","Panagiotou","Mylonas","Pavlides","Ellinas","Stavrinou","Vasiliou","Agapiou","Agathangelou","Hadjimichael","Odysseos","Evagorou","Stylianides","Zacharia","Savvidou","Paphitis","Iacovides","Papanicolaou","Yianni","Panagi","Polyviou","Kallis","Hadjioannou","Kyriakidou","Costi","Nicolaidou","Manoli","Andronicou","Hadjikyriacou","Violaris","Vassiliades","Orphanides","Kalli","Hadjicharalambous","Mavrommatis","Pittas","Timotheou","Angeli","Neofytou","Patsalides","Iosif","Papademetriou","Tsangarides","Papakyriacou","Kalogirou","Onissiforou","Athanasiou","Dionyssiou","Protopapas","Thrassyvoulou","Papacharalambous","Koumi","Loucaides","Papapetrou","Anastassi","Afxentiou","Dimitriou","Pitsillides","Papachristoforou","Pantelides","Karaolis","Theodotou","Louka","Papaconstantinou","Antoniadou","Constanti","Pierides","Phylactou","Serghiou","Gavrielides","Onoufriou","Markou","Tsangaris","Markides","Papantoniou","Argyrides","Theodosiou","Christodoulidou","Charitou","Filippou","Frangou","Ioackim","Christofidou","Gerolemou","Hadjiyiannis","Toumazou","Demetri","Karayiannis","Poyiadjis","Psaras","Philippides","Papachristodoulou","Xenofontos","Hadjidemetriou","Droussiotis","Stavrinides","Artemiou","Loizidou","Eftychiou","Evgeniou","Sergiou","Vasileiou","Flourentzou","Kleanthous","Sofocleous","Avraamides","Komodromos","Petsas","Zachariades","Angelides","Michail","Paschali","Kakoullis","Iordanou","Papandreou","Orphanou","Theophilou","Demetriadou","Konnaris","Spanos","Anastassiades","Marinou","Ignatiou","Symeonides","Polykarpou","Hadjiloizou","Apostolides","Mylona","Andronikou","Kokkinou","Petridou","Miltiadou","Nicodemou","Theofanous","Hadjinicolaou","Hadjichristodoulou","Nikiforou","Omirou","Economidou","Macris","Payt","Nicou","Roussos","Makrides","Zavros","Sofokleous","Stylianidou","Demou","Solomonides","Kountouris","Chari","Yiannaki","Papa","Theocharides","Yiallouros","Zeniou","Leonida","Steliou","Athinodorou","Epiphaniou","Leontiou","Maratheftis","Shiakallis","Pavlidou","Andrea"}
    }
}
-- //Player Cargo//
CARGO = true
DISABLEF10CARGOSTATUS = false
CAVICS = {
    [1] = {
        [1] = {text = "Scout - Lav-25", typename = "LAV-25"},
        [2] = {text = "FireSupport - Grad MLRS", typename = "Grad"},
        [3] = {text = "Ammo Truck", typename = "KAMAZ Truck"},

    },
    [2] = {
        [1] = {text = "Scout - Cobra", typename = "Cobra"},
        [2] = {text = "FireSupport - Grad MLRS", typename = "Grad"},
        [3] = {text = "Ammo Truck", typename = "KAMAZ Truck"},
    }
}
-- //Airbase Capture//
CAPTURE = false
CAPTUREBASES = {
["Larnaca"] = true,
["Kingsfield"] = true,
["Gecitkale"] = true,
["Pinarbashi"] = true
}
-- //Respawn Groups//
RESPAWNGROUPS = {
--Red Front Depot
    ["Red-Depot-AAA-1"] = 1800, --0.5hr
	["Red-Depot-AAA-2"] = 1800, --0.5hr
	["Red-Depot-AAA-3"] = 1800, --0.5hr
--Red Rear Depot
	["Red-RearDepot-AAA-1"] = 1800, --0.5hr
	["Red-RearDepot-AAA-2"] = 1800, --0.5hr
	["Red-RearDepot-AAA-3"] = 1800, --0.5hr
--Blue Front Depot
	["Blue-Depot-AAA-1"] = 1800, --0.5hr
	["Blue-Depot-AAA-2"] = 1800, --0.5hr
	["Blue-AAA-1"] = 1800, --0.5hr
--Blue Rear Depot
	["Blue-RearDepot-AAA-1"] = 1800, --0.5hr
	["Blue-RearDepot-AAA-2"] = 1800, --0.5hr
--SAMs on triggers
	["Blue-SAM-MR-1"] = 1800, --0.5hr
	["Blue-SAM-MR-2"] = 1800, --0.5hr
	["Blue-SAM-MR-3"] = 1800, --0.5hr
	["Blue-SAM-LR-1"] = 1800, --0.5hr
--Silkworms
	["Blue-ASHM-1"] = 1800, --0.5hr
	["Blue-ASHM-SHORAD-1"] = 1800, --0.5hr
	["Blue-ASHM-2"] = 1800, --0.5hr
	["Blue-ASHM-SHORAD-2"] = 1800, --0.5hr
	["Blue-ASHM-3"] = 1800, --0.5hr
	["Blue-ASHM-SHORAD-3"] = 1800, --0.5hr
	["Blue-ASHM-4"] = 1800, --0.5hr
	["Blue-ASHM-SHORAD-4"] = 1800, --0.5hr
--Airfield Defences
	["Blue-AirfieldDefence-AAA-1"] = 1800, --0.5hr
	["Blue-AirfieldDefence-AAA-2"] = 1800, --0.5hr
	["Blue-AirfieldDefence-AAA-3"] = 1800, --0.5hr
	["Blue-AirfieldDefence-AAA-4"] = 1800, --0.5hr
	["BLUE-AAA-2"] = 1800, --0.5hr
	["BLUE-AAA-3"] = 1800, --0.5hr
--TASWC
	["Red-ASW-Patrol-Air"] = 1800, --0.5hr
	["Blue-ASW-Patrol-Air"] = 1800, --0.5hr
--Red Ships
	["RedCarrier-1"] = 1800, --0.5hr
	["RedCarrier-2"] = 1800, --0.5hr
	["RedSupplyShip-1"] = 1800, --0.5hr
	["RedSurfaceGroup"] = 1800, --0.5hr
	["RedHarbourGroup"] = 1800, --0.5hr
--Blue Ships
	["BlueASWGroup"] = 1800, --0.5hr
}
-- //Trigger Codes//
-- 1st num = side
-- 2nd num = type: 1 = SR, 2 = MR, 3 = LR, 4 = AAA, 5 = SHORAD
-- 3rd num = site num
-- 4th num = flag num (0 = Eval Plane, 2 = Eval Miss)
-- //TASWC//
FIXEDWINGANTISHIPGROUPS = {
    [1] = "Red-Antiship",
    [2] = "Blue-Antiship",
}
FIXEDWINGANTISHIPGROUPTARGETDELAY = {
    [1] = 120,
    [2] = 120
}
PROSECUTORS = {
	--Red
	--Blue
    ["Blue-ASHM-1"] = {
        coalition = 2,
        engagementTypes = {["surface"] = true},
        range = 100, --km
    },
	["Blue-ASHM-2"] = {
        coalition = 2,
        engagementTypes = {["surface"] = true},
        range = 100, --km
    },
	["Blue-ASHM-3"] = {
        coalition = 2,
        engagementTypes = {["surface"] = true},
        range = 100, --km
    },
	["Blue-ASHM-4"] = {
        coalition = 2,
        engagementTypes = {["surface"] = true},
        range = 100, --km
    },
}
PATROLS = {
	--Red
    ["Red-ASW-Patrol-Air"] = {
        coalition = 1,
        sonarEnabled = false,
        searchRange = 150, --km
        sonarRange =  0,--m
    },
	["RedSurfaceGroup"] = {
        coalition = 1,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
	["RedSupplyShip-1"] = {
        coalition = 1,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
	["RedCarrier-1"] = {
        coalition = 1,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
	["RedCarrier-2"] = {
        coalition = 1,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
	["RedHarbourGroup"] = {
        coalition = 1,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
	--Blue
	["Blue-ASW-Patrol-Air"] = {
        coalition = 2,
        sonarEnabled = false,
        searchRange = 150, --km
        sonarRange =  0,--m
    },
	["BlueASWGroup"] = {
        coalition = 2,
        sonarEnabled = true,
        searchRange = 140, --km
        sonarRange =  18000,--m
    },
}
NEUTRALSHIPS = {
    [1] = "HandyWind",
    [2] = "Dry-cargo ship-2",
    [3] = "ELNYA",
    [4] = "ZWEZDNY",
}
NEUTRALSHIPROUTES = 13
-- //Misc//
PROTECT_HELICOPTERS = false
PAIDTHEPRICE = false
RARETANKS = true
-- //Unit Definitions//
Platoons = {
    [1] = {
        ["Armor"] = {
            [1] = "M-60",
            [2] = "M-60",
            [3] = "M-60",
			[4] = "M-60",
			[5] = "KAMAZ Truck"
        },
        ["Mech"] = {
            [1] = "AAV7",
            [2] = "AAV7",
            [3] = "AAV7",
			[4] = "AAV7",
            [5] = "KAMAZ Truck"
        },
        ["Inf"] = {
            [1] = "M-113",
            [2] = "M-113",
            [3] = "M-113",
			[4] = "M-113",
            [5] = "KAMAZ Truck"
        },
        ["DeployedInf"] = {
            [1] = "Soldier RPG",
            [2] = "Infantry AK ver3",
            [3] = "Infantry AK ver3",
            [4] = "Soldier RPG",
            [5] = "Infantry AK ver3",
            [6] = "Infantry AK ver3",
            [7] = "Soldier RPG"
        },
        ["FuelConvoy"] = {
            [1] = "HarborTug"
        },
        ["AmmoConvoy"] = {
            [1] = "HarborTug"
        },
        ["EquipmentConvoy"] = {
            [1] = "HarborTug"
        },
        ["EmbeddedAD"] = {
            [1] = "tt_DSHK",
            [2] = "KAMAZ Truck"
        },
        ["EmbeddedADHigh"] = {
            [1] = "CHAP_Ural4320_ZU232",
            [2] = "KAMAZ Truck"
        },
        ["Shipping"] = {
            [1] = "atconveyor"
        }
    },
    [2] = {
        ["Armor"] = {
            [1] = "Leopard1A3",
            [2] = "Leopard1A3",
			[3] = "Leopard1A3",
            [4] = "Leopard1A3",
            [5] = "KAMAZ Truck"
        },
        ["Mech"] = {
            [1] = "MCV-80",
            [2] = "MCV-80",
            [3] = "MCV-80",
			[4] = "MCV-80",
            [5] = "KAMAZ Truck"
        },
        ["Inf"] = {
            [1] = "M-113",
			[2] = "M-113",
            [3] = "M-113",
            [4] = "M-113",
            [5] = "KAMAZ Truck"
        },
        ["DeployedInf"] = {
            [1] = "Soldier RPG",
            [2] = "Infantry AK ver3",
            [3] = "Infantry AK ver3",
            [4] = "Soldier RPG",
            [5] = "Infantry AK ver3",
            [6] = "Infantry AK ver3",
            [7] = "Soldier RPG"
        },
        ["FuelConvoy"] = {
            [1] = "Cobra",
            [2] = "KAMAZ Truck",
            [3] = "KAMAZ Truck",
            [4] = "KAMAZ Truck",
            [5] = "KAMAZ Truck",
            [6] = "KAMAZ Truck",
            [7] = "KAMAZ Truck",
            [8] = "Cobra",
        },
        ["AmmoConvoy"] = {
            [1] = "Cobra",
            [2] = "KAMAZ Truck",
            [3] = "KAMAZ Truck",
            [4] = "KAMAZ Truck",
            [5] = "KAMAZ Truck",
            [6] = "KAMAZ Truck",
            [7] = "KAMAZ Truck",
            [8] = "Cobra",
        },
        ["EquipmentConvoy"] = {
            [1] = "Cobra",
            [2] = "KAMAZ Truck",
            [3] = "KAMAZ Truck",
            [4] = "KAMAZ Truck",
            [5] = "KAMAZ Truck",
            [6] = "KAMAZ Truck",
            [7] = "KAMAZ Truck",
            [8] = "Cobra",
        },
        ["EmbeddedAD"] = {
            [1] = "tt_DSHK",
            [2] = "KAMAZ Truck"
        },
        ["EmbeddedADHigh"] = {
            [1] = "CHAP_Ural4320_ZU232",
			[2] = "KAMAZ Truck"
        },
        ["Shipping"] = {
            [1] = "ELNYA"
        }
    }
}
PlatoonUnitCarrierTypeNames = {
    ["AAV7"] = "IFV",
    ["MCV-80"] = "IFV",
	["M-113"] = "APC",
    --["Bedford_MWD"] = "APC",
}
PltStrengths = {
    [1] = 15,
    [2] = 4 + #Platoons[1]["DeployedInf"],
    [3] = 3 + #Platoons[1]["DeployedInf"],
    [7] = 2
}
PltCosts = {
    [1] = {
        [1] = 8, --fuel
        [2] = 15, --ammo
        [3] = 4, --equipment
    },
    [2] = {
        [1] = 4, --fuel
        [2] = 4, --ammo
        [3] = 2, --equipment
    },
    [3] = {
        [1] = 3, --fuel
        [2] = 2, --ammo
        [3] = 1, --equipment
    },
    [7] = {
        [1] = 4, --fuel
        [2] = 2, --ammo
        [3] = 2, --equipment
    },
}
CompanyCompTiers = {
    [0] = {composition = nil},
    [1] = {
        --tank, tank, apc, AD
        composition = {3,1,1,7},
    },
    [2] = {
        --tank, ifv, apc, AD
        composition = {2,1,3,7},
    },
    [3] = {
        --ifv, ifv, apc, AD
        composition = {2,2,3,7},
    },
    [4] = {
        --ifv, apc, apc, AD
        composition = {2,3,3,7},
    },
    [5] = {
        --tank, tank, apc
        composition = {3,1,3,7},
    },
    [6] = {
        --tank, ifv, apc
        composition = {3,1,2},
    },
    [7] = {
        -- ifv, ifv, apc
        composition = {2,2,3},
    },
    [8] = {
        -- ifv, apc, apc
        composition = {2,3,3},
    },
    [9] = {
        -- apc, apc, apc
        composition = {3,3,3},
    },
}