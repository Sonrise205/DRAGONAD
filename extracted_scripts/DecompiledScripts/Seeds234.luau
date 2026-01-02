local v0 = {
    AppleSeed = {
        Rarity = "Uncommon", 
        Buy = 50, 
        Sell = 5, 
        Image = 8828069000
    }, 
    CarrotSeed = {
        Rarity = "Uncommon", 
        Buy = 100, 
        Sell = 7, 
        Image = 8828071721
    }, 
    PeachSeed = {
        Rarity = "Uncommon", 
        Buy = 150, 
        Sell = 8, 
        Image = 8828077386
    }, 
    BananaSeed = {
        Rarity = "Uncommon", 
        Buy = 200, 
        Sell = 10, 
        Image = 8828070316
    }, 
    OnionSeed = {
        Rarity = "Uncommon", 
        Buy = 250, 
        Sell = 10, 
        Image = 8828076251
    }, 
    WatermelonSeed = {
        Rarity = "Uncommon", 
        Buy = 300, 
        Sell = 12, 
        Image = 8828081605
    }, 
    PumpkinSeed = {
        Rarity = "Uncommon", 
        Buy = 350, 
        Sell = 12, 
        Image = 8828079385
    }, 
    PineappleSeed = {
        Rarity = "Uncommon", 
        Buy = 400, 
        Sell = 13, 
        Image = 8828078219
    }, 
    DragonfruitSeed = {
        Rarity = "Uncommon", 
        Buy = 450, 
        Sell = 14, 
        Image = 8828075204
    }, 
    CoconutSeed = {
        Rarity = "Uncommon", 
        Buy = 500, 
        Sell = 15, 
        Image = 8828073837
    }, 
    PotentSakuraTreeSeed = {
        Rarity = "Legendary", 
        Image = 72340206124804, 
        CantTrade = true, 
        CantAuction = true
    }, 
    PotentCandyCaneTreeSeed = {
        Rarity = "Legendary", 
        Image = 71821749066870, 
        CantTrade = true, 
        CantAuction = true
    }
};
for v1, v2 in pairs(v0) do
    v2.ToCraft = "Plant_" .. string.gsub(v1, "Seed", "");
    v2.NotInGeneralStore = true;
end;
return v0;