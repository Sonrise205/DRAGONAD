return {
    Health = 10000, 
    PercentageDamage = 0.04, 
    PercentageDamageAreaDamage = 0.05, 
    PercentageDamageTo = 0.008, 
    MobPercentageDamage = 0.01, 
    MobPercentageDamageTo = 0.35, 
    Soundtrack = {
        ["rbxassetid://95441001502215"] = 0.5
    }, 
    Drops = {
        Common = {
            P = 50, 
            Items = {
                {
                    Name = "Coins", 
                    Amount = NumberRange.new(1000, 2000), 
                    Rarity = "Common"
                }, 
                {
                    Name = "MagicalBandages", 
                    Amount = NumberRange.new(5, 15)
                }, 
                {
                    Name = "GoldenRevivalHeart", 
                    Amount = NumberRange.new(3, 6)
                }
            }
        }, 
        Uncommon = {
            P = 25, 
            Items = {
                {
                    Name = "Volcano", 
                    Amount = 1
                }, 
                {
                    Name = "BananaSeed", 
                    Amount = NumberRange.new(5, 10)
                }, 
                {
                    Name = "BasicPersonalityPotion", 
                    Amount = 1
                }, 
                {
                    Name = "LavaPresetPotion", 
                    Amount = 1
                }
            }
        }, 
        Rare = {
            P = 17, 
            Items = {
                {
                    Name = "BasicElementalPotion", 
                    Amount = 1
                }, 
                "MaterialShufflePotion", 
                "ColorShufflePotion", 
                "PupilPotion"
            }
        }, 
        Epic = {
            P = 7, 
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
        Legendary = {
            P = 1, 
            Items = {
                {
                    Name = "GrowthPotion", 
                    Amount = 1
                }, 
                {
                    Name = "ElementalPotion", 
                    Amount = 1
                }
            }
        }
    }, 
    ForcefieldColor = Vector3.new(10, 1, 0, 0), 
    ForcefieldParticleColor = Color3.fromRGB(255, 119, 0), 
    FreezeImage = "rbxassetid://9595054103"
};