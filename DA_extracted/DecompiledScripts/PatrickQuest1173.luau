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
local v13 = l_Sonar_0(v11.Get("FarmablePlants"));
local function v25(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), v13 (copy), v5 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Patrick");
    end;
    local v17 = typeof(v14) == "number" and v14 or v16.Quest.Seed.Value;
    local v18 = {};
    local v19 = Random.new(v17);
    local v20 = {};
    for _, v22 in v13 do
        table.insert(v20, v22.Resource);
    end;
    table.sort(v20, function(v23, v24) --[[ Line: 36 ]]
        return #v23 < #v24;
    end);
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.Crop1 = v20[v19:NextInteger(1, #v20)];
    v18.Crop2 = v20[v19:NextInteger(1, #v20)];
    v18.NumberCrop1 = v19:NextInteger(30, 60);
    v18.NumberCrop2 = v19:NextInteger(30, 60);
    v18.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Target = "HarvestCrop_" .. v18.Crop1, 
                    Amount = v18.NumberCrop1, 
                    CropName = v5.GetPluralOfName(v18.Crop1)
                }
            }, 
            [2] = {
                Task = {
                    Target = "HarvestCrop_" .. v18.Crop2, 
                    Amount = v18.NumberCrop2, 
                    CropName = v5.GetPluralOfName(v18.Crop2)
                }
            }, 
            [3] = {
                Task = {
                    RequiredItemsToGive = {
                        {
                            Item = v18.Crop1, 
                            Amount = v18.NumberCrop1
                        }, 
                        {
                            Item = v18.Crop2, 
                            Amount = v18.NumberCrop2
                        }
                    }
                }
            }
        }
    };
    return v18;
end;
local function v28(v26) --[[ Line: 84 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v26, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
return {
    ForcedDisplayName = "Fields of Fortune", 
    Unrepeatable = true, 
    LayoutOrder = 10, 
    QuestVersion = 1, 
    Reward = "Coins", 
    QuestTokens = 1, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://120801069901866", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Balthazar.json", 
    Chapters = {
        [1] = {
            Title = "Patrick", 
            JournalEntry = string.format("%s has tasked me with harvesting crops for him!", "Patrick"), 
            Tasks = {
                [1] = {
                    Title = function(v29, _) --[[ Line: 116 ]] --[[ Name: Title ]]
                        return string.format("Harvest %s %s from your farm plot!", v29.Task.Amount, v29.Task.CropName);
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "HarvestCrop_", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = function(v31, _) --[[ Line: 126 ]] --[[ Name: Title ]]
                        return string.format("Harvest %s %s from your farm plot!", v31.Task.Amount, v31.Task.CropName);
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "HarvestCrop_", 
                        Amount = 1
                    }
                }, 
                [3] = {
                    Title = string.format("Return to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 137 ]] --[[ Name: Hint ]]
                        -- upvalues: v28 (copy), v12 (copy)
                        return v28(string.format("%s is in Undercity World", "Patrick")) or {
                            Notification = string.format("Talk to %s in the Heroes League", "Patrick"), 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-1737.9930419921875, 337.2640075683594, -669.2509765625, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = string.format("DynamicNPCQuestReturn_%s", "Patrick"), 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v25
};