local v0 = {
    {
        ProductId = 1270800856, 
        Amount = 300, 
        ProductType = "Currency", 
        CurrencyName = "CrystalShards"
    }, 
    {
        ProductId = 1270800935, 
        Amount = 700, 
        ProductType = "Currency", 
        CurrencyName = "CrystalShards"
    }, 
    {
        ProductId = 1270800985, 
        Amount = 1500, 
        ProductType = "Currency", 
        CurrencyName = "CrystalShards"
    }, 
    {
        ProductId = 1270801043, 
        Amount = 3000, 
        ProductType = "Currency", 
        CurrencyName = "CrystalShards"
    }
};
for v1, v2 in pairs(v0) do
    v2.Tier = "EventBundleTier" .. v1;
end;
return v0;