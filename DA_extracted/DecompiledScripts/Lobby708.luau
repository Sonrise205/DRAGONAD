return {
    Health = 10000, 
    PercentageDamage = 0.02, 
    PercentageDamageAreaDamage = 0.04, 
    PercentageDamageTo = 0.005, 
    MobPercentageDamage = 0.015, 
    MobPercentageDamageTo = 0.2, 
    Soundtrack = {
        ["rbxassetid://1839379065"] = 0.5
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
                    Name = "RedEggBoy", 
                    Amount = 1
                }, 
                {
                    Name = "AppleSeed", 
                    Amount = NumberRange.new(5, 10)
                }
            }
        }, 
        Rare = {
            P = 17, 
            Items = {
                {
                    Name = "OriginPresetPotion", 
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
    ForcefieldColor = Vector3.new(0.5, 10, 0.5, 0), 
    ForcefieldParticleColor = Color3.fromRGB(125, 255, 125), 
    FreezeImage = "rbxassetid://8634086122"
};