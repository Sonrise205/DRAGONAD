return {
    Health = 10000, 
    PercentageDamage = 0.06, 
    PercentageDamageAreaDamage = 0.06, 
    PercentageDamageTo = 0.008, 
    MobPercentageDamage = 0.01, 
    MobPercentageDamageTo = 0.35, 
    Soundtrack = {
        ["rbxassetid://86934031773319"] = 0.5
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
                    Name = "PrehistoricEgg", 
                    Amount = 1
                }, 
                {
                    Name = "CoconutSeed", 
                    Amount = NumberRange.new(5, 10)
                }, 
                {
                    Name = "AncientPresetPotion", 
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
    ForcefieldColor = Vector3.new(0.8549020290374756, 0.521569013595581, 0.2549020051956177, 0), 
    ForcefieldParticleColor = Color3.fromRGB(218, 133, 65), 
    FreezeImage = "rbxassetid://8917952314"
};