local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("PlayerUtils");
local v3 = l_Sonar_0("PlayerWrapper");
if v2.CanRunCommand((v3.GetClient())) then
    l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("CmdrClient")):SetActivationKeys({
        Enum.KeyCode.Semicolon
    });
else
    l_ReplicatedStorage_0:WaitForChild("CmdrClient"):Destroy();
end;
return {};