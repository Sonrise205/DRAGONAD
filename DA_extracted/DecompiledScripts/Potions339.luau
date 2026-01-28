local v0 = {};
for _, v2 in pairs(script:GetChildren()) do
    if v2:IsA("ModuleScript") then
        for v3, v4 in pairs(require(v2)) do
            if v4.Element then
                v4.SearchTags = {
                    "Element"
                };
            end;
            v0[v3] = v4;
            if v4.MissionCycled == nil then
                v4.MissionCycled = v4.Cycled;
            end;
        end;
    end;
end;
v0.PresetPotionTemplate = {
    NoDataValue = true, 
    NoPotionFunctions = true, 
    Image = 0, 
    MissionCycled = false, 
    Rarity = "Rare"
};
v0.ThemePotionTemplate = {
    NoDataValue = true, 
    NoPotionFunctions = true, 
    Image = 0, 
    MissionCycled = false, 
    Rarity = "Rare"
};
return v0;