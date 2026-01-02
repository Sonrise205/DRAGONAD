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
local function v31(v15) --[[ Line: 24 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), v14 (copy)
    local v16 = l_Sonar_0("DynamicNPCService");
    local v17 = false;
    if typeof(v15) ~= "number" then
        v17 = v16.GetNPCDataFolder(v15.PlayerWrapper, v15.QuestData.NPC or "Archie");
    end;
    local v18 = typeof(v15) == "number" and v15 or v17.Quest.Seed.Value;
    local v19 = {};
    local v20 = Random.new(v18);
    v20:NextInteger(0, 5);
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
    table.sort(v21, function(v22, v23) --[[ Line: 34 ]]
        return #v22 < #v23;
    end);
    local v24 = {};
    local v25 = {};
    local v26 = {};
    for v27 = 1, 3 do
        local v28;
        repeat
            v28 = v21[v20:NextInteger(1, #v21)];
        until not table.find(v24, v28);
        table.insert(v24, v28);
        if v27 == 3 then
            table.insert(v26, v20:NextInteger(3, 5));
        else
            table.insert(v26, v20:NextInteger(10, 30));
        end;
        local v29 = v14.Fishing.Drops[v28];
        local v30 = {};
        if v27 == 3 then
            table.insert(v30, v29[3]);
        else
            table.insert(v30, v29[1]);
            table.insert(v30, v29[2]);
        end;
        table.insert(v25, v30[v20:NextInteger(1, #v30)]);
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
                    Target = "Fish_" .. v19.Targets[1], 
                    TargetItem = v19.Targets[1], 
                    Amount = v19.Amounts[1]
                }
            }, 
            [2] = {
                Task = {
                    World = v19.Worlds[2], 
                    Target = "Fish_" .. v19.Targets[2], 
                    TargetItem = v19.Targets[2], 
                    Amount = v19.Amounts[2]
                }
            }, 
            [3] = {
                Task = {
                    World = v19.Worlds[3], 
                    Target = "Fish_" .. v19.Targets[3], 
                    TargetItem = v19.Targets[3], 
                    Amount = v19.Amounts[3]
                }
            }, 
            [4] = {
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
                        }
                    }
                }
            }
        }
    };
    return v19;
end;
local function v34(v32) --[[ Line: 128 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v32, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v37(v35) --[[ Line: 142 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v36 = v7.GetWorldFromName(v35);
    return v5.GetDisplayName(v35, v36);
end;
return {
    ForcedDisplayName = "Tides of Fortune", 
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
            JournalEntry = string.format("%s has tasked me with collecting fish for him!", "Archie"), 
            Tasks = {
                [1] = {
                    Title = function(v38, v39) --[[ Line: 165 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v37 (copy)
                        return string.format("Fish up %s %s in %s World", v38.Task.Amount, v5.GetDisplayName(v38.Task.TargetItem, v6.GetObjectFromName(v38.Task.TargetItem)), v37(v39.Variation.Worlds[1]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [2] = {
                    Title = function(v40, v41) --[[ Line: 176 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v37 (copy)
                        return string.format("Fish up %s %s in %s World", v40.Task.Amount, v5.GetDisplayName(v40.Task.TargetItem, v6.GetObjectFromName(v40.Task.TargetItem)), v37(v41.Variation.Worlds[2]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [3] = {
                    Title = function(v42, v43) --[[ Line: 187 ]] --[[ Name: Title ]]
                        -- upvalues: v5 (copy), v6 (copy), v37 (copy)
                        return string.format("Fish up %s %s in %s World", v42.Task.Amount, v5.GetDisplayName(v42.Task.TargetItem, v6.GetObjectFromName(v42.Task.TargetItem)), v37(v43.Variation.Worlds[3]));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        World = "", 
                        Target = "", 
                        Amount = 0
                    }
                }, 
                [4] = {
                    Title = string.format("Return to %s", "Archie"), 
                    Hint = function(_, _, _, _) --[[ Line: 199 ]] --[[ Name: Hint ]]
                        -- upvalues: v34 (copy), v12 (copy)
                        return v34(string.format("%s is in Undercity World", "Archie")) or {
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
    GetVariation = v31
};