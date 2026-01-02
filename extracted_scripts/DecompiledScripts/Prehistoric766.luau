return {
    Normal = {
        {
            Name = "Collect Fossils", 
            Description = "Gather fossils for museums and scientific study.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Exploration", 
            Element = "Bluefire", 
            Level = 15, 
            Rating = 3
        }, 
        {
            Name = "Hunt Dinosaurs", 
            Description = "Hunt creatures for resources while ensuring balance.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Combat", 
            Element = "Demon", 
            Level = 15, 
            Rating = 3
        }, 
        {
            Name = "Gather Prehistoric Plants", 
            Description = "Collect ancient flora for research.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Endurance", 
            Element = "Grass", 
            Level = 15, 
            Rating = 3
        }, 
        {
            Name = "Battle Shadow Creatures", 
            Description = "Defeat various creatures infected by the Shadow Altar.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 16, 
            Rating = 4
        }, 
        {
            Name = "Explore Caves", 
            Description = "Chart unexplored caves that may hold secrets.", 
            DragonType = "Ground", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 16, 
            Rating = 4
        }, 
        {
            Name = "Collect Amber", 
            Description = "Gather amber containing ancient insects.", 
            DragonType = "Flying", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Endurance", 
            Element = "Sun", 
            Level = 16, 
            Rating = 4
        }, 
        {
            Name = "Rescue Trapped Creatures", 
            Description = "Save animals stuck in tar pits or traps.", 
            DragonType = "Flying", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Speed", 
            Element = "Angel", 
            Level = 17, 
            Rating = 5
        }, 
        {
            Name = "Map Volcanic Activity", 
            Description = "Chart active volcanoes to predict eruptions.", 
            DragonType = "Flying", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Speed", 
            Element = "Lava", 
            Level = 17, 
            Rating = 5
        }, 
        {
            Name = "Gather Obsidian", 
            Description = "Collect sharp obsidian for crafting tools.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 17, 
            Rating = 5
        }, 
        {
            Name = "Monitor the Shadow", 
            Description = "Keep an eye on the Shadow Altar, and it's slow corruption of the world.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 17, 
            Rating = 5
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Chronocus", 
            Description = "Confront the colossal king of Prehistoric.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 18, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 25
                    }
                }
            }
        }, 
        {
            Name = "Find a Mega Meteorite", 
            Description = "Locate a meteorite with unique properties.", 
            DragonType = "Flying", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Speed", 
            Element = "Light", 
            Level = 18, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 25
                    }
                }
            }
        }, 
        {
            Name = "Stop the Shadow Altar", 
            Description = "Delay the encroaching horrors of the Shadow Altar.", 
            DragonType = "Ground", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Endurance", 
            Element = "Dark", 
            Level = 18, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 25
                    }
                }
            }
        }, 
        {
            Name = "Awaken an Ancient One", 
            Description = "Bring back a legendary creature believed to be extinct.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Charisma", 
            Element = "Life", 
            Level = 18, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 25
                    }
                }
            }
        }, 
        {
            Name = "Time Aspect's Challenge", 
            Description = "Face a trial set by the Dragon Aspect of Time in Prehistoric.", 
            DragonType = "All", 
            DragonWorldType = "Prehistoric", 
            MissionType = "Exploration", 
            Element = "Equinox", 
            Level = 18, 
            Rating = 5, 
            BonusRewards = {
                NumberOfItems = NumberRange.new(1, 1), 
                Items = {
                    {
                        Item = "SeasonPotionSet1", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "SeasonPotionSet2", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "MutationPotion", 
                        Amount = 1, 
                        P = 25
                    }, 
                    {
                        Item = "ElementalPotion", 
                        Amount = 1, 
                        P = 25
                    }
                }
            }
        }
    }
};