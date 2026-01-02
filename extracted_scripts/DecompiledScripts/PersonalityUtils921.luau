local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("StorageUtils");
local v3 = l_Sonar_0("Table");
local v4 = l_Sonar_0("WeightedProbability");
local v5 = l_Sonar_0(v2.Get("Personalities"));
local v6 = l_Sonar_0(v2.Get("PersonalityTiers"));
local v7 = {
    "Good", 
    "Neutral", 
    "Bad"
};
v0.GetPersonalityFromName = function(v8) --[[ Line: 20 ]] --[[ Name: GetPersonalityFromName ]]
    -- upvalues: v5 (copy)
    return v5[v8];
end;
v0.GetPersonality = function(v9) --[[ Line: 25 ]] --[[ Name: GetPersonality ]]
    -- upvalues: v0 (copy)
    return v0.GetPersonalityFromName(v9.Personality.Value);
end;
v0.GetRandomPersonality = function(v10, v11) --[[ Line: 30 ]] --[[ Name: GetRandomPersonality ]]
    -- upvalues: v0 (copy)
    local v12 = v0.GetRandomPersonalityTier(v11);
    return v0.GetRandomPersonalityFromTier(v12, v10);
end;
v0.GetRandomPersonalityFromTier = function(v13, v14) --[[ Line: 37 ]] --[[ Name: GetRandomPersonalityFromTier ]]
    local v15 = nil;
    repeat
        v15 = v13.Personalities[math.random(1, #v13.Personalities)];
        if v15 == v14 then
            v15 = nil;
            task.wait();
        end;
    until v15;
    return v15;
end;
v0.GetRandomPersonalityTier = function(v16) --[[ Line: 50 ]] --[[ Name: GetRandomPersonalityTier ]]
    -- upvalues: v7 (copy), v6 (copy), v4 (copy)
    v16 = v16 or v7;
    local v17 = {};
    for v18, v19 in pairs(v16) do
        v18 = type(v19) == "string" and v19 or v18;
        v17[v18] = type(v19) == "number" and v19 or v6[v18].P;
    end;
    return v6[v4.getRandomWeightedItem(v17)];
end;
v0.GetTierNameFromPersonality = function(v20) --[[ Line: 64 ]] --[[ Name: GetTierNameFromPersonality ]]
    -- upvalues: v6 (copy), v3 (copy)
    for v21, v22 in pairs(v6) do
        if v3.Contains(v22.Personalities, v20) then
            return v21;
        end;
    end;
end;
v0.GetTierFromPersonality = function(v23) --[[ Line: 73 ]] --[[ Name: GetTierFromPersonality ]]
    -- upvalues: v6 (copy), v3 (copy)
    for _, v25 in pairs(v6) do
        if v3.Contains(v25.Personalities, v23) then
            return v25;
        end;
    end;
end;
v0.GetPersonalityFromTierBelow = function(v26) --[[ Line: 82 ]] --[[ Name: GetPersonalityFromTierBelow ]]
    -- upvalues: v7 (copy), v6 (copy)
    local v27 = table.find(v7, v26) + 1;
    return v7[v27] and v6[v7[v27]] or v6[v26];
end;
v0.GetLowerPersonalityTier = function(v28, v29) --[[ Line: 90 ]] --[[ Name: GetLowerPersonalityTier ]]
    -- upvalues: v0 (copy), v7 (copy), v6 (copy)
    local v30 = v0.GetTierNameFromPersonality(v28);
    local v31 = v0.GetTierNameFromPersonality(v29);
    return v6[table.find(v7, v30) < table.find(v7, v31) and v30 or v31];
end;
v0.GetStatEffect = function(v32, v33) --[[ Line: 100 ]] --[[ Name: GetStatEffect ]]
    -- upvalues: v0 (copy)
    local v34 = v0.GetPersonality(v32);
    if not v34 then
        return;
    else
        return v34.Effects[v33];
    end;
end;
v0.BreedablePersonalities = {};
for v35, v36 in pairs(v5) do
    if v36.Breeding then
        v0.BreedablePersonalities[v35] = v36;
        for _, v38 in pairs(v36.Breeding) do
            if not v5[v38] then
                warn("No Personality found for breeding", v35, v38);
            end;
        end;
    end;
end;
return v0;