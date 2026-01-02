local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DataUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("MathUtils");
local v8 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Table");
local v10 = l_Sonar_0("TimeSeedClass");
local v11 = l_Sonar_0("WeightedProbability");
local v12 = l_Sonar_0("WorldService");
local v13 = l_Sonar_0(v8.Get("Worlds"));
local v14 = l_Sonar_0("Constants");
local v15 = v12.GetWorldName();
local v16 = {
    {
        Name = "BronzeChest", 
        MissionObject = "Bronze", 
        P = 68, 
        OpenSound = "OpenBronze", 
        Health = 10, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 2, 
            Max = 3
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "RevivalHeart", 
                Amount = {
                    Min = 5, 
                    Max = 10
                }, 
                P = 15
            }, 
            {
                Name = "Bandages", 
                Amount = {
                    Min = 10, 
                    Max = 20
                }, 
                P = 15
            }, 
            {
                Name = "PrimaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SecondaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "TertiaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "PrimaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SecondaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "TertiaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "WorldEgg", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 4
            }, 
            {
                Name = "Meat", 
                Amount = {
                    Min = 20, 
                    Max = 50
                }, 
                P = 15
            }, 
            {
                Name = "Bacon", 
                Amount = {
                    Min = 20, 
                    Max = 40
                }, 
                P = 13
            }, 
            {
                Name = "GenderPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "BasicElementalPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 5
            }, 
            {
                Name = "BasicPersonalityPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 4
            }, 
            {
                Name = "MaterialOrderPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 4
            }, 
            {
                Name = "ColorOrderPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 4
            }
        }, 
        Items2 = {
            {
                Name = "Coins", 
                WorldBlacklist = "Shinrin", 
                Amount = {
                    Min = 500, 
                    Max = 2000
                }, 
                P = 1
            }, 
            {
                Name = "ShinrinToken", 
                World = "Shinrin", 
                Amount = {
                    Min = 10, 
                    Max = 10
                }, 
                P = 1
            }
        }
    }, 
    {
        Name = "SilverChest", 
        MissionObject = "Silver", 
        P = 30, 
        OpenSound = "OpenSilver", 
        Health = 15, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 2, 
            Max = 3
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "GoldenRevivalHeart", 
                Amount = {
                    Min = 5, 
                    Max = 10
                }, 
                P = 21
            }, 
            {
                Name = "MagicalBandages", 
                Amount = {
                    Min = 10, 
                    Max = 20
                }, 
                P = 21
            }, 
            {
                Name = "PrimaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "SecondaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "TertiaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "PrimaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "SecondaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "TertiaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "AlchemyBottles", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 2
            }, 
            {
                Name = "AlchemyElixir", 
                Amount = {
                    Min = 15, 
                    Max = 30
                }, 
                P = 5
            }, 
            {
                Name = "WorldEgg", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 7
            }, 
            {
                Name = "ElementalPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "PersonalityPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SeasonPotionSet1", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SeasonPotionSet2", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "MutationPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "MutationCurePotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "GenderPotion", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 4
            }
        }, 
        Items2 = {
            {
                Name = "Coins", 
                WorldBlacklist = "Shinrin", 
                Amount = {
                    Min = 2000, 
                    Max = 5000
                }, 
                P = 1
            }, 
            {
                Name = "ShinrinToken", 
                World = "Shinrin", 
                Amount = {
                    Min = 20, 
                    Max = 20
                }, 
                P = 1
            }
        }
    }, 
    {
        Name = "GoldChest", 
        MissionObject = "Gold", 
        P = 2, 
        OpenSound = "OpenGold", 
        Health = 20, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 3, 
            Max = 4
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "DragonRevivalHeart", 
                Amount = {
                    Min = 5, 
                    Max = 15
                }, 
                P = 14
            }, 
            {
                Name = "DragonscaleBandages", 
                Amount = {
                    Min = 10, 
                    Max = 25
                }, 
                P = 14
            }, 
            {
                Name = "AlchemyBottles", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 8
            }, 
            {
                Name = "AlchemyElixir", 
                Amount = {
                    Min = 30, 
                    Max = 100
                }, 
                P = 12
            }, 
            {
                Name = "ElementalPotion", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 10
            }, 
            {
                Name = "PersonalityPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 10
            }, 
            {
                Name = "SeasonPotionSet1", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 10
            }, 
            {
                Name = "SeasonPotionSet2", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 10
            }, 
            {
                Name = "MutationPotion", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 10
            }, 
            {
                Name = "MutationCurePotion", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 2
            }
        }, 
        Items2 = {
            {
                Name = "Coins", 
                WorldBlacklist = "Shinrin", 
                ItemType = "Currency", 
                Amount = {
                    Min = 10000, 
                    Max = 15000
                }, 
                P = 1
            }, 
            {
                Name = "ShinrinToken", 
                World = "Shinrin", 
                Amount = {
                    Min = 30, 
                    Max = 30
                }, 
                P = 1
            }
        }
    }, 
    {
        Name = "GoldItemChest", 
        P = 0, 
        OpenSound = "OpenGold", 
        Health = 20, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 0, 
            Max = 0
        }, 
        Items1 = {
            {
                Name = "CommonToken", 
                Amount = {
                    Min = 3, 
                    Max = 3
                }, 
                P = 17
            }, 
            {
                Name = "AlchemyBottles", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 16
            }, 
            {
                Name = "GrowthPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 10
            }, 
            {
                Name = "ElementalPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 10
            }, 
            {
                Name = "MutationPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 10
            }, 
            {
                Name = "PersonalityPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 15
            }, 
            {
                Name = "IncubatorToken", 
                Amount = {
                    Min = 2, 
                    Max = 2
                }, 
                P = 20
            }, 
            {
                Name = "DragonflightToken", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 2
            }
        }, 
        Items2 = {}
    }
};
local v37 = {
    {
        EventChest = true, 
        Name = "ValentinesChest", 
        MissionObject = "Valentines", 
        P = 0, 
        OpenSound = "OpenSilver", 
        Health = 15, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 0, 
            Max = 0
        }, 
        Items1 = {
            {
                Name = "ValentinesChocolateBox", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }
        }, 
        Items2 = {}
    }, 
    {
        EventChest = true, 
        Name = "PotOGold", 
        MissionObject = "St.PatricksDay", 
        P = 0, 
        OpenSound = "OpenGold", 
        Health = 15, 
        OpenAnimation = "rbxassetid://16671455121", 
        NumberOfItems1 = {
            Min = 2, 
            Max = 3
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "GoldenRevivalHeart", 
                Amount = {
                    Min = 5, 
                    Max = 10
                }, 
                P = 21
            }, 
            {
                Name = "MagicalBandages", 
                Amount = {
                    Min = 10, 
                    Max = 20
                }, 
                P = 21
            }, 
            {
                Name = "PrimaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "SecondaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "TertiaryPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "PrimaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "SecondaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "TertiaryMaterialPotion", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 4
            }, 
            {
                Name = "AlchemyBottles", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 2
            }, 
            {
                Name = "AlchemyElixir", 
                Amount = {
                    Min = 25, 
                    Max = 50
                }, 
                P = 5
            }, 
            {
                Name = "WorldEgg", 
                Amount = {
                    Min = 1, 
                    Max = 3
                }, 
                P = 7
            }, 
            {
                Name = "ElementalPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "PersonalityPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SeasonPotionSet1", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "SeasonPotionSet2", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "MutationPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "MutationCurePotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 3
            }, 
            {
                Name = "GenderPotion", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 4
            }
        }, 
        Items2 = {
            {
                Name = "Coins", 
                Amount = {
                    Min = 1000, 
                    Max = 2000
                }, 
                P = 1
            }
        }, 
        Key = "PotOGoldKey", 
        HandleOpenModelEffects = function(v17, v18, v19) --[[ Line: 520 ]] --[[ Name: HandleOpenModelEffects ]]
            -- upvalues: v7 (copy), l_TweenService_0 (copy)
            local l_Beam_0 = v18:WaitForChild("Coins"):WaitForChild("Beam");
            local l_Lid_0 = v18:WaitForChild("Lid");
            if v19.Value then
                local v22 = {
                    [0] = 1, 
                    [0.1] = 0, 
                    [0.396] = 0.0695, 
                    [0.612] = 0.26, 
                    [0.693] = 0.531, 
                    [0.817] = 0.822, 
                    [1] = 1
                };
                local function v29(v23) --[[ Line: 534 ]] --[[ Name: generateNumberSequence ]]
                    -- upvalues: v22 (copy), v7 (ref)
                    local v24 = {};
                    for v25, v26 in pairs(v22) do
                        table.insert(v24, NumberSequenceKeypoint.new(v25, v7.lerp(1, v26, v23)));
                    end;
                    table.sort(v24, function(v27, v28) --[[ Line: 539 ]]
                        return v27.Time < v28.Time;
                    end);
                    return NumberSequence.new(v24);
                end;
                if v17 then
                    l_Beam_0.Transparency = v19.Value and v29(1) or NumberSequence.new(1);
                else
                    l_Beam_0.Transparency = NumberSequence.new(1);
                    local l_NumberValue_0 = Instance.new("NumberValue");
                    l_NumberValue_0.Value = 0;
                    local v31 = nil;
                    do
                        local l_l_NumberValue_0_0, l_v31_0 = l_NumberValue_0, v31;
                        l_v31_0 = l_l_NumberValue_0_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 552 ]]
                            -- upvalues: l_Beam_0 (copy), v29 (copy), l_l_NumberValue_0_0 (ref)
                            l_Beam_0.Transparency = v29(l_l_NumberValue_0_0.Value);
                        end);
                        l_TweenService_0:Create(l_l_NumberValue_0_0, TweenInfo.new(1), {
                            Value = 1
                        }):Play();
                        task.delay(1.1, function() --[[ Line: 556 ]]
                            -- upvalues: l_v31_0 (ref), l_l_NumberValue_0_0 (ref)
                            l_v31_0:Disconnect();
                            l_v31_0 = nil;
                            l_l_NumberValue_0_0:Destroy();
                            l_l_NumberValue_0_0 = nil;
                        end);
                    end;
                end;
            end;
            l_Beam_0.Enabled = v19.Value;
            l_TweenService_0:Create(l_Lid_0, TweenInfo.new(0.05), {
                Transparency = v19.Value and 1 or 0
            }):Play();
        end, 
        PlayUnlockEffect = function(v34, v35) --[[ Line: 567 ]] --[[ Name: PlayUnlockEffect ]]
            -- upvalues: l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy)
            local v36 = l_ReplicatedStorage_0.Assets.Events.StPatricks.StPatricksKey:Clone();
            if v35 and v35.PrimaryPart then
                v36.CFrame = CFrame.lookAt(v35.PrimaryPart.Position + Vector3.new(0, 4, 0, 0), v34.KeyPos1.WorldPosition);
            else
                v36.CFrame = v34.KeyPos1.WorldCFrame;
            end;
            v36.Transparency = 1;
            v36.Parent = workspace;
            l_TweenService_0:Create(v36, TweenInfo.new(0.1), {
                Transparency = 0
            }):Play();
            task.wait(0.1);
            l_TweenService_0:Create(v36, TweenInfo.new(0.5), {
                CFrame = v34.KeyPos1.WorldCFrame
            }):Play();
            task.wait(0.5);
            l_TweenService_0:Create(v36, TweenInfo.new(0.5), {
                CFrame = v34.KeyPos2.WorldCFrame
            }):Play();
            task.wait(0.5);
            l_TweenService_0:Create(v36, TweenInfo.new(0.25), {
                CFrame = v34.KeyPos3.WorldCFrame
            }):Play();
            task.wait(0.25);
            l_TweenService_0:Create(v36, TweenInfo.new(0.1), {
                Transparency = 1
            }):Play();
            task.wait(0.1);
            v36:Destroy();
        end
    }, 
    {
        EventChest = true, 
        Name = "EasterChest", 
        MissionObject = "EasterChest", 
        P = 0, 
        OpenSound = "OpenSilver", 
        Health = 20, 
        OpenAnimation = "rbxassetid://15452656070", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "HoneyPots", 
                Amount = {
                    Min = 20, 
                    Max = 30
                }, 
                P = 1
            }
        }, 
        Items2 = {
            {
                Name = "DeerPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "HoneyPots", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 0.5
            }, 
            {
                Name = "ChewyPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "SpringPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "PastelPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "EasterPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "ChocolateThemePotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 0.5
            }, 
            {
                Name = "GummyThemePotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 0.5
            }
        }
    }, 
    {
        EventChest = true, 
        Name = "PuzzleChest", 
        MissionObject = "PuzzleChest", 
        P = 0, 
        OpenSound = "OpenGold", 
        Health = 20, 
        OpenAnimation = "rbxassetid://15452658153", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "HoneyPots", 
                Amount = {
                    Min = 75, 
                    Max = 150
                }, 
                P = 1
            }
        }, 
        Items2 = {
            {
                Name = "HoneyEgg2025", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }
        }
    }, 
    {
        EventChest = true, 
        Name = "SpookyChest", 
        MissionObject = "SpookyChest", 
        P = 0, 
        OpenSound = "OpenSilver", 
        Health = 20, 
        OpenAnimation = "rbxassetid://15452652926", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "HalloweenCandy", 
                Amount = {
                    Min = 10, 
                    Max = 50
                }, 
                P = 1
            }
        }, 
        Items2 = {
            {
                Name = "HalloweenCandy", 
                Amount = {
                    Min = 5, 
                    Max = 10
                }, 
                P = 75
            }, 
            {
                Name = "PossessedEgg", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 25
            }
        }
    }, 
    {
        EventChest = true, 
        Name = "WinterChest", 
        MissionObject = "WinterChest", 
        P = 0, 
        OpenSound = "OpenSilver", 
        Health = 45, 
        OpenAnimation = "rbxassetid://15452652926", 
        NumberOfItems1 = {
            Min = 1, 
            Max = 1
        }, 
        NumberOfItems2 = {
            Min = 1, 
            Max = 1
        }, 
        Items1 = {
            {
                Name = "Snowflakes", 
                Amount = {
                    Min = 8, 
                    Max = 15
                }, 
                P = 1
            }
        }, 
        Items2 = {
            {
                Name = "Snowflakes", 
                Amount = {
                    Min = 3, 
                    Max = 5
                }, 
                P = 9
            }, 
            {
                Name = "WinterEgg", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }
        }
    }
};
local v38 = v11.getWeightedItems(v16);
local v39 = v11.getWeightedItems(v37);
local v40 = v13[v15].WorldEggName or nil;
v0.GetTreasureChestDataFromName = function(v41) --[[ Line: 745 ]] --[[ Name: GetTreasureChestDataFromName ]]
    -- upvalues: v16 (copy), v37 (copy)
    for _, v43 in ipairs(v16) do
        if v43.Name == v41 then
            return v43;
        end;
    end;
    for _, v45 in ipairs(v37) do
        if v45.Name == v41 then
            return v45;
        end;
    end;
