local v0 = {};
local _ = game:GetService("ReplicatedStorage");
local l_TeleportService_0 = game:GetService("TeleportService");
local _ = shared.GBMod("Signal");
local _ = shared.GBMod("GetRemote");
local v5 = {
    sessionId = true, 
    joinTime = true, 
    friendClockStart = true, 
    hasFriendsOnline = true, 
    totalFriendPlaytime = true
};
v0.UpdateStoredData = function(v6, v7, v8) --[[ Line: 45 ]] --[[ Name: UpdateStoredData ]]
    -- upvalues: v5 (copy), l_TeleportService_0 (copy)
    if v5[v7] == nil then
        return;
    else
        local l_v6_StoredData_0 = v6:GetStoredData();
        l_v6_StoredData_0[v7] = v8;
        l_TeleportService_0:SetTeleportSetting("GAMEBEAST_SESSION", l_v6_StoredData_0);
        return;
    end;
end;
v0.GetStoredData = function(_) --[[ Line: 56 ]] --[[ Name: GetStoredData ]]
    -- upvalues: l_TeleportService_0 (copy)
    return l_TeleportService_0:GetTeleportSetting("GAMEBEAST_SESSION") or {};
end;
return v0;