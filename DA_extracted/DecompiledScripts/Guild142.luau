local v0 = {
    Battle = {
        Eyes = {
            Textures = {
                Empty = "rbxassetid://12706823729", 
                Round = "rbxassetid://12706825934", 
                Slit = "rbxassetid://12706827543", 
                Star = "rbxassetid://12706828928", 
                Square = "rbxassetid://12706842178", 
                Sparkle = "rbxassetid://12706830268", 
                Confused = "rbxassetid://12706822616"
            }, 
            Legendary = {
                Color3.fromRGB(0, 0, 0), 
                Color3.fromRGB(255, 128, 0), 
                Color3.fromRGB(38, 38, 38), 
                Color3.fromRGB(255, 236, 123)
            }
        }
    }
};
for _, v2 in pairs(v0) do
    v2.Unbreedable = true;
end;
return v0;