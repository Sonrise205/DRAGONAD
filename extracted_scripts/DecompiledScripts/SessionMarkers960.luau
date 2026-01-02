local v0 = {};
local _ = game:GetService("HttpService");
local l_Players_0 = game:GetService("Players");
local l_PolicyService_0 = game:GetService("PolicyService");
local l_AssetService_0 = game:GetService("AssetService");
local _ = game:GetService("RunService");
local v6 = shared.GBMod("Utilities");
local v7 = shared.GBMod("LaunchDataResolver");
local v8 = shared.GBMod("EngagementMarkers");
local v9 = shared.GBMod("PlayerStats");
local v10 = shared.GBMod("SocialHandler");
local v11 = shared.GBMod("ServerClientInfoHandler");
local v12 = {};
local v13 = {};
v0.Init = function(_) --[[ Line: 52 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v12 (copy), l_PolicyService_0 (copy), v7 (copy), v8 (copy), v9 (copy), v11 (copy), l_Players_0 (copy), v10 (copy), v13 (copy), l_AssetService_0 (copy)
    v6:OnPlayerAdded(function(v15) --[[ Line: 53 ]]
        -- upvalues: v12 (ref), v6 (ref), l_PolicyService_0 (ref), v7 (ref), v8 (ref), v9 (ref), v11 (ref)
        v15.CharacterRemoving:Connect(function(v16) --[[ Line: 55 ]]
            -- upvalues: v12 (ref), v15 (copy)
            local v17 = v16.PrimaryPart and v16.PrimaryPart.Position or nil;
            v12[v15] = v17;
        end);
        local l_v15_JoinData_0 = v15:GetJoinData();
        if l_v15_JoinData_0.SourceGameId ~= game.GameId then
            local v19 = v6.promiseReturn(1, function() --[[ Line: 65 ]]
                -- upvalues: l_PolicyService_0 (ref), v15 (copy)
                return l_PolicyService_0:GetPolicyInfoForPlayerAsync(v15);
            end);
            local v20 = nil;
            if l_v15_JoinData_0.ReferredByPlayerId then
                v20 = v6.promiseReturn(1, function() --[[ Line: 72 ]]
                    -- upvalues: v15 (copy), l_v15_JoinData_0 (copy)
                    return v15:IsFriendsWith(l_v15_JoinData_0.ReferredByPlayerId);
                end);
            end;
            local v21 = {
                policyInfo = v19, 
                publicServer = game.PrivateServerId == "", 
                referrer = if l_v15_JoinData_0.ReferredByPlayerId and l_v15_JoinData_0.ReferredByPlayerId ~= 0 then {
                    type = v20 and "friend" or "user", 
                    id = l_v15_JoinData_0.ReferredByPlayerId
                } else nil
            };
            v7:OnResolved(v15, function(v22) --[[ Line: 86 ]]
                -- upvalues: v21 (copy), v8 (ref), v15 (copy)
                if v22 then
                    if v22._gbDeeplink then
                        v21.referrer = {
                            type = "gamebeastDeeplink", 
                            id = v22._gbDeeplink.deeplinkId
                        };
                    elseif not v21.referrer then
                        v21.referrer = {
                            type = "deeplink", 
                            id = nil
                        };
                    end;
                end;
                v8:SDKMarker("Login", v21, {
                    player = v15, 
                    position = nil
                });
            end);
            v9:OnDefaultStatsResolved(function() --[[ Line: 104 ]]
                -- upvalues: v11 (ref), v15 (copy), v9 (ref)
                v11:UpdateClientData(v15, "joinTime", v9:GetStat(v15, "join_time"));
            end);
        end;
    end);
    l_Players_0.PlayerRemoving:Connect(function(v23) --[[ Line: 110 ]]
        -- upvalues: v12 (ref), v11 (ref), v6 (ref), v9 (ref), v10 (ref), v13 (ref), v8 (ref)
        local v24 = v12[v23];
        v12[v23] = nil;
        local l_v11_ClientInfo_0 = v11:GetClientInfo(v23, "joinTime");
        local v26 = v6.roundNum(os.time() - (l_v11_ClientInfo_0 or v9:GetStat(v23, "join_time")), 0.1);
        local l_v10_TotalFriendPlaytime_0 = v10:GetTotalFriendPlaytime(v23);
        local v28 = {
            sessionLength = v26, 
            sessionLengthPercentageWithFriends = if l_v10_TotalFriendPlaytime_0 then v6.roundNum(l_v10_TotalFriendPlaytime_0 / v26, 0.01) else nil
        };
        local l_v9_Stat_0 = v9:GetStat(v23, "teleporting_to");
        if v11:IsClientInfoResolved(v23) == true and l_v9_Stat_0 and v13[l_v9_Stat_0] then
            v8:SDKMarker("PlaceTeleport", {
                sourcePlaceId = game.PlaceId, 
                destinationPlaceId = l_v9_Stat_0, 
                sessionLength = v6.roundNum(os.time() - v9:GetStat(v23, "join_time"), 0.1)
            }, {
                player = v23, 
                position = v24
            });
            return;
        else
            v8:SDKMarker("Logout", v28, {
                player = v23, 
                position = v24
            });
            return;
        end;
    end);
    task.spawn(function() --[[ Line: 140 ]]
        -- upvalues: l_AssetService_0 (ref), v13 (ref), v6 (ref)
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 142 ]]
            -- upvalues: l_AssetService_0 (ref), v13 (ref)
            local l_l_AssetService_0_GamePlacesAsync_0 = l_AssetService_0:GetGamePlacesAsync();
            while true do
                for _, v32 in pairs(l_l_AssetService_0_GamePlacesAsync_0:GetCurrentPage()) do
                    if not v13[v32.PlaceId] then
                        v13[v32.PlaceId] = v32;
                    end;
                end;
                if not l_l_AssetService_0_GamePlacesAsync_0.IsFinished then
                    l_l_AssetService_0_GamePlacesAsync_0:AdvanceToNextPageAsync();
                else
                    break;
                end;
            end;
        end);
        if not l_status_0 then
            v6.GBWarn("Failed to get places in universe:", l_result_0);
        end;
    end);
end;
return v0;