return {
    Normal = {
        {
            Name = "Gather Wildflowers", 
            Description = "Collect various wildflowers used in crafting and alchemy.", 
            DragonType = "Flying", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Grass", 
            Level = 1, 
            Rating = 1
        }, 
        {
            Name = "Hunt Small Game", 
            Description = "Hunt basic creatures for food supplies and materials.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Combat", 
            Element = "Fire", 
            Level = 2, 
            Rating = 2
        }, 
        {
            Name = "Treasure Hunt", 
            Description = "Search for hidden treasures scattered throughout Grassland.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Fire", 
            Level = 3, 
            Rating = 3
        }, 
        {
            Name = "Explore New Meadows", 
            Description = "Chart unexplored meadows and report back findings.", 
            DragonType = "Flying", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Air", 
            Level = 2, 
            Rating = 2
        }, 
        {
            Name = "Herb Gathering", 
            Description = "Collect medicinal herbs for local healers in the Grassland.", 
            DragonType = "Ground", 
            DragonWorldType = "Grassland", 
            MissionType = "Endurance", 
            Element = "Grass", 
            Level = 1, 
            Rating = 1
        }, 
        {
            Name = "Hidden Cave Exploration", 
            Description = "Delve into a newly discovered cave rumored to hold secrets.", 
            DragonType = "Ground", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Fire", 
            Level = 3, 
            Rating = 3
        }, 
        {
            Name = "Assist Farmers", 
            Description = "Use your dragon's abilities to help plow fields and plant crops.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Endurance", 
            Element = "Grass", 
            Level = 1, 
            Rating = 1
        }, 
        {
            Name = "Weather Monitoring", 
            Description = "Monitor and report on weather changes affecting the world.", 
            DragonType = "Flying", 
            DragonWorldType = "Grassland", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 1, 
            Rating = 1
        }, 
        {
            Name = "Stream Cleaning", 
            Description = "Clear obstructions from streams to improve water flow.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Combat", 
            Element = "Water", 
            Level = 2, 
            Rating = 2
        }, 
        {
            Name = "Deliver Supplies", 
            Description = "Transport goods between Grassland villages safely.", 
            DragonType = "Flying", 
            DragonWorldType = "Grassland", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 2, 
            Rating = 2
        }
    }, 
    Rare = {
        {
            Name = "Defeat an Alpha Dragon", 
            Description = "Confront and defeat the leader of a dragon pack terrorizing the area.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Combat", 
            Element = "Dark", 
            Level = 5, 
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
            Name = "Mystic Grove Investigation", 
            Description = "Explore the legend of a tree that is said to possess great magical aura.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Angel", 
            Level = 4, 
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
            Name = "Ancient Artifact Discovery", 
            Description = "Locate a legendary artifact rumored to be hidden in Grassland.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 4, 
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
            Name = "Rescue Mission", 
            Description = "Save a lost traveler stranded in a dangerous part of the Grassland.", 
            DragonType = "All", 
            DragonWorldType = "Grassland", 
            MissionType = "Combat", 
            Element = "Life", 
            Level = 4, 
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
            Name = "Eclipse Observation", 
            Description = "Participate in a rare celestial event to gather cosmic energy.", 
            DragonType = "Flying", 
            DragonWorldType = "Grassland", 
            MissionType = "Charisma", 
            Element = "Moon", 
            Level = 4, 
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
        }
    }
};