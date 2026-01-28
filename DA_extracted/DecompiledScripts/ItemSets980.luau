local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("Constants");
local v2 = game:GetService("RunService"):IsServer();
local v3 = l_Sonar_0(script.Parent:WaitForChild("ItemRarity"));
local v4 = v2 and game:GetService("ServerStorage"):WaitForChild("ObjectModels"):WaitForChild("ItemSets");
local v5 = {
    DragonHealingSet = {
        Rarity = "Epic", 
        Image = 106656649227930, 
        Items = {
            "DragonRevivalHeart", 
            "DragonRevivalHeart", 
            "DragonscaleBandages", 
            "DragonscaleBandages"
        }
    }, 
    ItemSetDirty = {
        GeneralStoreToolSet = true, 
        Buy = 1000, 
        Rarity = "Common", 
        DisplayName = "BathSet", 
        Image = 99151933219095, 
        Items = {
            "Soap", 
            "Showerhead", 
            "WashingCloth"
        }
    }, 
    SkillPotionSet1 = {
        Rarity = "Epic", 
        DisplayName = "SkillPotionsSet", 
        Image = 113407841489857, 
        Items = {
            "PotionOfBonding", 
            "PotionOfRiding", 
            "PotionOfTracking", 
            "PotionOfCombat"
        }
    }, 
    SeasonPotionSet1 = {
        Rarity = "Epic", 
        DisplayName = "ColorPotionSet", 
        Image = 87588649825091, 
        Items = {
            "PrimaryPotion", 
            "SecondaryPotion", 
            "ColorShufflePotion", 
            "TertiaryPotion", 
            "ColorOrderPotion"
        }
    }, 
    SeasonPotionSet2 = {
        Image = 121379753921285, 
        DisplayName = "MaterialPotionSet", 
        Rarity = "Epic", 
        Items = {
            "PrimaryMaterialPotion", 
            "SecondaryMaterialPotion", 
            "TertiaryMaterialPotion", 
            "MaterialShufflePotion", 
            "MaterialOrderPotion"
        }
    }, 
    Season8Buildings = {
        DisplayName = "DragonHoardSet", 
        Image = 8829446006, 
        Rarity = "Rare", 
        Items = {
            "GoldPileSmall", 
            "GoldPileLarge", 
            "LavaPool"
        }
    }, 
    Season17Buildings = {
        DisplayName = "ChineseTableSet", 
        Image = 12339007685, 
        Rarity = "Epic", 
        Items = {
            "ChineseTable", 
            "ChineseFuton"
        }
    }, 
    Season48Accessories = {
        DisplayName = "KitchenSet", 
        Image = 100295082261992, 
        Rarity = "Epic", 
        Items = {
            "Spatula", 
            "ChefKnife"
        }
    }, 
    WarriorSet = {
        Image = 12400984853, 
        Rarity = "Legendary", 
        Items = {
            "WarriorHeadPlate", 
            "WarriorNeckPlate", 
            "WarriorBodyPlate", 
            "WarriorWingPlate(L)", 
            "WarriorWingPlate(R)", 
            "WarriorTailPlate"
        }
    }, 
    DruidSet = {
        Image = 14199759062, 
        Rarity = "Legendary", 
        Items = {
            "DruidicHeadPlate", 
            "DruidicCollar", 
            "DruidicWing(L)", 
            "DruidicWing(R)", 
            "DruidicTailRing"
        }
    }, 
    RoyaltySet = {
        Image = 14351720094, 
        Rarity = "Legendary", 
        Items = {
            "RoyaltyHeadPlate", 
            "RoyaltyCollar", 
            "RoyaltyWing(R)", 
            "RoyaltyWing(L)", 
            "RoyaltyGoldenSaddle", 
            "RoyaltyTailBanners"
        }
    }, 
    StellarisSet = {
        Image = 18521767029, 
        Rarity = "Legendary", 
        Items = {
            "StellarisSaddle", 
            "StellarisBustle", 
            "StellarisChestpiece", 
            "StellarisFan", 
            "StellarisHelmet", 
            "StellarisNecklace", 
            "StellarisTailRings", 
            "StellarisWingPlate(L)", 
            "StellarisWingPlate(R)"
        }
    }, 
    IgnicarisSet = {
        Image = 109858795523443, 
        Rarity = "Legendary", 
        Items = {
            "IgnicarisTrident", 
            "IgnicarisHelmet", 
            "IgnicarisWingWrap(L)", 
            "IgnicarisWingWrap(R)", 
            "IgnicarisNeckWrap", 
            "IgnicarisSaddle", 
            "IgnicarisTailWrap"
        }
    }, 
    BylendarachSet = {
        Image = 111932418944673, 
        Rarity = "Legendary", 
        Items = {
            "BylendarachHornedHelm", 
            "BylendarachNeckCarapace", 
            "BylendarachTailBlade", 
            "BylendarachWraithMask", 
            "BylendarachWraithSaddle", 
            "BylendarachWraithWing(L)", 
            "BylendarachWraithWing(R)", 
            "BladeOfTheProtector"
        }
    }, 
    LumenighSet = {
        Image = 98010773214336, 
        Rarity = "Legendary", 
        Items = {
            "EurekaLightbulb", 
            "LightbulbLantern", 
            "LumenighNecklace", 
            "LumenighSaddle", 
            "LumenighScarf", 
            "LumenighTailLights", 
            "LumenighWingLights(L)", 
            "LumenighWingLights(R)"
        }
    }, 
    KikienSet = {
        Image = 93858126608519, 
        Rarity = "Legendary", 
        Items = {
            "CottonHood", 
            "CottonScarf", 
            "CottonTrail", 
            "CottonBlankets(L)", 
            "CottonBlankets(R)", 
            "BlanketSaddle"
        }
    }, 
    AurutentiaSet = {
        Image = 73929552725092, 
        Rarity = "Legendary", 
        Items = {
            "AurutentiaCape", 
            "AurutentiaGemstoneHammer", 
            "AurutentiaHelm", 
            "AurutentiaNeckRuffles", 
            "AurutentiaSaddle", 
            "AurutentiaWingChain(L)", 
            "AurutentiaWingChain(R)", 
            "AurutentiaTailChain"
        }
    }, 
    SeikarinSet = {
        Image = 128035406207451, 
        Rarity = "Legendary", 
        Items = {
            "SeikarinGorget", 
            "SeikarinHelm", 
            "SeikarinPlush", 
            "SeikarinSaddle", 
            "SeikarinTailTassels", 
            "SeikarinWingArmor(L)", 
            "SeikarinWingArmor(R)", 
            "SeikarinWaistFaulds"
        }
    }, 
    LyriaSet = {
        Image = 111720871798790, 
        Rarity = "Legendary", 
        Items = {
            "LyriaHeadset", 
            "TrebleClefTail", 
            "MusicalHalo", 
            "LyriaWingedHeadpiece", 
            "Saxophone", 
            "MusicNoteWreath", 
            "LyriaSaddle", 
            "MusicNoteWings(L)", 
            "MusicNoteWings(R)"
        }
    }, 
    SilvestratusSet = {
        Image = 91127766475654, 
        Rarity = "Legendary", 
        Items = {
            "SilvestratusDagger", 
            "SilvestratusSaddle", 
            "SilvestratusSpeedVisor", 
            "SilvestratusTailBags", 
            "SilvestratusTailBrace", 
            "SilvestratusWingWrap(L)", 
            "SilvestratusWingWrap(R)"
        }
    }, 
    TlalocunSet = {
        Image = 96305628083814, 
        Rarity = "Legendary", 
        Items = {
            "WaterBanedHelm", 
            "TrailingAxolotls", 
            "TidalBroadsword", 
            "AzureWarriorsSaddle", 
            "AzureCollar", 
            "AzurePlateWings(L)", 
            "AzurePlateWings(R)"
        }
    }, 
    GyrocopterSet = {
        Image = 79339098417091, 
        Rarity = "Legendary", 
        Items = {
            "WastelandRangerVisor", 
            "WastelandRangerSaddle", 
            "IronGuildRoundel(L)", 
            "IronGuildRoundel(R)", 
            "MysticGuildRoundel(L)", 
            "MysticGuildRoundel(R)", 
            "RoyalGuildRoundel(L)", 
            "RoyalGuildRoundel(R)"
        }
    }, 
    AvarakumaSet = {
        Image = 72470435278589, 
        Rarity = "Legendary", 
        Items = {
            "AvarakumaHelmet", 
            "AvarakumaNeckPiece", 
            "AvarakumaSaddle", 
            "AvarakumaWing(L)", 
            "AvarakumaWing(R)", 
            "AvarakumaTailBlade"
        }
    }
};
for v6, v7 in pairs(v5) do
    v7.Name = v6;
    v7.ItemType = "ItemSet";
    v7.Category = v7.ItemType;
    if v2 then
        v7.Model = v4:FindFirstChild(v6, true);
    end;
    if v7.Image and tonumber(v7.Image) then
        v7.Image = string.format(v1.AssetString, v7.Image);
    end;
    v7.Rarity = v3[v7.Rarity] or v3.Common;
end;
return v5;