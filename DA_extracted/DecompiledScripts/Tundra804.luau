return {
    Normal = {
        {
            Name = "Ice Crystal Collection", 
            Description = "Gather crystals from icy caves for crafting.", 
            DragonType = "Ground", 
            DragonWorldType = "Tundra", 
            MissionType = "Exploration", 
            Element = "Ice", 
            Level = 7, 
            Rating = 1
        }, 
        {
            Name = "Hunt Arctic Beasts", 
            Description = "Hunt creatures for fur and meat to support the local populace.", 
            DragonType = "All", 
            DragonWorldType = "Tundra", 
            MissionType = "Combat", 
            Element = "Sun", 
            Level = 7, 
            Rating = 1
        }, 
        {
            Name = "Herb Gathering", 
            Description = "Collect cold-resistant herbs used in potent medicines.", 
            DragonType = "Flying", 
            DragonWorldType = "Tundra", 
            MissionType = "Exploration", 
            Element = "Abyss", 
            Level = 7, 
            Rating = 1
        }, 
        {
            Name = "Build Shelters", 
            Description = "Help construct igloos and shelters for explorers and villagers.", 
            DragonType = "All", 
            DragonWorldType = "Tundra", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 7, 
            Rating = 1
        }, 
        {
            Name = "Protect from Blizzards", 
            Description = "Assist travelers caught in sudden snowstorms.", 
            DragonType = "All", 
            DragonWorldType = "Tundra", 
            MissionType = "Speed", 
            Element = "Life", 
            Level = 7, 
            Rating = 2
        }, 
        {
            Name = "Fish Through Ice", 
            Description = "Catch fish beneath the frozen lakes for food supplies.", 
            DragonType = "Ground", 
            DragonWorldType = "Tundra", 
            MissionType = "Endurance", 
            Element = "Ocean", 
            Level = 8, 
            Rating = 2
        }, 
        {
            Name = "Snow Sample Collection", 
            Description = "Gather snow and ice samples for environmental studies.", 
            DragonType = "Flying", 
            DragonWorldType = "Tundra", 
            MissionType = "Exploration", 
            Element = "Air", 
            Level = 8, 
            Rating = 2
        }, 
        {
            Name = "Delve into the ice caves", 
            Description = "Discover the secrets locked beneath the ice.", 
            DragonType = "Ground", 
            DragonWorldType = "Tundra", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 8, 
            Rating = 3
        }, 
        {
            Name = "Map the Glacier", 
            Description = "Chart shifting glacier paths for safer travel routes.", 
            DragonType = "Flying", 
            DragonWorldType = "Tundra", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 8, 
            Rating = 3
        }, 
        {
            Name = "Escort Expeditions", 
            Description = "Protect scientific teams conducting research in the Tundra.", 
            DragonType = "Flying", 
            DragonWorldType = "Tundra", 
            MissionType = "Combat", 
            Element = "Angel", 
            Level = 8, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat an Ice Golem", 
            Description = "Confront a large yeti creature threatening the area.", 
            DragonType = "All", 
            DragonWorldType = "Tundra", 
            MissionType = "Combat", 
            Element = "Wraith", 
            Level = 11, 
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
            Name = "Northern Lights Spectacle", 
            Description = "Perform a spectacle during the Aurora Borealis", 
            DragonType = "Ground", 
            DragonWorldType = "Tundra", 
            MissionType = "Charisma", 
            Element = "Equinox", 
            Level = 10, 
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
            Name = "Find the Frozen Relic", 
            Description = "Retrieve an ancient artifact trapped deep within the ice.", 
            DragonType = "All", 
            DragonWorldType = "Tundra", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 10, 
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
            Name = "Defrost the Ancient Dragon", 
            Description = "Awaken a mysterious dragon frozen for centuries.", 
            DragonType = "Ground", 
            DragonWorldType = "Tundra", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 11, 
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
            Name = "Stop an Encroaching Blizzard", 
            Description = "Thwart an oncoming blizzard from destroying the village.", 
            DragonType = "Flying", 
            DragonWorldType = "Tundra", 
            MissionType = "Speed", 
            Element = "Ice", 
            Level = 11, 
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