return {
    Normal = {
        {
            Name = "Collect Arcane Mushrooms", 
            Description = "Gather mushrooms used in potent magical potions.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Exploration", 
            Element = "Moon", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Capture Wisps", 
            Description = "Collect ethereal wisps that float through the air.", 
            DragonType = "Flying", 
            DragonWorldType = "Fantasy", 
            MissionType = "Endurance", 
            Element = "Light", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Gather Enchanted Flowers", 
            Description = "Collect flowers imbued with magical properties.", 
            DragonType = "Ground", 
            DragonWorldType = "Fantasy", 
            MissionType = "Endurance", 
            Element = "Life", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Protect Unicorns", 
            Description = "Guard these mystical creatures from poachers.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Combat", 
            Element = "Angel", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Assist Wizards", 
            Description = "Help with magical experiments and gather spell components.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Speed", 
            Element = "Equinox", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Defend the Marshes", 
            Description = "Protect the marshlands from encroaching darkvines.", 
            DragonType = "Ground", 
            DragonWorldType = "Fantasy", 
            MissionType = "Combat", 
            Element = "Dark", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Map Floating Islands", 
            Description = "Chart the positions of floating landmasses.", 
            DragonType = "Flying", 
            DragonWorldType = "Fantasy", 
            MissionType = "Exploration", 
            Element = "Air", 
            Level = 13, 
            Rating = 2
        }, 
        {
            Name = "Defeat Dark Creatures", 
            Description = "Battle the darkvine beings that threaten the realm.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Retrieve Lost Scrolls", 
            Description = "Find ancient scrolls containing powerful spells.", 
            DragonType = "Flying", 
            DragonWorldType = "Fantasy", 
            MissionType = "Speed", 
            Element = "Light", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Collect Mana Crystals", 
            Description = "Gather crystals that store magical energy.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Exploration", 
            Element = "Abyss", 
            Level = 14, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Darkvine Dragon", 
            Description = "Confront a corrupted dragon aiming to plunge the world into darkness.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Combat", 
            Element = "Dark", 
            Level = 15, 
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
            Name = "Retrieve a Dragonheart Gem", 
            Description = "Collect a powerful gem said to enhance dragon abilities.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Exploration", 
            Element = "Life", 
            Level = 15, 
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
            Name = "Seal the Rift", 
            Description = "Close a portal to a dark dimension leaking dangerous darkvine entities.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Speed", 
            Element = "Demon", 
            Level = 15, 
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
            Name = "Find the Fountain of Mana", 
            Description = "Discover the mythical fountain from which magic flows.", 
            DragonType = "Flying", 
            DragonWorldType = "Fantasy", 
            MissionType = "Exploration", 
            Element = "Angel", 
            Level = 15, 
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
            Name = "Life Aspect's Challenge", 
            Description = "Face a trial set by the Dragon Aspect of Life in Fantasy.", 
            DragonType = "All", 
            DragonWorldType = "Fantasy", 
            MissionType = "Speed", 
            Element = "Life", 
            Level = 15, 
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