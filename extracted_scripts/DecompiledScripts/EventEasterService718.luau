local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("EventConstants");
local v3 = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("StorageUtils");
local v5 = l_Sonar_0("WorldService");
local v6 = v5.GetWorldName() == "Easter2025";
local v7 = v6 and l_Sonar_0(v4.Get("DailyTasks"));
local v8 = nil;
local v17 = {
    CurrencyBoostIfNeeded = function(v9, v10, v11, v12) --[[ Line: 26 ]] --[[ Name: CurrencyBoostIfNeeded ]]
        if v10 ~= "HoneyPots" then
            return v11;
        elseif not table.find({
            "EasterChest", 
            "BeeHive", 
            "BeeSwarm", 
            "Fishing", 
            "ArangaEggParty"
        }, v12) then
            return v11;
        elseif v9.EventData.EggFragments.Value < 55 then
            return v11;
        else
            return v11 + math.ceil(v11 * 0.1);
        end;
    end, 
    GetTaskValue = function(v13, v14) --[[ Line: 40 ]] --[[ Name: GetTaskValue ]]
        -- upvalues: v8 (ref)
        local v15 = v14 or v8.TaskTimer.CurrentSeed;
        return v13.EventData.Eggs:FindFirstChild((tostring(v15)));
    end, 
    GetDailyTask = function(v16) --[[ Line: 46 ]] --[[ Name: GetDailyTask ]]
        -- upvalues: v7 (copy), v8 (ref)
        return v7[v16 or v8.TaskTimer.CurrentSeed];
    end, 
    GetCurrentTask = function() --[[ Line: 51 ]] --[[ Name: GetCurrentTask ]]
        -- upvalues: v8 (ref)
        return v8.TaskTimer.CurrentSeed;
    end
};
v17.MobKilled = function(v18, v19, v20) --[[ Line: 56 ]] --[[ Name: MobKilled ]]
    -- upvalues: l_Sonar_0 (copy), v17 (copy), v6 (copy), v8 (ref), v3 (copy)
    local v21 = l_Sonar_0("Mob");
    local v22 = v19:GetChildren()[1] or v19;
    local v23 = v21.GetMobFromHitbox(v22);
    if not v23 then
        return;
    elseif not v23.MobData.Elite then
        return;
    else
        local l_EasterDay_0 = v23.SpawnData.EasterDay;
        local v25 = nil;
        local v26 = nil;
        if l_EasterDay_0 then
            v26 = v17.GetTaskValue(v18, l_EasterDay_0);
            v25 = l_EasterDay_0;
        elseif v6 then
            local l_CurrentSeed_0 = v8.DayTimer.CurrentSeed;
            if l_CurrentSeed_0 < 8 then
                return;
            else
                for v28 = 8, l_CurrentSeed_0 do
                    local v29 = v17.GetTaskValue(v18, v28);
                    if v29 then
                        if not v29.Value then
                            v26 = v29;
                            v25 = v28;
                            break;
                        end;
                    else
                        break;
                    end;
                end;
            end;
        end;
        if not v26 then
            return;
        elseif v26.Value then
            return;
        else
            local v30 = v17.GetDailyTask(v25);
            local l_Accessory_0 = v30.Accessory;
            local v32 = v3.GetObjectFromName(l_Accessory_0);
            v20[#v20 + 1] = {
                ItemType = v32.ItemType, 
                Name = l_Accessory_0, 
                Amount = 1
            };
            v20[#v20 + 1] = {
                ItemType = "Buildings", 
                Name = v30.Building, 
                Amount = 1
            };
            v26.Value = true;
            return;
        end;
    end;
end;
v17.HasDoorOpen = function(v33, v34) --[[ Line: 124 ]] --[[ Name: HasDoorOpen ]]
    -- upvalues: v6 (copy), l_Sonar_0 (copy), v4 (copy)
    if not v6 then
        return false;
    else
        local v35 = l_Sonar_0(v4.Get("PuzzleDoors"));
        if not v35[v34] then
            return false;
        else
            local l_FirstChild_0 = v33.EventData.Doors:FindFirstChild((tostring(v34)));
            return (l_FirstChild_0 and l_FirstChild_0.Value or 0) >= v35[v34].RequiredKeys;
        end;
    end;
end;
v17.GetOwnedDailyEggs = function(v37) --[[ Line: 138 ]] --[[ Name: GetOwnedDailyEggs ]]
    local v38 = {};
    for _, v40 in pairs(v37.EventData.Eggs:GetChildren()) do
        if v40.Value then
            v38[v40.Name] = true;
        end;
    end;
    return v38;
end;
v17.PurchasableCurrency = true;
v17.NumberOfWeeks = 4;
v17.EventWorld = "Easter2025";
v17.CurrencyName = "HoneyPots";
v17.MaxEggSpawn = 0;
v17.EventDragons = {};
v17.EventEggs = {
    "HoneyEgg2025", 
    "QueenBeeEgg"
};
v17.EventFolder = (not not v5.IsLobbyWorld() or v5.GetWorldName() == v17.EventWorld) and v3.GetWorkspaceInteraction("EasterEvent");
v17.BossStartWeek = 3;
v17.ReleaseTime = l_ReplicatedStorage_0:WaitForChild("EasterEventReleaseTime").Value;
v17.EndTime = v17.ReleaseTime + v17.NumberOfWeeks * 7 * 24 * 60 * 60;
v17.Init = function(v41) --[[ Line: 164 ]] --[[ Name: Init ]]
    -- upvalues: v8 (ref)
    v8 = v41;
end;
return v17;