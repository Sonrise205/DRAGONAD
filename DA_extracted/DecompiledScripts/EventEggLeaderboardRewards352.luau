local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("DragonService");
local v2 = {
    Title1 = {
        Amount = 1, 
        Threshold = 1, 
        ItemType = "Title", 
        Data = "Super Champion"
    }, 
    Title2 = {
        Amount = 1, 
        Threshold = 10, 
        ItemType = "Title", 
        Data = "Winter Champion"
    }, 
    Dragon1 = {
        Amount = 1, 
        Threshold = 50, 
        ItemType = "Dragon", 
        Data = {
            Species = "Stratalix", 
            EggType = "IceboundEgg", 
            ItemType = "EggTrackingLeaderboard", 
            Age = v1.GetNearAgedFromAge("Juvenile"), 
            DefaultColors = true, 
            Tradable = true, 
            CosmeticTrait = "Snowman"
        }
    }
};
for v3, v4 in v2 do
    v4.Name = v3;
end;
return v2;