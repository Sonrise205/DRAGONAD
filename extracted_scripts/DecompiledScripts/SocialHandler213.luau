local v0 = {};
local l_Players_0 = game:GetService("Players");
local _ = shared.GBMod("EngagementMarkers");
local v3 = shared.GBMod("ServerClientInfoHandler");
local v4 = shared.GBMod("PlayerStats");
local v5 = shared.GBMod("Cleaner");
local v6 = {};
local function _(v7) --[[ Line: 41 ]] --[[ Name: CreateCacheEntry ]]
    -- upvalues: v5 (copy), v6 (copy)
    local v8 = {
        LastClientUpdate = 0, 
        Cleaner = v5.new()
    };
    v6[v7] = v8;
    return v8;
end;
v0.GetTotalFriendPlaytime = function(_, v11) --[[ Line: 54 ]] --[[ Name: GetTotalFriendPlaytime ]]
    -- upvalues: v6 (copy), v3 (copy)
    local v12 = v6[v11];
    if v12 == nil or v3:IsClientInfoResolved(v11) == false then
        return nil;
    else
        v6[v11] = nil;
        local l_v3_ClientInfo_0 = v3:GetClientInfo(v11, "hasFriendsOnline");
        local l_v3_ClientInfo_1 = v3:GetClientInfo(v11, "totalFriendPlaytime");
        if l_v3_ClientInfo_0 then
            return l_v3_ClientInfo_1 + (os.time() - v12.LastClientUpdate);
        else
            return l_v3_ClientInfo_1;
        end;
    end;
end;
v0.Init = function(_) --[[ Line: 73 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy), v6 (copy), v3 (copy), v4 (copy), l_Players_0 (copy)
    local function v23(v16) --[[ Line: 74 ]] --[[ Name: playerAdded ]]
        -- upvalues: v5 (ref), v6 (ref), v3 (ref), v4 (ref)
        local v17 = {
            LastClientUpdate = 0, 
            Cleaner = v5.new()
        };
        v6[v16] = v17;
        local l_v17_0 = v17;
        l_v17_0.Cleaner:Add(v3:OnClientInfoChanged(v16, function(v19, _) --[[ Line: 77 ]]
            -- upvalues: l_v17_0 (copy)
            if v19 == "friendClockStart" then
                l_v17_0.LastClientUpdate = os.time();
            end;
        end));
        v17 = 0;
        v16.OnTeleport:Connect(function(v21, v22) --[[ Line: 84 ]]
            -- upvalues: v4 (ref), v16 (copy), v17 (ref)
            if v21 == Enum.TeleportState.RequestedFromServer then
                v4:SetStat(v16, "teleporting_to", v22);
                v17 = v17 + 1;
                return;
            else
                if v21 == Enum.TeleportState.Failed then
                    v17 = v17 - 1;
                    if v17 <= 0 then
                        v4:SetStat(v16, "teleporting_to", nil);
                    end;
                end;
                return;
            end;
        end);
    end;
    l_Players_0.PlayerAdded:Connect(v23);
    for _, v25 in ipairs(l_Players_0:GetPlayers()) do
        task.spawn(v23, v25);
    end;
    l_Players_0.PlayerRemoving:Connect(function(v26) --[[ Line: 102 ]]
        -- upvalues: v6 (ref)
        if v6[v26] then
            v6[v26].Cleaner:Destroy();
        end;
    end);
end;
return v0;