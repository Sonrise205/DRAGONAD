local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("PlayerWrapper");
return function(_, v3) --[[ Line: 8 ]]
    -- upvalues: v1 (copy)
    local v4 = v1.getWrapperWithYield(v3);
    if not v4 then
        return;
    else
        for _, v6 in v4.PlayerData.FarmablePlants:GetChildren() do
            v6.Growth.Value = 100;
        end;
        return;
    end;
end;