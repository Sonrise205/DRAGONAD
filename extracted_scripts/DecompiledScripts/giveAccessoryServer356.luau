local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    v3.getWrapperFromPlayer(v5):GiveItem("Accessories", v6, 1, "AdminCommands");
    return "Gave " .. v5.Name .. " " .. v6;
end;