return {
    Health = 10000, 
    PercentageDamage = 0.05, 
    PercentageDamageAreaDamage = 0.05, 
    PercentageDamageTo = 0.009, 
    MobPercentageDamage = 0.01, 
    MobPercentageDamageTo = 0.35, 
    Soundtrack = {
        ["rbxassetid://140135570700706"] = 0.5
    }, 
    Animations = {
        SpinAttack = 10148570370
    }, 
    ReturnDistance = 175, 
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
                    Name = "DesertEgg", 
                    Amount = 1
                }, 
                {
                    Name = "PumpkinSeed", 
                    Amount = NumberRange.new(5, 10)
                }, 
                {
                    Name = "BasicPersonalityPotion", 
                    Amount = 1
                }, 
                {
                    Name = "DunePresetPotion", 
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
    ForcefieldColor = Vector3.new(1, 0.20000000298023224, 0.20000000298023224, 0), 
    ForcefieldParticleColor = Color3.fromRGB(255, 44, 44), 
    FreezeImage = "rbxassetid://17756184907"
};