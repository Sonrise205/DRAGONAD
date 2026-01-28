local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("PlayerWrapper");
return function(_, v6, v7) --[[ Line: 10 ]]
    -- upvalues: v4 (copy)
    v4.getWrapperFromPlayer(v6):GiveItem("Buildings", v7, 1, "AdminCommands");
    return "Gave " .. v6.Name .. " " .. v7;
end;