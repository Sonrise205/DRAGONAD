local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("StorageUtils");
local v4 = l_Sonar_0("Table");
local v5 = l_Sonar_0("WeightedProbability");
local v6 = l_Sonar_0(v3.Get("Elements"));
local v7 = l_Sonar_0(v3.Get("Eyes"));
local _ = l_Sonar_0("Constants");
local v9 = {
    Empty = {
        P = 10
    }, 
    Slit = {
        P = 30
    }, 
    Round = {
        P = 60
    }
};
local v10 = {};
v0.GetElementFromName = function(v11) --[[ Line: 24 ]] --[[ Name: GetElementFromName ]]
    -- upvalues: v6 (copy)
    return v6[v11];
end;
v0.GetEyeColorSequenceFromElement = function(v12, v13) --[[ Line: 30 ]] --[[ Name: GetEyeColorSequenceFromElement ]]
    return v12.Eyes[v13];
end;
v0.GetEyeFromName = function(v14) --[[ Line: 34 ]] --[[ Name: GetEyeFromName ]]
    -- upvalues: v7 (copy)
    return v7[v14];
end;
v0.GetRandomElement = function(v15) --[[ Line: 42 ]] --[[ Name: GetRandomElement ]]
    -- upvalues: v4 (copy), v0 (copy), v5 (copy)
    local v16 = v4.DeepCopy(v0.RandomElements);
    if v15 then
        v16[v15] = nil;
    end;
    return v5.getRandomWeightedItem(v16);
end;
v0.GetRandomStarterElement = function() --[[ Line: 53 ]] --[[ Name: GetRandomStarterElement ]]
    -- upvalues: v0 (copy)
    return v0.StarterElements[math.random(1, #v0.StarterElements)];
end;
v0.GetRandomEye = function(v17, v18) --[[ Line: 58 ]] --[[ Name: GetRandomEye ]]
    -- upvalues: v4 (copy), v9 (copy), v10 (copy), v5 (copy)
    local v19 = v4.DeepCopy(v17 and v9 or v10);
    if v18 then
        v19[v18] = nil;
    end;
    return v5.getRandomWeightedItem(v19);
end;
v0.StarterElements = {};
v0.UnbreedableElements = {};
v0.BreedableElements = {};
v0.RandomElements = {};
v0.DefaultElement = v0.GetElementFromName("Fire");
v0.DefaultEye = v7.Round;
for v20, v21 in pairs(v6) do
    if v21.Starter then
        table.insert(v0.StarterElements, v20);
    end;
    if v21.Unbreedable then
        v0.UnbreedableElements[v20] = v21;
    end;
    if v21.Breeding then
        v0.BreedableElements[v20] = v21;
    end;
    if v21.P and v2.VerifyItem(v21) then
        v0.RandomElements[v20] = v21;
    end;
end;
v0.TotalRandomElements = v4.Count(v0.RandomElements);
for v22, v23 in pairs(v7) do
    if v23.P then
        v10[v22] = v23;
    end;
end;
v0.RandomEyes = v10;
return v0;