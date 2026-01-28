local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("RemoteUtils");
local v3 = l_Sonar_0("NotificationsClient");
local v4 = l_Sonar_0("TextChatClient");
v2.GetRemoteEvent("BroadcastMessageNotificationRemote").OnClientEvent:Connect(function(v5) --[[ Line: 10 ]]
    -- upvalues: v4 (copy), v3 (copy)
    v4.DisplayBroadcastedMessage(v5, "AD");
    v3.Notify({
        Message = "[ADMIN] " .. v5, 
        Type = "BroadcastMessageNotificationRemote", 
        Preset = "White"
    });
end);
return {};