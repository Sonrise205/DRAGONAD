local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("BlockListService");
local v6 = l_Sonar_0("FriendsService");
local v7 = l_RunService_0:IsServer();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v13 = {
    NoOne = function() --[[ Line: 20 ]] --[[ Name: NoOne ]]
        return "NotSettingEveryone";
    end, 
    Friends = function(v9, v10) --[[ Line: 23 ]] --[[ Name: Friends ]]
        -- upvalues: v7 (copy), v6 (copy)
        if v7 then
            if v6.IsFriendsWith(v9, v10) then
                return true;
            end;
        elseif v6.IsFriendsWith(v10) then
            return true;
        end;
        return "NotSettingFriends";
    end, 
    Everyone = function(v11, v12) --[[ Line: 36 ]] --[[ Name: Everyone ]]
        -- upvalues: v5 (copy)
        if v5.IsPlayerBlocked(v12, v11) then
            return "NotSettingEveryone";
        else
            return true;
        end;
    end
};
v0.SetSettingValue = function(v14, v15, v16, v17) --[[ Line: 47 ]] --[[ Name: SetSettingValue ]]
    v14.Data.Settings[v15].Value = v16;
    local l_HardSet_0 = v14.Data.Settings[v15]:FindFirstChild("HardSet");
    if v17 and l_HardSet_0 then
        l_HardSet_0.Value = true;
    end;
end;
v0.GetSetting = function(v19, v20) --[[ Line: 57 ]] --[[ Name: GetSetting ]]
    local l_Data_0 = v19:FindFirstChild("Data");
    if not l_Data_0 then
        return;
    else
        return l_Data_0.Settings[v20].Value;
    end;
end;
v0.GetSettingValue = function(v22, v23) --[[ Line: 66 ]] --[[ Name: GetSettingValue ]]
    local l_Data_1 = v22:FindFirstChild("Data");
    if not l_Data_1 then
        return;
    else
        return l_Data_1.Settings[v23];
    end;
end;
v0.GetRequestStatusForPlayer = function(v25, v26, v27) --[[ Line: 78 ]] --[[ Name: GetRequestStatusForPlayer ]]
    -- upvalues: v0 (copy), v13 (copy), v7 (copy), l_LocalPlayer_0 (copy)
    local v28 = v0.GetSetting(v26, v27);
    if v28 == nil then
        return;
    else
        return v13[v28](table.unpack({
            v7 and v25 or l_LocalPlayer_0, 
            v26
        }));
    end;
end;
v0.CanPlayerBeRequested = function(v29, v30, v31) --[[ Line: 90 ]] --[[ Name: CanPlayerBeRequested ]]
    -- upvalues: v0 (copy)
    return v0.GetRequestStatusForPlayer(v29, v30, v31) == true;
end;
v0.GetRequestStatusFromType = function(v32, v33, v34) --[[ Line: 95 ]] --[[ Name: GetRequestStatusFromType ]]
    -- upvalues: v13 (copy), v7 (copy), l_LocalPlayer_0 (copy)
    return v13[v34](table.unpack({
        v7 and v32 or l_LocalPlayer_0, 
        v33
    }));
end;
v0.RequestHandlers = v13;
return v0;