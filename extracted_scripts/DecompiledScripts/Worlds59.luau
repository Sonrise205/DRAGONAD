local v0 = false;
local v1 = false;
local v2 = false;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Workspace_0 = game:GetService("Workspace");
local v6 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("EventConstants");
local v9 = l_Sonar_0("Constants");
local function _(v10) --[[ Line: 15 ]] --[[ Name: GetEventReleaseTime ]]
    -- upvalues: v6 (copy), l_ServerStorage_0 (copy), l_Workspace_0 (copy)
    if v6 then
        return l_ServerStorage_0.EventContent:FindFirstChild(v10).ReleaseTime.Value;
    else
        return l_Workspace_0:WaitForChild((("%*ReleaseTime"):format(v10))).Value;
    end;
end;
local v12 = {
    Lobby = {
        UnlockByDefault = true, 
        LayoutOrder = 1, 
        Index = 1, 
        GameId = 3475397644, 
        TestGameId = 6782499449, 
        LiveTestGameId = 13411993968, 
        DisplayName = "Origins", 
        WanderingFishTrader = true, 
        WorldMissionsUnlocksWorld = {
            "Undercity", 
            "Grassland"
        }, 
        DiscoveredSpecies = {
            "Dummy", 
            "Cocovira", 
            "Atarix"
        }, 
        Soundtrack = {
            ["rbxassetid://9062926694"] = 0.2, 
            ["rbxassetid://3839119026"] = 0.2, 
            ["rbxassetid://78985576987780"] = 0.2
        }, 
        Image = 8826959002, 
        TeleportImage = "rbxassetid://7472361349", 
        NestImage = 72994635681394, 
        NestBoostsRequired = 1, 
        WorldIcon = "rbxassetid://14050961846", 
        WorldProgression = "Early", 
        WorldEggName = "RedEggBoy", 
        MiniMap = {
            Image = "rbxassetid://120662050190870", 
            Region = {
                Default = "rbxassetid://120662050190870"
            }, 
            Rotation = -90, 
            Corners = {
                Vector3.new(-3300, 1101, -3300, 0), 
                (Vector3.new(3300, -379, 3300, 0))
            }
        }, 
        IgnoreTeleportBackToAdventure = true
    }, 
    Undercity = {
        UnlockByDefault = false, 
        DontNotify = true, 
        LayoutOrder = -1, 
        Index = 2, 
        GameId = 4601778915, 
        TestGameId = 6946103039, 
        LiveTestGameId = 13467375096, 
        RaceRingColor = Color3.fromRGB(101, 186, 111), 
        PreviousWorld = "Lobby", 
        Soundtrack = {
            ["rbxassetid://133985728468827"] = 0.2
        }, 
        Image = 8826972637, 
        TeleportImage = "rbxassetid://7472376390", 
        MiniMap = {
            Image = "rbxassetid://125923269854570", 
            Region = {
                Default = "rbxassetid://125923269854570"
            }, 
            Corners = {
                Vector3.new(-2200, 101, -2400, 0), 
                (Vector3.new(100, 821, -200, 0))
            }
        }, 
        IgnoreTeleportBackToAdventure = true
    }, 
    Grassland = {
        Index = 3, 
        GameId = 3475419198, 
        TestGameId = 6946069477, 
        LiveTestGameId = 13467363410, 
        RaceRingColor = Color3.fromRGB(101, 186, 111), 
        UnlockColor = Color3.fromRGB(203, 255, 107), 
        WanderingFishTrader = true, 
        DontNotify = true, 
        PreviousWorld = "Lobby", 
        DiscoveredSpecies = {
            "Tigrilia", 
            "Saurium"
        }, 
        Soundtrack = {
            ["rbxassetid://9062919763"] = 0.2, 
            ["rbxassetid://106112166196134"] = 0.2
        }, 
        Image = 8826950458, 
        TeleportImage = "rbxassetid://15515691676", 
        NestImage = 76631564547313, 
        NestBoostsRequired = 1, 
        WorldIcon = "rbxassetid://14050962623", 
        WorldMissionsUnlocksWorld = "Jungle", 
        WorldProgression = "Early", 
        WorldEggName = "GrasslandEgg", 
        DontUnlock = true, 
        LevelDisplay = "LVL 2-3", 
        MiniMap = {
            Image = "rbxassetid://132847244315482", 
            Region = {
                Default = "rbxassetid://132847244315482"
            }, 
            Corners = {
                Vector3.new(-2000, -179, -1900, 0), 
                (Vector3.new(2000, 1401, 2100, 0))
            }
        }
    }, 
    Jungle = {
        UnlockByDefault = false, 
        Index = 4, 
        GameId = 3475422608, 
        TestGameId = 6946067910, 
        LiveTestGameId = 13467365306, 
        RaceRingColor = Color3.fromRGB(31, 140, 31), 
        UnlockColor = Color3.fromRGB(77, 190, 75), 
        WanderingFishTrader = true, 
        PreviousWorld = "Grassland", 
        DiscoveredSpecies = {
            "Palus", 
            "Dexyn", 
            "Geliklen"
        }, 
        Soundtrack = {
            ["rbxassetid://133217393821911"] = 0.2
        }, 
        Image = 8826952894, 
        TeleportImage = "rbxassetid://8042982078", 
        NestImage = 82116838000268, 
        NestBoostsRequired = 2, 
        WorldIcon = "rbxassetid://14050962238", 
        WorldMissionsUnlocksWorld = {
            "Volcano"
        }, 
        WorldProgression = "Early", 
        WorldEggName = "Jungle", 
        LevelDisplay = "LVL 4-5", 
        MiniMap = {
            Image = "rbxassetid://88350861775053", 
            Region = {
                Default = "rbxassetid://88350861775053"
            }, 
            Corners = {
                Vector3.new(-1400, -299, -1500, 0), 
                (Vector3.new(1600, 621, 1300, 0))
            }
        }
    }, 
    Volcano = {
        UnlockByDefault = false, 
        Index = 5, 
        GameId = 3487210751, 
        TestGameId = 6946079210, 
        LiveTestGameId = 13467365662, 
        RaceRingColor = Color3.fromRGB(255, 88, 38), 
        UnlockColor = Color3.fromRGB(255, 127, 35), 
        WanderingFishTrader = true, 
        PreviousWorld = "Jungle", 
        DiscoveredSpecies = {
            "Numine", 
            "Magmip", 
            "Venu", 
            "Bizaltidath"
        }, 
        Soundtrack = {
            ["rbxassetid://89983533518902"] = 0.2
        }, 
        Image = 9437442948, 
        TeleportImage = "rbxassetid://9430074264", 
        NestImage = 73548446335315, 
        NestBoostsRequired = 3, 
        WorldIcon = "rbxassetid://14050964131", 
        WorldMissionsUnlocksWorld = "Tundra", 
        WorldProgression = "Mid", 
        WorldEggName = "Volcano", 
        MiniMap = {
            Image = "rbxassetid://104373707714111", 
            Corners = {
                Vector3.new(-3600, -200, -2700, 0), 
                (Vector3.new(2200, 1223.633056640625, 3100, 0))
            }
        }
    }, 
    Tundra = {
        UnlockByDefault = false, 
        Index = 6, 
        GameId = 3623549100, 
        TestGameId = 6946078504, 
        LiveTestGameId = 13467365849, 
        RaceRingColor = Color3.fromRGB(120, 255, 255), 
        UnlockColor = Color3.fromRGB(197, 249, 255), 
        WanderingFishTrader = true, 
        DragonRaces = true, 
        PreviousWorld = "Volcano", 
        DiscoveredSpecies = {
            "Glacegar", 
            "Alrenoth", 
            "Sylva", 
            "Howler"
        }, 
        Soundtrack = {
            ["rbxassetid://6950233514"] = 0.2, 
            ["rbxassetid://75289036000567"] = 0.2
        }, 
        Image = 8826970608, 
        TeleportImage = "rbxassetid://14109662615", 
        NestImage = 90535796553159, 
        NestBoostsRequired = 4, 
        WorldIcon = "rbxassetid://14050961382", 
        WorldMissionsUnlocksWorld = "Ocean", 
        WorldProgression = "Mid", 
        WorldEggName = "IceEgg", 
        MiniMap = {
            Image = "rbxassetid://136445901737732", 
            Region = {
                Default = "rbxassetid://136445901737732"
            }, 
            Corners = {
                Vector3.new(-2200, 1001, -1400, 0), 
                (Vector3.new(2300, 2321, 2900, 0))
            }
        }
    }, 
    Ocean = {
        Index = 7, 
        GameId = 3737848045, 
        TestGameId = 6946087871, 
        LiveTestGameId = 13467365981, 
        RaceRingColor = Color3.fromRGB(110, 112, 255), 
        UnlockColor = Color3.fromRGB(89, 189, 255), 
        WanderingFishTrader = true, 
        PreviousWorld = "Tundra", 
        DiscoveredSpecies = {
            "Krekiz", 
            "Amphyll", 
            "Enkylous", 
            "Taraka", 
            "Coralina"
        }, 
        Soundtrack = {
            ["rbxassetid://120531155103716"] = 0.2
        }, 
        Image = 10319988422, 
        TeleportImage = "rbxassetid://10320067075", 
        NestImage = 91817400181544, 
        NestBoostsRequired = 5, 
        WorldIcon = "rbxassetid://14050962029", 
        WorldMissionsUnlocksWorld = "Desert", 
        WorldProgression = "Mid", 
        WorldEggName = "OceanEgg", 
        MiniMap = {
            Image = "rbxassetid://124173658809902", 
            Region = {
                Default = "rbxassetid://124173658809902"
            }, 
            Corners = {
                Vector3.new(-1700, -299, -900, 0), 
                (Vector3.new(1400, 821, 2700, 0))
            }
        }
    }, 
    Desert = {
        Index = 8, 
        GameId = 3752680052, 
        TestGameId = 6946087249, 
        LiveTestGameId = 13467366103, 
        RaceRingColor = Color3.fromRGB(255, 249, 66), 
        UnlockColor = Color3.fromRGB(255, 202, 142), 
        WanderingFishTrader = true, 
        PreviousWorld = "Ocean", 
        DiscoveredSpecies = {
            "Agricos", 
            "Ferorex", 
            "Khepera", 
            "Dunvolth"
        }, 
        Soundtrack = {
            ["rbxassetid://17732764639"] = 0.2, 
            ["rbxassetid://129603676701157"] = 0.2
        }, 
        Image = 17768890587, 
        TeleportImage = "rbxassetid://17768710131", 
        NestImage = 124438016390921, 
        NestBoostsRequired = 6, 
        WorldIcon = "rbxassetid://14050963099", 
        WorldMissionsUnlocksWorld = "Fantasy", 
        WorldProgression = "Late", 
        WorldEggName = "DesertEgg", 
        MiniMap = {
            Image = "rbxassetid://90275111890408", 
            Region = {
                Default = "rbxassetid://90275111890408"
            }, 
            Corners = {
                Vector3.new(-3400, -99, -3400, 0), 
                (Vector3.new(4600, 2821, 3100, 0))
            }
        }
    }, 
    Fantasy = {
        Index = 9, 
        GameId = 4174118306, 
        TestGameId = 6946094413, 
        LiveTestGameId = 13467366198, 
        RaceRingColor = Color3.fromRGB(226, 106, 255), 
        UnlockColor = Color3.fromRGB(255, 97, 200), 
        WanderingFishTrader = true, 
        PreviousWorld = "Desert", 
        DiscoveredSpecies = {
            "Taihoa", 
            "Zeipera", 
            "Mother Dragon", 
            "Bisonture"
        }, 
        Soundtrack = {
            ["rbxassetid://6322827208"] = 0.2, 
            ["rbxassetid://106459500794531"] = 0.2
        }, 
        Image = 8826948430, 
        TeleportImage = "rbxassetid://10997974038", 
        NestImage = 121810314694768, 
        NestBoostsRequired = 7, 
        WorldIcon = "rbxassetid://14050962837", 
        WorldMissionsUnlocksWorld = "Toxic", 
        WorldProgression = "Late", 
        WorldEggName = "FantasyEgg", 
        MiniMap = {
            Image = "rbxassetid://80890157598299", 
            Corners = {
                Vector3.new(-2600, -399, -3150, 0), 
                (Vector3.new(3100, 1121, 2550, 0))
            }
        }
    }, 
    Toxic = {
        Index = 10, 
        GameId = 4728805070, 
        TestGameId = 6946095263, 
        LiveTestGameId = 13467366310, 
        RaceRingColor = Color3.fromRGB(0, 255, 0), 
        UnlockColor = Color3.fromRGB(85, 255, 0), 
        WanderingFishTrader = true, 
        DisplayName = "Wasteland", 
        PreviousWorld = "Fantasy", 
        DiscoveredSpecies = {
            "Neroxide", 
            "Venid", 
            "Radidon"
        }, 
        Soundtrack = {
            ["rbxassetid://135384611715431"] = 0.2
        }, 
        Image = 8908233562, 
        TeleportImage = "rbxassetid://7472365719", 
        NestImage = 139752799932306, 
        NestBoostsRequired = 8, 
        WorldIcon = "rbxassetid://14050961074", 
        WorldMissionsUnlocksWorld = "Prehistoric", 
        WorldProgression = "Late", 
        WorldEggName = "ToxicEgg", 
        MiniMap = {
            Image = "rbxassetid://106971511292576", 
            Region = {
                Default = "rbxassetid://106971511292576"
            }, 
            Corners = {
                Vector3.new(-3600, -199, -3600, 0), 
                (Vector3.new(3600, 921, 3600, 0))
            }
        }
    }, 
    Prehistoric = {
        Index = 11, 
        GameId = 4869039553, 
        TestGameId = 6946096256, 
        LiveTestGameId = 13467373807, 
        RaceRingColor = Color3.fromRGB(255, 128, 0), 
        UnlockColor = Color3.fromRGB(255, 128, 0), 
        Prehistoric = Color3.fromRGB(158, 96, 45), 
        WanderingFishTrader = true, 
        FoodSacrificer = true, 
        WorldMissionsUnlocksWorld = {
            "Shinrin"
        }, 
        PreviousWorld = "Toxic", 
        DiscoveredSpecies = {
            "Zinthros", 
            "Soukeyi", 
            "Rhyndac", 
            "Chronocus"
        }, 
        Soundtrack = {
            ["rbxassetid://131102036226737"] = 0.2
        }, 
        Image = 8826965982, 
        TeleportImage = "rbxassetid://7472364858", 
        NestImage = 138778901759367, 
        NestBoostsRequired = 8, 
        WorldIcon = "rbxassetid://14050961630", 
        WorldProgression = "Late", 
        WorldEggName = "PrehistoricEgg", 
        MiniMap = {
            Image = "rbxassetid://135649509904201", 
            Region = {
                Default = "rbxassetid://135649509904201"
            }, 
            Corners = {
                Vector3.new(-2100, -99, -3600, 0), 
                (Vector3.new(2800, 1221, 2700, 0))
            }
        }
    }, 
    Shinrin = {
        Index = 12, 
        GameId = 125804922932357, 
        TestGameId = 8347838789, 
        LiveTestGameId = 127853591766847, 
        LevelDisplay = "LVL 19-23", 
        RaceRingColor = Color3.fromRGB(255, 128, 0), 
        UnlockColor = Color3.fromRGB(255, 128, 0), 
        Prehistoric = Color3.fromRGB(158, 96, 45), 
        WanderingFishTrader = true, 
        DragonRaces = true, 
        PreviousWorld = "Prehistoric", 
        DiscoveredSpecies = {
            "Suiikipon", 
            "Yaruakura", 
            "Onagajin", 
            "Mistrasune", 
            "Karukiri"
        }, 
        Soundtrack = {
            ["rbxassetid://95572371641530"] = 0.2
        }, 
        Image = 97298315609068, 
        TeleportImage = "rbxassetid://115802889732355", 
        NestImage = 110338177092782, 
        NestBoostsRequired = 8, 
        WorldIcon = "rbxassetid://121914622788747", 
        WorldProgression = "Late", 
        WorldEggName = "ShinrinEgg", 
        MiniMap = {
            Image = "rbxassetid://80132985253448", 
            Region = {
                Default = "rbxassetid://80132985253448"
            }, 
            Corners = {
                Vector3.new(-5200, -3101, -7400, 0), 
                (Vector3.new(4800, 479, 2600, 0))
            }
        }
    }, 
    Easter2025 = if not v8.IsActiveEvent("EventEaster") then nil else {
        StartWorld = -1, 
        LayoutOrder = 0, 
        DontNotify = true, 
        EventWorld = true, 
        DisplayName = "EasterWorld", 
        LevelDisplay = "", 
        Index = 12, 
        GameId = 5777228223, 
        TestGameId = 5700478199, 
        LiveTestGameId = 13467378458, 
        UnlockOnRelease = true, 
        ReleaseMessage = "The Easter Event world has released, use the World Teleport to travel there!", 
        ReleaseTime = if v6 then l_ServerStorage_0.EventContent:FindFirstChild("EasterEvent").ReleaseTime.Value else l_Workspace_0:WaitForChild("EasterEventReleaseTime").Value, 
        DiscoveredSpecies = {
            "Skyrix", 
            "Aranga", 
            "Ayatrice", 
            "Falugeis", 
            "Verscervus", 
            "Mielebee", 
            "Gaulyra", 
            "Yggdraten", 
            "Catruca"
        }, 
        Soundtrack = {
            ["rbxassetid://1837120346"] = 0.25, 
            ["rbxassetid://9046651755"] = 0.25, 
            ["rbxassetid://1839671781"] = 0.25
        }, 
        Image = 16826735256, 
        TeleportImage = "rbxassetid://16940067364", 
        TextColor = Color3.fromRGB(235, 70, 241), 
        TextStrokeColor = Color3.fromRGB(108, 33, 112), 
        Position = UDim2.new(0.5, 0, 0.9, 0), 
        Size = UDim2.new(1, 0, 0.2, 0), 
        NotSuitableForChina = true
    }, 
    Galaxy2025 = if not v8.IsActiveEvent("EventGalaxy") then nil else {
        StartWorld = -1, 
        LayoutOrder = 0, 
        DontNotify = true, 
        EventWorld = true, 
        DisplayName = "Galaxy", 
        LevelDisplay = "", 
        Index = 12, 
        GameId = 5777228223, 
        TestGameId = 6946100808, 
        LiveTestGameId = 13467378458, 
        UnlockOnRelease = true, 
        ReleaseMessage = "The Galaxy Event world has released, use the World Teleport to travel there!", 
        ReleaseTime = if v6 then l_ServerStorage_0.EventContent:FindFirstChild("EventGalaxy").ReleaseTime.Value else l_Workspace_0:WaitForChild("EventGalaxyReleaseTime").Value, 
        DiscoveredSpecies = {
            "Cybernid", 
            "Xerthos", 
            "Robodon", 
            "Mechanoxide", 
            "Motorouk", 
            "RoborusX", 
            "Gundrakken"
        }, 
        Soundtrack = {
            ["rbxassetid://1845520384"] = 0.25
        }, 
        Image = 9920646036, 
        TeleportImage = "rbxassetid://9921983577", 
        TextColor = Color3.fromRGB(82, 146, 234), 
        TextStrokeColor = Color3.fromRGB(70, 43, 140), 
        Position = UDim2.new(0.5, 0, 0.9, 0), 
        Size = UDim2.new(1, 0, 0.25, 0), 
        NotSuitableForChina = true, 
        NestImage = 17720433305, 
        MiniMap = {
            Image = "rbxassetid://121269211701691", 
            Region = {
                Default = "rbxassetid://121269211701691"
            }, 
            Corners = {
                Vector3.new(-1100, 501, -1100, 0), 
                (Vector3.new(1200, -279, 1200, 0))
            }
        }
    }, 
    Solstice2025 = if not v8.IsActiveEvent("EventSolstice") then nil else {
        StartWorld = -1, 
        LayoutOrder = 0, 
        DontNotify = true, 
        EventWorld = true, 
        DisplayName = "Solstice", 
        Index = 12, 
        GameId = 5777228223, 
        TestGameId = 6946100808, 
        LiveTestGameId = 13467378458, 
        UnlockOnRelease = true, 
        ReleaseMessage = "The Solstice Event world has released, use the World Teleport to travel there!", 
        ReleaseTime = if v6 then l_ServerStorage_0.EventContent:FindFirstChild("EventSolstice").ReleaseTime.Value else l_Workspace_0:WaitForChild("EventSolsticeReleaseTime").Value, 
        DiscoveredSpecies = {
            "Solarizon", 
            "Hexalios", 
            "Volkumos", 
            "Casirius", 
            "Cosmalisk", 
            "Quahtona", 
            "Quetzaloctli", 
            "Lunaesol"
        }, 
        Soundtrack = {
            ["rbxassetid://1837580819"] = 0.25
        }, 
        Speaker = {
            Name = "Event", 
            NameColor = Color3.fromRGB(216, 47, 50)
        }, 
        Image = 10558142045, 
        TeleportImage = "rbxassetid://10629965569", 
        TextColor = Color3.fromRGB(234, 141, 64), 
        TextStrokeColor = Color3.fromRGB(140, 34, 13), 
        Position = UDim2.new(0.5, 0, 0.9, 0), 
        Size = UDim2.new(1, 0, 0.25, 0), 
        NotSuitableForChina = true, 
        NestImage = 18773943469, 
        MiniMap = {
            Image = "rbxassetid://97803341054035", 
            Corners = {
                Vector3.new(-2200, 0, -2200, 0), 
                (Vector3.new(2200, 0, 2200, 0))
            }
        }
    }, 
    Halloween2025 = if not v8.IsActiveEvent("EventHalloween") then nil else {
        StartWorld = -1, 
        LayoutOrder = 0, 
        DontNotify = true, 
        EventWorld = true, 
        DisplayName = "SpookyCastle", 
        LevelDisplay = "", 
        Index = 12, 
        GameId = 5777228223, 
        TestGameId = 6946100808, 
        LiveTestGameId = 13467378458, 
        UnlockOnRelease = true, 
        ReleaseMessage = "The Halloween Event world has released, use the World Teleport to travel there!", 
        ReleaseTime = if v6 then l_ServerStorage_0.EventContent:FindFirstChild("EventHalloween").ReleaseTime.Value else l_Workspace_0:WaitForChild("EventHalloweenReleaseTime").Value, 
        DiscoveredSpecies = {
            "Skelltor", 
            "Paukiki", 
            "Dysuva", 
            "Scrawei", 
            "Paranox", 
            "Araneaix", 
            "Goliatomb", 
            "Dratheros", 
            "Djaevelhest", 
            "Nightmare Paranox", 
            "Khorgeryn", 
            "Cryptillow"
        }, 
        Soundtrack = {
            ["rbxassetid://75850329178886"] = 0.5
        }, 
        Speaker = {
            Name = "Event", 
            NameColor = Color3.fromRGB(255, 85, 0)
        }, 
        Image = 11319284903, 
        TeleportImage = "rbxassetid://93338811014697", 
        TextColor = Color3.fromRGB(255, 85, 0), 
        TextStrokeColor = Color3.fromRGB(135, 45, 0), 
        Position = UDim2.new(0.5, 0, 0.9, 0), 
        Size = UDim2.new(1, 0, 0.25, 0), 
        NotSuitableForChina = true, 
        NestImage = 117695502076318, 
        MiniMap = {
            Image = "rbxassetid://128617710519540", 
            Corners = {
                Vector3.new(-800, -1000, -1800, 0), 
                (Vector3.new(2500, 1750, 1500, 0))
            }
        }
    }, 
    Christmas2025 = if not v8.IsActiveEvent("EventChristmas") then nil else {
        LayoutOrder = -1, 
        DontNotify = true, 
        EventWorld = true, 
        DisplayName = "WinterWonderland", 
        Index = 12, 
        GameId = 5777228223, 
        TestGameId = 6946100808, 
        LiveTestGameId = 13467378458, 
        UnlockOnRelease = true, 
        ReleaseMessage = "The Winter Event world has released, use the World Teleport to travel there!", 
        ReleaseTime = if v6 then l_ServerStorage_0.EventContent:FindFirstChild("EventChristmas").ReleaseTime.Value else l_Workspace_0:WaitForChild("EventChristmasReleaseTime").Value, 
        DiscoveredSpecies = {
            "Avefir", 
            "Skriffei", 
            "Yulereinn", 
            "Tosknir", 
            "Nadaler", 
            "Hielochiim", 
            "Firifeller", 
            "Allpehourn", 
            "Vyreas", 
            "AncientTosknir", 
            "Penguitus", 
            "Polairistel", 
            "Stratalix"
        }, 
        Soundtrack = {
            ["rbxassetid://96076362422871"] = 0.5
        }, 
        Speaker = {
            Name = "Event", 
            NameColor = Color3.fromRGB(8, 202, 255)
        }, 
        Image = 8827743828, 
        TeleportImage = "rbxassetid://8267257241", 
        NestImage = 139335390606645, 
        TextColor = Color3.fromRGB(8, 202, 255), 
        TextStrokeColor = Color3.fromRGB(5, 80, 159), 
        Position = UDim2.new(0.5, 0, 0.9, 0), 
        Size = UDim2.new(1, 0, 0.25, 0), 
        NotSuitableForChina = true, 
        MiniMap = {
            Image = "rbxassetid://72013671914489", 
            Corners = {
                Vector3.new(-3000, -250, -1850, 0), 
                (Vector3.new(3000, 1100, 4150, 0))
            }
        }
    }
};
local v13 = if game.PlaceId ~= 96480941847839 then game.PlaceId else 13411993968;
local _ = function(v14) --[[ Line: 850 ]] --[[ Name: isGameBuild ]]
    -- upvalues: v12 (copy), v13 (copy)
    for _, v16 in pairs(v12) do
        if v13 == v16[v14] then
            return true;
        end;
    end;
    return false;
