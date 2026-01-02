local v0 = {
    Accessory = {
        CatalogItem = true, 
        ProductId = {
            4262375338, 
            4262373743
        }
    }, 
    EasterEggHat = {
        CatalogItem = true, 
        ProductId = 4771701409
    }, 
    AdvancedBuilder = {
        ProductId = 7578781, 
        GiftId = 3242622585, 
        Description = "Place buildings in or through other plot buildings, with no colliding!\nDOUBLE the size of your base plot!\nUnlock new Farming Zones to place crops in!"
    }, 
    VIP = {
        ProductId = 7010034, 
        GiftId = 3233252559, 
        Description = "Equip up to 3 dragons at once!\nWalk and Run everywhere faster!\nDOUBLE your XP drop rates for all dragons!"
    }, 
    LuckyEgg = {
        ProductId = 8510023, 
        GiftId = 3244852543, 
        Description = "Increases your chances of hatching rare dragons in all dragon eggs!"
    }, 
    LuckyAccessory = {
        ProductId = 10999031
    }, 
    ResourceHog = {
        ProductId = 8510024
    }, 
    LuckyTrainer = {
        ProductId = 8510026
    }, 
    BigBackpack = {
        ProductId = 8510025, 
        GiftId = 3244851995, 
        Description = "+50% Capacity to Food, Resources, Potions & Eggs!"
    }, 
    MultiRiding = {
        ProductId = 9802010
    }, 
    MultiAccessory = {
        ProductId = 12000312, 
        GiftId = 3244843036, 
        Description = "Wear up to 3 accessories on the same body part!"
    }
};
for v1, v2 in v0 do
    v2.Name = v1;
    v2.ProductType = "Gamepass";
end;
return v0;