local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("MessagingService");
local v4 = l_Sonar_0("RemoteUtils");
local v5 = v2.IsTestGame() and "TEST_BROADCAST" or "LIVE_BROADCAST";
local v6 = v4.GetRemoteEvent("BroadcastMessageNotificationRemote");
v3.Subscribe(v5, function(v7) --[[ Line: 18 ]] --[[ Name: messageReceived ]]
    -- upvalues: v6 (copy)
    v6:FireAllClients(v7.Data);
end);
return function(_, v9) --[[ Line: 25 ]]
    -- upvalues: v3 (copy), v5 (copy)
    v3.Publish(v5, v9);
    return "Broadcast Sent";
end;