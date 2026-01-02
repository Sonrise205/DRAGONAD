local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local _ = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("TreasureChestsService");
local _ = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("FormatNumber");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Constants");
local l_Food_0 = l_Sonar_0(v11.Get("Items")).Food;
local function v27(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), l_Food_0 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Valeria");
    end;
    local v17 = typeof(v14) == "number" and v14 or v16.Quest.Seed.Value;
    local v18 = {};
    local v19 = Random.new(v17);
    local v20 = {};
    for v21, v22 in pairs(l_Food_0) do
        if v22.FoodSacrificeValue then
            table.insert(v20, v21);
        end;
    end;
    table.sort(v20, function(v23, v24) --[[ Line: 37 ]]
        return #v23 < #v24;
    end);
    for v25 = 1, 3 do
        local v26 = v19:NextInteger(1, #v20);
        v18["Item" .. v25] = v20[v26];
        table.remove(v20, v26);
    end;
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.NumberItem1 = 30;
    v18.NumberItem2 = 50;
    v18.NumberItem3 = 80;
    v18.TaskAdjustments = {
        [1] = {
            [2] = {
                Task = {
                    Target = "DonateFoodSacrificer_" .. v18.Item1, 
                    Amount = v18.NumberItem1
                }
            }, 
            [3] = {
                Task = {
                    Target = "DonateFoodSacrificer_" .. v18.Item2, 
                    Amount = v18.NumberItem2
                }
            }, 
            [4] = {
                Task = {
                    Target = "DonateFoodSacrificer_" .. v18.Item3, 
                    Amount = v18.NumberItem3
                }
            }
        }
    };
    return v18;
end;
local function v31(v28, v29) --[[ Line: 80 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == v29 then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v28, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v34(v32) --[[ Line: 94 ]] --[[ Name: getItemDisplayName ]]
    -- upvalues: v6 (copy), v5 (copy)
    local v33 = v6.GetObjectFromName(v32);
    return v5.GetDisplayName(v32, v33);
end;
return {
    ForcedDisplayName = "Shadow's Offering", 
    Unrepeatable = true, 
    LayoutOrder = 10, 
    QuestVersion = 1337, 
    Reward = "Coins", 
    QuestTokens = 1, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://88229233955362", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Balthazar.json", 
    Chapters = {
        [1] = {
            Title = "Valeria", 
            JournalEntry = string.format("%s has tasked me with sacrificing food to the Shadow Altar in Prehistoric World!", "Valeria"), 
            Tasks = {
                [1] = {
                    Title = "Travel to the Shadow Altar in Prehistoric World", 
                    Task = {
                        Type = "AreaTrigger", 
                        Target = "FoodSacrificer", 
                        HideOnTaskCompletion = true, 
                        HideWhenCantInteract = true, 
                        CanInteract = function(_, _, _, _, _) --[[ Line: 121 ]] --[[ Name: CanInteract ]]
                            return true;
                        end, 
                        OnInteract = function(_, _, _, _, _) --[[ Line: 124 ]] --[[ Name: OnInteract ]]
                            return true;
                        end
                    }, 
                    Hint = function(_, _, _, _) --[[ Line: 128 ]] --[[ Name: Hint ]]
                        -- upvalues: v31 (copy)
                        return v31("Head to Prehistoric World", "Prehistoric") or {
                            Notification = "Head to the Shadow Altar", 
                            PointToPosition = {
                                Target = Vector3.new(-503.2869873046875, 157.13699340820312, -628.5570068359375, 0), 
                                Distance = 100
                            }
                        };
                    end
                }, 
                [2] = {
                    Title = function(v49, v50) --[[ Line: 139 ]] --[[ Name: Title ]]
                        -- upvalues: v34 (copy)
                        return string.format("Donate %s %s to the Shadow Altar", v49.Task.Amount, v34(v50.Variation.Item1));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DonateFoodSacrificer_", 
                        Amount = 1
                    }
                }, 
                [3] = {
                    Title = function(v51, v52) --[[ Line: 149 ]] --[[ Name: Title ]]
                        -- upvalues: v34 (copy)
                        return string.format("Donate %s %s to the Shadow Altar", v51.Task.Amount, v34(v52.Variation.Item2));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DonateFoodSacrificer_", 
                        Amount = 1
                    }
                }, 
                [4] = {
                    Title = function(v53, v54) --[[ Line: 159 ]] --[[ Name: Title ]]
                        -- upvalues: v34 (copy)
                        return string.format("Donate %s %s to the Shadow Altar", v53.Task.Amount, v34(v54.Variation.Item3));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DonateFoodSacrificer_", 
                        Amount = 1
                    }
                }, 
                [5] = {
                    Title = string.format("Return to %s", "Valeria"), 
                    Hint = function(_, _, _, _) --[[ Line: 170 ]] --[[ Name: Hint ]]
                        -- upvalues: v31 (copy), v12 (copy)
                        return v31(string.format("%s is in Undercity World", "Valeria"), "Undercity") or {
                            Notification = string.format("Talk to %s in the Heroes League", "Valeria"), 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-1737.9930419921875, 337.2640075683594, -669.2509765625, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = string.format("DynamicNPCQuestReturn_%s", "Valeria"), 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v27
};