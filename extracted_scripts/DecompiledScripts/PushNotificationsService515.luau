local v0 = math.random(1, 30);
local l_MemoryStoreService_0 = game:GetService("MemoryStoreService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v4 = l_RunService_0:IsServer();
local v5 = l_RunService_0:IsStudio();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("EventUtils");
local v9 = l_Sonar_0("FriendsService");
local v10 = v4 and l_Sonar_0("MemoryStoreClass");
local v11 = v4 and l_Sonar_0("Notifier");
local v12 = l_Sonar_0("PlayerWrapper");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("StorageUtils");
local v15 = l_Sonar_0("TimeUtils");
local v16 = l_Sonar_0("WorldService");
local v17 = l_Sonar_0("GameUtils");
local v18 = {};
local v19 = l_Sonar_0(v14.Get("Dragons"));
local v20 = l_Sonar_0("Constants");
local v21 = {
    Timed = {
        AssetId = "a6ee96d4-6b43-1840-b0cd-828736addf4b", 
        Cooldown = 0
    }, 
    HatchedDragon = {
        AssetId = "c8c02d7a-b243-cb4b-ac89-5996e195e47e", 
        Cooldown = v15.Cycles.Hour
    }, 
    DragonMissesYou = {
        AssetId = "a6ee96d4-6b43-1840-b0cd-828736addf4b", 
        Cooldown = 0
    }, 
    Advent = {
        AssetId = "ddf94f93-643f-574c-b9be-d423e2da00f0", 
        Cooldown = 0
    }, 
    DailyLogin = {
        AssetId = "6dac2037-6f8c-da4a-84df-10503d9b1e77", 
        Cooldown = v15.Cycles.Day
    }, 
    QuestsReset = {
        AssetId = "56ab0b25-06cf-8545-b302-c93f35c8f9a3", 
        Cooldown = v15.Cycles.Day
    }, 
    ChestsReset = {
        AssetId = "375f9454-d492-464a-86ba-b8ece92fd635", 
        Cooldown = v15.Cycles.Day
    }, 
    IncubatorReady = {
        AssetId = "f7e0f4d1-7616-3a4b-a03d-208fb287fa0a", 
        Cooldown = v15.Cycles.Day
    }
};
local _ = v13.GetRemoteEvent("PushSubscribe");
local v23 = nil;
local v24 = nil;
local v25 = {};
v18.NotificationsReady = function(v26) --[[ Line: 74 ]] --[[ Name: NotificationsReady ]]
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 75 ]]
        -- upvalues: v26 (copy)
        return v26.Data.Notifier.PushNotifications.Value;
    end);
    return l_status_0 and l_result_0;
end;
v18.AddNotification = function(v29, v30, v31) --[[ Line: 81 ]] --[[ Name: AddNotification ]]
    -- upvalues: v18 (copy), v11 (copy)
    if not v18.NotificationsReady(v30) then
        return;
    else
        v11.AddNotification(v29, v30.UserId, v31);
        return;
    end;
end;
v18._initClient = function(_) --[[ Line: 92 ]] --[[ Name: _initClient ]]

end;
local function v37(v33, v34) --[[ Line: 96 ]] --[[ Name: canPostNotification ]]
    -- upvalues: v21 (copy), v17 (copy), v12 (copy), v15 (copy)
    if not v21[v34] then
        warn("There was no notification for type " .. v34);
        return false;
    elseif v17.IsTestGame() then
        return false;
    else
        local v35 = v12.getWrapperFromPlayer(v33);
        if not v35 then
            return;
        else
            local l_FirstChild_0 = v35.PlayerData.PushNotifications:FindFirstChild(v34);
            if not l_FirstChild_0 then
                return false;
            else
                return v15.Get() - l_FirstChild_0.Value > v21[v34].Cooldown;
            end;
        end;
    end;
