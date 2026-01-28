return {
    BasicElementalPotion = {
        Rarity = "Rare", 
        Buy = 7500, 
        Cycled = true, 
        Image = "8811821657"
    }, 
    BasicPersonalityPotion = {
        Rarity = "Rare", 
        Buy = 7500, 
        Personalities = {
            Bad = 50, 
            Neutral = 50
        }, 
        Cycled = true, 
        Image = "9565561591"
    }, 
    PupilPotion = {
        Rarity = "Epic", 
        Buy = 15000, 
        Cycled = true, 
        Image = "8811871527"
    }, 
    PersonalityPotion = {
        Rarity = "Epic", 
        Buy = 15000, 
        Personalities = {
            Good = 50, 
            Neutral = 50
        }, 
        Cycled = true, 
        Image = "9565569167"
    }, 
    DreamPotion = {
        Rarity = "Legendary", 
        Buy = 25000, 
        Element = "Dream", 
        MissionCycled = false, 
        Image = "8811833279"
    }, 
    LegacyPotion = {
        Rarity = "Epic", 
        Buy = 40000, 
        ModelType = "Legacy", 
        ForceInShop = true, 
        MissionCycled = false, 
        Image = "13230614478"
    }, 
    AdvancedPotion = {
        Rarity = "Epic", 
        Buy = 40000, 
        ModelType = "Advanced", 
        ForceInShop = true, 
        MissionCycled = false, 
        Image = "13230612216"
    }, 
    GenderPotion = {
        Rarity = "Epic", 
        Buy = 15000, 
        Cycled = true, 
        MissionCycled = false, 
        Image = "8811812892"
    }, 
    MutationPotion = {
        Rarity = "Legendary", 
        Buy = 150000, 
        Cycled = true, 
        MissionCycled = false, 
        Image = "8811800886", 
        MutationPotion = true
    }, 
    MutationCurePotion = {
        Rarity = "Epic", 
        Cycled = true, 
        MissionCycled = false, 
        Image = "13470495173"
    }, 
    ParanoxConversionPotion = {
        Rarity = "Epic", 
        Image = "138511111365066", 
        ConversionPotion = {
            UseOnDragons = {
                "Paranox"
            }, 
            ToDragons = {
                ["Nightmare Paranox"] = 1
            }
        }
    }, 
    LegendaryPupilPotion = {
        Rarity = "Legendary", 
        Buy = 3000000, 
        MissionCycled = false, 
        DisplayOrder = -1, 
        DisplayRays = Color3.fromRGB(255, 255, 0), 
        Image = "8811830303"
    }, 
    LegendaryColorPotion = {
        Rarity = "Legendary", 
        Buy = 3000000, 
        ChooseSlot = true, 
        MissionCycled = false, 
        DisplayOrder = -1, 
        DisplayRays = Color3.fromRGB(255, 255, 0), 
        Image = "8811836661"
    }, 
    ShinrinsBlessingPotion = {
        ForcedDisplayName = "Shinrin's Blessing Potion", 
        Rarity = "Rare", 
        Image = "100989394130263", 
        Level = 20, 
        PromptText = "You can only receive this item one time. Are you sure you would like to use this on %s?", 
        CantAuction = true, 
        CantTrade = true, 
        BrickwisePost = true
    }, 
    PowerGrowthPotion = {
        ForcedDisplayName = "Power Growth Potion", 
        Rarity = "Epic", 
        Image = "122357003978649", 
        CantAuction = true, 
        CantTrade = true
    }, 
    RiyuMutationPotion = {
        Rarity = "Legendary", 
        Image = "117871307083336", 
        MutationPotion = {
            "Riyu"
        }, 
        Tip = "Gives a random mutation to Riyu.", 
        CantTrade = true, 
        CantAuction = true
    }, 
    SourceDragonOfEnergyMutationPotion = {
        ForcedDisplayName = "Source Dragon of Energy Mutation Potion", 
        Rarity = "Legendary", 
        Image = "125891480292941", 
        MutationPotion = {
            "Source Dragon of Energy"
        }, 
        Tip = "Gives a random mutation to the Source Dragon of Energy.", 
        CantTrade = true, 
        CantAuction = true, 
        Applied = function(_, v1) --[[ Line: 157 ]] --[[ Name: Applied ]]
            v1.AchievementsWrapper:_incrementStat({
                Stat = "MutateSourceDragon", 
                Amount = 1
            });
        end
    }, 
    SourceDragonOfMotionMutationPotion = {
        ForcedDisplayName = "Source Dragon of Motion Mutation Potion", 
        Rarity = "Legendary", 
        Image = "114611022271157", 
        MutationPotion = {
            "Source Dragon of Motion"
        }, 
        Tip = "Gives a random mutation to the Source Dragon of Motion.", 
        CantTrade = true, 
        CantAuction = true, 
        Applied = function(_, v3) --[[ Line: 173 ]] --[[ Name: Applied ]]
            v3.AchievementsWrapper:_incrementStat({
                Stat = "MutateSourceDragon", 
                Amount = 1
            });
        end
    }, 
    PotionOfBonding = {
        Rarity = "Rare", 
        Buy = 7500, 
        Cycled = true, 
        Image = "137311806977494", 
        CantAuction = true, 
        CantTrade = true, 
        Skills = {
            Bond = 750
        }
    }, 
    PotionOfRiding = {
        Rarity = "Rare", 
        Buy = 2500, 
        Cycled = true, 
        Image = "130231873153141", 
        CantAuction = true, 
        CantTrade = true, 
        Skills = {
            Riding = 250
        }
    }, 
    PotionOfTracking = {
        Rarity = "Rare", 
        Buy = 10000, 
        Cycled = true, 
        Image = "137798244607642", 
        CantAuction = true, 
        CantTrade = true, 
        Skills = {
            Tracking = 1000
        }
    }, 
    PotionOfCombat = {
        Rarity = "Rare", 
        Buy = 10000, 
        Cycled = true, 
        Image = "100752886323128", 
        CantAuction = true, 
        CantTrade = true, 
        Skills = {
            Combat = 1000
        }
    }, 
    BreedingCooldownPotion = {
        Rarity = "Epic", 
        ProductId = 965095279, 
        ProductIdSellInGeneralStore = true, 
        Cycled = true, 
        MissionCycled = false, 
        NotPurchasable = true, 
        Image = "8811840205"
    }, 
    GrowthPotion = {
        Rarity = "Epic", 
        ProductId = 965095359, 
        ProductIdSellInGeneralStore = true, 
        Cycled = true, 
        MissionCycled = false, 
        NotPurchasable = true, 
        Image = "8811843383"
    }, 
    ElementalPotion = {
        Rarity = "Legendary", 
        ProductId = 947467854, 
        ForceAllowAlchemy = true, 
        ProductIdSellInGeneralStore = true, 
        Cycled = true, 
        MissionCycled = false, 
        NotPurchasable = true, 
        Image = "8811846962"
    }, 
    BabyPotion = {
        Rarity = "Epic", 
        ProductId = 996529858, 
        ProductIdSellInGeneralStore = true, 
        Cycled = true, 
        MissionCycled = false, 
        NotPurchasable = true, 
        Image = "8811863089"
    }, 
    WildPotion = {
        Rarity = "Epic", 
        MissionCycled = false, 
        Cycled = false, 
        Image = "8811853299", 
        Compensation = 3280
    }, 
    TamePotion = {
        Rarity = "Uncommon", 
        Cycled = false, 
        MissionCycled = false, 
        Image = "8811849664", 
        Compensation = 1000
    }
};