return {
    Normal = {
        {
            Name = "Collect Exotic Fruits", 
            Description = "Gather rare fruits from the highest jungle canopies.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Exploration", 
            Element = "Grass", 
            Level = 2, 
            Rating = 1
        }, 
        {
            Name = "Insect Hunt", 
            Description = "Capture large insects for study and potion ingredients.", 
            DragonType = "Flying", 
            DragonWorldType = "Jungle", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 2, 
            Rating = 1
        }, 
        {
            Name = "Vine Clearing", 
            Description = "Destroy overgrown vines affecting travel through the world.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Combat", 
            Element = "Fire", 
            Level = 2, 
            Rating = 1
        }, 
        {
            Name = "Canopy Mapping", 
            Description = "Chart the upper levels of the jungle to aid future explorers.", 
            DragonType = "Flying", 
            DragonWorldType = "Jungle", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 3, 
            Rating = 2
        }, 
        {
            Name = "Protect Caravan", 
            Description = "Guard traders and their goods as they pass through the dense jungle.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Combat", 
            Element = "Fire", 
            Level = 3, 
            Rating = 2
        }, 
        {
            Name = "Rescue Mission", 
            Description = "Save explorers who have gotten stuck in an ancient temple.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Speed", 
            Element = "Air", 
            Level = 4, 
            Rating = 3
        }, 
        {
            Name = "Waterfall Exploration", 
            Description = "Investigate hidden areas behind waterfalls for treasures.", 
            DragonType = "Ground", 
            DragonWorldType = "Jungle", 
            MissionType = "Exploration", 
            Element = "Water", 
            Level = 3, 
            Rating = 2
        }, 
        {
            Name = "Tense Negotiations", 
            Description = "Earn the trust of a pack of Jungle dragons.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Charisma", 
            Element = "Light", 
            Level = 4, 
            Rating = 3
        }, 
        {
            Name = "Ruins Investigation", 
            Description = "Explore ancient ruins that hold historical significance.", 
            DragonType = "Ground", 
            DragonWorldType = "Jungle", 
            MissionType = "Exploration", 
            Element = "Light", 
            Level = 4, 
            Rating = 3
        }, 
        {
            Name = "Predator Control", 
            Description = "Reduce the population of dangerous predators threatening the ecosystem.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Combat", 
            Element = "Ice", 
            Level = 4, 
            Rating = 3
        }, 
        {
            Name = "Battle Demonic foes", 
            Description = "Defeat the irradiated foes that threaten the Jungle portal.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Combat", 
            Element = "Lava", 
            Level = 7, 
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
    }, 
    Rare = {
        {
            Name = "Defeat a Jungle Titan", 
            Description = "Confront a colossal creature that has awakened deep in the Jungle.", 
            DragonType = "Flying", 
            DragonWorldType = "Jungle", 
            MissionType = "Combat", 
            Element = "Lava", 
            Level = 7, 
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
            Name = "Explore the lost Temple", 
            Description = "Delve into the lost temple and uncover its amazing wonders.", 
            DragonType = "Ground", 
            DragonWorldType = "Jungle", 
            MissionType = "Exploration", 
            Element = "Sun", 
            Level = 7, 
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
            Name = "Ancient Tribe Contact", 
            Description = "Make peaceful contact with a mysterious and elusive Jungle tribe.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Charisma", 
            Element = "Life", 
            Level = 7, 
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
            Name = "Rare Orchid Collection", 
            Description = "Retrieve legendary orchids that bloom once every century.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Endurance", 
            Element = "Bluefire", 
            Level = 6, 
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
            Name = "Cure Jungle Sickness", 
            Description = "Find ingredients needed to cure a mysterious illness spreading through the Jungle.", 
            DragonType = "All", 
            DragonWorldType = "Jungle", 
            MissionType = "Endurance", 
            Element = "Equinox", 
            Level = 6, 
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