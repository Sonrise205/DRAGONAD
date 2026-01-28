return {
    Normal = {
        {
            Name = "Collect Lava Rocks", 
            Description = "Gather cooled lava rocks used in crafting fire-resistant items.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Exploration", 
            Element = "Ice", 
            Level = 3, 
            Rating = 1
        }, 
        {
            Name = "Fire Crystal Mining", 
            Description = "Extract crystals from volcanic caves that store fiery energy.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Endurance", 
            Element = "Lava", 
            Level = 3, 
            Rating = 1
        }, 
        {
            Name = "Heat-Resistant Plant Collection", 
            Description = "Find plants that thrive near lava for research.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Exploration", 
            Element = "Grass", 
            Level = 3, 
            Rating = 1
        }, 
        {
            Name = "Scout for Eruptions", 
            Description = "Monitor volcanic activity to predict and warn of eruptions.", 
            DragonType = "Flying", 
            DragonWorldType = "Volcano", 
            MissionType = "Endurance", 
            Element = "Demon", 
            Level = 4, 
            Rating = 2
        }, 
        {
            Name = "Protect Miners", 
            Description = "Guard miners from aggressive lava elementals.", 
            DragonType = "Ground", 
            DragonWorldType = "Volcano", 
            MissionType = "Combat", 
            Element = "Antimatter", 
            Level = 4, 
            Rating = 2
        }, 
        {
            Name = "Extinguish Fires", 
            Description = "Help control wildfires threatening nearby settlements.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Endurance", 
            Element = "Ocean", 
            Level = 4, 
            Rating = 2
        }, 
        {
            Name = "Sulfur Gathering", 
            Description = "Collect sulfur deposits used in alchemy.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Exploration", 
            Element = "Fire", 
            Level = 4, 
            Rating = 2
        }, 
        {
            Name = "Ash Sample Collection", 
            Description = "Gather volcanic ash for scientific study.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Exploration", 
            Element = "Water", 
            Level = 5, 
            Rating = 3
        }, 
        {
            Name = "Rescue Missions", 
            Description = "Save individuals trapped by sudden lava flows.", 
            DragonType = "Flying", 
            DragonWorldType = "Volcano", 
            MissionType = "Speed", 
            Element = "Abyss", 
            Level = 5, 
            Rating = 3
        }, 
        {
            Name = "Escort Convoys", 
            Description = "Protect supply convoys traveling through the volcanic region.", 
            DragonType = "Flying", 
            DragonWorldType = "Volcano", 
            MissionType = "Combat", 
            Element = "Air", 
            Level = 5, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Mega Fire Elemental", 
            Description = "Confront a powerful elemental causing havoc.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Combat", 
            Element = "Death", 
            Level = 9, 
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
            Name = "Enter the Magma Chamber", 
            Description = "Retrieve rare minerals from deep within the Volcano.", 
            DragonType = "Ground", 
            DragonWorldType = "Volcano", 
            MissionType = "Exploration", 
            Element = "Sun", 
            Level = 8, 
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
            Name = "Fire Aspect's Challenge", 
            Description = "Face a trial set by the Dragon Aspect of Fire.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Endurance", 
            Element = "Fire", 
            Level = 10, 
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
            Name = "Forge a Legendary Weapon", 
            Description = "Collect materials needed to forge a mythical weapon.", 
            DragonType = "All", 
            DragonWorldType = "Volcano", 
            MissionType = "Combat", 
            Element = "Wraith", 
            Level = 8, 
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
            Name = "Quell the Eruption", 
            Description = "Assist in preventing a catastrophic volcanic eruption.", 
            DragonType = "Flying", 
            DragonWorldType = "Volcano", 
            MissionType = "Speed", 
            Element = "Lava", 
            Level = 9, 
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