local v0 = {
    FasterFishing = {
        Name = "Faster Fishing", 
        LayoutOrder = 1, 
        Description = "Fish appear 50% faster! Reduce waiting time between catches.", 
        Image = "rbxassetid://7122268795", 
        Products = {
            3336525012, 
            3336525309
        }, 
        ProductType = "EventBoosts"
    }, 
    DoubleCatch = {
        Name = "Double Catch", 
        LayoutOrder = 2, 
        Description = "25% chance to double your catch! Get 2x the fish from each successful fishing attempt.", 
        Image = "rbxassetid://7122268795", 
        Products = {
            3336528145, 
            3336528383
        }, 
        ProductType = "EventBoosts"
    }, 
    RareFishLuck = {
        Name = "Rare Fish Luck", 
        LayoutOrder = 3, 
        Description = "Increase your chances of catching rare potions by 50%!", 
        Image = "rbxassetid://7122268795", 
        Products = {
            3336532514, 
            3336532671
        }, 
        ProductType = "EventBoosts"
    }, 
    EasyFishing = {
        Name = "Easier Fishing", 
        LayoutOrder = 40, 
        Description = "Make fishing easier by slowing down the ticker!", 
        Image = "rbxassetid://7122268795", 
        Products = {
            987764809, 
            987765051
        }, 
        ProductType = "Boosts"
    }
};
for v1, v2 in v0 do
    v2.BoostName = v1;
end;
return v0;