local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("TimeSeedClass");
local v6 = l_Sonar_0("EventService");
local v7 = l_Sonar_0("EventUtils");
local v8 = l_Sonar_0("PlayerWrapper");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("Constants");
local v11 = {
    [1] = {
        Item = "SunEgg", 
        Amount = 2, 
        SunGold = 100
    }, 
    [2] = {
        Item = "FlarePresetPotion", 
        Amount = 1, 
        SunGold = 150
    }, 
    [3] = {
        Item = "GammaRayPotion", 
        Amount = 1, 
        SunGold = 200
    }, 
    [4] = {
        Item = "SunEgg", 
        Amount = 3, 
        SunGold = 250
    }, 
    [5] = {
        Item = "CosmicThemePotion", 
        Amount = 1, 
        SunGold = 300
    }, 
    [6] = {
        Item = "SunEgg", 
        Amount = 4, 
        SunGold = 350
    }, 
    [7] = {
        Item = "GoldPotion", 
        Amount = 1, 
        SunGold = 400
    }, 
    [8] = {
        Item = "SunEgg", 
        Amount = 2, 
        SunGold = 150
    }, 
    [9] = {
        Item = "SunChaosEgg", 
        Amount = 1, 
        SunGold = 200
    }, 
    [10] = {
        Item = "SunChaosEgg", 
        Amount = 2, 
        SunGold = 250
    }, 
    [11] = {
        Item = "SunChaosEgg", 
        Amount = 3, 
        SunGold = 300
    }, 
    [12] = {
        Item = "SolsticeThemePotion", 
        Amount = 1, 
        SunGold = 350
    }, 
    [13] = {
        Item = "Quetzaloctli", 
        Amount = 1, 
        SunGold = 400
    }, 
    [14] = {
        Item = "BlackHoleTraitPotion", 
        Amount = 1, 
        SunGold = 500
    }, 
    [15] = {
        Item = "SunChaosEgg", 
        Amount = 2, 
        SunGold = 200
    }, 
    [16] = {
        Item = "BlackHoleEgg", 
        Amount = 1, 
        SunGold = 250
    }, 
    [17] = {
        Item = "BlackHoleEgg", 
        Amount = 2, 
        SunGold = 300
    }, 
    [18] = {
        Item = "BlackHoleEgg", 
        Amount = 3, 
        SunGold = 350
    }, 
    [19] = {
        Item = "EclipseThemePotion", 
        Amount = 1, 
        SunGold = 400
    }, 
    [20] = {
        Item = "BlackHoleTraitPotion", 
        Amount = 1, 
        SunGold = 450
    }, 
    [21] = {
        Item = "BlackHolePotion", 
        Amount = 1, 
        SunGold = 550
    }
};
local v12 = {
    [1] = {
        Item = "Quahtona", 
        Amount = 1
    }, 
    [2] = {
        Item = "Lunaesol", 
        Amount = 1
    }, 
    [3] = {
        Item = "Cynphion Noire", 
        Amount = 1
    }
};
local v28 = {
    FindSundaes = function(v13) --[[ Line: 52 ]]
        return string.format("Find %s Sundaes in Sundae Search!", v13);
    end, 
    StarCatcher = function(v14) --[[ Line: 55 ]]
        return string.format("Catch %s Stars in Star Catcher!", v14);
    end, 
    WaterEssence = function(v15) --[[ Line: 58 ]]
        return string.format("Collect %s Water Essence Orbs!", v15);
    end, 
    Sunflowers = function(v16) --[[ Line: 61 ]]
        return string.format("Revive %s Sunflowers!", v16);
    end, 
    RaceTop3 = function(v17) --[[ Line: 64 ]]
        return string.format("Place top 3 in %s races!", v17);
    end, 
    ForgeSunEgg = function(v18) --[[ Line: 67 ]]
        return string.format("Forge %s Sun Eggs!", v18);
    end, 
    ForgeSunChaosEgg = function(v19) --[[ Line: 70 ]]
        return string.format("Forge %s Sun Chaos Eggs!", v19);
    end, 
    ForgeBlackHoleEgg = function(v20) --[[ Line: 73 ]]
        return string.format("Forge %s Black Hole Eggs!", v20);
    end, 
    HatchSunEgg = function(v21) --[[ Line: 76 ]]
        return string.format("Hatch %s Sun Eggs!", v21);
    end, 
    HatchSunChaosEgg = function(v22) --[[ Line: 79 ]]
        return string.format("Hatch %s Sun Chaos Eggs!", v22);
    end, 
    HatchBlackHoleEgg = function(v23) --[[ Line: 82 ]]
        return string.format("Hatch %s Black Hole Eggs!", v23);
    end, 
    DefeatBoss = function(v24) --[[ Line: 85 ]]
        return string.format("Defeat The Realms of Chaos %s time%s!", v24, v24 == 1 and "" or "s");
    end, 
    DefeatBossBlackHole = function(v25) --[[ Line: 88 ]]
        return string.format("Defeat The Realms of Chaos Black Hole Phase %s time%s!", v25, v25 == 1 and "" or "s");
    end, 
    HaveIncubators = function(v26) --[[ Line: 91 ]]
        return string.format("Unlock %s Speedy Incubators!", v26);
    end, 
    SpendSunChaosEgg = function(v27) --[[ Line: 94 ]]
        return string.format("Spend %s Sun Chaos Eggs at the Event Shop!", v27);
    end
};
local v29 = {
    [1] = {
        Mission1 = {
            Type = "Sunflowers", 
            Amount = 3
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [2] = {
        Mission1 = {
            Type = "StarCatcher", 
            Amount = 10
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [3] = {
        Mission1 = {
            Type = "WaterEssence", 
            Amount = 6
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [4] = {
        Mission1 = {
            Type = "Sunflowers", 
            Amount = 6
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [5] = {
        Mission1 = {
            Type = "RaceTop3", 
            Amount = 1
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [6] = {
        Mission1 = {
            Type = "HaveIncubators", 
            Amount = 5
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [7] = {
        Mission1 = {
            Type = "RaceTop3", 
            Amount = 2
        }, 
        Mission2 = {
            Type = "HatchSunEgg", 
            Amount = 5
        }
    }, 
    [8] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [9] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [10] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [11] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [12] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [13] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [14] = {
        Mission1 = {
            Type = "ForgeSunChaosEgg", 
            Amount = 10
        }
    }, 
    [15] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }, 
        Mission2 = {
            Type = "DefeatBossBlackHole", 
            Amount = 1
        }
    }, 
    [16] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }, 
    [17] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }, 
    [18] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }, 
    [19] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }, 
    [20] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }, 
    [21] = {
        Mission1 = {
            Type = "ForgeBlackHoleEgg", 
            Amount = 10
        }
    }
};
local l_Cycles_0 = v4.Cycles;
for _, v32 in ipairs(v29) do
    for _, v34 in pairs(v32) do
        v34.Description = v28[v34.Type](v34.Amount);
    end;
end;
v0.MissionTaskCompleted = function(v35, v36, v37) --[[ Line: 187 ]] --[[ Name: MissionTaskCompleted ]]
    -- upvalues: v0 (copy)
    for _, v39 in (v0.GetDaysAbleToDo(v35)) do
        local v40, v41 = v0.GetMissionsForDay(v39, v35);
        for _, v43 in {
            v40, 
            v41
        } do
            if v43.Data.Type == v36 and v43.MissionValue.Value < v43.Data.Amount then
                v43.MissionValue.Value = math.clamp(v43.MissionValue.Value + (v37 or 1), 0, v43.Data.Amount);
            end;
        end;
    end;
end;
v0.GetMissionClaimedValueFor = function(v44, v45) --[[ Line: 200 ]] --[[ Name: GetMissionClaimedValueFor ]]
    return v45.EventData.DailyMissions[v44];
end;
v0.GetMissionsForDay = function(v46, v47) --[[ Line: 205 ]] --[[ Name: GetMissionsForDay ]]
    -- upvalues: v29 (copy), v0 (copy)
    local v48 = v29[v46];
    if not v48 then
        return;
    else
        local v49 = v0.GetMissionClaimedValueFor(v46, v47);
        return {
            Data = v48.Mission1, 
            MissionValue = v49.Mission1
        }, v48.Mission2 and {
            Data = v48.Mission2, 
            MissionValue = v49.Mission2
        } or nil;
    end;
end;
v0.CanClaimMission = function(v50, v51) --[[ Line: 215 ]] --[[ Name: CanClaimMission ]]
    -- upvalues: v0 (copy)
    local v52, v53 = v0.GetMissionsForDay(v50, v51);
    local v54 = true;
    for _, v56 in ipairs({
        v52, 
        v53
    }) do
        if v56.MissionValue.Value < v56.Data.Amount then
            return false;
        end;
    end;
    return v54;
end;
v0.GetDaysAbleToDo = function(v57) --[[ Line: 230 ]] --[[ Name: GetDaysAbleToDo ]]
    -- upvalues: v0 (copy), v29 (copy)
    local v58 = math.clamp(math.floor((v0.TimeSeed.CurrentSeed - 1) / 7) + 1, 1, #v29 / 7);
    local v59 = {};
    for v60 = 1, v58 do
        local v61 = (v60 - 1) * 7 + 1;
        for v62 = v61, v61 + 6 do
            if v0.CanDoMissionsForDay(v62, v57) then
                table.insert(v59, v62);
                break;
            end;
        end;
    end;
    return v59;
end;
v0.CanDoMissionsForDay = function(v63, v64) --[[ Line: 249 ]] --[[ Name: CanDoMissionsForDay ]]
    -- upvalues: v6 (copy), v0 (copy)
    if not v6.IsEventOngoing("EventSolstice") then
        return false, "NotStarted";
    elseif v0.TimeSeed.CurrentSeed < v63 then
        return false, "NotStarted";
    elseif v0.GetMissionClaimedValueFor(tostring(v63), v64).Value then
        return false, "Completed";
    else
        local v65 = (math.floor((v63 - 1) / 7) + 1 - 1) * 7 + 1;
        if v65 == v63 then
            return true;
        else
            local v66 = v0.GetMissionClaimedValueFor(tostring(v63 - 1), v64);
            if not v66.Value then
                return false, "Complete Day " .. v66.Name;
            else
                for v67 = v65, v63 - 1 do
                    local v68 = v0.GetMissionClaimedValueFor(tostring(v67), v64);
                    if v67 == v63 - 1 then
                        return true;
                    elseif not v68.Value then
                        return false, "Complete Day " .. v68.Name;
                    end;
                end;
                return false, "NotStarted";
            end;
        end;
    end;
end;
if v2 then
    v0.ClaimMission = function(...) --[[ Line: 298 ]]

    end;
    v7.bindToTag(v10.LoadedPlayerTag, function(v69) --[[ Line: 302 ]]
        -- upvalues: v8 (copy), v9 (copy), v0 (copy)
        local v70 = v8.getWrapperFromPlayer(v69);
        if not v70 then
            return;
        else
            v70.Maid:GiveTask(v70.EggHatchedSignal:Connect(function(v71) --[[ Line: 308 ]]
                -- upvalues: v9 (ref), v0 (ref), v70 (copy)
                local v72 = v71 and v9.GetItemFromCategory(v71, "Eggs");
                if not v72 then
                    return;
                else
                    local v73 = v72.VariantOf or v71;
                    v0.MissionTaskCompleted(v70, "Hatch" .. v73, 1);
                    return;
                end;
            end));
            return;
        end;
    end);
end;
v0.TimeSeed = v5.new({
    Start = v6.GetReleaseTime("EventSolstice"), 
    Duration = l_Cycles_0.Day
});
v0.Rewards = v11;
v0.WeeklyRewards = v12;
v0.Missions = v29;
if not v2 then
    warn("Sun Quest Current Day:", v0.TimeSeed.CurrentSeed, "|", v0.TimeSeed:GetTime());
end;
return v0;