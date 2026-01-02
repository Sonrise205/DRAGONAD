local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("GameUtils");
local v3 = l_RunService_0:IsServer();
local v4 = {
    CoinBasic = {
        {
            Name = "Coins", 
            Amount = 5000
        }
    }, 
    CoinsAdvanced = {
        {
            Name = "Coins", 
            Amount = 45000
        }
    }, 
    CoinsPremium = {
        {
            Name = "Coins", 
            Amount = 50000
        }
    }, 
    SpinTokenBasic = {
        {
            Name = "CommonToken", 
            Amount = 2
        }
    }, 
    SpinTokenAdvanced = {
        {
            Name = "CommonToken", 
            Amount = 5
        }
    }, 
    RandomEggBasic = {
        {
            Name = "RandomEgg", 
            Amount = 3
        }
    }, 
    ElixirBottleBasic = {
        {
            Name = "AlchemyBottles", 
            Amount = 2
        }
    }, 
    ElixirBasic = {
        {
            Name = "AlchemyElixir", 
            Amount = 100
        }
    }, 
    ElixirAdvanced = {
        {
            Name = "AlchemyElixir", 
            Amount = 200
        }
    }, 
    PotionsSetBasic = {
        "SeasonPotionSet1"
    }, 
    PotionsSetAdvanced = {
        "SeasonPotionSet2"
    }, 
    PotionsIndividualSetBasic = {
        {
            Name = "BreedingCooldownPotion", 
            Amount = 1
        }, 
        {
            Name = "ElementalPotion", 
            Amount = 1
        }, 
        {
            Name = "GrowthPotion", 
            Amount = 1
        }
    }, 
    GoldenFoodBasic = {
        {
            Name = "GoldenApple", 
            Amount = 20
        }, 
        {
            Name = "GoldenPear", 
            Amount = 20
        }, 
        {
            Name = "GoldenDragonfruit", 
            Amount = 20
        }
    }
};
local v5 = {
    Points = {
        Daily = 5, 
        Weekly = 25, 
        Tutorial = 20
    }, 
    RequiredPoints = {
        50, 
        100, 
        159, 
        250, 
        400, 
        600, 
        900, 
        1250, 
        1500, 
        2000
    }, 
    Seasons = {
        {
            Id = 202110, 
            ChatString = "The Veidreki Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Veidreki"
            }, 
            Premium = {
                [1] = "WitchBrewPresetPotion", 
                [2] = v4.PotionsIndividualSetBasic, 
                [3] = "HalloweenPresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "AfterlifeThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "PumpkinSpicePotion", 
                [8] = "LightningBoltCollar", 
                [9] = "StormPotion", 
                [10] = "Halloween2021Backpack"
            }
        }, 
        {
            Id = 202111, 
            ChatString = "The Alatura Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Alatura"
            }, 
            Premium = {
                [1] = "HarvestPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = {
                    {
                        Name = "Coins", 
                        Amount = 20000
                    }
                }, 
                [4] = v4.ElixirAdvanced, 
                [5] = "CinnamonThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "TurkeyHat", 
                [8] = "HarvestPlotTheme", 
                [9] = "MaplePotion", 
                [10] = "Geoteryx"
            }
        }, 
        {
            Id = 202112, 
            ChatString = "The Viridik Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Viridik"
            }, 
            Premium = {
                [1] = "ChristmasPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "CandyCanePresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FrostThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AuroraBorealisPotion", 
                [8] = "IceCrown", 
                [9] = "PeppermintPotion", 
                [10] = "Christmas2021Backpack"
            }
        }, 
        {
            Id = 20221, 
            ChatString = "The Stymelisk Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Stymelisk"
            }, 
            Premium = {
                [1] = "MilleniumPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "SteampunkIncubator", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CosmicThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "SteampunkSaddle", 
                [8] = "SteampunkPlotTheme", 
                [9] = "TimePotion", 
                [10] = "Lepilon"
            }
        }, 
        {
            Id = 20222, 
            ChatString = "The Fulong Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Fulong"
            }, 
            Premium = {
                [1] = "LanternPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SkyLantern", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FortuneThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "NewYearLantern", 
                [8] = "NewYearBackpack", 
                [9] = "FireworksPotion", 
                [10] = "NewYearPlotTheme"
            }
        }, 
        {
            Id = 20223, 
            ChatString = "The Rozora Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Rozora"
            }, 
            Premium = {
                [1] = "LuckyPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "GardenToolsBelt", 
                [4] = v4.ElixirAdvanced, 
                [5] = "HerbPresetPotion", 
                [6] = v4.CoinsPremium, 
                [7] = "PortablePot", 
                [8] = "GardenBackpack", 
                [9] = "CloverPotion", 
                [10] = "NaturePlotTheme"
            }
        }, 
        {
            Id = 20224, 
            ChatString = "The Ovicirus Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Ovicirus"
            }, 
            Premium = {
                [1] = "JesterPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "JesterCollar", 
                [4] = v4.ElixirAdvanced, 
                [5] = "JesterCap", 
                [6] = v4.CoinsPremium, 
                [7] = "PeanutBagBackpack", 
                [8] = "CircusTent", 
                [9] = "ConfettiPotion", 
                [10] = "Geoteryx"
            }
        }, 
        {
            Id = 20225, 
            ChatString = "The Tsukuizan Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Tsukuizan"
            }, 
            Premium = {
                [1] = "MagmaPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "SaddleOfDarkness", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Season8Buildings", 
                [6] = v4.CoinsPremium, 
                [7] = "GraniteThemePotion", 
                [8] = "BackpackOfDarkness", 
                [9] = "ObsidianPotion", 
                [10] = "EvilLairPlotTheme"
            }
        }, 
        {
            Id = 20226, 
            ChatString = "The Amaris Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Amaris"
            }, 
            Premium = {
                [1] = "GalaxyThemePotion", 
                [2] = "GrowthPotion", 
                [3] = "GalaxyBridle", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CelestialIncubator", 
                [6] = v4.CoinsPremium, 
                [7] = "StellarPresetPotion", 
                [8] = "GalaxyBackpack", 
                [9] = "OrbitPotion", 
                [10] = "CelestialPlotTheme"
            }
        }, 
        {
            Id = 20227, 
            ChatString = "The Nakahii Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Nakahii"
            }, 
            Premium = {
                [1] = "AquaThemePotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "TailShark", 
                [4] = v4.ElixirAdvanced, 
                [5] = "KiddiePool", 
                [6] = v4.CoinsPremium, 
                [7] = "DeepSeaPotion", 
                [8] = "FlamingoRing", 
                [9] = "SandBucketBackpack", 
                [10] = "TropicalBeachPlotTheme"
            }
        }, 
        {
            Id = 20228, 
            ChatString = "The Varana Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Varana"
            }, 
            Premium = {
                [1] = "RuinsPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "CoconutNecklace", 
                [4] = v4.ElixirAdvanced, 
                [5] = "ExplorerHat", 
                [6] = v4.CoinsPremium, 
                [7] = "TropicalThemePotion", 
                [8] = "ExplorerDragonPack", 
                [9] = "LizardBackpack", 
                [10] = "Lepilon"
            }
        }, 
        {
            Id = 20229, 
            ChatString = "The Nor'gan Dragon Season has begun, access it via the Missions tab!", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Norgan"
            }, 
            Premium = {
                [1] = "MouthMushroom", 
                [2] = "GrowthPotion", 
                [3] = "PurpleToadstool", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Blue_LargeMushroomCap", 
                [6] = v4.CoinsPremium, 
                [7] = "ToadstoolThemePotion", 
                [8] = "MushroomTerrarium", 
                [9] = "TerrariumBackpack", 
                [10] = "MushroomValleyPlotTheme"
            }
        }, 
        {
            Id = 202210, 
            ChatString = "The Hoarusn Dragon Season has begun, access it via the Missions tab!", 
            Index = 13, 
            ButtonImage = "rbxthumb://type=Asset&id=11370509339&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Hoarusn"
            }, 
            Premium = {
                [1] = "ProfoundPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "MysteryBookshelf", 
                [4] = v4.ElixirAdvanced, 
                [5] = "MysteryThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "StormPotion", 
                [8] = "DarkForestIncubator", 
                [9] = "StitchedBackpack", 
                [10] = "DarkForestPlotTheme"
            }
        }, 
        {
            Id = 202211, 
            ChatString = "The Woodluma Dragon Season has begun, access it via the Seasons tab!", 
            Index = 14, 
            ButtonImage = "rbxthumb://type=Asset&id=11432202416&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Woodluma"
            }, 
            Premium = {
                [1] = "HarvestPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "TurkeyHat", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CinnamonThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AcornHat", 
                [8] = "MaplePotion", 
                [9] = "AutumnalBurstBodyFlair", 
                [10] = "Alatura"
            }
        }, 
        {
            Id = 202212, 
            ChatString = "The Eisendrache Dragon Season has begun, access it via the Seasons tab!", 
            Index = 15, 
            ButtonImage = "rbxthumb://type=Asset&id=11692455144&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Eisendrache"
            }, 
            Premium = {
                [1] = "ChristmasPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "CandyCanePresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FrostThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AuroraBorealisPotion", 
                [8] = "IceCrown", 
                [9] = "PeppermintPotion", 
                [10] = "Viridik"
            }
        }, 
        {
            Id = 20231, 
            ChatString = "The Aeroseys Dragon Season has begun, access it via the Seasons tab!", 
            Index = 16, 
            ButtonImage = "rbxthumb://type=Asset&id=11972946177&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Aeroseys"
            }, 
            Premium = {
                [1] = "MilleniumPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "SteampunkIncubator", 
                [4] = v4.ElixirAdvanced, 
                [5] = "WindPresetPotion", 
                [6] = v4.CoinsPremium, 
                [7] = "SteampunkSaddle", 
                [8] = "JarOfWindBackpack", 
                [9] = "TimePotion", 
                [10] = "Stymelisk"
            }
        }, 
        {
            Id = 20232, 
            ChatString = "The Yueshi Dragon Season has begun, access it via the Missions tab!", 
            Index = 17, 
            ButtonImage = "rbxthumb://type=Asset&id=12329931230&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Yueshi"
            }, 
            Premium = {
                [1] = "LanternPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SkyLantern", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FortuneThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "Season17Buildings", 
                [8] = "NewYearLantern", 
                [9] = "FireworksPotion", 
                [10] = "Fulong"
            }
        }, 
        {
            Id = 20233, 
            ChatString = "The Fernifex Dragon Season has begun, access it via the Missions tab!", 
            Index = 18, 
            ButtonImage = "rbxthumb://type=Asset&id=12641614324&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Fernifex"
            }, 
            Premium = {
                [1] = "HerbPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "GardenToolsBelt", 
                [4] = v4.ElixirAdvanced, 
                [5] = "SucculentPresetPotion", 
                [6] = v4.CoinsPremium, 
                [7] = "PortablePot", 
                [8] = "GardenBackpack", 
                [9] = "NaturePlotTheme", 
                [10] = "Rozora"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20234, 
            ChatString = "The Vulpiruth Dragon Season has begun, access it via the Missions tab!", 
            Index = 19, 
            ButtonImage = "rbxthumb://type=Asset&id=12943575395&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Vulpiruth"
            }, 
            Premium = {
                [1] = "JesterPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "JesterCollar", 
                [4] = v4.ElixirAdvanced, 
                [5] = "JesterCap", 
                [6] = v4.CoinsPremium, 
                [7] = "PeanutBagBackpack", 
                [8] = "CircusTent", 
                [9] = "ConfettiPotion", 
                [10] = "Ovicirus"
            }, 
            PremiumCompensation = {
                [7] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20235, 
            ChatString = "The Makoura Dragon Season has begun, access it via the Missions tab!", 
            Index = 20, 
            ButtonImage = "rbxthumb://type=Asset&id=13302498208&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Makoura"
            }, 
            Premium = {
                [1] = "MagmaPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "SaddleOfDarkness", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Season8Buildings", 
                [6] = v4.CoinsPremium, 
                [7] = "ObsidianPotion", 
                [8] = "BackpackOfDarkness", 
                [9] = "EvilLairPlotTheme", 
                [10] = "Tsukuizan"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20236, 
            ChatString = "The Lum Luenh Dragon Season has begun, access it via the Missions tab!", 
            Index = 21, 
            ButtonImage = "rbxthumb://type=Asset&id=13588380235&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "LumLuenh"
            }, 
            Premium = {
                [1] = "GalaxyThemePotion", 
                [2] = "ElementalPotion", 
                [3] = "GalaxyBridle", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CelestialIncubator", 
                [6] = v4.CoinsPremium, 
                [7] = "OrbitPotion", 
                [8] = "GalaxyBackpack", 
                [9] = "CelestialPlotTheme", 
                [10] = "Amaris"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20237, 
            ChatString = "The Phocaphan Dragon Season has begun, access it via the Missions tab!", 
            Index = 22, 
            ButtonImage = "rbxthumb://type=Asset&id=13910795144&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Phocaphan"
            }, 
            Premium = {
                [1] = "AquaThemePotion", 
                [2] = "GrowthPotion", 
                [3] = "TailShark", 
                [4] = v4.ElixirAdvanced, 
                [5] = "KiddiePool", 
                [6] = v4.CoinsPremium, 
                [7] = "DeepSeaPotion", 
                [8] = "FlamingoRing", 
                [9] = "TropicalBeachPlotTheme", 
                [10] = "Nakahii"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20238, 
            ChatString = "The Chrysaloom Dragon Season has begun, access it via the Missions tab!", 
            Index = 23, 
            ButtonImage = "rbxthumb://type=Asset&id=14251281630&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Chrysaloom"
            }, 
            Premium = {
                [1] = "RuinsPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "CoconutNecklace", 
                [4] = v4.ElixirAdvanced, 
                [5] = "ExplorerHat", 
                [6] = v4.CoinsPremium, 
                [7] = "TropicalThemePotion", 
                [8] = "ExplorerDragonPack", 
                [9] = "LizardBackpack", 
                [10] = "Varana"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20239, 
            ChatString = "The Amoonita Dragon Season has begun, access it via the Missions tab!", 
            Index = 24, 
            ButtonImage = "rbxthumb://type=Asset&id=14628258094&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Amoonita"
            }, 
            Premium = {
                [1] = "MouthMushroom", 
                [2] = "BreedingCooldownPotion", 
                [3] = "PurpleToadstool", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Blue_LargeMushroomCap", 
                [6] = v4.CoinsPremium, 
                [7] = "ToadstoolThemePotion", 
                [8] = "MushroomTerrarium", 
                [9] = "MushroomValleyPlotTheme", 
                [10] = "Norgan"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202310, 
            ChatString = "The Torneidus Dragon Season has begun, access it via the Missions tab!", 
            Index = 25, 
            ButtonImage = "rbxthumb://type=Asset&id=14912093465&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Torneidus"
            }, 
            Premium = {
                [1] = "ProfoundPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "MysteryBookshelf", 
                [4] = v4.ElixirAdvanced, 
                [5] = "MysteryThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "StormPotion", 
                [8] = "StitchedBackpack", 
                [9] = "DarkForestPlotTheme", 
                [10] = "Hoarusn"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202311, 
            ChatString = "The Harvitius Dragon Season has begun, access it via the Missions tab!", 
            Index = 26, 
            ButtonImage = "rbxthumb://type=Asset&id=15221351159&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Harvitius"
            }, 
            Premium = {
                [1] = "HarvestPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "TurkeyHat", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CinnamonThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AcornHat", 
                [8] = "MaplePotion", 
                [9] = "HarvestPlotTheme", 
                [10] = "Woodluma"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202312, 
            ChatString = "The Astraeisis Dragon Season has begun, access it via the Missions tab!", 
            Index = 27, 
            ButtonImage = "rbxthumb://type=Asset&id=15490617070&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Astraeisis"
            }, 
            Premium = {
                [1] = "ChristmasPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "CandyCanePresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FrostThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AuroraBorealisPotion", 
                [8] = "IceCrown", 
                [9] = "PeppermintPotion", 
                [10] = "Eisendrache"
            }, 
            PremiumCompensation = {}
        }, 
        {
            Id = 20241, 
            ChatString = "The Thorkonyx Dragon Season has begun, access it via the Missions tab!", 
            Index = 28, 
            ButtonImage = "rbxthumb://type=Asset&id=15777519444&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Thorkonyx"
            }, 
            Premium = {
                [1] = "MilleniumPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "SteampunkIncubator", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CosmicThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "SteampunkSaddle", 
                [8] = "SteampunkPlotTheme", 
                [9] = "TimePotion", 
                [10] = "Aeroseys"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20242, 
            ChatString = "The Hongliang Dragon Season has begun, access it via the Missions tab!", 
            Index = 29, 
            ButtonImage = "rbxthumb://type=Asset&id=16077806482&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Hongliang"
            }, 
            Premium = {
                [1] = "LanternPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SkyLantern", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FortuneThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "NewYearLantern", 
                [8] = "Season17Buildings", 
                [9] = "FireworksPotion", 
                [10] = "Yueshi"
            }, 
            PremiumCompensation = {}
        }, 
        {
            Id = 20243, 
            ChatString = "The Fleurianthus Dragon Season has begun, access it via the Missions tab!", 
            Index = 30, 
            ButtonImage = "rbxthumb://type=Asset&id=16538464618&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Fleurianthus"
            }, 
            Premium = {
                [1] = "HerbPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "GardenToolsBelt", 
                [4] = v4.ElixirAdvanced, 
                [5] = "SucculentPresetPotion", 
                [6] = v4.CoinsPremium, 
                [7] = "PortablePot", 
                [8] = "GardenBackpack", 
                [9] = "NaturePlotTheme", 
                [10] = "Fernifex"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20244, 
            ChatString = "The Cirquemaar Dragon Season has begun, access it via the Missions tab!", 
            Index = 31, 
            ButtonImage = "rbxthumb://type=Asset&id=16870488214&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Cirquemaar"
            }, 
            Premium = {
                [1] = "JesterPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "JesterCollar", 
                [4] = v4.ElixirAdvanced, 
                [5] = "JesterCap", 
                [6] = v4.CoinsPremium, 
                [7] = "PeanutBagBackpack", 
                [8] = "CircusTent", 
                [9] = "ConfettiPotion", 
                [10] = "Vulpiruth"
            }, 
            PremiumCompensation = {
                [7] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20245, 
            ChatString = "The Diraixos Dragon Season has begun, access it via the Missions tab!", 
            Index = 32, 
            ButtonImage = "rbxthumb://type=Asset&id=17284358161&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Diraixos"
            }, 
            Premium = {
                [1] = "MagmaPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SaddleOfDarkness", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Season8Buildings", 
                [6] = v4.CoinsPremium, 
                [7] = "ObsidianPotion", 
                [8] = "BackpackOfDarkness", 
                [9] = "EvilLairPlotTheme", 
                [10] = "Makoura"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20246, 
            ChatString = "The Quasaldrus Dragon Season has begun, access it via the Missions tab!", 
            Index = 33, 
            ButtonImage = "rbxthumb://type=Asset&id=17560612537&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Quasaldrus"
            }, 
            Premium = {
                [1] = "GalaxyThemePotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "GalaxyBridle", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CelestialIncubator", 
                [6] = v4.CoinsPremium, 
                [7] = "OrbitPotion", 
                [8] = "GalaxyBackpack", 
                [9] = "CelestialPlotTheme", 
                [10] = "LumLuenh"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20247, 
            ChatString = "The Pagulau Dragon Season has begun, access it via the Missions tab!", 
            Index = 34, 
            ButtonImage = "rbxthumb://type=Asset&id=18126119518&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Pagulau"
            }, 
            Premium = {
                [1] = "AquaThemePotion", 
                [2] = "ElementalPotion", 
                [3] = "TailShark", 
                [4] = v4.ElixirAdvanced, 
                [5] = "KiddiePool", 
                [6] = v4.CoinsPremium, 
                [7] = "DeepSeaPotion", 
                [8] = "FlamingoRing", 
                [9] = "TropicalBeachPlotTheme", 
                [10] = "Phocaphan"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20248, 
            ChatString = "The Iridesia Dragon Season has begun, access it via the Missions tab!", 
            Index = 35, 
            ButtonImage = "rbxthumb://type=Asset&id=18610623326&w=150&h=150", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Iridesia"
            }, 
            Premium = {
                [1] = "RuinsPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "CoconutNecklace", 
                [4] = v4.ElixirAdvanced, 
                [5] = "ExplorerHat", 
                [6] = v4.CoinsPremium, 
                [7] = "TropicalThemePotion", 
                [8] = "ExplorerDragonPack", 
                [9] = "LizardBackpack", 
                [10] = "Chrysaloom"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20249, 
            ChatString = "The Trametos Dragon Season has begun, access it via the Missions tab!", 
            Index = 36, 
            ButtonImage = "rbxthumb://type=Asset&id=136862171849882&w=150&h=150", 
            SeasonImage = "rbxassetid://127384754316187", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Trametos"
            }, 
            Premium = {
                [1] = "MouthMushroom", 
                [2] = "BreedingCooldownPotion", 
                [3] = "PurpleToadstool", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Blue_LargeMushroomCap", 
                [6] = v4.CoinsPremium, 
                [7] = "ToadstoolThemePotion", 
                [8] = "MushroomTerrarium", 
                [9] = "MushroomValleyPlotTheme", 
                [10] = "Amoonita"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202410, 
            ChatString = "The Tempiritus Dragon Season has begun!", 
            Index = 37, 
            ButtonImage = "rbxthumb://type=Asset&id=120322862946576&w=150&h=150", 
            SeasonImage = "rbxassetid://77924023878548", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Tempiritus"
            }, 
            Premium = {
                [1] = "ProfoundPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "MysteryBookshelf", 
                [4] = v4.ElixirAdvanced, 
                [5] = "MysteryThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "StormPotion", 
                [8] = "StitchedBackpack", 
                [9] = "DarkForestPlotTheme", 
                [10] = "Torneidus"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202411, 
            ChatString = "The Mosuraki Dragon Season has begun, access it via the Missions tab!", 
            Index = 38, 
            ButtonImage = "rbxthumb://type=Asset&id=125119368506051&w=150&h=150", 
            SeasonImage = "rbxassetid://139016982448562", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Mosuraki"
            }, 
            Premium = {
                [1] = "HarvestPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "TurkeyHat", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CinnamonThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AcornHat", 
                [8] = "MaplePotion", 
                [9] = "HarvestPlotTheme", 
                [10] = "Harvitius"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202412, 
            ChatString = "The Gyngefared Dragon Season has begun, access it via the Missions tab!", 
            Index = 39, 
            ButtonImage = "rbxthumb://type=Asset&id=129502162448416&w=150&h=150", 
            SeasonImage = "rbxassetid://100220600555539", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Gyngefared"
            }, 
            Premium = {
                [1] = "ChristmasPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "CandyCanePresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FrostThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AuroraBorealisPotion", 
                [8] = "IceCrown", 
                [9] = "PeppermintPotion", 
                [10] = "Astraeisis"
            }
        }, 
        {
            Id = 20251, 
            ChatString = "The Arielisces Dragon Season has begun, access it via the Missions tab!", 
            Index = 40, 
            ButtonImage = "rbxthumb://type=Asset&id=108821335458975&w=150&h=150", 
            SeasonImage = "rbxassetid://95471893719676", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Arielisces"
            }, 
            Premium = {
                [1] = "MilleniumPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "SteampunkIncubator", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CosmicThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "SteampunkSaddle", 
                [8] = "SteampunkPlotTheme", 
                [9] = "TimePotion", 
                [10] = "Thorkonyx"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20252, 
            ChatString = "The Wuonghou Dragon Season has begun, access it via the Missions tab!", 
            Index = 41, 
            ButtonImage = "rbxthumb://type=Asset&id=132543473385302&w=150&h=150", 
            SeasonImage = "rbxassetid://134634031509910", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Wuonghou"
            }, 
            Premium = {
                [1] = "LanternPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SkyLantern", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FortuneThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "NewYearLantern", 
                [8] = "Season17Buildings", 
                [9] = "FireworksPotion", 
                [10] = "NewYearPlotTheme"
            }, 
            PremiumCompensation = {
                [10] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20253, 
            ChatString = "The Sunfloris Dragon Season has begun, access it via the Missions tab!", 
            Index = 42, 
            ButtonImage = "rbxthumb://type=Asset&id=94032793035141&w=150&h=150", 
            SeasonImage = "rbxassetid://134948919582036", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Sunfloris"
            }, 
            Premium = {
                [1] = "HerbPresetPotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "GardenToolsBelt", 
                [4] = v4.ElixirAdvanced, 
                [5] = "SucculentPresetPotion", 
                [6] = v4.CoinsPremium, 
                [7] = "PortablePot", 
                [8] = "GardenBackpack", 
                [9] = "NaturePlotTheme", 
                [10] = "Fleurianthus"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20254, 
            ChatString = "The Carnealgon Dragon Season has begun, access it via the Missions tab!", 
            Index = 43, 
            ButtonImage = "rbxthumb://type=Asset&id=117576493695408&w=150&h=150", 
            SeasonImage = "rbxassetid://105955485092515", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Carnealgon"
            }, 
            Premium = {
                [1] = "JesterPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "JesterCollar", 
                [4] = v4.ElixirAdvanced, 
                [5] = "JesterCap", 
                [6] = v4.CoinsPremium, 
                [7] = "PeanutBagBackpack", 
                [8] = "CircusTent", 
                [9] = "ConfettiPotion", 
                [10] = "Cirquemaar"
            }, 
            PremiumCompensation = {
                [7] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20255, 
            ChatString = "The Tenebis Dragon Season has begun, access it via the Missions tab!", 
            Index = 44, 
            ButtonImage = "rbxthumb://type=Asset&id=117576493695408&w=150&h=150", 
            SeasonImage = "rbxassetid://119208579010737", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Tenebis"
            }, 
            Premium = {
                [1] = "MagmaPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "SaddleOfDarkness", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Season8Buildings", 
                [6] = v4.CoinsPremium, 
                [7] = "ObsidianPotion", 
                [8] = "BackpackOfDarkness", 
                [9] = "EvilLairPlotTheme", 
                [10] = "Diraixos"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20256, 
            ChatString = "The Caelydris Dragon Season has begun, access it via the Missions tab!", 
            Index = 45, 
            ButtonImage = "rbxthumb://type=Asset&id=136505187090116&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=111009512089735", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Caelydris"
            }, 
            Premium = {
                [1] = "GalaxyThemePotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "GalaxyBridle", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CelestialIncubator", 
                [6] = v4.CoinsPremium, 
                [7] = "OrbitPotion", 
                [8] = "GalaxyBackpack", 
                [9] = "CelestialPlotTheme", 
                [10] = "Quasaldrus"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }, 
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20257, 
            ChatString = "The Pananisea Dragon Season has begun, access it via the Missions tab!", 
            Index = 46, 
            ButtonImage = "rbxthumb://type=Asset&id=110968668014025&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=127346256916844", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Pananisea"
            }, 
            Premium = {
                [1] = "AquaThemePotion", 
                [2] = "ElementalPotion", 
                [3] = "TailShark", 
                [4] = v4.ElixirAdvanced, 
                [5] = "KiddiePool", 
                [6] = v4.CoinsPremium, 
                [7] = "DeepSeaPotion", 
                [8] = "FlamingoRing", 
                [9] = "TropicalBeachPlotTheme", 
                [10] = "Pagulau"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20258, 
            ChatString = "The Caunaris Dragon Season has begun, access it via the Missions tab!", 
            Index = 47, 
            ButtonImage = "rbxthumb://type=Asset&id=85266587886275&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=85000456394773", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Caunaris"
            }, 
            Premium = {
                [1] = "RuinsPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "CoconutNecklace", 
                [4] = v4.ElixirAdvanced, 
                [5] = "ExplorerHat", 
                [6] = v4.CoinsPremium, 
                [7] = "TropicalThemePotion", 
                [8] = "ExplorerDragonPack", 
                [9] = "LizardBackpack", 
                [10] = "Iridesia"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 20259, 
            ChatString = "The Calimaki Dragon Season has begun, access it via the Missions tab!", 
            Index = 48, 
            ButtonImage = "rbxthumb://type=Asset&id=74613355587878&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=95918065898141", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Calimaki"
            }, 
            Premium = {
                [1] = "ChefHat", 
                [2] = "BerryPieThemePotion", 
                [3] = "GiantCake", 
                [4] = v4.ElixirAdvanced, 
                [5] = "Season48Accessories", 
                [6] = v4.CoinsPremium, 
                [7] = "ChocolateStrawberryPotion", 
                [8] = "CookieJar", 
                [9] = "DinnerPlatePlotTheme", 
                [10] = "Trametos"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202510, 
            ChatString = "The Phyllantis Dragon Season has begun, access it via the Missions tab!", 
            Index = 49, 
            ButtonImage = "rbxthumb://type=Asset&id=112642708968636&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=76579034806153", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Phyllantis"
            }, 
            Premium = {
                [1] = "BumblebeeThemePotion", 
                [2] = "BreedingCooldownPotion", 
                [3] = "AppleHouse", 
                [4] = v4.ElixirAdvanced, 
                [5] = "BugAntennaHeadband", 
                [6] = v4.CoinsPremium, 
                [7] = "ChitinPotion", 
                [8] = "LadybugBackpack", 
                [9] = "BigPebblesAndGrass", 
                [10] = "Tempiritus"
            }, 
            PremiumCompensation = {
                [8] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202511, 
            ChatString = "The Gordigourd Dragon Season has begun, access it via the Missions tab!", 
            Index = 50, 
            ButtonImage = "rbxthumb://type=Asset&id=131769730829234&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=95215370178881", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Gordigourd"
            }, 
            Premium = {
                [1] = "HarvestPresetPotion", 
                [2] = "ElementalPotion", 
                [3] = "TurkeyHat", 
                [4] = v4.ElixirAdvanced, 
                [5] = "CinnamonThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AcornHat", 
                [8] = "MaplePotion", 
                [9] = "HarvestPlotTheme", 
                [10] = "Mosuraki"
            }, 
            PremiumCompensation = {
                [9] = {
                    {
                        Name = "Coins", 
                        Amount = 30000
                    }
                }
            }
        }, 
        {
            Id = 202512, 
            ChatString = "The Snoballista Dragon Season has begun, access it via the Missions tab!", 
            Index = 51, 
            ButtonImage = "rbxthumb://type=Asset&id=127223139174639&w=150&h=150", 
            SeasonImage = "http://www.roblox.com/asset/?id=104631878654824", 
            Standard = {
                [1] = v4.CoinBasic, 
                [2] = v4.SpinTokenBasic, 
                [3] = v4.PotionsSetBasic, 
                [4] = v4.RandomEggBasic, 
                [5] = v4.ElixirBottleBasic, 
                [6] = v4.PotionsSetAdvanced, 
                [7] = v4.ElixirBasic, 
                [8] = v4.SpinTokenAdvanced, 
                [9] = v4.CoinsAdvanced, 
                [10] = "Snoballista"
            }, 
            Premium = {
                [1] = "ChristmasPresetPotion", 
                [2] = "GrowthPotion", 
                [3] = "CandyCanePresetPotion", 
                [4] = v4.ElixirAdvanced, 
                [5] = "FrostThemePotion", 
                [6] = v4.CoinsPremium, 
                [7] = "AuroraBorealisPotion", 
                [8] = "IceCrown", 
                [9] = "PeppermintPotion", 
                [10] = "Gyngefared"
            }
        }
    }
};
if v3 then
    for _, v7 in pairs(v5.Seasons) do
        for v8, v9 in pairs(v7) do
            if type(v9) == "table" then
                for v10, v11 in pairs(v9) do
                    if type(v11) == "string" then
                        local v12 = v2.GetObjectFromName(v11);
                        if not v2.VerifyItem(v12) then
                            warn(v12);
                            v9[v10] = nil;
                            warn("Item removed from Season", v11, v7.Id, v8);
                        end;
                    else
                        for v13, v14 in pairs(v11) do
                            local v15 = v2.GetObjectNameFromData(v14);
                            local v16 = v2.GetObjectFromName(v15);
                            if not v2.VerifyItem(v16) then
                                v11[v13] = nil;
                                warn("Item removed from Season", v15, v7.Id, v8);
                            elseif type(v14) == "table" then
                                v14.Rarity = v2.GetObjectRarity(v14, v16);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
return v5;