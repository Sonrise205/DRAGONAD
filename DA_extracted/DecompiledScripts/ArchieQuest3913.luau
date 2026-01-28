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
local _ = l_Sonar_0(v11.Get("Mobs"));
local v14 = l_Sonar_0(v11.Get("Nodes"));
local function v30(v15) --[[ Line: 24 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), v14 (copy)
    local v16 = l_Sonar_0("DynamicNPCService");
    local v17 = false;
    if typeof(v15) ~= "number" then
        v17 = v16.GetNPCDataFolder(v15.PlayerWrapper, v15.QuestData.NPC or "Archie");
    end;
    local v18 = typeof(v15) == "number" and v15 or v17.Quest.Seed.Value;
    local v19 = {};
    local v20 = Random.new(v18);
    local v21 = {
        "Lobby", 
        "Grassland", 
        "Jungle", 
        "Volcano", 
        "Tundra", 
        "Ocean", 
        "Desert", 
        "Fantasy", 
        "Toxic", 
        "Prehistoric"
    };
    table.sort(v21, function(v22, v23) --[[ Line: 33 ]]
        return #v22 < #v23;
    end);
    local v24 = {};
    local v25 = {};
    local v26 = {};
    for _ = 1, 4 do
        local v28;
        repeat
            v28 = v21[v20:NextInteger(1, #v21)];
        until not table.find(v24, v28);
        table.insert(v24, v28);
        table.insert(v26, v20:NextInteger(10, 30));
        local v29 = v14.Resources.Drops[v28];
        table.insert(v25, v29[v20:NextInteger(1, #v29)]);
    end;
    v19.Seed = v18;
    v19.ChangedSignal = v17 and v17.Quest.Seed:GetPropertyChangedSignal("Value");
    v19.RewardAmount = v20:NextInteger(6500, 9000);
    v19.Worlds = v24;
    v19.Targets = v25;
    v19.Amounts = v26;
    v19.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    World = v19.Worlds[1], 
                    Target = "HarvestPickUp_" .. v19.Targets[1], 
                    TargetItem = v19.Targets[1], 
                    Amount = v19.Amounts[1]
                }
            }, 
            [2] = {
                Task = {
                    World = v19.Worlds[2], 
                    Target = "HarvestPickUp_" .. v19.Targets[2], 
                    TargetItem = v19.Targets[2], 
                    Amount = v19.Amounts[2]
                }
            }, 
            [3] = {
                Task = {
                    World = v19.Worlds[3], 
                    Target = "HarvestPickUp_" .. v19.Targets[3], 
                    TargetItem = v19.Targets[3], 
                    Amount = v19.Amounts[3]
                }
            }, 
            [4] = {
                Task = {
                    World = v19.Worlds[4], 
                    Target = "HarvestPickUp_" .. v19.Targets[4], 
                    TargetItem = v19.Targets[4], 
                    Amount = v19.Amounts[4]
                }
            }, 
            [5] = {
                Task = {
                    RequiredItemsToGive = {
                        {
                            Item = v19.Targets[1], 
                            Amount = v19.Amounts[1]
                        }, 
                        {
                            Item = v19.Targets[2], 
                            Amount = v19.Amounts[2]
                        }, 
                        {
                            Item = v19.Targets[3], 
                            Amount = v19.Amounts[3]
                        }, 
                        {
                            Item = v19.Targets[4], 
                            Amount = v19.Amounts[4]
                        }
                    }
                }
            }
        }
    };
    return v19;
end;
local function v33(v31) --[[ Line: 126 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v31, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v36(v34) --[[ Line: 140 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v35 = v7.GetWorldFromName(v34);
    return v5.GetDisplayName(v34, v35);
end;
return {
    ForcedDisplayName = "Pillars of Prosperity", 
    Unrepeatable = true, 
    LayoutOrder = 10, 
    QuestVersion = 1337, 
    Reward = "Coins", 
    QuestTokens = 1, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://131658415862952", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Balthazar.json", 
    Chapters = {
        [1] = {
            Title = "Archie", 
            JournalEntry = string.format("%s has tasked me with collecting resources for him!", "Archie"), 
            Tasks = {
                [1] = {
                    Title = function(v37, v38) --[[ Line: 163 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v36 (copy)
                        return string.format("Harvest %s %s in %s World", v37.Task.Amount, v5.GetDisplayName(v37.Task.TargetItem, v6.GetObjectFromName(v37.Task.TargetItem)), v36(v38.Variation.Worlds[1]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [2] = {
                    Title = function(v39, v40) --[[ Line: 174 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v36 (copy)
                        return string.format("Harvest %s %s in %s World", v39.Task.Amount, v5.GetDisplayName(v39.Task.TargetItem, v6.GetObjectFromName(v39.Task.TargetItem)), v36(v40.Variation.Worlds[2]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [3] = {
                    Title = function(v41, v42) --[[ Line: 185 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v36 (copy)
                        return string.format("Harvest %s %s in %s World", v41.Task.Amount, v5.GetDisplayName(v41.Task.TargetItem, v6.GetObjectFromName(v41.Task.TargetItem)), v36(v42.Variation.Worlds[3]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [4] = {
                    Title = function(v43, v44) --[[ Line: 196 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v36 (copy)
                        return string.format("Harvest %s %s in %s World", v43.Task.Amount, v5.GetDisplayName(v43.Task.TargetItem, v6.GetObjectFromName(v43.Task.TargetItem)), v36(v44.Variation.Worlds[4]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [5] = {
                    Title = string.format("Return to %s", "Archie"), 
                    Hint = function(_, _, _, _) --[[ Line: 208 ]] --[[ Name: Hint ]]
                        -- upvalues: v33 (copy), v12 (copy)
                        return v33(string.format("%s is in Undercity World", "Archie")) or {
                            Notification = string.format("Talk to %s in the Heroes League", "Archie"), 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-1737.9930419921875, 337.2640075683594, -669.2509765625, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = string.format("DynamicNPCQuestReturn_%s", "Archie"), 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        RequiredItemsToGive = {}
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v30
};