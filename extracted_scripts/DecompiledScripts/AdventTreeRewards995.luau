local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("GameUtils");
local v1 = game:GetService("RunService"):IsServer();
local v2 = {
    [1] = "JingleBellThemePotion", 
    [2] = "PresentBag", 
    [3] = "Santa_FestiveHat", 
    [4] = "HollyPresetPotion", 
    [5] = "NutcrackerPenguin", 
    [6] = "GingerbreadThemePotion", 
    [7] = "SnowflakePotion", 
    [8] = {
        Name = "ChristmasBellCollar", 
        Scale = Vector3.new(2, 2, 2, 0)
    }, 
    [9] = "SeasonPotionSet1", 
    [10] = "AuroraBorealisPotion", 
    [11] = "SeasonPotionSet2", 
    [12] = "BlizzardPresetPotion", 
    [13] = "SunBurntPenguin", 
    [14] = "IcicleFishingRod", 
    [15] = {
        Name = "SnowflakePotion", 
        Amount = 2
    }, 
    [16] = {
        Name = "ChristmasMaterialPotion", 
        Amount = 2
    }, 
    [17] = "MutationPotion", 
    [18] = {
        Name = "WinterEgg", 
        Amount = 2
    }, 
    [19] = "ChristmasPotion", 
    [20] = {
        Name = "MutationPotion", 
        Amount = 2
    }, 
    [21] = "ShootingStarPotion", 
    [22] = {
        Name = "AuroraBorealisHatchPartyIncubator", 
        Scale = 0.4
    }, 
    [23] = "SubzeroPotion", 
    [24] = {
        Name = "WonderlandEgg", 
        Amount = 3
    }
};
for v3, v4 in pairs(v2) do
    if v4 ~= "HiddenItem" then
        local v5 = v0.GetObjectNameFromData(v4);
        local v6 = v0.GetObjectFromName(v5);
        if not v0.VerifyItem(v6) then
            if v1 then
                warn("Item hidden from Advent Tree, is it in game yet?", v5);
            end;
            v2[v3] = "HiddenItem";
        end;
    end;
end;
return v2;