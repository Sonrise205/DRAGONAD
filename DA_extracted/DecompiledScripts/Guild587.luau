local v0 = {
    IronGuildRug = {
        Origin = "Iron", 
        Image = 12609566331
    }, 
    MysticRug = {
        Origin = "Mystic", 
        Image = 12609537042
    }, 
    RoyalRug = {
        Origin = "Royal", 
        Image = 12609494964
    }
};
for _, v2 in pairs(v0) do
    v2.Rarity = v2.Rarity or "Epic";
end;
return v0;