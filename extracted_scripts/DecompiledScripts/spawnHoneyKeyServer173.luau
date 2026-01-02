local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v6 = v3.getWrapperWithYield(v5);
    if not v6 or not v6.EasterKeyWrapper then
        return;
    else
        v6.EasterKeyWrapper:_spawnKey(v6.Character.PrimaryPart.Position, false, nil);
        return;
    end;
end;