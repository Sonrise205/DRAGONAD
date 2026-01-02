return {
    Normal = {
        {
            Name = "Collect Toxic Sludge", 
            Description = "Gather samples for scientists studying pollution.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Exploration", 
            Element = "Corrosive", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Hunt Mutated Creatures", 
            Description = "Control the population of dangerous mutants.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Endurance", 
            Element = "Toxic", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Find Clean Water", 
            Description = "Locate uncontaminated water sources for survivors.", 
            DragonType = "Flying", 
            DragonWorldType = "Toxic", 
            MissionType = "Exploration", 
            Element = "Water", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Gather Scrap Metal", 
            Description = "Collect materials used for building and repairs.", 
            DragonType = "Ground", 
            DragonWorldType = "Toxic", 
            MissionType = "Endurance", 
            Element = "Lava", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Protect Settlements", 
            Description = "Guard communities from raiders and mutated threats.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Combat", 
            Element = "Angel", 
            Level = 14, 
            Rating = 3
        }, 
        {
            Name = "Rescue Survivors", 
            Description = "Save individuals trapped in hazardous zones.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Speed", 
            Element = "Bluefire", 
            Level = 15, 
            Rating = 4
        }, 
        {
            Name = "Map Radiation Zones", 
            Description = "Chart areas with high radiation levels to avoid.", 
            DragonType = "Flying", 
            DragonWorldType = "Toxic", 
            MissionType = "Speed", 
            Element = "Ice", 
            Level = 15, 
            Rating = 4
        }, 
        {
            Name = "Collect Rare Plants", 
            Description = "Find plants that have adapted to toxic environments.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Endurance", 
            Element = "Toxic", 
            Level = 15, 
            Rating = 3
        }, 
        {
            Name = "Clear Debris", 
            Description = "Help clear rubble blocking important pathways.", 
            DragonType = "Ground", 
            DragonWorldType = "Toxic", 
            MissionType = "Endurance", 
            Element = "Corrosive", 
            Level = 15, 
            Rating = 4
        }, 
        {
            Name = "Battle Demonic foes", 
            Description = "Defeat the irradiated foes that threaten the world portal.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Combat", 
            Element = "Toxic", 
            Level = 15, 
            Rating = 3
        }
    }, 
    Rare = {
        {
            Name = "Defeat a Mutant Radidon", 
            Description = "Confront a colossal mutated dragon.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Combat", 
            Element = "Corrosive", 
            Level = 16, 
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
            Name = "Launch to the Wasteland Moon", 
            Description = "Reach the Toxic Moon and bring back ancient and alien secrets.", 
            DragonType = "Flying", 
            DragonWorldType = "Toxic", 
            MissionType = "Exploration", 
            Element = "Dark", 
            Level = 16, 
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
            Name = "Restore an Oasis", 
            Description = "Help rejuvenate a rare spot of life in the desolate wasteland.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Speed", 
            Element = "Life", 
            Level = 16, 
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
            Name = "Explore the Dark Palace", 
            Description = "Delve into the ancient and evil ruins of the Dark Palace.", 
            DragonType = "Ground", 
            DragonWorldType = "Toxic", 
            MissionType = "Exploration", 
            Element = "Demon", 
            Level = 16, 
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
            Name = "Retrieve Lost Technology", 
            Description = "Find ancient devices that could aid in restoring the world.", 
            DragonType = "All", 
            DragonWorldType = "Toxic", 
            MissionType = "Endurance", 
            Element = "Abyss", 
            Level = 16, 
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