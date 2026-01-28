return {
    Normal = {
        {
            Name = "Collect Coral Samples", 
            Description = "Gather coral used in crafting and alchemy.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Exploration", 
            Element = "Air", 
            Level = 9, 
            Rating = 1
        }, 
        {
            Name = "Hunt Sea Creatures", 
            Description = "Hunt aquatic creatures for resources.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Combat", 
            Element = "Toxic", 
            Level = 9, 
            Rating = 1
        }, 
        {
            Name = "Search for Sunken Ships", 
            Description = "Explore shipwrecks to recover lost treasures.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 9, 
            Rating = 1
        }, 
        {
            Name = "Gather Pearls", 
            Description = "Collect pearls from oysters on the Ocean floor.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 9, 
            Rating = 1
        }, 
        {
            Name = "Protect Nesting Ground", 
            Description = "Guard nesting grounds from sea monsters.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Combat", 
            Element = "Ocean", 
            Level = 10, 
            Rating = 2
        }, 
        {
            Name = "Kelp Harvesting", 
            Description = "Collect kelp used in food and crafting.", 
            DragonType = "Ground", 
            DragonWorldType = "Ocean", 
            MissionType = "Endurance", 
            Element = "Grass", 
            Level = 10, 
            Rating = 2
        }, 
        {
            Name = "Catch fish", 
            Description = "Collect fish for wandering fisherman traders.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Combat", 
            Element = "Water", 
            Level = 10, 
            Rating = 2
        }, 
        {
            Name = "Tide Pool Study", 
            Description = "Collect unique specimens from tide pools.", 
            DragonType = "Flying", 
            DragonWorldType = "Ocean", 
            MissionType = "Exploration", 
            Element = "Moon", 
            Level = 11, 
            Rating = 3
        }, 
        {
            Name = "Map the Sea Floor", 
            Description = "Chart the seabed of the Ocean to aid future explorers.", 
            DragonType = "Flying", 
            DragonWorldType = "Ocean", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 11, 
            Rating = 3
        }, 
        {
            Name = "Map Underwater Caves", 
            Description = "Chart dangerous underwater cave systems.", 
            DragonType = "Ground", 
            DragonWorldType = "Ocean", 
            MissionType = "Speed", 
            Element = "Angel", 
            Level = 11, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Megalodon Krekiz", 
            Description = "Confront a legendary sea dragon terrorizing the ocean.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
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
            Name = "Find Atlantis", 
            Description = "Discover a mythical underwater city rumored to hold great secrets.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Exploration", 
            Element = "Dark", 
            Level = 13, 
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
            Name = "Retrieve the Trident", 
            Description = "Recover a powerful artifact said to control the seas.", 
            DragonType = "All", 
            DragonWorldType = "Ocean", 
            MissionType = "Endurance", 
            Element = "Abyss", 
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
            Name = "Calm the Storm", 
            Description = "Assist in quelling a massive, magical sea storm.", 
            DragonType = "Flying", 
            DragonWorldType = "Ocean", 
            MissionType = "Speed", 
            Element = "Ocean", 
            Level = 13, 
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
            Name = "Magic Aspect's Challenge", 
            Description = "Face a trial set by the Dragon Aspect of Magic in ocean.", 
            DragonType = "Ground", 
            DragonWorldType = "Ocean", 
            MissionType = "Charisma", 
            Element = "Bluefire", 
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