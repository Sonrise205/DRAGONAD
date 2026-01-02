local v0 = {
    ["25Boost"] = {
        Name = "+25% Snowflakes", 
        LayoutOrder = 1, 
        Description = "Increases Snowflakes earned by 25%!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 2668568352, 
        ProductType = "EventBoosts", 
        BoostValueName = "25", 
        MaxBoost = 5
    }, 
    WinterEggCosmeticBoost = {
        Name = "Increase Winter Egg Cosmetic Boost", 
        LayoutOrder = 2, 
        Description = "Increases Cosmetic Trait and Element chances from hatching new Winter Event Eggs!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 3472661693, 
        ProductType = "EventBoosts", 
        BoostValueName = "WinterEggCosmeticBoost", 
        MaxBoost = 5
    }
};
for v1, v2 in pairs(v0) do
    v2.BoostName = v1;
end;
return v0;