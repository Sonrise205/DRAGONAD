local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("FormatNumber");
local v3 = l_Sonar_0("Constants").EventSetting == "EventBlackFriday";
local v4 = {
    {
        ProductId = v3 and 669129388 or 1093383474, 
        GiftId = if v3 then nil else 3247793788, 
        Amount = 2000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 1059672217 or 1093386492, 
        GiftId = if v3 then nil else 3251947326, 
        Amount = 5000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 669130369 or 1093386617, 
        GiftId = if v3 then nil else 1093386617, 
        Amount = 20000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 669128992 or 1093386786, 
        GiftId = if v3 then nil else 3251945668, 
        Amount = 100000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 673299142 or 1093387053, 
        GiftId = if v3 then nil else 3251951714, 
        Amount = 200000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 669130011 or 1093387153, 
        GiftId = if v3 then nil else 3251952014, 
        Amount = 750000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }, 
    {
        ProductId = v3 and 669130621 or 1093387323, 
        GiftId = if v3 then nil else 3251951359, 
        Amount = 2000000, 
        ProductType = "Currency", 
        CurrencyName = "Coins"
    }
};
for v5, v6 in v4 do
    v6.Name = "Tier" .. v5;
    v6.DisplayName = ("%* Coins"):format((v2.suffix(v6.Amount)));
    v6.ForcedDisplayName = v6.DisplayName;
end;
return v4;