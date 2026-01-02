local v0 = {
    ["75SunGold"] = {
        Name = "+75% Sun Gold", 
        LayoutOrder = 1, 
        Description = "Earn 75% more Sun Gold!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 1902558732, 
        ProductType = "EventBoosts"
    }, 
    ["25SunGold"] = {
        Name = "+25% Sun Gold", 
        LayoutOrder = 1, 
        Description = "Earn 25% more Sun Gold!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 1902558455, 
        ProductType = "EventBoosts"
    }
};
for v1, v2 in pairs(v0) do
    v2.BoostName = v1;
end;
return v0;