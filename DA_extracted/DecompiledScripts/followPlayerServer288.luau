local l_TeleportService_0 = game:GetService("TeleportService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("MessagingService");
local v4 = {
    Listen = "FIND_PLAYER_LISTEN"
};
task.spawn(v3.Subscribe, v4.Listen, function(v5) --[[ Line: 16 ]] --[[ Name: messageReceived ]]
    -- upvalues: l_Players_0 (copy), v3 (copy)
    local v6 = string.split(v5.Data, ",");
    local v7 = v6[1];
    local v8 = tonumber(v6[2]);
    if l_Players_0:GetPlayerByUserId(v8) then
        v3.Publish(v7, game.PlaceId .. "," .. game.JobId);
    end;
end);
return function(v9, v10) --[[ Line: 29 ]]
    -- upvalues: v3 (copy), v4 (copy), l_TeleportService_0 (copy)
    local v11 = os.clock();
    local v12 = nil;
    local v13 = nil;
    local v14 = v9.Executor.UserId .. "FIND_PLAYER";
    local v17 = v3.Subscribe(v14, function(v15) --[[ Line: 34 ]]
        -- upvalues: v12 (ref), v13 (ref)
        local v16 = string.split(v15.Data, ",");
        v12 = v16[1];
        v13 = v16[2];
    end);
    local v18 = v14 .. "," .. v10;
    v3.Publish(v4.Listen, v18);
    while (not v12 or not v13) and os.clock() - v11 <= 15 do
        task.wait();
    end;
    v17:Disconnect();
    if v12 and v13 then
        local l_TeleportOptions_0 = Instance.new("TeleportOptions");
        l_TeleportOptions_0.ServerInstanceId = v13;
        pcall(l_TeleportService_0.TeleportAsync, l_TeleportService_0, v12, {
            v9.Executor
        }, l_TeleportOptions_0);
    end;
    return v13 and "Joining player " .. v10 or "Unable to find " .. v10;
end;