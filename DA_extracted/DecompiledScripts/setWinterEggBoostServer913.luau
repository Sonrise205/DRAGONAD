local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("PlayerWrapper");
return function(_, v3, v4) --[[ Line: 8 ]]
    -- upvalues: v1 (copy)
    local v5 = v1.getWrapperWithYield(v3);
    if not v5 or not v5.EventData or not v5.EventData:FindFirstChild("Boosts") or not v5.EventData.Boosts:FindFirstChild("WinterEggCosmeticBoost") then
        return;
    else
        v5.EventData.Boosts.WinterEggCosmeticBoost.Value = math.clamp(v4, 0, 5);
        return;
    end;
end;