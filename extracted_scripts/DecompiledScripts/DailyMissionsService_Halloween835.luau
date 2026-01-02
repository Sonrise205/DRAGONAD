local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("TimeSeedClass");
local _ = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("Signal");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("MarketplaceService");
local v11 = l_Sonar_0(v9.Get("OtherProducts"));
local l_EventRestoreDailyMissions_0 = v11.EventRestoreDailyMissions;
local l_EventRestoreDailyMissions2_0 = v11.EventRestoreDailyMissions2;
local l_CurrencyName_0 = v8.GetService("EventHalloween").CurrencyName;
local v15 = {
    [1] = {
        Item = l_CurrencyName_0, 
        Amount = 100
    }, 
    [2] = {
        Item = l_CurrencyName_0, 
        Amount = 150
    }, 
    [3] = {
        Item = l_CurrencyName_0, 
        Amount = 200
    }, 
    [4] = {
        Item = l_CurrencyName_0, 
        Amount = 250
    }, 
    [5] = {
        Item = l_CurrencyName_0, 
        Amount = 300
    }, 
    [6] = {
        Item = l_CurrencyName_0, 
        Amount = 350
    }, 
    [7] = {
        Item = l_CurrencyName_0, 
        Amount = 400
    }, 
    [8] = {
        Item = l_CurrencyName_0, 
        Amount = 100
    }, 
    [9] = {
        Item = l_CurrencyName_0, 
        Amount = 150
    }, 
    [10] = {
        Item = l_CurrencyName_0, 
        Amount = 200
    }, 
    [11] = {
        Item = l_CurrencyName_0, 
        Amount = 250
    }, 
    [12] = {
        Item = l_CurrencyName_0, 
        Amount = 300
    }, 
    [13] = {
        Item = l_CurrencyName_0, 
        Amount = 350
    }, 
    [14] = {
        Item = l_CurrencyName_0, 
        Amount = 400
    }, 
    [15] = {
        Item = l_CurrencyName_0, 
        Amount = 100
    }, 
    [16] = {
        Item = l_CurrencyName_0, 
        Amount = 150
    }, 
    [17] = {
        Item = l_CurrencyName_0, 
        Amount = 200
    }, 
    [18] = {
        Item = l_CurrencyName_0, 
        Amount = 250
    }, 
    [19] = {
        Item = l_CurrencyName_0, 
        Amount = 300
    }, 
    [20] = {
        Item = l_CurrencyName_0, 
        Amount = 350
    }, 
    [21] = {
        Item = l_CurrencyName_0, 
        Amount = 400
    }
};
local v16 = {
    [1] = {
        Item = "Dratheros", 
        Amount = 1
    }, 
    [2] = {
        Item = "Djaevelhest", 
        Amount = 1
    }, 
    [3] = {
        Item = "Araneaix", 
        Amount = 1, 
        CosmeticTrait = "Ghost Aura"
    }
};
local v32 = {
    KillMobs = function(v17) --[[ Line: 57 ]]
        return string.format("Defeat %s halloween mobs!", v17);
    end, 
    KillEliteMobs = function(v18) --[[ Line: 60 ]]
        return string.format("Defeat %s Elite Halloween mobs!", v18);
    end, 
    MergeLab = function(v19) --[[ Line: 63 ]]
        return string.format("Create %s dragons in the Merge Lab!", v19);
    end, 
    PumpkinSmashEvent = function(v20) --[[ Line: 66 ]]
        return string.format("Smash %s pumpkins in the Pumpkin Smasher event!", v20);
    end, 
    GhostCatcherEvent = function(v21) --[[ Line: 69 ]]
        return string.format("Capture %s ghosts in the Ghost Catcher event!", v21);
    end, 
    EggTomb = function(v22) --[[ Line: 72 ]]
        return string.format("Spawn %s ghosts from the Egg Tomb!", v22);
    end, 
    DefeatBoss = function(v23) --[[ Line: 75 ]]
        return string.format("Defeat Paranox in The Mansion Hall %s times!", v23);
    end, 
    Fishing = function(v24) --[[ Line: 78 ]]
        return string.format("Fish up %s halloween items!", v24);
    end, 
    TrickOrTreatPlayers = function(v25) --[[ Line: 81 ]]
        return string.format("Trick or Treat with %s players!", v25);
    end, 
    TrickOrTreatDoors = function(v26) --[[ Line: 84 ]]
        return string.format("Trick or Treat at %s doors!", v26);
    end, 
    OpenLanternDoor = function(v27) --[[ Line: 87 ]]
        return string.format("Open %s Ghostly Doors with Halloween Lanterns!", v27);
    end, 
    CollectCandy = function(v28) --[[ Line: 90 ]]
        return string.format("Collect %s Candy!", v28);
    end, 
    CollectLanterns = function(v29) --[[ Line: 93 ]]
        return string.format("Collect %s Halloween Lanterns!", v29);
    end, 
    BalefireCrystalsDestroyed = function(v30) --[[ Line: 96 ]]
        return string.format("Destroy %s Balefire Crystals!", v30);
    end, 
    BalefireShardsDestroyed = function(v31) --[[ Line: 99 ]]
        return string.format("Destroy %s Balefire Shards!", v31);
    end
};
local v33 = {
    [1] = {
        Mission1 = {
            Type = "OpenLanternDoor", 
            Amount = 3
        }, 
        Mission2 = {
            Type = "PumpkinSmashEvent", 
            Amount = 5
        }
    }, 
    [2] = {
        Mission1 = {
            Type = "Fishing", 
            Amount = 20
        }, 
        Mission2 = {
            Type = "TrickOrTreatPlayers", 
            Amount = 10
        }
    }, 
    [3] = {
        Mission1 = {
            Type = "EggTomb", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "KillMobs", 
            Amount = 25
        }
    }, 
    [4] = {
        Mission1 = {
            Type = "PumpkinSmashEvent", 
            Amount = 20
        }, 
        Mission2 = {
            Type = "GhostCatcherEvent", 
            Amount = 20
        }
    }, 
    [5] = {
        Mission1 = {
            Type = "MergeLab", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "EggTomb", 
            Amount = 4
        }
    }, 
    [6] = {
        Mission1 = {
            Type = "OpenLanternDoor", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "Fishing", 
            Amount = 40
        }
    }, 
    [7] = {
        Mission1 = {
            Type = "TrickOrTreatDoors", 
            Amount = 20
        }, 
        Mission2 = {
            Type = "GhostCatcherEvent", 
            Amount = 30
        }
    }, 
    [8] = {
        Mission1 = {
            Type = "DefeatBoss", 
            Amount = 2
        }, 
        Mission2 = {
            Type = "BalefireCrystalsDestroyed", 
            Amount = 5
        }
    }, 
    [9] = {
        Mission1 = {
            Type = "KillMobs", 
            Amount = 20
        }, 
        Mission2 = {
            Type = "BalefireShardsDestroyed", 
            Amount = 25
        }
    }, 
    [10] = {
        Mission1 = {
            Type = "BalefireShardsDestroyed", 
            Amount = 50
        }, 
        Mission2 = {
            Type = "DefeatBoss", 
            Amount = 5
        }
    }, 
    [11] = {
        Mission1 = {
            Type = "PumpkinSmashEvent", 
            Amount = 30
        }, 
        Mission2 = {
            Type = "GhostCatcherEvent", 
            Amount = 30
        }
    }, 
    [12] = {
        Mission1 = {
            Type = "CollectCandy", 
            Amount = 150
        }, 
        Mission2 = {
            Type = "EggTomb", 
            Amount = 5
        }
    }, 
    [13] = {
        Mission1 = {
            Type = "KillEliteMobs", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "Fishing", 
            Amount = 40
        }
    }, 
    [14] = {
        Mission1 = {
            Type = "DefeatBoss", 
            Amount = 6
        }, 
        Mission2 = {
            Type = "PumpkinSmashEvent", 
            Amount = 30
        }
    }, 
    [15] = {
        Mission1 = {
            Type = "KillMobs", 
            Amount = 20
        }, 
        Mission2 = {
            Type = "KillEliteMobs", 
            Amount = 5
        }
    }, 
    [16] = {
        Mission1 = {
            Type = "Fishing", 
            Amount = 35
        }, 
        Mission2 = {
            Type = "TrickOrTreatDoors", 
            Amount = 20
        }
    }, 
    [17] = {
        Mission1 = {
            Type = "EggTomb", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "CollectLanterns", 
            Amount = 20
        }
    }, 
    [18] = {
        Mission1 = {
            Type = "PumpkinSmashEvent", 
            Amount = 40
        }, 
        Mission2 = {
            Type = "GhostCatcherEvent", 
            Amount = 40
        }
    }, 
    [19] = {
        Mission1 = {
            Type = "KillEliteMobs", 
            Amount = 10
        }, 
        Mission2 = {
            Type = "EggTomb", 
            Amount = 5
        }
    }, 
    [20] = {
        Mission1 = {
            Type = "KillEliteMobs", 
            Amount = 4
        }, 
        Mission2 = {
            Type = "DefeatBoss", 
            Amount = 5
        }
    }, 
    [21] = {
        Mission1 = {
            Type = "Fishing", 
            Amount = 60
        }, 
        Mission2 = {
            Type = "TrickOrTreatPlayers", 
            Amount = 25
        }
    }
};
local v34 = {
    [1] = {
        Title = {
            Text = "Dratheros Rising", 
            Gradient = l_ReplicatedStorage_0.Assets.Gradients.HalloweenDailyMissions.Week1TitleGradient
        }, 
        Background = {
            Image = "rbxassetid://77802315628442", 
            ImageColor3 = Color3.fromRGB(172, 137, 222)
        }
    }, 
    [2] = {
        Title = {
            Text = "Djaevelhest Balefire", 
            Gradient = l_ReplicatedStorage_0.Assets.Gradients.HalloweenDailyMissions.Week2TitleGradient
        }, 
        Background = {
            Image = "rbxassetid://111422231253891", 
            ImageColor3 = Color3.fromRGB(172, 137, 222)
        }
    }, 
    [3] = {
        Title = {
            Text = "The Vampire's Curse", 
            Gradient = l_ReplicatedStorage_0.Assets.Gradients.HalloweenDailyMissions.Week3TitleGradient
        }, 
        Background = {
            Image = "rbxassetid://100649780612207", 
            ImageColor3 = Color3.fromRGB(172, 137, 222)
        }
    }
};
local l_Cycles_0 = v4.Cycles;
for _, v37 in ipairs(v33) do
    for _, v39 in pairs(v37) do
        v39.Description = v32[v39.Type](v39.Amount);
    end;
