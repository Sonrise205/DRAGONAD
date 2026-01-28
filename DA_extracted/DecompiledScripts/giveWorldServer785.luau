local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("WorldService");
return function(_, v3, v4, v5) --[[ Line: 8 ]]
    -- upvalues: v1 (copy)
    local v6 = v1.UnlockWorld(v3.Data, v4);
    if v5 == true then
        v6.Entered.Value = true;
    end;
    return "Gave " .. v3.Name .. " " .. v4;
end;