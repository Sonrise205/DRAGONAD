local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Items"));
local v4 = {};
v0.IsLegacyItem = function(v5) --[[ Line: 15 ]] --[[ Name: IsLegacyItem ]]
    return v5.Compensation;
end;
for v6, v7 in pairs(v3) do
    v4[v6] = {};
    for v8, v9 in pairs(v7) do
        if v0.IsLegacyItem(v9) then
            v4[v6][v8] = v9.Sell or type(v9.Compensation) == "number" and v9.Compensation or 50;
        end;
    end;
end;
v0.LegacyItems = v4;
return v0;