end;
local v18;
for _, v20 in pairs(v12) do
    if v13 == v20.TestGameId then
        v18 = true;
        v0 = true;
    end;
    if v0 then
        break;
    end;
end;
if not v0 then
    v18 = false;
end;
v0 = false;
local v21;
for _, v23 in pairs(v12) do
    if v13 == v23.LiveTestGameId then
        v21 = true;
        v1 = true;
    end;
    if v1 then
        break;
    end;
end;
if not v1 then
    v21 = false;
end;
v1 = false;
local v24;
for _, v26 in pairs(v12) do
    if v13 == v26.GameId then
        v24 = true;
        v2 = true;
    end;
    if v2 then
        break;
    end;
end;
if not v2 then
    v24 = false;
end;
v2 = false;
if not v18 and not v21 and not v24 then
    warn("This game has no id. Setting to test build.");
    v18 = true;
end;
for v27, v28 in pairs(v12) do
    v28.Name = v27;
    v28.GameId = v18 and v28.TestGameId or v21 and v28.LiveTestGameId or v28.GameId;
    v28.DontReplicate = true;
    v28.Category = "World";
    if v28.Image then
        v28.Image = string.format(v9.AssetString, v28.Image);
    end;
    if v28.PreviousWorld then
        v28.SpeciesToDiscover = v12[v28.PreviousWorld].DiscoveredSpecies;
    end;
end;
v9.IsTestGame = v18;
v9.IsLiveTestGame = v21;
if v18 then
    v9.GamePlaceId = v9.TestGamePlaceId;
end;
if v6 then
    if v18 then
        warn("Worlds - Setting game ids to Dragoneers Test Build!");
        return v12;
    elseif v21 then
        warn("Worlds - Setting game ids to Test Build!");
        return v12;
    else
        warn("Worlds - Setting game ids to Live Build!");
    end;
end;
return v12;