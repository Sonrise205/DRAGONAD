local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("StorageUtils");
local v3 = l_Sonar_0("Table");
local v4 = l_Sonar_0(v2.Get("Materials"));
local v5 = l_Sonar_0(v2.Get("MaterialTiers"));
local _ = l_Sonar_0("Constants");
local v7 = #v5;
local v8 = {
    "Mat1", 
    "Mat2", 
    "Mat3"
};
v0.GetMaterialFromName = function(v9) --[[ Line: 23 ]] --[[ Name: GetMaterialFromName ]]
    -- upvalues: v4 (copy)
    return v4[v9];
end;
v0.GetTierFromMaterial = function(v10) --[[ Line: 29 ]] --[[ Name: GetTierFromMaterial ]]
    -- upvalues: v5 (copy), v3 (copy)
    for v11, v12 in pairs(v5) do
        if v3.Contains(v12, v10) then
            return v11;
        end;
    end;
end;
v0.GetRandomMaterialFromTier = function(v13) --[[ Line: 40 ]] --[[ Name: GetRandomMaterialFromTier ]]
    -- upvalues: v5 (copy)
    local v14 = v5[v13];
    return v14[math.random(1, #v14)];
end;
v0.GetRandomMaterial = function(v15) --[[ Line: 47 ]] --[[ Name: GetRandomMaterial ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v16 = nil;
    repeat
        v16 = v0.GetRandomMaterialFromTier(math.random(1, v7));
        if v16 == v15 then
            v16 = nil;
            task.wait();
        end;
    until v16;
    return v16;
end;
v0.LegendaryEyeMaterial = Enum.Material.Neon;
v0.TotalMaterials = v3.Count(v4);
v0.DefaultMaterial = "Concrete";
v0.MaterialValues = v8;
return v0;