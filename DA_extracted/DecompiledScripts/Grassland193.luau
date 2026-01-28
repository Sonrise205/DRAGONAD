return {
    Health = 10000, 
    PercentageDamage = 0.03, 
    PercentageDamageAreaDamage = 0.04, 
    PercentageDamageTo = 0.01, 
    MobPercentageDamage = 0.001, 
    MobPercentageDamageTo = 0.35, 
    Soundtrack = {
        ["rbxassetid://81644847136548"] = 0.35
    }, 
    Drops = {
        Common = {
            P = 50, 
            Items = {
                {
                    Name = "Coins", 
                    Amount = NumberRange.new(750, 1500), 
                    Rarity = "Common"
                }, 
                {
                    Name = "Bandages", 
                    Amount = NumberRange.new(5, 15)
                }, 
                {
                    Name = "RevivalHeart", 
                    Amount = NumberRange.new(3, 6)
                }
            }
        }, 
        Uncommon = {
            P = 25, 
            Items = {
                {
                    Name = "GrasslandEgg", 
                    Amount = 1
                }, 
                {
                    Name = "CarrotSeed", 
                    Amount = NumberRange.new(5, 10)
                }
            }
        }, 
        Rare = {
            P = 17, 
            Items = {
                {
                    Name = "MeadowPresetPotion", 
                    Amount = 1
                }, 
                {
                    Name = "BasicPersonalityPotion", 
                    Amount = 1
                }, 
                {
                    Name = "Bacon", 
                    Amount = NumberRange.new(20, 40)
                }
            }
        }, 
        Epic = {
            P = 7, 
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
        Legendary = {
            P = 1, 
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
        }
    }, 
    ForcefieldColor = Vector3.new(3, 1.2000000476837158, 0.800000011920929, 0), 
    ForcefieldParticleColor = Color3.fromRGB(130, 101, 75), 
    FreezeImage = "rbxassetid://8634086601"
};