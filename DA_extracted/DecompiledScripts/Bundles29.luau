local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("StorageUtils");
local v3 = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("TitlesService");
local _ = l_Sonar_0("Constants");
local v6 = l_Sonar_0(v2.Get("Worlds"));
local v7 = l_Sonar_0("EventService");
local v8 = v7.IsActiveEvent("EventBlackFriday") and v7.GetService("EventBlackFriday") or nil;
local v9 = l_Sonar_0("Signal");
local function v10() --[[ Line: 21 ]] --[[ Name: isBlackFriday ]]
    -- upvalues: v8 (copy), v7 (copy)
    return v8 and v8.IsSaleActive(), {
        v7.EventStateSignal
    };
end;
local v13 = {
    StellarisBundle = {
        ProductId = 1877929936, 
        Image = 18550366541, 
        PromoImage = "rbxthumb://type=Asset&id=17485387538&w=150&h=150", 
        GiftId = 3337564055, 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 55409247, 
            Name = "DearTwilight", 
            Bio = "Hi, I'm DearTwilight! I'm the lead modeler and animator for Dragon Adventures!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(25, 29, 81), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(16, 40, 85), 
                    TextStrokeColor3 = Color3.fromRGB(16, 40, 85)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(16, 40, 85)
                }, 
                Text = "STELLARIS PACK"
            }
        }, 
        Contents = {
            Items = {
                MoonwardPotion = 1, 
                MoonlightThemePotion = 1, 
                MoonwardBackpack = 1, 
                StellarisSet = 1
            }, 
            Dragons = {
                Stellaris = {
                    Age = 67
                }
            }
        }
    }, 
    IgnicarisBundle = {
        ProductId = 1912795702, 
        GiftId = 3372055922, 
        Image = 112188711351443, 
        PromoImage = "rbxthumb://type=Asset&id=18819097529&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(90, 14, 14), 
                    TextStrokeColor3 = Color3.fromRGB(90, 14, 14)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(90, 14, 14)
                }, 
                Text = "IGNICARIS PACK"
            }
        }, 
        Contents = {
            Items = {
                SuperheatedPotion = 1, 
                AncientOceanThemePotion = 1, 
                IgnicarisBackpack = 1, 
                IgnicarisSet = 1
            }, 
            Dragons = {
                Ignicaris = {
                    Age = 67
                }
            }
        }
    }, 
    BylendarachBundle = {
        ProductId = 972427785, 
        GiftId = 3399082155, 
        Image = 79591819729787, 
        PromoImage = "rbxthumb://type=Asset&id=17724719513&w=150&h=150", 
        LayoutOrder = -3, 
        OnSale = false, 
        New = false, 
        RemoveTime = 1729249200, 
        Developer = {
            UserId = 61052512, 
            Name = "JaxonBirb", 
            Bio = "Hello! I'm JaxonBirb! I'm a dragon creator & designer!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(90, 14, 14), 
                    TextStrokeColor3 = Color3.fromRGB(90, 14, 14)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(80, 0, 41), 
                    TextStrokeColor3 = Color3.fromRGB(255, 128, 151)
                }, 
                Text = "BYLENDARACH PACK"
            }
        }, 
        Contents = {
            Items = {
                StygianPotion = 1, 
                ProtectorThemePotion = 1, 
                BylendarachSet = 1, 
                ProtectorBackpack = 1
            }, 
            Dragons = {
                Bylendarach = {
                    Age = 67
                }
            }
        }
    }, 
    LumenighBundle = {
        ProductId = 967743938, 
        GiftId = 3432758311, 
        Image = 86262665738707, 
        PromoImage = "rbxthumb://type=Asset&id=139116327476573&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        RemoveTime = 1732291200, 
        Developer = {
            UserId = 20447902, 
            Name = "FlightTheory", 
            Bio = "Hello! I'm FlightTheory! I'm the Lead Programmer for Dragon Adventures!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(46, 9, 90), 
                    TextStrokeColor3 = Color3.fromRGB(46, 9, 90)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(55, 45, 68), 
                    TextStrokeColor3 = Color3.fromRGB(255, 214, 67)
                }, 
                Text = "LUMENIGH PACK"
            }
        }, 
        Contents = {
            Items = {
                TungstenPotion = 1, 
                FluorescentThemePotion = 1, 
                LumenighSet = 1, 
                LumenighBackpack = 1
            }, 
            Dragons = {
                Lumenigh = {
                    Age = 67
                }
            }
        }
    }, 
    KikienBundle = {
        ProductId = 2660149621, 
        GiftId = 3445122135, 
        SaleProductId = 2660164556, 
        SaleGiftId = 3463934755, 
        Image = 86481630249011, 
        PromoImage = "rbxthumb://type=Asset&id=105453840796805&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = v10, 
        New = false, 
        Developer = {
            UserId = 92501615, 
            Name = "T0lka", 
            Bio = "Hello! I'm T0LKA! I am the Lead Creator and 2D Artist for Dragon Adventures!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(51, 45, 89), 
                    TextStrokeColor3 = Color3.fromRGB(33, 29, 57)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(41, 37, 72)
                }, 
                Text = "KIKIEN PACK"
            }
        }, 
        Contents = {
            Items = {
                CottonPotion = 1, 
                SweaterThemePotion = 1, 
                KikienSet = 1, 
                KikienBackpack = 1
            }, 
            Dragons = {
                Kikien = {
                    Age = 67
                }
            }
        }
    }, 
    AurutentiaBundle = {
        ProductId = 2677262817, 
        GiftId = 3475127701, 
        Image = 123836680506433, 
        PromoImage = "rbxthumb://type=Asset&id=90381410320718&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 792733, 
            Name = "Domeboybeene", 
            Bio = "Hello! I'm Domeboybeene! I am the Studio Director for Sonar Studios!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(51, 45, 89), 
                    TextStrokeColor3 = Color3.fromRGB(33, 29, 57)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(41, 37, 72)
                }, 
                Text = "AURUTENTIA PACK"
            }
        }, 
        Contents = {
            Items = {
                TreasurefirePotion = 1, 
                ThroneThemePotion = 1, 
                AurutentiaSet = 1, 
                AurutentiaBackpack = 1
            }, 
            Dragons = {
                Aurutentia = {
                    Age = 67
                }
            }
        }
    }, 
    SeikarinBundle = {
        ProductId = 2704804722, 
        Image = 76390954105232, 
        PromoImage = "rbxthumb://type=Asset&id=98529968006811&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 40371098, 
            Name = "Laybel", 
            Bio = "Hello! I'm Laybel! I'm a Concept Designer for Dragon Adventures!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(51, 45, 89), 
                    TextStrokeColor3 = Color3.fromRGB(33, 29, 57)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(41, 37, 72)
                }, 
                Text = "SEIKARIN PACK"
            }
        }, 
        Contents = {
            Items = {
                DarkKnightThemePotion = 1, 
                SoulFlamePotion = 1, 
                SeikarinBackpack = 1, 
                SeikarinSet = 1
            }, 
            Dragons = {
                Seikarin = {
                    Age = 67
                }
            }
        }
    }, 
    LyriaBundle = {
        ProductId = 3220594251, 
        Image = 119035934650479, 
        PromoImage = "rbxthumb://type=Asset&id=96871340276474&w=150&h=150", 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 644285535, 
            Name = "Gialite", 
            Bio = "Heya! I'm Gialite! I'm a Music Composer for Dragon Adventures!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(51, 45, 89), 
                    TextStrokeColor3 = Color3.fromRGB(33, 29, 57)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(41, 37, 72)
                }, 
                Text = "LYRIA PACK"
            }
        }, 
        Contents = {
            Items = {
                HarmonyThemePotion = 1, 
                MelodyPotion = 1, 
                LyriaBackpack = 1, 
                LyriaSet = 1
            }, 
            Dragons = {
                Lyria = {
                    Age = 67
                }
            }
        }
    }, 
    SilvestratusBundle = {
        ProductId = 3248070399, 
        GiftId = 3252105097, 
        Image = 105966066167268, 
        PromoImage = "rbxthumb://type=Asset&id=119475245113174&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 983971750, 
            Name = "BlckBrryJam", 
            Bio = "Sup? I'm Brry! I make textures and animations! If something starts dancing, that\226\128\153s on purpose.... Probably."
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(17, 15, 29), 
                    TextStrokeColor3 = Color3.fromRGB(119, 133, 181)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(17, 15, 29)
                }, 
                Text = "SILVESTRATUS PACK"
            }
        }, 
        Contents = {
            Items = {
                BlueSerpentThemePotion = 1, 
                ShockwavePotion = 1, 
                SilvestratusBackpack = 1, 
                SilvestratusSet = 1
            }, 
            Dragons = {
                Silvestratus = {
                    Age = 67
                }
            }
        }
    }, 
    TlalocunBundle = {
        ProductId = 3273453459, 
        GiftId = 3273453596, 
        Image = 93800929590113, 
        PromoImage = "rbxthumb://type=Asset&id=129929862920642&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 477568691, 
            Name = "TIPE_NAME", 
            Bio = "Hello hello! i'm Tipe! I cook up concept art of all ranges!\nI suspect Rodger is 3 baby dragons in a trench coat, but i didn't tell you that.."
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 35, 65), 
                    TextStrokeColor3 = Color3.fromRGB(0, 35, 65)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 35, 65)
                }, 
                Text = "TLALOCUN PACK"
            }
        }, 
        Contents = {
            Items = {
                ForgottenRiversThemePotion = 1, 
                RunicWatersPotion = 1, 
                AzureGuardianBackpack = 1, 
                TlalocunSet = 1
            }, 
            Dragons = {
                Tlalocun = {
                    Age = 67
                }
            }
        }
    }, 
    GyrocopterBundle = {
        ProductId = 3290587806, 
        GiftId = 3290587903, 
        Image = 126887560671404, 
        PromoImage = "rbxthumb://type=Asset&id=75091519389185&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 155639345, 
            Name = "DoubleDog_DareMe", 
            Bio = "Hi! I'm DoubleDog_DareMe! I'm the lead environment artist for Dragon Adventures. I do worldbuilding-- literally."
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "GYROCOPTER PACK"
            }
        }, 
        Contents = {
            Items = {
                WastelandRangerThemePotion = 1, 
                TargetingSystemPotion = 1, 
                WastelandRangerBackpack = 1, 
                GyrocopterSet = 1
            }, 
            Dragons = {
                Gyrocopter = {
                    Age = 67
                }
            }
        }
    }, 
    AvarakumaBundle = {
        ProductId = 3312580262, 
        GiftId = 3312580459, 
        Image = 134963097596105, 
        PromoImage = "rbxthumb://type=Asset&id=131300999313550&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        Developer = {
            UserId = 172467486, 
            Name = "Sky", 
            Bio = "Hi, I'm Sky! I craft dragon models and rigs! Part-time human and full-time night owl, I conjure these computerized beasts of fantasy around the clock\226\128\148still searching for my off switch!"
        }, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 0, 81)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(255, 0, 81)
                }, 
                Text = "AVARAKUMA PACK"
            }
        }, 
        Contents = {
            Items = {
                AvariceThemePotion = 1, 
                CodedVoidPotion = 1, 
                AvarakumaBackpack = 1, 
                AvarakumaSet = 1
            }, 
            Dragons = {
                Avarakuma = {
                    Age = 67
                }
            }
        }
    }, 
    SantaBundle = {
        ManualOverride = true, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=15571212765&w=150&h=150", 
        ProductId = 1711659784, 
        GiftId = 3475885436, 
        Image = 87717739466669, 
        LayoutOrder = 2, 
        OnSale = false, 
        New = true, 
        UnlockTime = 1765832400, 
        RemoveTime = 1767992400, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(53, 0, 20), 
                    TextStrokeColor3 = Color3.fromRGB(53, 0, 20)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(53, 0, 20)
                }, 
                Text = "SANTA PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 100000, 
                IciclePotion = 1, 
                WinterEgg = 3, 
                PanDulcePotion = 2, 
                SnowflakePotion = 2, 
                Snowflakes = 2500, 
                NutcrackerPenguin = 1
            }, 
            Dragons = {
                Penguitus = {
                    Age = 67, 
                    CosmeticTrait = "Northern Lights", 
                    DisplayInMiddle = true
                }, 
                Hielochiim = {
                    Age = 67, 
                    DisplayInMiddle = true
                }, 
                Vyreas = {
                    Age = 67
                }
            }
        }
    }, 
    FrostyCharmBundle = {
        ManualOverride = true, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=121727892496468&w=150&h=150", 
        ProductId = 3475889665, 
        GiftId = 3475890780, 
        Image = 87083866635204, 
        LayoutOrder = 2, 
        OnSale = false, 
        New = true, 
        UnlockTime = 1765573200, 
        RemoveTime = 1765832400, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "FROSTY CHARM PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 200000, 
                WinterEgg = 5, 
                Snowflakes = 3750, 
                BlizzardTraitPotion = 1, 
                StarlightPotion = 1, 
                IciclePotion = 2, 
                GrowthPotion = 3, 
                WinterWandererBackpack = 1
            }, 
            Dragons = {
                Penguitus = {
                    Age = 67, 
                    CosmeticTrait = "Christmas Lights", 
                    DisplayInMiddle = true
                }, 
                Allpehourn = {
                    Age = 67, 
                    DisplayInMiddle = true
                }, 
                Firifeller = {
                    Age = 67
                }
            }
        }
    }, 
    SnowglowBundle = {
        ManualOverride = true, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=110972986488212&w=150&h=150", 
        ProductId = 3483018227, 
        GiftId = 3483018351, 
        Image = 112994318357823, 
        LayoutOrder = 2, 
        OnSale = false, 
        New = true, 
        UnlockTime = 1766178000, 
        RemoveTime = 1766390399, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 176, 117)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "SNOWGLOW PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 150000, 
                WonderlandEgg = 5, 
                WinterEgg = 3, 
                Snowflakes = 3500, 
                GuidingStarTraitPotion = 1, 
                StarlightPotion = 1, 
                SubzeroPotion = 1, 
                BlueCozyHoodie = 1
            }, 
            Dragons = {
                Polairistel = {
                    Age = 67, 
                    CosmeticTrait = "Snowman", 
                    DisplayInMiddle = true
                }, 
                Allpehourn = {
                    Age = 67, 
                    DisplayInMiddle = true
                }
            }
        }
    }, 
    AncientSkriffeiBundle = {
        ManualOverride = true, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=118491545541139&w=150&h=150", 
        ProductId = 3486567117, 
        GiftId = 3486568419, 
        Image = 128786402181438, 
        LayoutOrder = 1, 
        OnSale = false, 
        New = true, 
        UnlockTime = 1766523600, 
        RemoveTime = 1767214800, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 35, 111), 
                    TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 35, 111)
                }, 
                Text = "ANCIENT SKRIFFEI PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 350000, 
                Snowflakes = 7000, 
                WonderlandEgg = 5, 
                AuroraBorealisThemePotion = 1, 
                SnowmanTraitPotion = 1, 
                GuidingStarTraitPotion = 1, 
                ChristmasLightsTraitPotion = 1, 
                NorthernLightsTraitPotion = 1, 
                RibbonPotion = 1, 
                GingerbreadPlotTheme = 1, 
                WinterWandererBackpack = 1
            }, 
            Dragons = {
                ["Ancient Skriffei"] = {
                    Age = 67, 
                    CosmeticTrait = "Ribbon", 
                    DisplayInMiddle = true
                }, 
                AncientTosknir = {
                    Age = 67, 
                    CosmeticTrait = "Northern Lights"
                }
            }
        }
    }, 
    WinterRibbonBundle = {
        ManualOverride = true, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=127511471707263&w=150&h=150", 
        ProductId = 3486930607, 
        GiftId = 3486930872, 
        Image = 140349365644328, 
        LayoutOrder = 1, 
        OnSale = false, 
        New = true, 
        UnlockTime = 1766782800, 
        RemoveTime = 1767081599, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 19, 61), 
                    TextStrokeColor3 = Color3.fromRGB(0, 19, 61)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 19, 61)
                }, 
                Text = "WINTER RIBBON PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 300000, 
                IceboundEgg = 5, 
                WonderlandEgg = 5, 
                GrowthPotion = 3, 
                Snowflakes = 6000, 
                RibbonTraitPotion = 1, 
                ChillyTraitPotion = 1, 
                RibbonPotion = 1, 
                SubzeroPotion = 1, 
                NorthernLightsTraitPotion = 1, 
                IcicleFishingRod = 1, 
                GingerbreadPlotTheme = 1
            }, 
            Dragons = {
                Stratalix = {
                    Age = 67, 
                    CosmeticTrait = "Chilly", 
                    DisplayInMiddle = true
                }, 
                Polairistel = {
                    Age = 67, 
                    DisplayInMiddle = true
                }, 
                Allpehourn = {
                    Age = 67
                }, 
                Vyreas = {
                    Age = 67
                }
            }
        }
    }, 
    SpookyLootBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3438520211, 
        GiftId = 3438520428, 
        Image = 119280157406764, 
        PromoImage = "rbxthumb://type=Asset&id=72306450077021&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1761339600, 
        RemoveTime = 1761598800, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 220, 232), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "SPOOKY LOOT PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 200000, 
                BalefireEgg = 5, 
                GrowthPotion = 3, 
                HalloweenCandy = 5000, 
                BatSwarmTraitPotion = 2, 
                ScythePotion = 2, 
                EvilSpiritBackpack = 1
            }, 
            Dragons = {
                Khorgeryn = {
                    Age = 67, 
                    CosmeticTrait = "Ghost Aura"
                }, 
                ["Nightmare Paranox"] = {
                    Age = 67
                }, 
                Djaevelhest = {
                    Age = 67
                }
            }
        }
    }, 
    SpooktacularBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3438520687, 
        GiftId = 3438520881, 
        Image = 105382306566901, 
        PromoImage = "rbxthumb://type=Asset&id=114479823196830&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1761598800, 
        RemoveTime = 1763157600, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 30, 166), 
                    TextStrokeColor3 = Color3.fromRGB(172, 255, 218)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 30, 166)
                }, 
                Text = "SPOOKTACULAR PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 70000, 
                BalefireEgg = 5, 
                GrowthPotion = 3, 
                SkillPotionSet1 = 1, 
                HalloweenCandy = 3000, 
                ScythePotion = 1
            }, 
            Dragons = {
                Djaevelhest = {
                    Age = 67, 
                    CosmeticTrait = "Ghost Aura"
                }
            }
        }
    }, 
    CryptillowBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3447743012, 
        GiftId = 3447743157, 
        Image = 138099132985125, 
        PromoImage = "rbxthumb://type=Asset&id=94394437962039&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1762549200, 
        RemoveTime = 1762808400, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "CRYPTILLOW'S HAUNT PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 300000, 
                CursedEgg = 5, 
                BalefireEgg = 3, 
                GrowthPotion = 3, 
                HalloweenCandy = 6000, 
                BatSwarmTraitPotion = 3, 
                NightmarePotion = 2, 
                HauntedForestThemePotion = 1
            }, 
            Dragons = {
                Khorgeryn = {
                    Age = 67, 
                    DisplayInMiddle = true
                }, 
                Cryptillow = {
                    Age = 67, 
                    CosmeticTrait = "Bat Swarm"
                }, 
                ["Nightmare Paranox"] = {
                    Age = 67
                }
            }
        }
    }, 
    NightmareParanoxBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3447762532, 
        GiftId = 3447762672, 
        Image = 104831174102201, 
        PromoImage = "rbxthumb://type=Asset&id=70498988766714&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1762808400, 
        RemoveTime = 1763154000, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(22, 161, 116)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "HAUNTED HATCHLING PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 120000, 
                CursedEgg = 5, 
                SkillPotionSet1 = 1, 
                HalloweenCandy = 3500, 
                BatSwarmTraitPotion = 1, 
                NightmarePotion = 1, 
                ScythePotion = 1
            }, 
            Dragons = {
                Khorgeryn = {
                    Age = 67
                }, 
                Cryptillow = {
                    Age = 67, 
                    DisplayInMiddle = true
                }, 
                ["Nightmare Paranox"] = {
                    Age = 67, 
                    DisplayInMiddle = true
                }
            }
        }
    }, 
    TwilightSolsticeBundle = {
        ProductId = 3387304688, 
        GiftId = 3387304922, 
        Image = 98289646584953, 
        PromoImage = "rbxthumb://type=Asset&id=73973482516672&w=150&h=150", 
        Promote = true, 
        LayoutOrder = -5, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1756411200, 
        RemoveTime = 1756756800, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(255, 236, 126), 
                    TextStrokeColor3 = Color3.fromRGB(255, 236, 126)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 236, 126)
                }, 
                Text = "TWILIGHT PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 200000, 
                SunChaosEgg = 5, 
                BlackHoleEgg = 1, 
                GrowthPotion = 3, 
                SunGold = 3000, 
                BlackHolePotion = 2
            }, 
            Dragons = {
                Lunaesol = {
                    Age = 67
                }, 
                Quetzaloctli = {
                    Age = 67, 
                    CosmeticTrait = "Inflamed"
                }, 
                Quahtona = {
                    Age = 67, 
                    CosmeticTrait = "Aura"
                }
            }
        }
    }, 
    SingularitySpecialBundle = {
        ProductId = 3387305190, 
        GiftId = 3387305327, 
        Image = 71533409481797, 
        PromoImage = "rbxthumb://type=Asset&id=14892320270&w=150&h=150", 
        Promote = true, 
        LayoutOrder = -4, 
        OnSale = false, 
        New = false, 
        RemoveTime = 1757102400, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 232, 114)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 232, 114), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "SINGULARITY PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 70000, 
                SunChaosEgg = 5, 
                BlackHoleEgg = 1, 
                GrowthPotion = 3, 
                SunGold = 1500, 
                BlackHolePotion = 1
            }, 
            Dragons = {
                Cosmalisk = {
                    Age = 67, 
                    CosmeticTrait = "Electric"
                }
            }
        }
    }, 
    EclipseCoreBundle = {
        ProductId = 3393754002, 
        GiftId = 3393754132, 
        Image = 130021509469660, 
        PromoImage = "rbxthumb://type=Asset&id=84862511472636&w=150&h=150", 
        Promote = true, 
        LayoutOrder = -7, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1757102400, 
        RemoveTime = 1757361600, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(254, 255, 178), 
                    TextStrokeColor3 = Color3.fromRGB(254, 255, 178)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(254, 255, 178)
                }, 
                Text = "ECLIPSE CORE PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 300000, 
                BlackHoleEgg = 5, 
                GrowthPotion = 3, 
                SunGold = 3800, 
                BlackHolePotion = 3
            }, 
            Dragons = {
                ["Cynphion Noire"] = {
                    Age = 67
                }, 
                Lunaesol = {
                    Age = 67, 
                    CosmeticTrait = "Shadow"
                }, 
                Casirius = {
                    Age = 67, 
                    CosmeticTrait = "Platinum"
                }
            }
        }
    }, 
    VoidheartBundle = {
        ProductId = 3393754313, 
        GiftId = 3393754448, 
        Image = 83900750182497, 
        PromoImage = "rbxthumb://type=Asset&id=14892303445&w=150&h=150", 
        Promote = true, 
        LayoutOrder = -6, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1757102400, 
        RemoveTime = 1757707200, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 115, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 62), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "VOIDHEART PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 85000, 
                SunChaosEgg = 5, 
                BlackHoleEgg = 2, 
                GrowthPotion = 3, 
                SunGold = 2000, 
                BlackHoleTraitPotion = 1
            }, 
            Dragons = {
                Volkumos = {
                    Age = 67, 
                    CosmeticTrait = "Electric"
                }
            }
        }
    }, 
    SolarKarukiriBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3460467254, 
        GiftId = 3460467352, 
        Image = 81947274565848, 
        PromoImage = "rbxthumb://type=Asset&id=133776144756400&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1763758800, 
        RemoveTime = 1764018000, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "SOLAR KARUKIRI PACK"
            }
        }, 
        Contents = {
            Items = {
                SuperchargedTraitPotion = 1, 
                GalaxyThemePotion = 1, 
                Coins = 150000, 
                SkillPotionSet1 = 1, 
                GalaxyBridle = 1, 
                GalaxyBackpack = 1
            }, 
            Dragons = {
                Karukiri = {
                    Age = 67, 
                    CosmeticTrait = "Solar Rays"
                }
            }
        }
    }, 
    NorthernEisendracheBundle = {
        ManualOverride = true, 
        Promote = true, 
        ProductId = 3464116494, 
        GiftId = 3464116651, 
        Image = 131585714280024, 
        PromoImage = "rbxthumb://type=Asset&id=14892315004&w=150&h=150", 
        LayoutOrder = -10, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1764363600, 
        RemoveTime = 1764622800, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "NORTHERN EISEN PACK"
            }
        }, 
        Contents = {
            Items = {
                DiamondPotion = 1, 
                OpulencePotion = 1, 
                FrostbitePotion = 1, 
                Coins = 300000, 
                GrowthPotion = 1, 
                SkillPotionSet1 = 1, 
                MillionThemePotion = 1
            }, 
            Dragons = {
                Eisendrache = {
                    Age = 67, 
                    CosmeticTrait = "Northern Lights"
                }
            }
        }
    }, 
    MosurakiBundle = {
        ProductId = 3370797892, 
        GiftId = 3370798214, 
        Image = 123413202083710, 
        PromoImage = "rbxthumb://type=Asset&id=125119368506051&w=150&h=150", 
        Promote = true, 
        LayoutOrder = 1, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1755270000, 
        RemoveTime = 1757707200, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(16, 37, 72), 
                    TextStrokeColor3 = Color3.fromRGB(16, 37, 72)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(31, 96, 139)
                }, 
                Text = "MOSURAKI PACK"
            }
        }, 
        Contents = {
            Items = {
                AcornHat = 1, 
                TurkeyHat = 1, 
                MaplePotion = 1, 
                CinnamonThemePotion = 1, 
                Coins = 30000, 
                SkillPotionSet1 = 2, 
                GrowthPotion = 2
            }, 
            Dragons = {
                Mosuraki = {
                    Age = 67, 
                    CosmeticTrait = "Aura"
                }
            }
        }
    }, 
    AstraeisisBundle = {
        ProductId = 3401413793, 
        GiftId = 3401413913, 
        Image = 82941639193963, 
        PromoImage = "rbxthumb://type=Asset&id=15490336621&w=150&h=150", 
        Promote = true, 
        LayoutOrder = -1, 
        OnSale = false, 
        New = false, 
        UnlockTime = 1757707200, 
        RemoveTime = 1760126400, 
        Header = {
            ImageColor3 = Color3.fromRGB(255, 255, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 76, 189), 
                    TextStrokeColor3 = Color3.fromRGB(0, 31, 168)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 76, 189)
                }, 
                Text = "ASTRAEISIS PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 30000, 
                SkillPotionSet1 = 2, 
                GrowthPotion = 2, 
                AuroraBorealisPotion = 1, 
                SeasonPotionSet1 = 1, 
                IceCrown = 1, 
                PeppermintPotion = 1, 
                FrostThemePotion = 1
            }, 
            Dragons = {
                Astraeisis = {
                    Age = 67, 
                    CosmeticTrait = "Electric"
                }
            }
        }
    }, 
    RoyaltyBundle = {
        ProductId = 1604085454, 
        GiftId = 3252105742, 
        SaleProductId = 1087131392, 
        SaleGiftId = 3463935049, 
        Image = 14351308726, 
        LayoutOrder = 20, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(227, 125, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(255, 85, 0)
                }, 
                Text = "ROYALTY PACK"
            }
        }, 
        Contents = {
            Title = "Royalty", 
            Items = {
                RoyaltyThemePotion = 1, 
                MagisterPotion = 1, 
                RoyalBurstBodyFlair = 1, 
                RoyaltyBackpack = 1, 
                RoyaltySet = 1
            }, 
            Dragons = {
                Oroalas = {
                    Element = "Magister", 
                    Age = 67
                }
            }
        }
    }, 
    DruidBundle = {
        ProductId = 1590673259, 
        GiftId = 3252106480, 
        SaleProductId = 1825506426, 
        SaleGiftId = 3463935411, 
        Image = 14214160917, 
        LayoutOrder = 30, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(185, 37, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(255, 85, 0)
                }, 
                Text = "DRUID PACK"
            }
        }, 
        Contents = {
            Title = "Druid", 
            Items = {
                DruidThemePotion = 1, 
                DeepwoodPotion = 1, 
                DruidBurstBodyFlair = 1, 
                DruidBackpack = 1, 
                DruidSet = 1
            }, 
            Dragons = {
                Ladonix = {
                    Element = "Deepwood", 
                    Age = 67
                }
            }
        }
    }, 
    WarriorBundle = {
        ProductId = 1358684397, 
        GiftId = 3252107817, 
        SaleProductId = 1539122926, 
        SaleGiftId = 3463935791, 
        Image = 12438310192, 
        LayoutOrder = 40, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(171, 43, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(171, 43, 0)
                }, 
                Text = "WARRIOR PACK"
            }
        }, 
        Contents = {
            Title = "Warrior", 
            Items = {
                WarriorThemePotion = 1, 
                WarriorPotion = 1, 
                WarriorBurstBodyFlair = 1, 
                WarriorBackpack = 1, 
                WarriorSet = 1
            }, 
            Dragons = {
                Paladianos = {
                    Element = "Warrior", 
                    Age = 67
                }
            }
        }
    }, 
    GrasslandBundle = {
        ProductId = 1940775604, 
        Image = v6.Grassland.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Grassland", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(23, 81, 71)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(111, 206, 111), 
                    TextStrokeColor3 = Color3.fromRGB(23, 81, 71)
                }, 
                Text = "GRASSLAND PACK"
            }
        }, 
        Contents = {
            Items = {
                GrasslandEgg = 8, 
                MeadowPresetPotion = 3, 
                GoldenApple = 25
            }, 
            Dragons = {
                Saurium = {
                    Age = 67
                }
            }
        }
    }, 
    JungleBundle = {
        ProductId = 1940775728, 
        Image = v6.Jungle.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Jungle", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(137, 54, 20)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 170, 33), 
                    TextStrokeColor3 = Color3.fromRGB(137, 54, 20)
                }, 
                Text = "JUNGLE PACK"
            }
        }, 
        Contents = {
            Items = {
                Jungle = 5, 
                LichenPresetPotion = 3, 
                GoldenApple = 25
            }, 
            Dragons = {
                Geliklen = {
                    Age = 67
                }
            }
        }
    }, 
    VolcanoBundle = {
        ProductId = 1940775793, 
        Image = v6.Volcano.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Volcano", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(35, 36, 40)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 108, 89), 
                    TextStrokeColor3 = Color3.fromRGB(171, 43, 0)
                }, 
                Text = "VOLCANO PACK"
            }
        }, 
        Contents = {
            Items = {
                Volcano = 5, 
                LavaPresetPotion = 3, 
                GoldenApple = 25
            }, 
            Dragons = {
                Bizaltidath = {
                    Age = 67
                }
            }
        }
    }, 
    TundraBundle = {
        ProductId = 1940775856, 
        Image = v6.Tundra.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Tundra", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(99, 99, 99)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(144, 144, 144)
                }, 
                Text = "TUNDRA PACK"
            }
        }, 
        Contents = {
            Items = {
                IceEgg = 5, 
                GlacierPresetPotion = 3, 
                GoldenPear = 25
            }, 
            Dragons = {
                Glacegar = {
                    Age = 67
                }
            }
        }
    }, 
    OceanBundle = {
        ProductId = 1940775936, 
        Image = v6.Ocean.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Ocean", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(65, 73, 148)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(170, 222, 255), 
                    TextStrokeColor3 = Color3.fromRGB(89, 103, 204)
                }, 
                Text = "OCEAN PACK"
            }
        }, 
        Contents = {
            Items = {
                OceanEgg = 5, 
                SeafoamPresetPotion = 3, 
                GoldenPear = 25
            }, 
            Dragons = {
                Coralina = {
                    Age = 67
                }
            }
        }
    }, 
    DesertBundle = {
        ProductId = 1940776000, 
        Image = v6.Desert.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Desert", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(78, 48, 34)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(229, 185, 109), 
                    TextStrokeColor3 = Color3.fromRGB(74, 45, 32)
                }, 
                Text = "DESERT PACK"
            }
        }, 
        Contents = {
            Items = {
                DesertEgg = 5, 
                DunePresetPotion = 3, 
                GoldenPear = 25
            }, 
            Dragons = {
                Dunvolth = {
                    Age = 67
                }
            }
        }
    }, 
    FantasyBundle = {
        ProductId = 1940776095, 
        Image = v6.Fantasy.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Fantasy", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(119, 39, 52)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(224, 118, 114), 
                    TextStrokeColor3 = Color3.fromRGB(115, 27, 44)
                }, 
                Text = "FANTASY PACK"
            }
        }, 
        Contents = {
            Items = {
                FantasyEgg = 5, 
                RoyalPresetPotion = 3, 
                GoldenDragonfruit = 25
            }, 
            Dragons = {
                ["Mother Dragon"] = {
                    Age = 67
                }
            }
        }
    }, 
    ToxicBundle = {
        ProductId = 1940780649, 
        Image = v6.Toxic.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Toxic", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(27, 42, 53), 
                    TextStrokeColor3 = Color3.fromRGB(32, 50, 32)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(186, 255, 82), 
                    TextStrokeColor3 = Color3.fromRGB(72, 170, 35)
                }, 
                Text = "WASTELAND PACK"
            }
        }, 
        Contents = {
            Items = {
                ToxicEgg = 5, 
                RadioactivePresetPotion = 3, 
                GoldenDragonfruit = 25
            }, 
            Dragons = {
                Radidon = {
                    Age = 67
                }
            }
        }
    }, 
    PrehistoricBundle = {
        ProductId = 1940780809, 
        Image = v6.Prehistoric.TeleportImage, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 14050961846, 
        World = "Prehistoric", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(29, 45, 56), 
                    TextStrokeColor3 = Color3.fromRGB(44, 54, 97)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(116, 144, 255), 
                    TextStrokeColor3 = Color3.fromRGB(44, 54, 97)
                }, 
                Text = "PREHISTORIC PACK"
            }
        }, 
        Contents = {
            Items = {
                PrehistoricEgg = 5, 
                AncientPresetPotion = 3, 
                GoldenDragonfruit = 25
            }, 
            Dragons = {
                Chronocus = {
                    Age = 67
                }
            }
        }
    }, 
    ShinrinBundle = {
        ProductId = 3407910263, 
        Image = 135853196291864, 
        ImageRectSize = Vector2.new(400, 600), 
        Promote = true, 
        PromoImage = 87344183824924, 
        World = "Shinrin", 
        LayoutOrder = 2, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(104, 92, 100), 
                    TextStrokeColor3 = Color3.fromRGB(44, 39, 42)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(104, 92, 100)
                }, 
                Text = "SHINRIN PACK"
            }
        }, 
        Contents = {
            Items = {
                ShinrinEgg = 5, 
                SkillPotionSet1 = 1, 
                GoldenDragonfruit = 10, 
                KoiPresetPotion = 1
            }, 
            Dragons = {
                Onagajin = {
                    Age = 67
                }
            }
        }
    }, 
    BeginnerBundle = {
        ProductId = 1358684473, 
        Image = 12363028371, 
        GetLayoutOrder = function(v11) --[[ Line: 2512 ]] --[[ Name: GetLayoutOrder ]]
            -- upvalues: v4 (copy)
            if v4.DoesPlayerOwnTitle(v11.PlayerData.Titles, "Beginner Adventurer") then
                return 999999999;
            else
                return 10;
            end;
        end, 
        GetLayoutOrderChangedSignals = function(v12) --[[ Line: 2518 ]] --[[ Name: GetLayoutOrderChangedSignals ]]
            return {
                v12.PlayerData.Titles.ChildAdded
            };
        end, 
        OnSale = false, 
        StarterPack = true, 
        Header = {
            ImageColor3 = Color3.fromRGB(99, 221, 255), 
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(16, 40, 85), 
                    TextStrokeColor3 = Color3.fromRGB(16, 40, 85)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(16, 40, 85)
                }, 
                Text = "STARTER PACK"
            }
        }, 
        Contents = {
            Title = "Beginner Adventurer", 
            Items = {
                GrasslandEgg = 5, 
                RedEggBoy = 5, 
                MeadowPresetPotion = 1, 
                Blue_Neckerchief = 1, 
                BeginnerBackpack = 1, 
                RodgersPlotTheme = 1, 
                PremiumIncubator = 1
            }, 
            Dragons = {
                Palus = {
                    Age = 67
                }
            }
        }
    }, 
    CustomiserBundle = {
        ProductId = 1369819163, 
        GiftId = 3252108164, 
        SaleProductId = 1539123304, 
        SaleGiftId = 3463936066, 
        Image = 12355641052, 
        LayoutOrder = 50, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(160, 29, 35), 
                    TextStrokeColor3 = Color3.fromRGB(160, 29, 35)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 156, 176), 
                    TextStrokeColor3 = Color3.fromRGB(160, 29, 35)
                }, 
                Text = "CUSTOMISER PACK"
            }
        }, 
        Contents = {
            Title = "Dragon Customiser", 
            Items = {
                PrimaryPotion = 10, 
                SecondaryPotion = 10, 
                TertiaryPotion = 10, 
                ElementalPotion = 2, 
                PersonalityPotion = 2, 
                PupilPotion = 1
            }
        }
    }, 
    SplicerBundle = {
        ProductId = 1369818769, 
        GiftId = 3252108556, 
        SaleProductId = 1539123410, 
        SaleGiftId = 3463936385, 
        Image = 12355640774, 
        LayoutOrder = 60, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(86, 95, 0), 
                    TextStrokeColor3 = Color3.fromRGB(86, 95, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(225, 255, 64), 
                    TextStrokeColor3 = Color3.fromRGB(86, 95, 0)
                }, 
                Text = "SPLICER PACK"
            }
        }, 
        Contents = {
            Title = "Dragon Splicer", 
            Items = {
                GenderPotion = 1, 
                BreedingCooldownPotion = 3, 
                GrowthPotion = 5, 
                MutationPotion = 5, 
                PrimaryMaterialPotion = 10, 
                SecondaryMaterialPotion = 10, 
                TertiaryMaterialPotion = 10
            }
        }
    }, 
    PuristBundle = {
        ProductId = 1369819032, 
        GiftId = 3252109245, 
        SaleProductId = 1539123162, 
        SaleGiftId = 3463936640, 
        Image = 12363028543, 
        LayoutOrder = 70, 
        OnSale = v10, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(111, 56, 0), 
                    TextStrokeColor3 = Color3.fromRGB(255, 170, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(111, 56, 0)
                }, 
                Text = "PURIST PACK"
            }
        }, 
        Contents = {
            Title = "Dragon Purist", 
            Items = {
                PartialRandomPurePotion = 5, 
                PartialRandomPureMaterialPotion = 5, 
                RandomPurePotion = 3, 
                RandomPureMaterialPotion = 3
            }
        }
    }, 
    HarvitiusBundle = {
        ProductId = 3414140899, 
        GiftId = 3414141055, 
        Image = 135741546609997, 
        LayoutOrder = -2, 
        OnSale = false, 
        Promote = true, 
        PromoImage = "rbxthumb://type=Asset&id=15221074265&w=150&h=150", 
        RemoveTime = 1759176000, 
        Header = {
            NameLabel = {
                Lower = {
                    TextColor3 = Color3.fromRGB(0, 0, 0), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Upper = {
                    TextColor3 = Color3.fromRGB(255, 255, 255), 
                    TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                }, 
                Text = "HARVITIUS PACK"
            }
        }, 
        Contents = {
            Items = {
                Coins = 200000, 
                SkillPotionSet1 = 2, 
                GrowthPotion = 2, 
                BlossomingAuraTraitPotion = 1, 
                LovePotion = 1, 
                ShinrinBackpack = 1
            }, 
            Dragons = {
                Harvitius = {
                    Age = 67, 
                    CosmeticTrait = "Celestial Blaze"
                }
            }
        }
    }
};
for v14, v15 in v13 do
    if v14 ~= "DEVELOPER_DRAGONS_ROTATION_SCHEDULE" then
        v15.Name = v14;
        v15.ProductType = "Bundle";
        v15.Compensation = v15.Compensation or 5000;
        v15.Header.ImageColor3 = v15.Header.ImageColor3 or Color3.new(1, 1, 1);
        if v15.OnSale then
            if v15.SaleProductId then
                local _ = v15.ProductId;
                local _ = v15.GiftId;
                local l_OnSale_0 = v15.OnSale;
                local function _() --[[ Line: 2701 ]] --[[ Name: isOnSale ]]
                    -- upvalues: l_OnSale_0 (copy), v15 (copy)
                    if typeof(l_OnSale_0) == "function" then
                        return l_OnSale_0();
                    else
                        return v15.OnSale;
                    end;
                end;
                local v20;
                if typeof(l_OnSale_0) == "function" then
                    local v21, v22 = l_OnSale_0();
                    local _ = v21;
                    v20 = v22;
                else
                    local _ = v15.OnSale;
                    v20 = nil;
                end;
                local function v25() --[[ Line: 2711 ]] --[[ Name: updateProductIds ]]
                    -- upvalues: l_OnSale_0 (copy), v15 (copy)
                    v15.OnSale = if typeof(l_OnSale_0) == "function" then l_OnSale_0() else v15.OnSale;
                    if v15.OnSaleUpdatedSignal then
                        v15.OnSaleUpdatedSignal:Fire();
                    end;
                end;
                if v20 then
                    v15.OnSaleUpdatedSignal = v9.new();
                    for _, v27 in v20 do
                        v27:Connect(v25);
                    end;
                end;
                v15.OnSale = if typeof(l_OnSale_0) == "function" then l_OnSale_0() else v15.OnSale;
                if v15.OnSaleUpdatedSignal then
                    v15.OnSaleUpdatedSignal:Fire();
                end;
            else
                error("Bundle OnSale set to true, but no SaleProductId found " .. v14, 0);
            end;
        end;
        local l_FirstChild_0 = script.Gradients:FindFirstChild(v14);
        v15.HeaderGradient = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("Header");
        v15.NameLabelGradient = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("NameLabel");
        v15.DeveloperNameLabelGradient = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("DeveloperNameLabel");
        for v29, v30 in v15.Contents do
            if v29 ~= "UGC" then
                if v29 == "Title" then
                    if not v4.GetTitleFromName(v30) then
                        warn("No Title data not found for", v30, v14);
                        v15.Contents[v29] = nil;
                    end;
                elseif v29 == "Dragons" then
                    for v31, v32 in v30 do
                        if v3.GetObjectFromName(v31) then
                            v32.Species = v31;
                            v32.EggType = "CoBreed";
                            v32.ItemType = "ProductPurchase";
                            v32.Name = v31;
                            if not v32.Age then
                                warn("No Age data found for", v31, v14);
                            end;
                        else
                            v30[v31] = nil;
                            warn("No Dragon data not found for", v31, v14);
                        end;
                    end;
                else
                    for v33, _ in v30 do
                        if not v3.GetObjectFromName(v33) then
                            warn("No Item data can be found for", v33, v14);
                            v30[v33] = nil;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
return v13;