end;
local function _(v38, v39) --[[ Line: 119 ]] --[[ Name: pushNotificationSent ]]
    -- upvalues: v21 (copy), v12 (copy), v15 (copy)
    if not v21[v39] then
        return;
    else
        local v40 = v12.getWrapperFromPlayer(v38);
        if not v40 then
            return;
        else
            local l_FirstChild_1 = v40.PlayerData.PushNotifications:FindFirstChild(v39);
            if not l_FirstChild_1 then
                return;
            else
                l_FirstChild_1.Value = v15.Get();
                return;
            end;
        end;
    end;
end;
local function _(v43) --[[ Line: 134 ]] --[[ Name: getDaySeed ]]
    v43 = v43 or 0;
    return math.floor((os.time() + -28800 - 38700) / 86400) + v43;
end;
local function _() --[[ Line: 143 ]] --[[ Name: getCurrentAndPreviousDaySeeds ]]
    local v45 = 0 or 0;
    local v46 = math.floor((os.time() + -28800 - 38700) / 86400) + v45;
    local v47 = 1 or 0;
    return v46, math.floor((os.time() + -28800 - 38700) / 86400) + v47;
end;
local function v56(v49) --[[ Line: 147 ]] --[[ Name: pickRandomDragon ]]
    -- upvalues: v12 (copy), v19 (copy), v7 (copy)
    local l_DragonData_0 = v12.getWrapperFromPlayer(v49).DragonData;
    local v51 = {};
    for _, v53 in l_DragonData_0:GetChildren() do
        if v53.Favourite.Value then
            table.insert(v51, v53);
        end;
    end;
    if #v51 == 0 then
        v51 = {
            l_DragonData_0:GetChildren()[1]
        };
    end;
    if next(v51) then
        local v54 = v51[math.random(1, #v51)];
        if v54.CustomName.Value ~= "" then
            return v54.CustomName.Value;
        else
            local v55 = v19[v54.Value];
            return v7.GetDisplayName(v54.Value, v55);
        end;
    else
        return;
    end;
end;
local function v64(v57) --[[ Line: 172 ]] --[[ Name: addToQueue ]]
    -- upvalues: v56 (copy), v0 (copy), l_MemoryStoreService_0 (copy)
    local l_workspace_ServerTimeNow_0 = workspace:GetServerTimeNow();
    local l_LastDailyNotification_0 = v57.PlayerData:WaitForChild("PushNotifications").LastDailyNotification;
    if l_workspace_ServerTimeNow_0 - l_LastDailyNotification_0.Value < 86400 or math.random() < 0.5 then
        return;
    else
        l_LastDailyNotification_0.Value = l_workspace_ServerTimeNow_0;
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 188 ]]
            -- upvalues: v56 (ref), v57 (copy), v0 (ref), l_MemoryStoreService_0 (ref)
            local v60 = v56(v57.Player);
            if v60 then
                local v61 = 1 or 0;
                v61 = "v2" .. "-notifs-" .. math.floor((os.time() + -28800 - 38700) / 86400) + v61 .. "_" .. v0;
                l_MemoryStoreService_0:GetQueue(v61):AddAsync({
                    UserId = v57.Player.userId, 
                    Dragon = v60
                }, 518400, 1);
            end;
        end);
        if l_status_1 then
            return;
        else
            print("Failed memory store write", l_result_1);
            return;
        end;
    end;
end;
local function v68(v65, v66) --[[ Line: 212 ]] --[[ Name: trySendNotification ]]
    -- upvalues: v5 (copy), l_Sonar_0 (copy), l_RunService_0 (copy)
    if v5 then
        return;
    else
        local v67 = l_Sonar_0("UserNotificationUtils").createUserNotification(v65, v66);
        if v67.statusCode ~= 200 and l_RunService_0:IsStudio() then
            warn("Notification failed", v67.statusCode, v67.error.code, v67.error.message);
        end;
        return;
    end;
end;
local function v74(v69, v70) --[[ Line: 225 ]] --[[ Name: sendTimedNotification ]]
    -- upvalues: v21 (copy), v68 (copy)
    local v71 = {
        stringValue = v70
    };
    local l_workspace_ServerTimeNow_1 = workspace:GetServerTimeNow();
    local v73 = nil;
    v73 = if l_workspace_ServerTimeNow_1 >= 1733068800 and l_workspace_ServerTimeNow_1 <= 1735142400 then {
        payload = {
            messageId = v21.Advent.AssetId, 
            type = "MOMENT"
        }
    } else {
        payload = {
            messageId = v21.Timed.AssetId, 
            type = "MOMENT", 
            parameters = {
                dragonName = v71
            }
        }
    };
    v68(v69, v73);
