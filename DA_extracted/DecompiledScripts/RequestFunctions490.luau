local l_Players_0 = game:GetService("Players");
local l_Chat_0 = game:GetService("Chat");
local v2 = shared.GBMod("Updater");
local v3 = shared.GBMod("Utilities");
local v4 = shared.GBMod("InternalExperiments");
return {
    funcs = {
        Ban = function(v5) --[[ Line: 28 ]]
            -- upvalues: v3 (copy), l_Players_0 (copy)
            local l_playerId_0 = v5.playerId;
            local _ = nil;
            if not tonumber(l_playerId_0) then
                local v8, v9 = v3.promiseReturn(1, function() --[[ Line: 35 ]]
                    -- upvalues: l_Players_0 (ref), l_playerId_0 (ref)
                    return l_Players_0:GetUserIdFromNameAsync(l_playerId_0);
                end);
                l_playerId_0 = v8;
                if not v9 then
                    error("Failed to resolve userId");
                    return;
                end;
            else
                l_playerId_0 = tonumber(l_playerId_0);
            end;
            local v10 = if v5.unbanAt then v5.unbanAt - os.time() * 1000 else -1;
            local _, v12 = v3.promiseReturn(2, function() --[[ Line: 53 ]]
                -- upvalues: l_Players_0 (ref), l_playerId_0 (ref), v10 (copy), v5 (copy)
                l_Players_0:BanAsync({
                    UserIds = {
                        l_playerId_0
                    }, 
                    Duration = v10, 
                    DisplayReason = v5.reason, 
                    PrivateReason = v5.privateReason or v5.reason, 
                    ExcludeAltAccounts = v5.excludeAlts
                });
            end);
            if not v12 then
                error("Failed to ban user");
            end;
        end, 
        Unban = function(v13) --[[ Line: 64 ]]
            -- upvalues: v3 (copy), l_Players_0 (copy)
            local l_playerId_1 = v13.playerId;
            local _ = nil;
            if not tonumber(l_playerId_1) then
                local v16, v17 = v3.promiseReturn(1, function() --[[ Line: 71 ]]
                    -- upvalues: l_Players_0 (ref), l_playerId_1 (ref)
                    return l_Players_0:GetUserIdFromNameAsync(l_playerId_1);
                end);
                l_playerId_1 = v16;
                if not v17 then
                    error("Failed to resolve userId");
                    return;
                end;
            else
                l_playerId_1 = tonumber(l_playerId_1);
            end;
            local _, v19 = v3.promiseReturn(2, function() --[[ Line: 86 ]]
                -- upvalues: l_Players_0 (ref), l_playerId_1 (ref)
                l_Players_0:UnbanAsync({
                    UserIds = {
                        l_playerId_1
                    }, 
                    ApplyToUniverse = true
                });
            end);
            if not v19 then
                error("Failed to unban user");
            end;
        end, 
        Kick = function(v20) --[[ Line: 97 ]]
            -- upvalues: l_Players_0 (copy), v3 (copy), l_Chat_0 (copy)
            local l_playerId_2 = v20.playerId;
            if tonumber(l_playerId_2) then
                for _, v23 in l_Players_0:GetPlayers() do
                    if v23.UserId == tonumber(l_playerId_2) then
                        v23:Kick((v3.promiseReturn(1, function() --[[ Line: 104 ]]
                            -- upvalues: l_Chat_0 (ref), v20 (copy), v23 (copy)
                            return l_Chat_0:FilterStringForBroadcast(v20.reason, v23);
                        end)));
                    end;
                end;
                return;
            else
                local l_l_Players_0_FirstChild_0 = l_Players_0:FindFirstChild(l_playerId_2);
                if l_l_Players_0_FirstChild_0 then
                    l_l_Players_0_FirstChild_0:Kick((v3.promiseReturn(1, function() --[[ Line: 115 ]]
                        -- upvalues: l_Chat_0 (ref), v20 (copy), l_l_Players_0_FirstChild_0 (copy)
                        return l_Chat_0:FilterStringForBroadcast(v20.reason, l_l_Players_0_FirstChild_0);
                    end)));
                end;
                return;
            end;
        end, 
        UpdateConfigs = function(v25) --[[ Line: 126 ]]
            -- upvalues: v3 (copy), v2 (copy)
            v3.GBLog("Received config update request", v25);
            v2:UpdateConfigs(v25);
        end, 
        PropagateAvailableExperiments = function(v26) --[[ Line: 133 ]]
            -- upvalues: v3 (copy), v4 (copy)
            v3.GBLog("Received experiment update request", v26);
            v4:UpdateStateFromAvailableExperiments(v26);
        end, 
        PropagateExperimentReassignment = function(v27) --[[ Line: 140 ]]
            -- upvalues: v3 (copy), v4 (copy)
            v3.GBLog("Received experiment reassignment request", v27);
            v4:ProcessExperimentReassignmentRequest(v27);
        end
    }
};