end;
v0.GetSeedForWorld = function(v46) --[[ Line: 759 ]] --[[ Name: GetSeedForWorld ]]
    return v46.Value + v46.Parent.Parent.TreasureChestsSeedAdjustments[v46.Name].Value;
end;
v0.GetChestDataForChestValue = function(v47, v48) --[[ Line: 764 ]] --[[ Name: GetChestDataForChestValue ]]
    -- upvalues: v0 (copy), v39 (copy), v38 (copy), v37 (copy), v16 (copy)
    if v48:GetAttribute(v0.ForceTreasureChestTag) then
        return v0.GetTreasureChestDataFromName(v48:GetAttribute(v0.ForceTreasureChestTag));
    else
        local v49 = tonumber(v48.Name);
        local v50 = v48.Parent.Parent.Name == "EventTreasureChests";
        local v51 = Random.new(v47);
        local v52 = v50 and v39 or v38;
        for v53 = 1, v49 do
            local v54 = v51:NextInteger(1, #v52);
            if v53 == v49 then
                if v50 then
                    return v37[v52[v54]];
                else
                    return v16[v52[v54]];
                end;
            end;
        end;
        return;
    end;
end;
v0.GetChestPosition = function(v55, v56, v57, v58) --[[ Line: 789 ]] --[[ Name: GetChestPosition ]]
    -- upvalues: v0 (copy)
    if v58:GetAttribute(v0.EventTreasureChestForceSpawnTag) then
        return v58:GetAttribute(v0.EventTreasureChestForceSpawnTag);
    else
        local v59 = {};
        local v60 = Random.new(v55);
        for v61 = 1, v56 do
            local v62 = nil;
            repeat
                v62 = v60:NextInteger(1, v57);
                if v59[v62] then
                    v62 = nil;
                end;
            until v62;
            v59[v62] = true;
            if v61 == v56 then
                return v62;
            end;
        end;
        return;
    end;
end;
local function v66(_, v64, _) --[[ Line: 817 ]] --[[ Name: onSeedChanged ]]
    if v64 then
        return;
    else
        return;
    end;
end;
local function v71(v67) --[[ Line: 824 ]] --[[ Name: setItemTypes ]]
    -- upvalues: v15 (copy), v40 (copy), v6 (copy)
    for v68, v69 in ipairs(v67) do
        if v69.World and v69.World ~= v15 then
            v67[v68] = nil;
        elseif v69.WorldBlacklist and v69.WorldBlacklist == v15 then
            v67[v68] = nil;
        else
            if v69.Name == "WorldEgg" then
                v69.Name = v40 or v69.Name;
            end;
            local v70 = v6.GetObjectFromName(v69.Name);
            if v70 then
                v69.ItemType = v70.ItemType;
            end;
        end;
    end;
end;
v0.GetDropsFromChestData = function(v72, v73) --[[ Line: 848 ]] --[[ Name: GetDropsFromChestData ]]
    -- upvalues: v6 (copy)
    local l_ItemWeightedDrops1_0 = v72.ItemWeightedDrops1;
    local l_ItemWeightedDrops2_0 = v72.ItemWeightedDrops2;
    local v76 = Random.new();
    local v77 = v76:NextInteger(v72.NumberOfItems1.Min, v72.NumberOfItems1.Max);
    local v78 = v76:NextInteger(v72.NumberOfItems2.Min, v72.NumberOfItems2.Max);
    for _ = 1, v77 do
        local v80 = v72.Items1[l_ItemWeightedDrops1_0[v76:NextInteger(1, #l_ItemWeightedDrops1_0)]];
        local l_Name_0 = v80.Name;
        local v82 = v6.GetItemFromName(l_Name_0);
        v73[#v73 + 1] = {
            ItemType = v80.ItemType or v82.ItemType, 
            Name = l_Name_0, 
            Amount = v76:NextInteger(v80.Amount.Min, v80.Amount.Max)
        };
    end;
    for _ = 1, v78 do
        local v84 = v72.Items2[l_ItemWeightedDrops2_0[v76:NextInteger(1, #l_ItemWeightedDrops2_0)]];
        local l_Name_1 = v84.Name;
        local v86 = v6.GetItemFromName(l_Name_1);
        v73[#v73 + 1] = {
            ItemType = v84.ItemType or v86.ItemType, 
            Name = l_Name_1, 
            Amount = v76:NextInteger(v84.Amount.Min, v84.Amount.Max)
        };
    end;
end;
local function v92(v87, v88) --[[ Line: 879 ]] --[[ Name: resetWorldInt ]]
    -- upvalues: v0 (copy), l_Sonar_0 (copy)
    for _, v90 in ipairs(v87:GetChildren()) do
        if not v90:GetAttribute(v0.PreventRespawnTag) then
            if v88 then
                l_Sonar_0("DiscoverIndicatorManager").RemoveDiscoveredForObject(v88, "TreasureChest", v90);
            end;
            v90.Value = false;
            local l_Locked_0 = v90:FindFirstChild("Locked");
            if l_Locked_0 then
                l_Locked_0.Value = true;
            end;
        end;
    end;
end;
v0.ResetTreasureChests = function(v93, v94, v95) --[[ Line: 898 ]] --[[ Name: ResetTreasureChests ]]
    -- upvalues: v13 (copy), v0 (copy), v92 (copy)
    local l_TreasureChests_0 = v93.PlayerData.TreasureChests;
    local l_EventTreasureChests_0 = v93.PlayerData.EventTreasureChests;
    local l_l_TreasureChests_0_FirstChild_0 = l_TreasureChests_0:FindFirstChild(v94);
    local l_l_EventTreasureChests_0_FirstChild_0 = l_EventTreasureChests_0:FindFirstChild(v94);
    local v100 = v13[v94] and v13[v94].Index or 0;
    local v101 = v0.DailyTimer.CurrentSeed + v93.Player.UserId + v100;
    if l_l_EventTreasureChests_0_FirstChild_0 then
        v92(l_l_EventTreasureChests_0_FirstChild_0, v93);
        l_l_EventTreasureChests_0_FirstChild_0.Value = v101;
    end;
    v92(l_l_TreasureChests_0_FirstChild_0, v93);
    v93.PlayerData.TreasureChestsSeedAdjustments[v94].Value = v95 and Random.new():NextInteger(-9999, 9999) or 0;
    l_l_TreasureChests_0_FirstChild_0.Value = v101;
end;
for _, v103 in ipairs(v16) do
    v71(v103.Items1);
    v71(v103.Items2);
    v103.ItemWeightedDrops1 = v11.getWeightedItems(v103.Items1);
    v103.ItemWeightedDrops2 = v11.getWeightedItems(v103.Items2);
end;
for _, v105 in ipairs(v37) do
    v71(v105.Items1);
    v71(v105.Items2);
    v105.ItemWeightedDrops1 = v11.getWeightedItems(v105.Items1);
    v105.ItemWeightedDrops2 = v11.getWeightedItems(v105.Items2);
end;
v0.WeightedTreasureChests = v38;
v0.setItemTypes = v71;
v0.Chests = v16;
v0.EventChests = v37;
v0.TreasureChestTag = "TreasureChestPosition";
v0.EventTreasureChestForceSpawnTag = "ForceEventTreasureSpawn";
v0.ForceTreasureChestTag = "ForceTreasureChest";
v0.PreventRespawnTag = "PreventRespawn";
v0.DailyTimer = v10.new({
    Start = v14.TimeSyncStart, 
    Duration = 86400, 
    OnSeedChanged = v66
});
if v5.DataTemplate then
    for _, v107 in v5.DataTemplate.TreasureChests:GetChildren() do
        local l_IntValue_0 = Instance.new("IntValue");
        l_IntValue_0.Name = v107.Name;
        l_IntValue_0.Parent = v5.DataTemplate.TreasureChestsSeedAdjustments;
    end;
end;
return v0;