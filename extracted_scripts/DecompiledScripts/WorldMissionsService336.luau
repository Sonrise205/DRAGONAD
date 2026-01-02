local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local v5 = l_Sonar_0("TimeUtils");
local v6 = l_Sonar_0("WorldService");
local v7 = l_Sonar_0(v4.Get("WorldMissions"));
local v8 = v6.GetWorldName();
local l_Cycles_0 = v5.Cycles;
local v10 = l_Cycles_0.Hour * 6;
local v11 = l_Cycles_0.Day * 6;
v0.TaskCompleted = function(v12, v13, v14) --[[ Line: 26 ]] --[[ Name: TaskCompleted ]]
    -- upvalues: v7 (copy), v8 (copy)
    if not v7[v13] then
        return false;
    else
        local l_FirstChild_0 = v12.PlayerData.WorldMissions:FindFirstChild(v8);
        if not l_FirstChild_0 then
            return false;
        else
            local l_FirstChild_1 = l_FirstChild_0.Missions:FindFirstChild(v13);
            if not l_FirstChild_1 or l_FirstChild_1.Value then
                return false;
            else
                local l_Progress_0 = l_FirstChild_1.Progress;
                l_Progress_0.Value = l_Progress_0.Value + v14;
                return true;
            end;
        end;
    end;
end;
v0.GetRequiredAmount = function(v18) --[[ Line: 46 ]] --[[ Name: GetRequiredAmount ]]
    -- upvalues: v7 (copy)
    local v19 = v7[v18.Name];
    return (v19.CustomRequiredAmounts or {})[v18.Parent.Parent.Name] or v19.RequiredAmount;
end;
v0.CanClaimMission = function(v20) --[[ Line: 53 ]] --[[ Name: CanClaimMission ]]
    -- upvalues: v7 (copy), v0 (copy)
    local _ = v7[v20.Name];
    if v20.Value then
        return false;
    else
        return v20.Progress.Value >= v0.GetRequiredAmount(v20);
    end;
end;
v0.GetDescriptionForMission = function(v22) --[[ Line: 63 ]] --[[ Name: GetDescriptionForMission ]]
    -- upvalues: v7 (copy), v6 (copy), v3 (copy), v0 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 64 ]]
        -- upvalues: v7 (ref), v22 (copy), v6 (ref), v3 (ref), v0 (ref)
        local l_Description_0 = v7[v22.Name].Description;
        local l_Name_0 = v22.Parent.Parent.Name;
        local v25 = false;
        if v6.GetWorldName() ~= l_Name_0 then
            v25 = v6.GetWorldFromName(l_Name_0);
        end;
        local v26 = v25 and v3.GetDisplayName(v25.Name, v25);
        return l_Description_0 and l_Description_0(v0.GetRequiredAmount(v22), v26) or "";
    end);
    if not l_status_0 then
        warn("GetDescriptionForMission", v22, l_status_0, l_result_0);
    end;
    return l_status_0 and l_result_0 or "";
end;
v0.TimeForMissionsReset = v10;
v0.TimeForMissionsForceResetFromFirstStart = v11;
return v0;