local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v4 = l_Sonar_0("Constants");
l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("Freecam"):WaitForChild("FreecamScript").Enabled = v4.IsTestGame or v4.IsLiveTestGame;
return v0;