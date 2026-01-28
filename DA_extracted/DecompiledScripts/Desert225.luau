return {
    Normal = {
        {
            Name = "Collect Sandstone", 
            Description = "Gather sandstone blocks used in construction projects.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Exploration", 
            Element = "Fire", 
            Level = 11, 
            Rating = 1
        }, 
        {
            Name = "Hunt Desert Creatures", 
            Description = "Hunt for resources from creatures adapted to arid climates.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Combat", 
            Element = "Toxic", 
            Level = 11, 
            Rating = 1
        }, 
        {
            Name = "Find Oasis", 
            Description = "Locate and report new oases to aid travelers.", 
            DragonType = "Ground", 
            DragonWorldType = "Desert", 
            MissionType = "Exploration", 
            Element = "Life", 
            Level = 11, 
            Rating = 1
        }, 
        {
            Name = "Gather Cacti", 
            Description = "Collect cacti for food, water storage, and medicine.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Endurance", 
            Element = "Grass", 
            Level = 11, 
            Rating = 1
        }, 
        {
            Name = "Protect Caravans", 
            Description = "Guard trading caravans crossing the perilous Desert.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Combat", 
            Element = "Abyss", 
            Level = 12, 
            Rating = 2
        }, 
        {
            Name = "Rescue Lost Travelers", 
            Description = "Save individuals stranded by sandstorms or heat exhaustion.", 
            DragonType = "Flying", 
            DragonWorldType = "Desert", 
            MissionType = "Speed", 
            Element = "Angel", 
            Level = 12, 
            Rating = 2
        }, 
        {
            Name = "Collect Desert Flowers", 
            Description = "Gather rare flowers that bloom briefly after rare rains.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Endurance", 
            Element = "Moon", 
            Level = 12, 
            Rating = 2
        }, 
        {
            Name = "Map Sand Dunes", 
            Description = "Chart the ever-shifting sand dunes to improve navigation.", 
            DragonType = "Flying", 
            DragonWorldType = "Desert", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 13, 
            Rating = 3
        }, 
        {
            Name = "Dig for Artifacts", 
            Description = "Assist archaeologists in uncovering buried treasures.", 
            DragonType = "Ground", 
            DragonWorldType = "Desert", 
            MissionType = "Endurance", 
            Element = "Lava", 
            Level = 13, 
            Rating = 3
        }, 
        {
            Name = "Scavenge Ruins", 
            Description = "Explore ancient ruins for valuable relics.", 
            DragonType = "Ground", 
            DragonWorldType = "Desert", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 13, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Sand Dunvolth", 
            Description = "Confront a massive creature that burrows beneath the dunes.", 
            DragonType = "All", 
            DragonWorldType = "Desert", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 14, 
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
            Name = "Find a Hidden City", 
            Description = "Discover a legendary city said to be buried under the sands.", 
            DragonType = "Ground", 
            DragonWorldType = "Desert", 
            MissionType = "Exploration", 
            Element = "Demon", 
            Level = 14, 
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
            Name = "Retrieve a Sunstone", 
            Description = "Collect a powerful relic believed to harness the sun's energy.", 
            DragonType = "Flying", 
            DragonWorldType = "Desert", 
            MissionType = "Speed", 
            Element = "Sun", 
            Level = 14, 
            Rating = 4, 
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
            Name = "Stop a Sandstorm", 
            Description = "Help dissipate a massive sandstorm threatening settlements.", 
            DragonType = "Flying", 
            DragonWorldType = "Desert", 
            MissionType = "Speed", 
            Element = "Antimatter", 
            Level = 14, 
            Rating = 4, 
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
            Name = "Uncover an ancient burial tomb", 
            Description = "Explore a dangerous tomb filled with traps and treasures.", 
            DragonType = "Ground", 
            DragonWorldType = "Desert", 
            MissionType = "Exploration", 
            Element = "Corrosive", 
            Level = 14, 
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