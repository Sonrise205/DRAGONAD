local v0 = {
    MiningRate = {
        Name = "Mining Rate", 
        LayoutOrder = 1, 
        Description = "Mine ore blocks much faster!", 
        Image = "rbxassetid://9910907864", 
        Products = {
            1847657444, 
            1847657781
        }, 
        ProductType = "EventBoosts"
    }, 
    BreathCooldown = {
        Name = "Breath Cooldown", 
        LayoutOrder = 2, 
        Description = "Breathe fire for twice as long and replenish breath faster!", 
        Image = "rbxassetid://13552838816", 
        Products = {
            1847661004, 
            1847661158
        }, 
        ProductType = "EventBoosts"
    }, 
    ShardChance = {
        Name = "Shard Chance", 
        LayoutOrder = 3, 
        Description = "Recieve double the crystals from crystal blocks and the refinery!", 
        Image = "rbxassetid://9902231753", 
        Products = {
            1847658016, 
            1847658161
        }, 
        ProductType = "EventBoosts"
    }
};
for v1, v2 in pairs(v0) do
    v2.BoostName = v1;
end;
return v0;