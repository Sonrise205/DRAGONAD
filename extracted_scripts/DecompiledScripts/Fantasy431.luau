return {
    Health = 10000, 
    PercentageDamage = 0.05, 
    PercentageDamageAreaDamage = 0.06, 
    PercentageDamageTo = 0.009, 
    MobPercentageDamage = 0.01, 
    MobPercentageDamageTo = 0.35, 
    ReturnDistance = 140, 
    Soundtrack = {
        ["rbxassetid://126681142855557"] = 0.5
    }, 
    TerrainColors = {
        [Enum.Material.Grass] = Color3.fromRGB(106, 47, 0)
    }, 
    Drops = {
        Common = {
            P = 50, 
            Items = {
                {
                    Name = "Coins", 
                    Amount = NumberRange.new(1250, 2500), 
                    Rarity = "Common"
                }, 
                {
                    Name = "DragonscaleBandages", 
                    Amount = NumberRange.new(5, 15)
                }, 
                {
                    Name = "DragonRevivalHeart", 
                    Amount = NumberRange.new(3, 6)
                }
            }
        }, 
        Uncommon = {
            P = 25, 
            Items = {
                {
                    Name = "FantasyEgg", 
                    Amount = 1
                }, 
                {
                    Name = "PineappleSeed", 
                    Amount = NumberRange.new(5, 10)
                }, 
                {
                    Name = "RoyalPresetPotion", 
                    Amount = 1
                }
            }
        }, 
        Rare = {
            P = 17, 
            Items = {
                {
                    Name = "GoldenApple", 
                    Amount = 5
                }, 
                {
                    Name = "GoldenPear", 
                    Amount = 5
                }, 
                {
                    Name = "GoldenDragonfruit", 
                    Amount = 5
                }
            }
        }, 
        Epic = {
            P = 7, 
            Items = {
                "GrowthPotion", 
                "ElementalPotion", 
                "PartialRandomPurePotion", 
                "PartialRandomPureMaterialPotion", 
                "PersonalityPotion"
            }
        }, 
        Legendary = {
            P = 1, 
            Items = {
                "MutationPotion", 
                "RandomPurePotion", 
                "RandomPureMaterialPotion"
            }
        }
    }, 
    ForcefieldColor = Vector3.new(10, 0, 1, 0), 
    ForcefieldParticleColor = Color3.fromRGB(0, 0, 0), 
    FreezeImage = "rbxassetid://10981028306"
};