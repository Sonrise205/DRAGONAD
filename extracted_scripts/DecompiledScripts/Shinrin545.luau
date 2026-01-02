return {
    Normal = {
        {
            Name = "Cull the Kitsune Herd", 
            Description = "Defeat the Shinrin Kitsune.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Combat", 
            Element = "Fear", 
            Level = 19, 
            Rating = 3
        }, 
        {
            Name = "Harvest Wild Rice", 
            Description = "Collect rice stalks from shallow water.", 
            DragonType = "Ground", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Water", 
            Level = 19, 
            Rating = 3
        }, 
        {
            Name = "Collect Geodes", 
            Description = "Break open rare stone nodes found in caves.", 
            DragonType = "Ground", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Grass", 
            Level = 19, 
            Rating = 3
        }, 
        {
            Name = "Collect Lotus Seeds", 
            Description = "Retrieve seeds from lotus flowers.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Equinox", 
            Level = 19, 
            Rating = 4
        }, 
        {
            Name = "Explore the Caves", 
            Description = "Map any unexplored caves that may hold Shinrin's secrets.", 
            DragonType = "Ground", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Dark", 
            Level = 20, 
            Rating = 4
        }, 
        {
            Name = "Gather Spirit Herbs", 
            Description = "Pick the herbs that glow faintly at night.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Endurance", 
            Element = "Life", 
            Level = 20, 
            Rating = 4
        }, 
        {
            Name = "Kappa Chase", 
            Description = "Chase a mischievous kappa spirit through the woods before it vanishes.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Speed", 
            Element = "Wraith", 
            Level = 20, 
            Rating = 5
        }, 
        {
            Name = "Catch Spirit Fish", 
            Description = "Catch Spirit of the Waters Fish around the world", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Speed", 
            Element = "Water", 
            Level = 21, 
            Rating = 5
        }, 
        {
            Name = "Chop Spiritwood", 
            Description = "Collect wood from the enchanted trees.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 21, 
            Rating = 5
        }, 
        {
            Name = "Collect Sakura Blossoms", 
            Description = "Collect fallen Sakura blossom around the world.", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Air", 
            Level = 21, 
            Rating = 5
        }
    }, 
    Rare = {
        {
            Name = "Defeat an Elite Kappa", 
            Description = "Rid Shinrin of the evil!", 
            DragonType = "All", 
            DragonWorldType = "Shinrin", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 23, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "ShinrinToken", 
                        Amount = NumberRange.new(50, 80), 
                        P = 20
                    }, 
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 20
                    }
                }
            }
        }, 
        {
            Name = "Explore the Kiri Fog", 
            Description = "Experience and explore the unique Kiri Fog", 
            DragonType = "Flying", 
            DragonWorldType = "Shinrin", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 23, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "ShinrinToken", 
                        Amount = NumberRange.new(50, 80), 
                        P = 20
                    }, 
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 20
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 20
                    }
                }
            }
        }
    }
};