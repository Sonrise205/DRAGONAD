local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("TitlesService");
return function(_, v3, v4) --[[ Line: 8 ]]
    -- upvalues: v1 (copy)
    v1:GiveTitleToPlayer(v3, v4);
    return "Gave " .. v3.Name .. " " .. v4;
end;