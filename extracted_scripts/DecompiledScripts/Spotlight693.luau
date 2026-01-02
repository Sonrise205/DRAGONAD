local v0 = {
    EliteSnowmanKey = {
        Rarity = "Quest", 
        DisplayName = "SnowKey", 
        Image = 77909007211351, 
        Description = "Used to unlock the Winter Door!"
    }, 
    ElitePresentKey = {
        Rarity = "Quest", 
        DisplayName = "ChristmasKey", 
        Image = 119098266701307, 
        Description = "Used to unlock the Winter Door!"
    }, 
    EliteIceKey = {
        Rarity = "Quest", 
        DisplayName = "IceKey", 
        Image = 72463070369739, 
        Description = "Used to unlock the Winter Door!"
    }, 
    EliteFishingKey = {
        Rarity = "Quest", 
        DisplayName = "SantaKey", 
        Image = 86278044032526, 
        Description = "Used to unlock the Winter Door!"
    }
};
for _, v2 in pairs(v0) do
    v2.NotPurchasable = true;
    v2.CantTrade = true;
    v2.CantBankItem = true;
end;
return v0;