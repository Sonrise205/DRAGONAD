return {
    Plant_Apple = {
        Resource = "Apple", 
        Duration = 330, 
        Amount = NumberRange.new(1, 2), 
        DisplayName = "ApplePlant", 
        Origin = "Lobby", 
        Image = 8835458238, 
        Crafting = {
            AppleSeed = 1
        }, 
        Health = 5, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_Carrot = {
        Resource = "Carrot", 
        Duration = 630, 
        Amount = NumberRange.new(2, 3), 
        DisplayName = "CarrotPlant", 
        Image = 8835471820, 
        Origin = "Grassland", 
        Crafting = {
            CarrotSeed = 1
        }, 
        Health = 5, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(113, 93, 56)
    }, 
    Plant_Peach = {
        Resource = "Peach", 
        Duration = 1800, 
        Amount = NumberRange.new(3, 4), 
        DisplayName = "PeachPlant", 
        Image = 8835477546, 
        Origin = "Jungle", 
        Crafting = {
            PeachSeed = 1
        }, 
        Health = 10, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_Banana = {
        Resource = "Banana", 
        Duration = 3000, 
        Amount = NumberRange.new(5, 6), 
        DisplayName = "BananaPlant", 
        Image = 8835466230, 
        Origin = "Volcano", 
        Crafting = {
            BananaSeed = 1
        }, 
        Health = 10, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_Onion = {
        Resource = "Onion", 
        Duration = 3600, 
        Amount = NumberRange.new(5, 6), 
        DisplayName = "OnionPlant", 
        Image = 8835475966, 
        Origin = "Tundra", 
        Crafting = {
            OnionSeed = 1
        }, 
        Health = 15, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(150, 150, 150)
    }, 
    Plant_Watermelon = {
        Resource = "Watermelon", 
        Duration = 5400, 
        Amount = NumberRange.new(3, 4), 
        DisplayName = "WatermelonPlant", 
        Origin = "Ocean", 
        Image = 8835482417, 
        Crafting = {
            WatermelonSeed = 1
        }, 
        Health = 15, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(0, 99, 108)
    }, 
    Plant_Pumpkin = {
        Resource = "Pumpkin", 
        Duration = 7200, 
        Amount = NumberRange.new(3, 5), 
        DisplayName = "PumpkinPlant", 
        Image = 8835480385, 
        Origin = "Desert", 
        Crafting = {
            PumpkinSeed = 1
        }, 
        Health = 20, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(139, 75, 40)
    }, 
    Plant_Pineapple = {
        Resource = "Pineapple", 
        Duration = 9000, 
        Amount = NumberRange.new(3, 4), 
        DisplayName = "PineapplePlant", 
        Origin = "Fantasy", 
        Image = 8835478609, 
        Crafting = {
            PineappleSeed = 1
        }, 
        Health = 20, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_Dragonfruit = {
        Resource = "Dragonfruit", 
        Duration = 12600, 
        Amount = NumberRange.new(2, 3), 
        DisplayName = "DragonfruitPlant", 
        Image = 8835474666, 
        Origin = "Toxic", 
        Crafting = {
            DragonfruitSeed = 1
        }, 
        Health = 25, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_Coconut = {
        Resource = "Coconut", 
        Duration = 21600, 
        Amount = NumberRange.new(4, 5), 
        DisplayName = "CoconutPlant", 
        Image = 8835472979, 
        Origin = "Prehistoric", 
        Crafting = {
            CoconutSeed = 1
        }, 
        Health = 30, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190)
    }, 
    Plant_PotentSakuraTree = {
        Resource = "PotentSakuraBerry", 
        Duration = 86400, 
        Amount = NumberRange.new(1, 1), 
        DisplayName = "PotentSakuraTree", 
        Image = 121405174794515, 
        Origin = "Shinrin", 
        Crafting = {
            PotentSakuraTreeSeed = 5
        }, 
        Health = 500, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190), 
        MaxPlaced = 14, 
        GridSize = Vector2.new(2, 2), 
        NumberOfUses = 5, 
        ResourcesToReturn = {
            PotentSakuraTreeSeed = 3, 
            PotentSakuraBerry = 1
        }
    }, 
    Plant_PotentCandyCaneTree = {
        Resource = "PotentCandyCane", 
        Duration = 86400, 
        Amount = NumberRange.new(1, 1), 
        DisplayName = "PotentCandyCaneTree", 
        Image = 110539552773816, 
        Crafting = {
            PotentCandyCaneTreeSeed = 5
        }, 
        Health = 500, 
        FertilityReduceFromHarvest = 1, 
        WetColor = Color3.fromRGB(190, 190, 190), 
        MaxPlaced = 14, 
        GridSize = Vector2.new(2, 2), 
        NumberOfUses = 5, 
        ResourcesToReturn = {
            PotentCandyCaneTreeSeed = 3, 
            PotentCandyCane = 1
        }
    }
};