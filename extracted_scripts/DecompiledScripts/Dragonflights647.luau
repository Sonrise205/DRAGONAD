local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("Constants");
local v4 = {};
for _, v6 in script:GetChildren() do
    local v7 = l_Sonar_0(v6);
    for _, v9 in v7.Rare do
        v9.Rare = true;
        if not v9.BonusRewards then
            error("Rare Dragonflights MUST have BonusRewards manually assigned [" .. v6.Name .. "." .. v9.Name .. "]", 0);
        end;
    end;
    for _, v11 in {
        v7.Normal, 
        v7.Rare
    } do
        for _, v13 in v11 do
            v13.Rating = v13.Rating or 3;
            v13.World = v6.Name;
        end;
    end;
    v4[v6.Name] = v7;
end;
return v4;