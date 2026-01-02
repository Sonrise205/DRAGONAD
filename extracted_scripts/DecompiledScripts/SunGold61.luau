local v0 = {
    {
        ProductId = 1296573783, 
        Amount = 400, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }, 
    {
        ProductId = 1296573930, 
        Amount = 1500, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }, 
    {
        ProductId = 1296574089, 
        Amount = 4000, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }, 
    {
        ProductId = 1296574198, 
        Amount = 8000, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }, 
    {
        ProductId = 3378120365, 
        Amount = 13000, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }, 
    {
        ProductId = 3378120614, 
        Amount = 18000, 
        CurrencyName = "SunGold", 
        ProductType = "Currency"
    }
};
for v1, v2 in pairs(v0) do
    v2.Tier = "EventBundleTier" .. v1;
end;
return v0;