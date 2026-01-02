local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5) --[[ Line: 9 ]]
    -- upvalues: v3 (copy)
    local v6 = v3.getWrapperWithYield(v5);
    if not v6 then
        return;
    else
        for _, v8 in ipairs(v6.DragonData:GetChildren()) do
            v8.LastBreed.Value = 0;
            v8.SoulBound.Value = false;
            v8.HasBred.Value = false;
        end;
        return;
    end;
end;