end;
v0.MissionTaskCompletedSignal = v7.new();
v0.HasClaimableDailyMission = function(v40) --[[ Line: 239 ]] --[[ Name: HasClaimableDailyMission ]]
    -- upvalues: v0 (copy)
    for v41 = 1, 21 do
        if not v0.GetMissionClaimedValueFor(v41, v40).Value and v0.CanClaimMission(v41, v40) then
            return true;
        end;
    end;
    return false;
end;
v0.ArePriorMissionsCompleted = function(v42, v43) --[[ Line: 250 ]] --[[ Name: ArePriorMissionsCompleted ]]
    -- upvalues: v33 (copy), v0 (copy)
    local v44 = (math.clamp(math.floor((v43 - 1) / 7) + 1, 1, #v33 / 7) - 1) * 7 + 1;
    if v44 == v43 then
        return true;
    else
        for v45 = v44, v43 - 1 do
            if not (v0.GetMissionClaimedValueFor(v45, v42).Value or v0.CanClaimMission(v45, v42)) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.MissionTaskCompleted = function(v46, v47, v48) --[[ Line: 267 ]] --[[ Name: MissionTaskCompleted ]]
    -- upvalues: v0 (copy), v8 (copy), v33 (copy)
    v0.MissionTaskCompletedSignal:Fire(v46, v47, v48);
    local function v54(v49) --[[ Line: 270 ]] --[[ Name: checkMissions ]]
        -- upvalues: v0 (ref), v46 (copy), v47 (copy), v48 (copy)
        local v50, v51 = v0.GetMissionsForDay(v49, v46);
        if not v50 or not v51 then
            return;
        else
            for _, v53 in ipairs({
                v50, 
                v51
            }) do
                if v53.Data.Type == v47 and v53.MissionValue.Value < v53.Data.Amount then
                    v53.MissionValue.Value = math.clamp(v53.MissionValue.Value + (v48 or 1), 0, v53.Data.Amount);
                end;
            end;
            return;
        end;
    end;
    if v8.IsWeekStarted("EventHalloween", 4) then
        for v55 = 1, #v33 / 7 do
            for v56 = 1, 7 do
                local v57 = (v55 - 1) * 7 + v56;
                if not v0.GetMissionClaimedValueFor(v57, v46).Value then
                    local v58 = v56 ~= 1 and v57 - 1 or nil;
                    if not v58 or v0.GetMissionClaimedValueFor(v58, v46).Value then
                        v54(v57);
                    else
                        break;
                    end;
                end;
            end;
        end;
        return;
    else
        v54(v0.TimeSeed.CurrentSeed);
        return;
    end;
end;
v0.GetMissionClaimedValueFor = function(v59, v60) --[[ Line: 303 ]] --[[ Name: GetMissionClaimedValueFor ]]
    return v60.EventData.DailyMissions[v59];
end;
v0.GetMissionsForDay = function(v61, v62) --[[ Line: 308 ]] --[[ Name: GetMissionsForDay ]]
    -- upvalues: v33 (copy), v0 (copy)
    local v63 = v33[v61];
    if not v63 then
        return;
    else
        local v64 = v0.GetMissionClaimedValueFor(v61, v62);
        return {
            Data = v63.Mission1, 
            MissionValue = v64.Mission1
        }, {
            Data = v63.Mission2, 
            MissionValue = v64.Mission2
        };
    end;
end;
v0.CanClaimMission = function(v65, v66) --[[ Line: 318 ]] --[[ Name: CanClaimMission ]]
    -- upvalues: v0 (copy)
    local v67, v68 = v0.GetMissionsForDay(v65, v66);
    local v69 = true;
    for _, v71 in ipairs({
        v67, 
        v68
    }) do
        if v71.MissionValue.Value < v71.Data.Amount then
            return false;
        end;
    end;
    return v69;
end;
if v2 then
    v0.ClaimMission = function(...) --[[ Line: 334 ]]

    end;
    v10.AddProductHandler(l_EventRestoreDailyMissions_0.ProductType, function(v72, v73) --[[ Line: 335 ]]
        -- upvalues: v0 (copy)
        if not v72.SolsticeRestoringDay then
            return false;
        else
            local v74 = v0.GetMissionClaimedValueFor(v72.SolsticeRestoringDay, v72);
            if not v74 then
                return false;
            else
                local _ = v0.ClaimMission(v72, v72.SolsticeRestoringDay);
                v72.SolsticeRestoringDay = nil;
                return {
                    ItemType = v73.ProductType, 
                    ItemId = v74.Name
                };
            end;
        end;
    end);
end;
v0.TimeSeed = v5.new({
    Start = v8.GetReleaseTime("EventHalloween"), 
    Duration = l_Cycles_0.Day
});
v0.Rewards = v15;
v0.WeeklyRewards = v16;
v0.RestoreProduct = l_EventRestoreDailyMissions_0;
v0.RestoreProduct2 = l_EventRestoreDailyMissions2_0;
v0.WeeksViewConfig = v34;
v0.MissionDescriptions = v32;
if not v2 then
    task.spawn(function() --[[ Line: 360 ]]
        -- upvalues: v10 (copy), l_EventRestoreDailyMissions_0 (copy), v0 (copy), l_EventRestoreDailyMissions2_0 (copy)
        v0.RestoreProductInfo = v10.GetProductInfo(l_EventRestoreDailyMissions_0.ProductId, Enum.InfoType.Product);
        v0.RestoreProductInfo2 = v10.GetProductInfo(l_EventRestoreDailyMissions2_0.ProductId, Enum.InfoType.Product);
    end);
end;
return v0;