end;
local _ = function() --[[ Line: 253 ]] --[[ Name: tryNotifications ]]
    -- upvalues: v23 (ref), v0 (copy), l_MemoryStoreService_0 (copy), v74 (copy)
    local l_status_2, l_result_2 = pcall(function() --[[ Line: 254 ]]
        -- upvalues: v23 (ref), v0 (ref), l_MemoryStoreService_0 (ref), v74 (ref)
        local v75 = "v2" .. "-notifs-" .. v23 .. "_" .. v0;
        local l_l_MemoryStoreService_0_Queue_0 = l_MemoryStoreService_0:GetQueue(v75);
        local v77, v78 = l_l_MemoryStoreService_0_Queue_0:ReadAsync(10, false, 0);
        if v77 then
            for _, v80 in v77 do
                task.spawn(v74, v80.UserId, v80.Dragon);
            end;
            l_l_MemoryStoreService_0_Queue_0:RemoveAsync(v78);
        end;
    end);
    if not l_status_2 then
        warn("MemoryStore read failed", l_result_2);
    end;
end;
local function v85(v84) --[[ Line: 272 ]] --[[ Name: getMemoryStoreForSeed ]]
    -- upvalues: v25 (copy), v10 (copy), v20 (copy), v15 (copy)
    if not v25[v84] then
        v25[v84] = v10.new(string.format("PushNotifications_%s_%s", v84, v20.LiveTestGamePlaceId and "Test" or "Live"), {
            Expiration = v15.Cycles.Day * 2
        });
    end;
    return v25[v84];
end;
v18.GetSeedForTime = function(_, v87, v88) --[[ Line: 284 ]] --[[ Name: GetSeedForTime ]]
    -- upvalues: v20 (copy), v85 (copy)
    local v89 = (v87 - v20.TimeSyncStart) / 10;
    local v90 = v88 and math.ceil(v89) or math.floor(v89);
    v85(v90);
    return v90;
end;
v18._initServer = function(_) --[[ Line: 294 ]] --[[ Name: _initServer ]]
    -- upvalues: v12 (copy), v64 (copy), v23 (ref), v24 (ref), v8 (copy), v0 (copy), l_MemoryStoreService_0 (copy), v74 (copy)
    v12.bindToPlayers(function(v92) --[[ Line: 303 ]]
        -- upvalues: v12 (ref), v64 (ref)
        local v93 = v12.getWrapperFromPlayer(v92);
        v64(v93);
    end);
    local function _() --[[ Line: 310 ]] --[[ Name: updateSeeds ]]
        -- upvalues: v23 (ref), v24 (ref)
        local v94 = 0 or 0;
        local v95 = math.floor((os.time() + -28800 - 38700) / 86400) + v94;
        v94 = 1 or 0;
        local v96 = math.floor((os.time() + -28800 - 38700) / 86400) + v94;
        v23 = v95;
        v24 = v96;
    end;
    local v98 = 0 or 0;
    local v99 = math.floor((os.time() + -28800 - 38700) / 86400) + v98;
    v98 = 1 or 0;
    local v100 = math.floor((os.time() + -28800 - 38700) / 86400) + v98;
    v23 = v99;
    v24 = v100;
    v8.spawnLoop(function() --[[ Line: 315 ]]
        -- upvalues: v23 (ref), v24 (ref), v0 (ref), l_MemoryStoreService_0 (ref), v74 (ref)
        if os.date("!*t", os.time(os.date("!*t")) - 18000).wday == 6 then
            return;
        else
            local v101 = 0 or 0;
            local v102 = math.floor((os.time() + -28800 - 38700) / 86400) + v101;
            v101 = 1 or 0;
            local v103 = math.floor((os.time() + -28800 - 38700) / 86400) + v101;
            v23 = v102;
            v24 = v103;
            v102, v103 = pcall(function() --[[ Line: 254 ]]
                -- upvalues: v23 (ref), v0 (ref), l_MemoryStoreService_0 (ref), v74 (ref)
                local v104 = "v2" .. "-notifs-" .. v23 .. "_" .. v0;
                local l_l_MemoryStoreService_0_Queue_1 = l_MemoryStoreService_0:GetQueue(v104);
                local v106, v107 = l_l_MemoryStoreService_0_Queue_1:ReadAsync(10, false, 0);
                if v106 then
                    for _, v109 in v106 do
                        task.spawn(v74, v109.UserId, v109.Dragon);
                    end;
                    l_l_MemoryStoreService_0_Queue_1:RemoveAsync(v107);
                end;
            end);
            if not v102 then
                warn("MemoryStore read failed", v103);
            end;
            return;
        end;
    end, 120);
