return {
    Winter = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Winter Egg 2019", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 8812067928, 
        Dragons = {
            Tosknir = {
                P = 100
            }
        }
    }, 
    WinterEgg2021 = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Winter Egg 2021", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 8812069675, 
        Dragons = {
            Howler = {
                P = 84
            }, 
            Skriffei = {
                P = 15, 
                Announce = true
            }, 
            Yulereinn = {
                P = 1
            }
        }
    }, 
    WinterEgg2022 = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Winter Egg 2022", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 11801588984, 
        Dragons = {
            Howler = {
                P = 54
            }, 
            Avefir = {
                P = 16.75, 
                DontAnnounce = true
            }, 
            Skriffei = {
                P = 25
            }, 
            Tosknir = {
                P = 0.25
            }, 
            Nadaler = {
                P = 3
            }, 
            Yulereinn = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Howler = {
                P = 53
            }, 
            Avefir = {
                P = 13.5, 
                DontAnnounce = true
            }, 
            Skriffei = {
                P = 25
            }, 
            Tosknir = {
                P = 0.5
            }, 
            Nadaler = {
                P = 6
            }, 
            Yulereinn = {
                P = 2
            }
        }
    }, 
    WinterEgg2023 = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Winter Egg 2023", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 15498061789, 
        Dragons = {
            Howler = {
                P = 49
            }, 
            Skriffei = {
                P = 25
            }, 
            Avefir = {
                P = 15.5
            }, 
            Nadaler = {
                P = 4
            }, 
            Yulereinn = {
                P = 3
            }, 
            Hielochiim = {
                P = 2, 
                CanHatchCallback = function(v0) --[[ Line: 68 ]] --[[ Name: CanHatchCallback ]]
                    local v1 = true;
                    for _, v3 in ipairs(v0.PlayerData.ChristmasEvent2023.MinigamesWon:GetChildren()) do
                        if not v3.Value then
                            return false;
                        end;
                    end;
                    return v1;
                end, 
                OnHatchCallback = function(_) --[[ Line: 77 ]] --[[ Name: OnHatchCallback ]]

                end, 
                CantHatchCallback = function(v5, v6) --[[ Line: 78 ]] --[[ Name: CantHatchCallback ]]
                    local l_Howler_0 = v5.Howler;
                    l_Howler_0.P = l_Howler_0.P + v6.P;
                    v6.P = 0;
                end, 
                CantHatchStringCallback = function(v8) --[[ Line: 82 ]] --[[ Name: CantHatchStringCallback ]]
                    local function _(v9, v10, v11, v12, v13) --[[ Line: 83 ]] --[[ Name: generateRichText ]]
                        return "<stroke color='" .. v13 .. "'><font color='rgb(" .. v10 .. "," .. v11 .. "," .. v12 .. ")'>" .. v9 .. "</font></stroke>";
                    end;
                    local v15 = "%sMust complete ";
                    for v16, v17 in ipairs(v8.PlayerData.ChristmasEvent2023.MinigamesWon:GetChildren()) do
                        if v16 ~= 1 then
                            v15 = v15 .. ", ";
                        end;
                        if v17.Value then
                            v15 = v15 .. "<stroke color='" .. "#254611" .. "'><font color='rgb(" .. 102 .. "," .. 192 .. "," .. 47 .. ")'>" .. (v17:GetAttribute("DisplayName") or v17.Name) .. "</font></stroke>";
                        else
                            v15 = v15 .. "<stroke color='" .. "#5F0000" .. "'><font color='rgb(" .. 187 .. "," .. 52 .. "," .. 57 .. ")'>" .. (v17:GetAttribute("DisplayName") or v17.Name) .. "</font></stroke>";
                        end;
                    end;
                    return v15 .. " minigames.";
                end
            }, 
            Firifeller = {
                P = 1, 
                TitleRequirement = "Winter Wonderdragon", 
                ReleaseTime = 0, 
                PreReleaseToolTip = "WEEK 2"
            }, 
            Tosknir = {
                P = 0.5, 
                CanHatchCallback = function(v18) --[[ Line: 100 ]] --[[ Name: CanHatchCallback ]]
                    return v18.PlayerData.ChristmasEvent2023.HatchAmount.Value == 0;
                end, 
                OnHatchCallback = function(v19) --[[ Line: 101 ]] --[[ Name: OnHatchCallback ]]
                    local l_HatchAmount_0 = v19.PlayerData.ChristmasEvent2023.HatchAmount;
                    l_HatchAmount_0.Value = l_HatchAmount_0.Value + 1;
                end, 
                CantHatchCallback = function(v21, v22) --[[ Line: 102 ]] --[[ Name: CantHatchCallback ]]
                    local l_Howler_1 = v21.Howler;
                    l_Howler_1.P = l_Howler_1.P + v22.P;
                    v22.P = 0;
                end
            }
        }, 
        GamepassDragons = {
            Howler = {
                P = 41
            }, 
            Skriffei = {
                P = 25
            }, 
            Avefir = {
                P = 16
            }, 
            Nadaler = {
                P = 7
            }, 
            Yulereinn = {
                P = 5
            }, 
            Hielochiim = {
                P = 3, 
                CanHatchCallback = function(v24) --[[ Line: 115 ]] --[[ Name: CanHatchCallback ]]
                    local v25 = true;
                    for _, v27 in ipairs(v24.PlayerData.ChristmasEvent2023.MinigamesWon:GetChildren()) do
                        if not v27.Value then
                            return false;
                        end;
                    end;
                    return v25;
                end, 
                OnHatchCallback = function(_) --[[ Line: 124 ]] --[[ Name: OnHatchCallback ]]

                end, 
                CantHatchCallback = function(v29, v30) --[[ Line: 125 ]] --[[ Name: CantHatchCallback ]]
                    local l_Howler_2 = v29.Howler;
                    l_Howler_2.P = l_Howler_2.P + v30.P;
                    v30.P = 0;
                end, 
                CantHatchStringCallback = function(v32) --[[ Line: 129 ]] --[[ Name: CantHatchStringCallback ]]
                    local function _(v33, v34, v35, v36, v37) --[[ Line: 130 ]] --[[ Name: generateRichText ]]
                        return "<stroke color='" .. v37 .. "'><font color='rgb(" .. v34 .. "," .. v35 .. "," .. v36 .. ")'>" .. v33 .. "</font></stroke>";
                    end;
                    local v39 = "%sMust complete ";
                    for v40, v41 in ipairs(v32.PlayerData.ChristmasEvent2023.MinigamesWon:GetChildren()) do
                        if v40 ~= 1 then
                            v39 = v39 .. ", ";
                        end;
                        if v41.Value then
                            v39 = v39 .. "<stroke color='" .. "#254611" .. "'><font color='rgb(" .. 102 .. "," .. 192 .. "," .. 47 .. ")'>" .. (v41:GetAttribute("DisplayName") or v41.Name) .. "</font></stroke>";
                        else
                            v39 = v39 .. "<stroke color='" .. "#5F0000" .. "'><font color='rgb(" .. 187 .. "," .. 52 .. "," .. 57 .. ")'>" .. (v41:GetAttribute("DisplayName") or v41.Name) .. "</font></stroke>";
                        end;
                    end;
                    return v39 .. " minigames.";
                end
            }, 
            Firifeller = {
                P = 2, 
                TitleRequirement = "Winter Wonderdragon", 
                ReleaseTime = 0, 
                PreReleaseToolTip = "WEEK 2"
            }, 
            Tosknir = {
                P = 1, 
                CanHatchCallback = function(v42) --[[ Line: 147 ]] --[[ Name: CanHatchCallback ]]
                    return v42.PlayerData.ChristmasEvent2023.HatchAmount.Value == 0;
                end, 
                OnHatchCallback = function(v43) --[[ Line: 148 ]] --[[ Name: OnHatchCallback ]]
                    local l_HatchAmount_1 = v43.PlayerData.ChristmasEvent2023.HatchAmount;
                    l_HatchAmount_1.Value = l_HatchAmount_1.Value + 1;
                end, 
                CantHatchCallback = function(v45, v46) --[[ Line: 149 ]] --[[ Name: CantHatchCallback ]]
                    local l_Howler_3 = v45.Howler;
                    l_Howler_3.P = l_Howler_3.P + v46.P;
                    v46.P = 0;
                end
            }
        }
    }, 
    WinterEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 76892439136391, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Winter Egg 2024", 
                Dragons = {
                    Skriffei = {
                        P = 51
                    }, 
                    Avefir = {
                        P = 35.5
                    }, 
                    Nadaler = {
                        P = 5
                    }, 
                    Hielochiim = {
                        P = 4
                    }, 
                    Firifeller = {
                        P = 3
                    }, 
                    Allpehourn = {
                        P = 1
                    }, 
                    Tosknir = {
                        P = 0.5
                    }
                }, 
                GamepassDragons = {
                    Skriffei = {
                        P = 40
                    }, 
                    Avefir = {
                        P = 35
                    }, 
                    Nadaler = {
                        P = 10
                    }, 
                    Hielochiim = {
                        P = 7
                    }, 
                    Firifeller = {
                        P = 5
                    }, 
                    Allpehourn = {
                        P = 2
                    }, 
                    Tosknir = {
                        P = 1
                    }
                }, 
                Elements = {
                    None = 95, 
                    ShootingStar = 5
                }, 
                CosmeticTraits = {
                    None = 95, 
                    ["Northern Lights"] = 5
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Winter Egg 2025", 
                Dragons = {
                    Skriffei = {
                        P = 46
                    }, 
                    Avefir = {
                        P = 37.5
                    }, 
                    Nadaler = {
                        P = 8
                    }, 
                    Hielochiim = {
                        P = 4
                    }, 
                    Allpehourn = {
                        P = 3
                    }, 
                    Penguitus = {
                        P = 1
                    }, 
                    Tosknir = {
                        P = 0.5
                    }
                }, 
                GamepassDragons = {
                    Skriffei = {
                        P = 40
                    }, 
                    Avefir = {
                        P = 35
                    }, 
                    Nadaler = {
                        P = 10
                    }, 
                    Hielochiim = {
                        P = 7
                    }, 
                    Allpehourn = {
                        P = 5
                    }, 
                    Penguitus = {
                        P = 2
                    }, 
                    Tosknir = {
                        P = 1
                    }
                }, 
                Elements = {
                    None = 90, 
                    ShootingStar = 5, 
                    Icicle = 5
                }, 
                CosmeticTraits = {
                    None = 90, 
                    ["Northern Lights"] = 5, 
                    Blizzard = 5
                }, 
                BoostedEvent = "EventChristmas"
            }
        }
    }, 
    WonderlandEgg = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Wonderland Egg 2024", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 114112310773176, 
        TextColor = Color3.fromRGB(7, 183, 202), 
        TextStrokeColor = Color3.fromRGB(17, 23, 96), 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Wonderland Egg 2024", 
                Dragons = {
                    Skriffei = {
                        P = 54
                    }, 
                    Avefir = {
                        P = 31.5
                    }, 
                    Yulereinn = {
                        P = 8
                    }, 
                    Firifeller = {
                        P = 3
                    }, 
                    Allpehourn = {
                        P = 2
                    }, 
                    Vyreas = {
                        P = 1
                    }, 
                    Tosknir = {
                        P = 0.5
                    }
                }, 
                GamepassDragons = {
                    Skriffei = {
                        P = 46
                    }, 
                    Avefir = {
                        P = 31
                    }, 
                    Yulereinn = {
                        P = 12
                    }, 
                    Firifeller = {
                        P = 5
                    }, 
                    Allpehourn = {
                        P = 3
                    }, 
                    Vyreas = {
                        P = 2
                    }, 
                    Tosknir = {
                        P = 1
                    }
                }, 
                Elements = {
                    None = 95, 
                    ShootingStar = 5
                }, 
                CosmeticTraits = {
                    None = 94.9, 
                    ["Northern Lights"] = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Wonderland Egg 2025", 
                Dragons = {
                    Skriffei = {
                        P = 45
                    }, 
                    Avefir = {
                        P = 31.5
                    }, 
                    Yulereinn = {
                        P = 10
                    }, 
                    Firifeller = {
                        P = 7
                    }, 
                    Allpehourn = {
                        P = 5
                    }, 
                    Polairistel = {
                        P = 1
                    }, 
                    Tosknir = {
                        P = 0.5
                    }
                }, 
                GamepassDragons = {
                    Skriffei = {
                        P = 35
                    }, 
                    Avefir = {
                        P = 28
                    }, 
                    Yulereinn = {
                        P = 15
                    }, 
                    Firifeller = {
                        P = 12
                    }, 
                    Allpehourn = {
                        P = 7
                    }, 
                    Polairistel = {
                        P = 2
                    }, 
                    Tosknir = {
                        P = 1
                    }
                }, 
                Elements = {
                    None = 95, 
                    ShootingStar = 5
                }, 
                CosmeticTraits = {
                    None = 89.9, 
                    ["Northern Lights"] = 5, 
                    ["Guiding Star"] = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }, 
                BoostedEvent = "EventChristmas"
            }
        }
    }, 
    AncientTosknirEgg = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Ancient Tosknir Egg", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 138245102772111, 
        Dragons = {
            AncientTosknir = {
                P = 100
            }
        }, 
        GamepassDragons = {
            AncientTosknir = {
                P = 100
            }
        }
    }, 
    AncientSkriffeiEgg = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Ancient Skriffei Egg", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 105506085335833, 
        Dragons = {
            ["Ancient Skriffei"] = {
                P = 100
            }
        }, 
        GamepassDragons = {
            ["Ancient Skriffei"] = {
                P = 100
            }
        }
    }, 
    IceboundEgg = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Icebound Egg", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 114390724475888, 
        Dragons = {
            Stratalix = {
                P = 0.5
            }, 
            Polairistel = {
                P = 1.5
            }, 
            Vyreas = {
                P = 5
            }, 
            Firifeller = {
                P = 10
            }, 
            Yulereinn = {
                P = 13
            }, 
            Nadaler = {
                P = 16
            }, 
            Skriffei = {
                P = 54
            }
        }, 
        GamepassDragons = {
            Stratalix = {
                P = 1
            }, 
            Polairistel = {
                P = 2.5
            }, 
            Vyreas = {
                P = 6.5
            }, 
            Firifeller = {
                P = 14
            }, 
            Yulereinn = {
                P = 16
            }, 
            Nadaler = {
                P = 20
            }, 
            Skriffei = {
                P = 40
            }
        }, 
        Elements = {
            None = 90, 
            Ribbon = 5, 
            Starlight = 5
        }, 
        CosmeticTraits = {
            None = 84.9, 
            ["Northern Lights"] = 5, 
            Chilly = 5, 
            Ribbon = 5, 
            ["[Error:Cosmetic]"] = 0.1
        }, 
        BoostedEvent = "EventChristmas"
    }, 
    SolsticeEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Solstice Egg 2020", 
        Duration = 600, 
        CantTrade = false, 
        Image = 8812061859, 
        Dragons = {
            Alrenoth = {
                P = 30
            }, 
            Krekiz = {
                P = 30
            }, 
            Zeipera = {
                P = 20
            }, 
            ["Mother Dragon"] = {
                P = 10
            }, 
            Radidon = {
                P = 10
            }
        }
    }, 
    SolsticeEgg2021 = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Solstice Egg 2021", 
        Duration = 3600, 
        Image = 8812063927, 
        CantTrade = false, 
        Dragons = {
            Numine = {
                P = 100
            }
        }
    }, 
    SolarWindsEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Solar Winds Egg", 
        Duration = 3600, 
        Image = 14449303982, 
        CantTrade = false, 
        Dragons = {
            Numine = {
                P = 64.5
            }, 
            Alrenoth = {
                P = 20
            }, 
            ["Mother Dragon"] = {
                P = 10
            }, 
            Solarizon = {
                P = 2
            }, 
            Hexalios = {
                P = 3
            }, 
            Volkumos = {
                P = 0.5
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 60
            }, 
            Alrenoth = {
                P = 20
            }, 
            ["Mother Dragon"] = {
                P = 10
            }, 
            Solarizon = {
                P = 4
            }, 
            Hexalios = {
                P = 5
            }, 
            Volkumos = {
                P = 1
            }
        }
    }, 
    SolarChaosEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Solar Chaos Egg", 
        Duration = 3600, 
        Image = 14449429362, 
        CantTrade = false, 
        Dragons = {
            Venid = {
                P = 58.5
            }, 
            Tigrilia = {
                P = 30
            }, 
            Soukeyi = {
                P = 10
            }, 
            Casirius = {
                P = 1
            }, 
            Cosmalisk = {
                P = 0.5
            }
        }, 
        GamepassDragons = {
            Venid = {
                P = 57
            }, 
            Tigrilia = {
                P = 30
            }, 
            Soukeyi = {
                P = 10
            }, 
            Casirius = {
                P = 2
            }, 
            Cosmalisk = {
                P = 1
            }
        }
    }, 
    SunEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        Image = 18773943469, 
        CantTrade = false, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Sun Egg 2024", 
                Dragons = {
                    Hexalios = {
                        P = 52
                    }, 
                    Solarizon = {
                        P = 34
                    }, 
                    Volkumos = {
                        P = 10
                    }, 
                    Casirius = {
                        P = 2
                    }, 
                    Quahtona = {
                        P = 2
                    }
                }, 
                GamepassDragons = {
                    Hexalios = {
                        P = 48
                    }, 
                    Solarizon = {
                        P = 30
                    }, 
                    Volkumos = {
                        P = 15
                    }, 
                    Casirius = {
                        P = 4
                    }, 
                    Quahtona = {
                        P = 3
                    }
                }, 
                Elements = {
                    None = 95, 
                    Gold = 5
                }, 
                CosmeticTraits = {
                    None = 95, 
                    ["Solar Rays"] = 5
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Sun Egg 2025", 
                Dragons = {
                    Venu = {
                        P = 30
                    }, 
                    Ferorex = {
                        P = 25
                    }, 
                    Hexalios = {
                        P = 20
                    }, 
                    Solarizon = {
                        P = 13
                    }, 
                    Volkumos = {
                        P = 11
                    }, 
                    Lunaesol = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Venu = {
                        P = 24
                    }, 
                    Ferorex = {
                        P = 22
                    }, 
                    Hexalios = {
                        P = 22
                    }, 
                    Solarizon = {
                        P = 18
                    }, 
                    Volkumos = {
                        P = 12
                    }, 
                    Lunaesol = {
                        P = 2
                    }
                }, 
                Elements = {
                    None = 93, 
                    Gold = 5, 
                    Messier = 2
                }, 
                CosmeticTraits = {
                    None = 90, 
                    ["Solar Rays"] = 5, 
                    ["Black Hole"] = 5
                }
            }
        }
    }, 
    SunChaosEgg = {
        TextColor = Color3.fromRGB(255, 169, 248), 
        TextStrokeColor = Color3.fromRGB(218, 57, 140), 
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 18773960566, 
        CantTrade = false, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Sun Chaos Egg 2024", 
                Dragons = {
                    Hexalios = {
                        P = 50
                    }, 
                    Solarizon = {
                        P = 33
                    }, 
                    Volkumos = {
                        P = 10
                    }, 
                    Casirius = {
                        P = 2
                    }, 
                    Quahtona = {
                        P = 2
                    }, 
                    Cosmalisk = {
                        P = 2
                    }, 
                    Quetzaloctli = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Hexalios = {
                        P = 45
                    }, 
                    Solarizon = {
                        P = 27
                    }, 
                    Volkumos = {
                        P = 15
                    }, 
                    Casirius = {
                        P = 4
                    }, 
                    Quahtona = {
                        P = 4
                    }, 
                    Cosmalisk = {
                        P = 3
                    }, 
                    Quetzaloctli = {
                        P = 2
                    }
                }, 
                Elements = {
                    None = 95, 
                    Gold = 5
                }, 
                CosmeticTraits = {
                    None = 84.9, 
                    ["Solar Rays"] = 10, 
                    ["Chaos Aura"] = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Sun Chaos Egg 2025", 
                Dragons = {
                    Dexyn = {
                        P = 28
                    }, 
                    Numine = {
                        P = 22
                    }, 
                    Casirius = {
                        P = 18
                    }, 
                    Cosmalisk = {
                        P = 16
                    }, 
                    Quahtona = {
                        P = 12
                    }, 
                    Quetzaloctli = {
                        P = 4
                    }
                }, 
                GamepassDragons = {
                    Dexyn = {
                        P = 23
                    }, 
                    Numine = {
                        P = 18
                    }, 
                    Casirius = {
                        P = 21
                    }, 
                    Cosmalisk = {
                        P = 18
                    }, 
                    Quahtona = {
                        P = 14
                    }, 
                    Quetzaloctli = {
                        P = 6
                    }
                }, 
                Elements = {
                    None = 93, 
                    Gold = 5, 
                    Messier = 2
                }, 
                CosmeticTraits = {
                    None = 90, 
                    ["Solar Rays"] = 5, 
                    ["Black Hole"] = 5
                }
            }
        }
    }, 
    BlackHoleEgg = {
        TextColor = Color3.fromRGB(0, 0, 0), 
        TextStrokeColor = Color3.fromRGB(255, 170, 0), 
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 130994969786436, 
        CantTrade = false, 
        Variants = {
            {
                Variant = "2025", 
                ForcedDisplayName = "Black Hole Egg 2025", 
                Dragons = {
                    Hexalios = {
                        P = 22
                    }, 
                    Solarizon = {
                        P = 18
                    }, 
                    Volkumos = {
                        P = 15
                    }, 
                    Quahtona = {
                        P = 12
                    }, 
                    Casirius = {
                        P = 10
                    }, 
                    Cosmalisk = {
                        P = 10
                    }, 
                    Quetzaloctli = {
                        P = 7
                    }, 
                    Lunaesol = {
                        P = 4
                    }, 
                    ["Cynphion Noire"] = {
                        P = 2
                    }
                }, 
                GamepassDragons = {
                    Hexalios = {
                        P = 11
                    }, 
                    Solarizon = {
                        P = 10
                    }, 
                    Volkumos = {
                        P = 17
                    }, 
                    Quahtona = {
                        P = 16
                    }, 
                    Casirius = {
                        P = 13
                    }, 
                    Cosmalisk = {
                        P = 13
                    }, 
                    Quetzaloctli = {
                        P = 10
                    }, 
                    Lunaesol = {
                        P = 6
                    }, 
                    ["Cynphion Noire"] = {
                        P = 4
                    }
                }, 
                Elements = {
                    None = 88, 
                    Gold = 10, 
                    Messier = 2
                }, 
                CosmeticTraits = {
                    None = 84.9, 
                    ["Black Hole"] = 5, 
                    ["Solar Rays"] = 5, 
                    ["Chaos Aura"] = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }
        }
    }, 
    EasterEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Easter Egg 2020", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 8812050737, 
        Dragons = {
            Skyrix = {
                P = 5
            }
        }
    }, 
    EasterEgg2021 = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Easter Egg 2021", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 8812052734, 
        Dragons = {
            Skyrix = {
                P = 99, 
                Default = true
            }
        }
    }, 
    EasterEgg2022 = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Easter Egg 2022", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 9235409589, 
        Dragons = {
            Aranga = {
                P = 1
            }, 
            Ayatrice = {
                P = 5
            }, 
            Skyrix = {
                DontAnnounce = true, 
                P = 94, 
                AddDefeerredPercentage = true
            }
        }, 
        GamepassDragons = {
            Aranga = {
                P = 2
            }, 
            Ayatrice = {
                P = 5
            }, 
            Skyrix = {
                DontAnnounce = true, 
                P = 93, 
                AddDefeerredPercentage = true
            }
        }
    }, 
    EasterEgg2023 = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        ForcedDisplayName = "Easter Egg 2023", 
        Duration = 3600, 
        CantTrade = false, 
        Image = 13000261949, 
        Dragons = {
            Verscervus = {
                P = 0
            }, 
            Falugeis = {
                P = 6
            }, 
            Aranga = {
                P = 1
            }, 
            Ayatrice = {
                P = 10
            }, 
            Skyrix = {
                DontAnnounce = true, 
                P = 83, 
                AddDefeerredPercentage = true
            }
        }, 
        GamepassDragons = {
            Verscervus = {
                P = 0
            }, 
            Falugeis = {
                P = 10
            }, 
            Aranga = {
                P = 2
            }, 
            Ayatrice = {
                P = 15
            }, 
            Skyrix = {
                DontAnnounce = true, 
                P = 73, 
                AddDefeerredPercentage = true
            }
        }
    }, 
    HoneyEgg = {
        ForcedDisplayName = "Honey Egg 2024", 
        Rarity = "Rare", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 16818457866, 
        Dragons = {
            Skyrix = {
                DontAnnounce = true, 
                P = 82
            }, 
            Falugeis = {
                P = 16
            }, 
            Mielebee = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Skyrix = {
                DontAnnounce = true, 
                P = 70
            }, 
            Falugeis = {
                P = 26
            }, 
            Mielebee = {
                P = 4
            }
        }
    }, 
    HoneyEgg2025 = {
        ForcedDisplayName = "Honey Egg 2025", 
        Rarity = "Rare", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 16818457866, 
        Dragons = {
            Skyrix = {
                DontAnnounce = true, 
                P = 78
            }, 
            Falugeis = {
                P = 16
            }, 
            Mielebee = {
                P = 4
            }, 
            Yggdraten = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Skyrix = {
                DontAnnounce = true, 
                P = 62
            }, 
            Falugeis = {
                P = 26
            }, 
            Mielebee = {
                P = 8
            }, 
            Yggdraten = {
                P = 4
            }
        }
    }, 
    SnailEgg = {
        Rarity = "Epic", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 16818494973, 
        Dragons = {
            Ayatrice = {
                DontAnnounce = true, 
                P = 90
            }, 
            Verscervus = {
                P = 8
            }, 
            Gaulyra = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Ayatrice = {
                DontAnnounce = true, 
                P = 83
            }, 
            Verscervus = {
                P = 13
            }, 
            Gaulyra = {
                P = 4
            }
        }
    }, 
    ArangaEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 16818499070, 
        Dragons = {
            ["Ancient Aranga"] = {
                P = 90
            }, 
            Aranga = {
                P = 10
            }
        }
    }, 
    QueenBeeEgg = {
        Rarity = "Epic", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 136806374824735, 
        Dragons = {
            Ayatrice = {
                P = 87
            }, 
            Verscervus = {
                P = 8
            }, 
            Gaulyra = {
                P = 3
            }, 
            Catruca = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Ayatrice = {
                P = 77
            }, 
            Verscervus = {
                P = 13
            }, 
            Gaulyra = {
                P = 6
            }, 
            Catruca = {
                P = 4
            }
        }, 
        CosmeticTraits = {
            None = 93, 
            ["Easter Egg Aura"] = 1, 
            ["Easter Egg Head Aura"] = 3, 
            ["Easter Egg Tail Aura"] = 3
        }, 
        Elements = {
            None = 95, 
            ThornedApple = 3, 
            Floral = 2
        }
    }, 
    QueenBeeShadowEgg = {
        Rarity = "Legendary", 
        NotSuitableForChina = true, 
        Duration = 3600, 
        CantTrade = false, 
        Image = 122982663269707, 
        Dragons = {
            Skyrix = {
                DontAnnounce = true, 
                P = 50
            }, 
            Ayatrice = {
                P = 15
            }, 
            Falugeis = {
                P = 15
            }, 
            Mielebee = {
                P = 5
            }, 
            Verscervus = {
                P = 6
            }, 
            Gaulyra = {
                P = 3
            }, 
            Yggdraten = {
                P = 3
            }, 
            Catruca = {
                P = 2
            }, 
            ["Ancient Aranga"] = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Skyrix = {
                P = 26
            }, 
            Ayatrice = {
                P = 20
            }, 
            Falugeis = {
                P = 20
            }, 
            Mielebee = {
                P = 8
            }, 
            Verscervus = {
                P = 10
            }, 
            Gaulyra = {
                P = 6
            }, 
            Yggdraten = {
                P = 4
            }, 
            Catruca = {
                P = 4
            }, 
            ["Ancient Aranga"] = {
                P = 2
            }
        }, 
        CosmeticTraits = {
            None = 86.9, 
            ["Easter Egg Aura"] = 3, 
            ["Easter Egg Head Aura"] = 5, 
            ["Easter Egg Tail Aura"] = 5, 
            ["[Error:Cosmetic]"] = 0.1
        }, 
        Elements = {
            None = 93, 
            ThornedApple = 4, 
            Floral = 3
        }
    }, 
    EggOfLove = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 8812054924, 
        CantTrade = false, 
        Dragons = {
            Fayrah = {
                P = 100
            }
        }
    }, 
    CharmedEgg = {
        Rarity = "Legendary", 
        Duration = 2700, 
        Image = 8812047866, 
        CantTrade = false, 
        Dragons = {
            Taihoa = {
                P = 80
            }, 
            Tarotta = {
                P = 15, 
                Announce = true
            }, 
            Fayrah = {
                P = 5
            }
        }
    }, 
    SweetEgg = {
        Rarity = "Legendary", 
        Duration = 2700, 
        Image = 12419660469, 
        CantTrade = false, 
        Dragons = {
            Taihoa = {
                P = 90
            }, 
            Tarotta = {
                P = 8
            }, 
            Fayrah = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Taihoa = {
                P = 80
            }, 
            Tarotta = {
                P = 16
            }, 
            Fayrah = {
                P = 4
            }
        }
    }, 
    EggOfChocolates = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 16360187779, 
        CantTrade = false, 
        Dragons = {
            Tarotta = {
                P = 73
            }, 
            Fayrah = {
                P = 25
            }, 
            Desygual = {
                P = 2
            }
        }, 
        GamepassDragons = {
            Tarotta = {
                P = 61
            }, 
            Fayrah = {
                P = 35
            }, 
            Desygual = {
                P = 4
            }
        }
    }, 
    SakuraEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 117704423016939, 
        CantTrade = false, 
        Dragons = {
            Tarotta = {
                P = 72
            }, 
            Fayrah = {
                P = 25
            }, 
            Desygual = {
                P = 2
            }, 
            Cutiepatoo = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Tarotta = {
                P = 60
            }, 
            Fayrah = {
                P = 34
            }, 
            Desygual = {
                P = 4
            }, 
            Cutiepatoo = {
                P = 2
            }
        }, 
        CosmeticTraits = {
            None = 89.9, 
            ["Blossoming Head Aura"] = 5, 
            ["Blossoming Tail Aura"] = 5, 
            ["[Error:Cosmetic]"] = 0.1
        }, 
        Elements = {
            None = 95, 
            Chocolate = 5
        }
    }, 
    Halloween = {
        Rarity = "Legendary", 
        ForcedDisplayName = "Halloween Egg 2019", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 8812056611, 
        Dragons = {
            Skelltor = {
                P = 75
            }, 
            Paukiki = {
                P = 25
            }
        }
    }, 
    SpookyEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 8812065283, 
        Dragons = {
            Skelltor = {
                P = 65
            }, 
            Paukiki = {
                P = 30
            }, 
            Dysuva = {
                P = 5
            }
        }
    }, 
    HauntedEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 8812058744, 
        Dragons = {
            Skelltor = {
                P = 60, 
                DontAnnounce = true
            }, 
            Paukiki = {
                P = 36, 
                DontAnnounce = true
            }, 
            Dysuva = {
                P = 3
            }, 
            Scrawei = {
                P = 1
            }
        }
    }, 
    ParanormalEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 11253279378, 
        Dragons = {
            Skelltor = {
                P = 54, 
                DontAnnounce = true
            }, 
            Paukiki = {
                P = 38, 
                DontAnnounce = true
            }, 
            Dysuva = {
                P = 5
            }, 
            Scrawei = {
                P = 2
            }, 
            Paranox = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Skelltor = {
                P = 51, 
                DontAnnounce = true
            }, 
            Paukiki = {
                P = 38, 
                DontAnnounce = true
            }, 
            Dysuva = {
                P = 5
            }, 
            Scrawei = {
                P = 4
            }, 
            Paranox = {
                P = 2
            }
        }
    }, 
    SpiderEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 15142728103, 
        Dragons = {
            Skelltor = {
                P = 50
            }, 
            Paukiki = {
                P = 44
            }, 
            Scrawei = {
                P = 5
            }, 
            Araneaix = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Skelltor = {
                P = 50
            }, 
            Paukiki = {
                P = 41
            }, 
            Scrawei = {
                P = 7
            }, 
            Araneaix = {
                P = 2
            }
        }
    }, 
    TombEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 15142730104, 
        Dragons = {
            Skelltor = {
                P = 50
            }, 
            Paukiki = {
                P = 42
            }, 
            Dysuva = {
                P = 5
            }, 
            Paranox = {
                P = 2
            }, 
            Goliatomb = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Skelltor = {
                P = 49
            }, 
            Paukiki = {
                P = 40
            }, 
            Dysuva = {
                P = 6
            }, 
            Paranox = {
                P = 3
            }, 
            Goliatomb = {
                P = 2
            }
        }
    }, 
    PossessedEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 117695502076318, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Possessed Egg 2024", 
                Dragons = {
                    Skelltor = {
                        P = 49
                    }, 
                    Paukiki = {
                        P = 40
                    }, 
                    Scrawei = {
                        P = 5
                    }, 
                    Araneaix = {
                        P = 3
                    }, 
                    Goliatomb = {
                        P = 2
                    }, 
                    Dratheros = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Skelltor = {
                        P = 45
                    }, 
                    Paukiki = {
                        P = 37
                    }, 
                    Scrawei = {
                        P = 8
                    }, 
                    Araneaix = {
                        P = 5
                    }, 
                    Goliatomb = {
                        P = 3
                    }, 
                    Dratheros = {
                        P = 2
                    }
                }, 
                CosmeticTraits = {
                    None = 95, 
                    ["Ghost Aura"] = 4, 
                    Headless = 1
                }, 
                Elements = {
                    None = 94, 
                    Bone = 4, 
                    Fear = 2
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Possessed Egg 2025", 
                Dragons = {
                    Skelltor = {
                        P = 40
                    }, 
                    Paukiki = {
                        P = 24.5
                    }, 
                    Paranox = {
                        P = 17
                    }, 
                    Dysuva = {
                        P = 15
                    }, 
                    Dratheros = {
                        P = 1.5
                    }, 
                    ["Nightmare Paranox"] = {
                        P = 1
                    }, 
                    Djaevelhest = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Skelltor = {
                        P = 30
                    }, 
                    Paukiki = {
                        P = 21
                    }, 
                    Paranox = {
                        P = 23
                    }, 
                    Dysuva = {
                        P = 20
                    }, 
                    Dratheros = {
                        P = 3
                    }, 
                    ["Nightmare Paranox"] = {
                        P = 2
                    }, 
                    Djaevelhest = {
                        P = 1
                    }
                }, 
                CosmeticTraits = {
                    None = 88, 
                    ["Ghost Aura"] = 5, 
                    Headless = 2, 
                    ["Bat Swarm"] = 5
                }, 
                Elements = {
                    None = 88, 
                    Bone = 5, 
                    Fear = 2, 
                    Scythe = 5
                }
            }
        }
    }, 
    LanternEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 110315710566985, 
        Dragons = {
            Skelltor = {
                P = 25
            }, 
            Paukiki = {
                P = 25
            }, 
            Paranox = {
                P = 20
            }, 
            Dysuva = {
                P = 18
            }, 
            Dratheros = {
                P = 7
            }, 
            ["Nightmare Paranox"] = {
                P = 5
            }
        }, 
        GamepassDragons = {
            Skelltor = {
                P = 22
            }, 
            Paukiki = {
                P = 21
            }, 
            Paranox = {
                P = 23
            }, 
            Dysuva = {
                P = 20
            }, 
            Dratheros = {
                P = 8
            }, 
            ["Nightmare Paranox"] = {
                P = 6
            }
        }, 
        CosmeticTraits = {
            None = 93, 
            ["Ghost Aura"] = 5, 
            Headless = 2
        }, 
        Elements = {
            None = 91, 
            Bone = 5, 
            Fear = 2, 
            Vampire = 2
        }
    }, 
    BalefireEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 132575364316224, 
        TextColor = Color3.fromRGB(7, 183, 202), 
        TextStrokeColor = Color3.fromRGB(17, 23, 96), 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Balefire Egg 2024", 
                Dragons = {
                    Skelltor = {
                        P = 49
                    }, 
                    Paukiki = {
                        P = 40
                    }, 
                    Dysuva = {
                        P = 5
                    }, 
                    Paranox = {
                        P = 3
                    }, 
                    Dratheros = {
                        P = 2
                    }, 
                    Djaevelhest = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Skelltor = {
                        P = 41
                    }, 
                    Paukiki = {
                        P = 40
                    }, 
                    Dysuva = {
                        P = 9
                    }, 
                    Paranox = {
                        P = 5
                    }, 
                    Dratheros = {
                        P = 3
                    }, 
                    Djaevelhest = {
                        P = 2
                    }
                }, 
                CosmeticTraits = {
                    None = 94.9, 
                    ["Ghost Aura"] = 4, 
                    Headless = 1, 
                    ["[Error:Cosmetic]"] = 0.1
                }, 
                Elements = {
                    None = 94, 
                    Bone = 4, 
                    Fear = 2
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Balefire Egg 2025", 
                Dragons = {
                    Skelltor = {
                        P = 35
                    }, 
                    Paukiki = {
                        P = 28
                    }, 
                    Scrawei = {
                        P = 14
                    }, 
                    Paranox = {
                        P = 10
                    }, 
                    Araneaix = {
                        P = 7
                    }, 
                    Goliatomb = {
                        P = 5
                    }, 
                    Khorgeryn = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Skelltor = {
                        P = 21
                    }, 
                    Paukiki = {
                        P = 21
                    }, 
                    Scrawei = {
                        P = 18
                    }, 
                    Paranox = {
                        P = 18
                    }, 
                    Araneaix = {
                        P = 12
                    }, 
                    Goliatomb = {
                        P = 8
                    }, 
                    Khorgeryn = {
                        P = 2
                    }
                }, 
                CosmeticTraits = {
                    None = 85, 
                    ["Ghost Aura"] = 5, 
                    Headless = 5, 
                    ["Bat Swarm"] = 5
                }, 
                Elements = {
                    None = 90, 
                    Scythe = 5, 
                    Fear = 5
                }
            }
        }
    }, 
    CursedEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 70853234527315, 
        TextColor = Color3.fromRGB(7, 183, 202), 
        TextStrokeColor = Color3.fromRGB(17, 23, 96), 
        Dragons = {
            Skelltor = {
                P = 20
            }, 
            Paukiki = {
                P = 17
            }, 
            Scrawei = {
                P = 15
            }, 
            Dysuva = {
                P = 13
            }, 
            Araneaix = {
                P = 10
            }, 
            Dratheros = {
                P = 10
            }, 
            Goliatomb = {
                P = 5
            }, 
            Djaevelhest = {
                P = 4
            }, 
            ["Nightmare Paranox"] = {
                P = 3
            }, 
            Khorgeryn = {
                P = 2
            }, 
            Cryptillow = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Skelltor = {
                P = 8
            }, 
            Paukiki = {
                P = 7
            }, 
            Scrawei = {
                P = 12
            }, 
            Dysuva = {
                P = 20
            }, 
            Araneaix = {
                P = 15
            }, 
            Dratheros = {
                P = 15
            }, 
            Goliatomb = {
                P = 8
            }, 
            Djaevelhest = {
                P = 6
            }, 
            ["Nightmare Paranox"] = {
                P = 4
            }, 
            Khorgeryn = {
                P = 3
            }, 
            Cryptillow = {
                P = 2
            }
        }, 
        CosmeticTraits = {
            None = 84.9, 
            ["Bat Swarm"] = 5, 
            Headless = 10, 
            ["[Error:Cosmetic]"] = 0.1
        }, 
        Elements = {
            None = 93, 
            Scythe = 5, 
            Nightmare = 2
        }
    }, 
    MetaverseEgg = {
        Rarity = "Epic", 
        Duration = 30, 
        NotSuitableForChina = true, 
        CantTrade = false, 
        Image = 8812060480, 
        Dragons = {
            Dummy = {
                P = 48.75
            }, 
            Saurium = {
                P = 48.75
            }
        }
    }, 
    MechaEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 9871030104, 
        Dragons = {
            Robodon = {
                P = 1
            }, 
            Radidon = {
                P = 4
            }, 
            Neroxide = {
                P = 65
            }, 
            Venid = {
                P = 30
            }
        }, 
        GamepassDragons = {
            Robodon = {
                P = 2
            }, 
            Radidon = {
                P = 6
            }, 
            Neroxide = {
                P = 62
            }, 
            Venid = {
                P = 30
            }
        }
    }, 
    LunarToxicEgg = {
        Rarity = "Epic", 
        Duration = 1800, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 9920741386, 
        Dragons = {
            Cybernid = {
                P = 0
            }, 
            Radidon = {
                P = 5
            }, 
            Neroxide = {
                P = 65
            }, 
            Venid = {
                P = 30
            }
        }
    }, 
    MechaEgg2023 = {
        ForcedDisplayName = "Mecha Egg 2023", 
        Rarity = "Epic", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 9871030104, 
        Dragons = {
            Robodon = {
                P = 0
            }, 
            Cybernid = {
                P = 4
            }, 
            Xerthos = {
                P = 0
            }, 
            Radidon = {
                P = 4
            }, 
            Neroxide = {
                P = 60
            }, 
            Venid = {
                P = 32
            }
        }, 
        GamepassDragons = {
            Robodon = {
                P = 0
            }, 
            Cybernid = {
                P = 6
            }, 
            Xerthos = {
                P = 0
            }, 
            Radidon = {
                P = 4
            }, 
            Neroxide = {
                P = 58
            }, 
            Venid = {
                P = 32
            }
        }
    }, 
    SuperchargedMechaEgg2023 = {
        DisplayName = "SuperchargedMechaEgg", 
        Rarity = "Legendary", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 13861569001, 
        Dragons = {
            Robodon = {
                P = 2
            }, 
            Cybernid = {
                P = 6
            }, 
            Xerthos = {
                P = 3
            }, 
            Radidon = {
                P = 4
            }, 
            Neroxide = {
                P = 55
            }, 
            Venid = {
                P = 30
            }
        }, 
        GamepassDragons = {
            Robodon = {
                P = 3
            }, 
            Cybernid = {
                P = 7
            }, 
            Xerthos = {
                P = 4
            }, 
            Radidon = {
                P = 4
            }, 
            Neroxide = {
                P = 52
            }, 
            Venid = {
                P = 30
            }
        }
    }, 
    CyberEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 17720433305, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Cyber Egg 2024", 
                Dragons = {
                    Mechanoxide = {
                        P = 2
                    }, 
                    Cybernid = {
                        P = 3
                    }, 
                    Radidon = {
                        P = 5
                    }, 
                    Neroxide = {
                        P = 58
                    }, 
                    Venid = {
                        P = 32
                    }
                }, 
                GamepassDragons = {
                    Mechanoxide = {
                        P = 3
                    }, 
                    Cybernid = {
                        P = 6
                    }, 
                    Radidon = {
                        P = 11
                    }, 
                    Neroxide = {
                        P = 48
                    }, 
                    Venid = {
                        P = 32
                    }
                }, 
                Elements = {
                    None = 95, 
                    Binary = 5
                }, 
                CosmeticTraits = {
                    None = 95, 
                    ["Super Computer"] = 5
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Cyber Egg 2025", 
                Dragons = {
                    Mechanoxide = {
                        P = 2
                    }, 
                    Cybernid = {
                        P = 3
                    }, 
                    Radidon = {
                        P = 5
                    }, 
                    Neroxide = {
                        P = 57
                    }, 
                    Venid = {
                        P = 32
                    }, 
                    RoborusX = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Mechanoxide = {
                        P = 3
                    }, 
                    Cybernid = {
                        P = 6
                    }, 
                    Radidon = {
                        P = 11
                    }, 
                    Neroxide = {
                        P = 46
                    }, 
                    Venid = {
                        P = 32
                    }, 
                    RoborusX = {
                        P = 2
                    }
                }, 
                Elements = {
                    None = 90, 
                    Binary = 5, 
                    Virus = 5
                }, 
                CosmeticTraits = {
                    None = 90, 
                    ["Super Computer"] = 5, 
                    Virus = 5
                }
            }
        }
    }, 
    BinaryEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 17720438270, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Binary Egg 2024", 
                Dragons = {
                    Robodon = {
                        P = 1
                    }, 
                    Xerthos = {
                        P = 1
                    }, 
                    Mechanoxide = {
                        P = 3
                    }, 
                    Cybernid = {
                        P = 5
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Neroxide = {
                        P = 48
                    }, 
                    Venid = {
                        P = 32
                    }
                }, 
                GamepassDragons = {
                    Robodon = {
                        P = 2
                    }, 
                    Xerthos = {
                        P = 2
                    }, 
                    Mechanoxide = {
                        P = 5
                    }, 
                    Cybernid = {
                        P = 7
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Neroxide = {
                        P = 44
                    }, 
                    Venid = {
                        P = 30
                    }
                }, 
                Elements = {
                    None = 90, 
                    Binary = 10
                }, 
                CosmeticTraits = {
                    None = 90, 
                    ["Super Computer"] = 10
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Binary Egg 2025", 
                Dragons = {
                    Venid = {
                        P = 32
                    }, 
                    Neroxide = {
                        P = 45
                    }, 
                    Mechanoxide = {
                        P = 3
                    }, 
                    Xerthos = {
                        P = 1
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Cybernid = {
                        P = 5
                    }, 
                    Robodon = {
                        P = 1
                    }, 
                    RoborusX = {
                        P = 2
                    }, 
                    Gundrakken = {
                        P = 1
                    }
                }, 
                GamepassDragons = {
                    Venid = {
                        P = 30
                    }, 
                    Neroxide = {
                        P = 38
                    }, 
                    Mechanoxide = {
                        P = 5
                    }, 
                    Xerthos = {
                        P = 2
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Cybernid = {
                        P = 7
                    }, 
                    Robodon = {
                        P = 2
                    }, 
                    RoborusX = {
                        P = 4
                    }, 
                    Gundrakken = {
                        P = 2
                    }
                }, 
                Elements = {
                    None = 85, 
                    Binary = 10, 
                    Virus = 5
                }, 
                CosmeticTraits = {
                    None = 84.9, 
                    ["Super Computer"] = 10, 
                    Virus = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }
        }
    }, 
    SuperchargedEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        StopWorldUnlock = true, 
        CantTrade = false, 
        Image = 17720442184, 
        Variants = {
            {
                Variant = "2024", 
                ForcedDisplayName = "Supercharged Egg 2024", 
                Dragons = {
                    Motorouk = {
                        P = 1
                    }, 
                    Xerthos = {
                        P = 4
                    }, 
                    Robodon = {
                        P = 3
                    }, 
                    Mechanoxide = {
                        P = 4
                    }, 
                    Cybernid = {
                        P = 5
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Neroxide = {
                        P = 41
                    }, 
                    Venid = {
                        P = 32
                    }
                }, 
                GamepassDragons = {
                    Motorouk = {
                        P = 3
                    }, 
                    Xerthos = {
                        P = 6
                    }, 
                    Robodon = {
                        P = 5
                    }, 
                    Mechanoxide = {
                        P = 6
                    }, 
                    Cybernid = {
                        P = 7
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Neroxide = {
                        P = 33
                    }, 
                    Venid = {
                        P = 30
                    }
                }, 
                Elements = {
                    None = 80, 
                    Binary = 10, 
                    Metal = 10
                }, 
                CosmeticTraits = {
                    None = 89.9, 
                    Supercharged = 10, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }, 
            {
                Variant = "2025", 
                ForcedDisplayName = "Supercharged Egg 2025", 
                Dragons = {
                    Motorouk = {
                        P = 2
                    }, 
                    Xerthos = {
                        P = 10
                    }, 
                    Robodon = {
                        P = 10
                    }, 
                    Mechanoxide = {
                        P = 12
                    }, 
                    Cybernid = {
                        P = 15
                    }, 
                    Radidon = {
                        P = 20
                    }, 
                    Neroxide = {
                        P = 20
                    }, 
                    RoborusX = {
                        P = 7
                    }, 
                    Gundrakken = {
                        P = 4
                    }
                }, 
                GamepassDragons = {
                    Motorouk = {
                        P = 4
                    }, 
                    Xerthos = {
                        P = 13
                    }, 
                    Robodon = {
                        P = 13
                    }, 
                    Mechanoxide = {
                        P = 16
                    }, 
                    Cybernid = {
                        P = 17
                    }, 
                    Radidon = {
                        P = 10
                    }, 
                    Neroxide = {
                        P = 10
                    }, 
                    RoborusX = {
                        P = 10
                    }, 
                    Gundrakken = {
                        P = 7
                    }
                }, 
                Elements = {
                    None = 75, 
                    Binary = 10, 
                    Metal = 10, 
                    Virus = 5
                }, 
                CosmeticTraits = {
                    None = 79.9, 
                    Supercharged = 10, 
                    ["Super Computer"] = 5, 
                    Virus = 5, 
                    ["[Error:Cosmetic]"] = 0.1
                }
            }
        }
    }, 
    SolarStarInertEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10538429599, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 99
            }, 
            Hexalios = {
                P = 0
            }, 
            Solarizon = {
                P = 0
            }
        }
    }, 
    SolarStarEggTier1 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533638372, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 97.75
            }, 
            Hexalios = {
                P = 2
            }, 
            Solarizon = {
                P = 0.25
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 97.5
            }, 
            Hexalios = {
                P = 2
            }, 
            Solarizon = {
                P = 0.5
            }
        }
    }, 
    SolarStarEggTier2 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533640009, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 96
            }, 
            Hexalios = {
                P = 3
            }, 
            Solarizon = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 95.75
            }, 
            Hexalios = {
                P = 3
            }, 
            Solarizon = {
                P = 1.25
            }
        }
    }, 
    SolarStarEggTier3 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533645113, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 93
            }, 
            Hexalios = {
                P = 4
            }, 
            Solarizon = {
                P = 3
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 92.75
            }, 
            Hexalios = {
                P = 4
            }, 
            Solarizon = {
                P = 3.25
            }
        }
    }, 
    SolarStarEggTier4 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533643857, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 89
            }, 
            Hexalios = {
                P = 5
            }, 
            Solarizon = {
                P = 6
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 88.75
            }, 
            Hexalios = {
                P = 5
            }, 
            Solarizon = {
                P = 6.25
            }
        }
    }, 
    SolarStarEggTier5 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533642319, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Numine = {
                P = 84
            }, 
            Hexalios = {
                P = 6
            }, 
            Solarizon = {
                P = 10
            }
        }, 
        GamepassDragons = {
            Numine = {
                P = 83.75
            }, 
            Hexalios = {
                P = 6
            }, 
            Solarizon = {
                P = 10.25
            }
        }
    }, 
    RedGiantInertEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10538427353, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 99
            }, 
            Hexalios = {
                P = 0
            }, 
            Volkumos = {
                P = 0
            }
        }
    }, 
    RedGiantEggTier1 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533627086, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 97.75
            }, 
            Hexalios = {
                P = 2
            }, 
            Volkumos = {
                P = 0.25
            }
        }, 
        GamepassDragons = {
            Alrenoth = {
                P = 97.5
            }, 
            Hexalios = {
                P = 2
            }, 
            Volkumos = {
                P = 0.5
            }
        }
    }, 
    RedGiantEggTier2 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533633538, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 96
            }, 
            Hexalios = {
                P = 3
            }, 
            Volkumos = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Alrenoth = {
                P = 95.75
            }, 
            Hexalios = {
                P = 3
            }, 
            Volkumos = {
                P = 1.25
            }
        }
    }, 
    RedGiantEggTier3 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533634747, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 93
            }, 
            Hexalios = {
                P = 4
            }, 
            Volkumos = {
                P = 3
            }
        }, 
        GamepassDragons = {
            Alrenoth = {
                P = 92.75
            }, 
            Hexalios = {
                P = 4
            }, 
            Volkumos = {
                P = 3.25
            }
        }
    }, 
    RedGiantEggTier4 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533636107, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 89
            }, 
            Hexalios = {
                P = 5
            }, 
            Volkumos = {
                P = 6
            }
        }, 
        GamepassDragons = {
            Alrenoth = {
                P = 88.75
            }, 
            Hexalios = {
                P = 5
            }, 
            Volkumos = {
                P = 6.25
            }
        }
    }, 
    RedGiantEggTier5 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533637070, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Alrenoth = {
                P = 84
            }, 
            Hexalios = {
                P = 6
            }, 
            Volkumos = {
                P = 10
            }
        }, 
        GamepassDragons = {
            Alrenoth = {
                P = 83.75
            }, 
            Hexalios = {
                P = 6
            }, 
            Volkumos = {
                P = 10.25
            }
        }
    }, 
    WhiteDwarfInertEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10538433403, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 99
            }, 
            Hexalios = {
                P = 0
            }, 
            Casirius = {
                P = 0
            }
        }
    }, 
    WhiteDwarfEggTier1 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533646790, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 97.75
            }, 
            Hexalios = {
                P = 2
            }, 
            Casirius = {
                P = 0.25
            }
        }, 
        GamepassDragons = {
            Zeipera = {
                P = 97.5
            }, 
            Hexalios = {
                P = 2
            }, 
            Casirius = {
                P = 0.5
            }
        }
    }, 
    WhiteDwarfEggTier2 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533648769, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 96
            }, 
            Hexalios = {
                P = 3
            }, 
            Casirius = {
                P = 1
            }
        }, 
        GamepassDragons = {
            Zeipera = {
                P = 95.75
            }, 
            Hexalios = {
                P = 3
            }, 
            Casirius = {
                P = 1.25
            }
        }
    }, 
    WhiteDwarfEggTier3 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533649831, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 93
            }, 
            Hexalios = {
                P = 4
            }, 
            Casirius = {
                P = 3
            }
        }, 
        GamepassDragons = {
            Zeipera = {
                P = 92.75
            }, 
            Hexalios = {
                P = 4
            }, 
            Casirius = {
                P = 3.25
            }
        }
    }, 
    WhiteDwarfEggTier4 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533650925, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 89
            }, 
            Hexalios = {
                P = 5
            }, 
            Casirius = {
                P = 6
            }
        }, 
        GamepassDragons = {
            Zeipera = {
                P = 88.75
            }, 
            Hexalios = {
                P = 5
            }, 
            Casirius = {
                P = 6.25
            }
        }
    }, 
    WhiteDwarfEggTier5 = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 10533652365, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Zeipera = {
                P = 84
            }, 
            Hexalios = {
                P = 6
            }, 
            Casirius = {
                P = 10
            }
        }, 
        GamepassDragons = {
            Zeipera = {
                P = 83.75
            }, 
            Hexalios = {
                P = 6
            }, 
            Casirius = {
                P = 10.25
            }
        }
    }, 
    FulongEgg = {
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 16269367715, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 0, 0), 
        Dragons = {
            Fulong = {
                P = 100
            }
        }, 
        GamepassDragons = {
            Fulong = {
                P = 100
            }
        }, 
        CosmeticTraits = {
            ["Celestial Blaze"] = 100
        }
    }, 
    ImbuedFireworksEgg = {
        Rarity = "Epic", 
        Duration = 3600, 
        Image = 127336269461884, 
        CantTrade = true, 
        Dragons = {
            Magmip = {
                P = 20
            }, 
            Venu = {
                P = 30
            }, 
            Numine = {
                P = 30
            }, 
            Bizaltidath = {
                P = 20
            }
        }, 
        GamepassDragons = {
            Magmip = {
                P = 20
            }, 
            Venu = {
                P = 30
            }, 
            Numine = {
                P = 30
            }, 
            Bizaltidath = {
                P = 20
            }
        }, 
        CosmeticTraits = {
            None = 90, 
            ["Celestial Blaze"] = 10
        }
    }, 
    LunarNewYearEgg2025 = {
        ForcedDisplayName = "Lunar New Year Egg 2025", 
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 116988548956809, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 85, 0), 
        Dragons = {
            Fulong = {
                P = 1
            }, 
            Yueshi = {
                P = 25
            }, 
            Hongliang = {
                P = 74
            }
        }, 
        GamepassDragons = {
            Fulong = {
                P = 2
            }, 
            Yueshi = {
                P = 25
            }, 
            Hongliang = {
                P = 73
            }
        }, 
        CosmeticTraits = {
            None = 75, 
            ["Celestial Blaze"] = 25
        }
    }, 
    GoldenLunarNewYearEgg2025 = {
        ForcedDisplayName = "Golden New Year Egg 2025", 
        Rarity = "Legendary", 
        Duration = 3600, 
        Image = 122072133446468, 
        CantTrade = false, 
        EventDisplayRays = Color3.fromRGB(255, 179, 0), 
        Dragons = {
            Fulong = {
                P = 2
            }, 
            Yueshi = {
                P = 45
            }, 
            Hongliang = {
                P = 53
            }
        }, 
        GamepassDragons = {
            Fulong = {
                P = 4
            }, 
            Yueshi = {
                P = 45
            }, 
            Hongliang = {
                P = 51
            }
        }, 
        CosmeticTraits = {
            None = 65, 
            ["Golden Shimmer"] = 10, 
            ["Celestial Blaze"] = 25
        }
    }, 
    ClassicEgg = {
        Rarity = "Epic", 
        Duration = 1200, 
        Image = 17485622537, 
        CantTrade = false, 
        Dragons = {
            Enkylous = {
                P = 9
            }, 
            Alrenoth = {
                P = 9
            }, 
            Venu = {
                P = 9
            }, 
            Numine = {
                P = 9
            }, 
            Dexyn = {
                P = 10
            }, 
            Sylva = {
                P = 10
            }, 
            Krekiz = {
                P = 10
            }, 
            Geliklen = {
                P = 9
            }, 
            Amphyll = {
                P = 10
            }, 
            Tigrilia = {
                P = 10
            }, 
            Aethereus = {
                P = 5
            }
        }, 
        GamepassDragons = {
            Enkylous = {
                P = 9
            }, 
            Alrenoth = {
                P = 9
            }, 
            Venu = {
                P = 9
            }, 
            Numine = {
                P = 9
            }, 
            Dexyn = {
                P = 9
            }, 
            Sylva = {
                P = 9
            }, 
            Krekiz = {
                P = 9
            }, 
            Geliklen = {
                P = 9
            }, 
            Amphyll = {
                P = 9
            }, 
            Tigrilia = {
                P = 9
            }, 
            Aethereus = {
                P = 10
            }
        }
    }
};