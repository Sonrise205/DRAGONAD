local v0 = {
    ["75Candy"] = {
        Name = "+75% Candy", 
        LayoutOrder = 1, 
        Description = "Grants +75% Halloween Candy for the entire event!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 2151424998, 
        ProductType = "EventBoosts"
    }, 
    ["25Candy"] = {
        Name = "+25% Candy", 
        LayoutOrder = 1, 
        Description = "Grants +25% Halloween Candy for the entire event!", 
        Image = "rbxassetid://9910907864", 
        ProductId = 2151424516, 
        ProductType = "EventBoosts"
    }
};
for v1, v2 in pairs(v0) do
    v2.BoostName = v1;
end;
return v0;