end;
v18.SendFriends = function(_, v111, v112, v113) --[[ Line: 326 ]] --[[ Name: SendFriends ]]
    -- upvalues: v37 (copy), v9 (copy), v21 (copy), v68 (copy), v12 (copy), v15 (copy)
    if not v37(v111, v112) then
        return;
    else
        task.spawn(function() --[[ Line: 331 ]]
            -- upvalues: v9 (ref), v111 (copy), v21 (ref), v112 (copy), v113 (copy), v68 (ref)
            for v114 in (v9.GetOnlineFriends(v111)) do
                local v115 = {
                    payload = {
                        messageId = v21[v112].AssetId, 
                        type = "MOMENT", 
                        parameters = {
                            ["userId-friend"] = {
                                int64Value = v111.UserId
                            }, 
                            dragonName = {
                                stringValue = v113
                            }
                        }
                    }
                };
                task.spawn(v68, v114, v115);
            end;
        end);
        if not v21[v112] then
            return;
        else
            local v116 = v12.getWrapperFromPlayer(v111);
            if not v116 then
                return;
            else
                local l_FirstChild_2 = v116.PlayerData.PushNotifications:FindFirstChild(v112);
                if not l_FirstChild_2 then
                    return;
                else
                    l_FirstChild_2.Value = v15.Get();
                    return;
                end;
            end;
        end;
    end;
end;
v18.QueuePushNotificationTime = function(_, v119, v120, v121, v122) --[[ Line: 352 ]] --[[ Name: QueuePushNotificationTime ]]
    -- upvalues: v18 (copy), v37 (copy), v11 (copy), v21 (copy), v12 (copy), v15 (copy)
    if not v18.NotificationsReady(v119) then
        return;
    elseif not v37(v119, v120) then
        return;
    else
        v122 = v122 or {};
        v122.Type = v120;
        task.spawn(function() --[[ Line: 363 ]]
            -- upvalues: v11 (ref), v120 (copy), v119 (copy), v122 (ref), v121 (copy), v21 (ref), v12 (ref), v15 (ref)
            if v11.AddNotification(v120, v119.UserId, v122, v121) then
                local l_v119_0 = v119;
                local l_v120_0 = v120;
                if not v21[l_v120_0] then
                    return;
                else
                    local v125 = v12.getWrapperFromPlayer(l_v119_0);
                    if not v125 then
                        return;
                    else
                        local l_FirstChild_3 = v125.PlayerData.PushNotifications:FindFirstChild(l_v120_0);
                        if not l_FirstChild_3 then
                            return;
                        else
                            l_FirstChild_3.Value = v15.Get();
                        end;
                    end;
                end;
            end;
        end);
        return;
    end;
end;
v18.Init = function(_) --[[ Line: 386 ]] --[[ Name: Init ]]
    -- upvalues: v16 (copy), l_RunService_0 (copy), v18 (copy)
    if v16.GetCurrentWorld().Index ~= 1 then
        return;
    elseif l_RunService_0:IsServer() then
        v18:_initServer();
        return;
    else
        v18:_initClient();
        return;
    end;
end;
v18:Init();
v18.GameId = "1235188606";
return v18;