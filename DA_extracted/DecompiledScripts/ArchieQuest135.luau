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
local function v26(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Archie");
    end;
    local v17 = typeof(v14) == "number" and v14 or v16.Quest.Seed.Value;
    local v18 = {};
    local v19 = Random.new(v17);
    local v20 = {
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
    table.sort(v20, function(v21, v22) --[[ Line: 32 ]]
        return #v21 < #v22;
    end);
    local v23 = {};
    for _ = 1, 3 do
        local v25;
        repeat
            v25 = v20[v19:NextInteger(1, #v20)];
        until not table.find(v23, v25);
        table.insert(v23, v25);
    end;
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.Worlds = v23;
    v18.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Type = "OpenTreasureChest", 
                    Target = v18.Worlds[1]
                }
            }, 
            [2] = {
                Task = {
                    Type = "OpenTreasureChest", 
                    Target = v18.Worlds[2]
                }
            }, 
            [3] = {
                Task = {
                    Type = "OpenTreasureChest", 
                    Target = v18.Worlds[3]
                }
            }
        }
    };
    return v18;
end;
local function v29(v27) --[[ Line: 81 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v27, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v32(v30) --[[ Line: 95 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v31 = v7.GetWorldFromName(v30);
    return v5.GetDisplayName(v30, v31);
end;
return {
    ForcedDisplayName = "Treasure Hunt", 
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
            JournalEntry = string.format("%s has tasked me with opening Treasure Chests!", "Archie"), 
            Tasks = {
                [1] = {
                    Title = function(v33, v34) --[[ Line: 118 ]] --[[ Name: Title ]]
                        -- upvalues: v32 (copy)
                        return string.format("Open %s Treasure Chests in %s World", v33.Task.Amount, v32(v34.Variation.Worlds[1]));
                    end, 
                    Task = {
                        Type = "", 
                        Target = "", 
                        Amount = 3
                    }
                }, 
                [2] = {
                    Title = function(v35, v36) --[[ Line: 128 ]] --[[ Name: Title ]]
                        -- upvalues: v32 (copy)
                        return string.format("Open %s Treasure Chests in %s World", v35.Task.Amount, v32(v36.Variation.Worlds[2]));
                    end, 
                    Task = {
                        Type = "", 
                        Target = "", 
                        Amount = 3
                    }
                }, 
                [3] = {
                    Title = function(v37, v38) --[[ Line: 138 ]] --[[ Name: Title ]]
                        -- upvalues: v32 (copy)
                        return string.format("Open %s Treasure Chests in %s World", v37.Task.Amount, v32(v38.Variation.Worlds[3]));
                    end, 
                    Task = {
                        Type = "", 
                        Target = "", 
                        Amount = 3
                    }
                }, 
                [4] = {
                    Title = string.format("Return to %s", "Archie"), 
                    Hint = function(_, _, _, _) --[[ Line: 149 ]] --[[ Name: Hint ]]
                        -- upvalues: v29 (copy), v12 (copy)
                        return v29(string.format("%s is in Undercity World", "Archie")) or {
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
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v26
};