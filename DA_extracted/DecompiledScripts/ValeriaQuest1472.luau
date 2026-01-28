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
local v13 = l_Sonar_0(v11.Get("Mobs"));
local function v29(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), v13 (copy), v5 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Valeria");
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
    local v23 = v20[v19:NextInteger(1, #v20)];
    local v24 = {};
    for v25, v26 in v13[v23].Mobs do
        if not v26.Elite then
            table.insert(v24, v25);
        end;
    end;
    table.sort(v24, function(v27, v28) --[[ Line: 42 ]]
        return #v27 < #v28;
    end);
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.World = v23;
    v18.Mob = v24[v19:NextInteger(1, #v24)];
    v18.NumberMobs = v19:NextInteger(10, 20);
    v18.NumberBoss = v19:NextInteger(1, 2);
    v18.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Target = "DefeatMobInWorld_" .. v18.World .. "_" .. v18.Mob, 
                    Amount = v18.NumberMobs, 
                    MobName = v18.Mob, 
                    MobDisplayName = v5.GetDisplayName(v18.Mob, v13[v23].Mobs[v18.Mob])
                }
            }, 
            [2] = {
                Task = {
                    Target = "DefeatBossInWorld_" .. v18.World, 
                    Amount = v18.NumberBoss
                }
            }
        }
    };
    return v18;
end;
local function v32(v30) --[[ Line: 76 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v30, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v35(v33) --[[ Line: 90 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v34 = v7.GetWorldFromName(v33);
    return v5.GetDisplayName(v33, v34);
end;
return {
    ForcedDisplayName = "Wings of Ruin", 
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
            JournalEntry = string.format("%s has tasked me with defeating mobs!", "Valeria"), 
            Tasks = {
                [1] = {
                    Title = function(v36, v37) --[[ Line: 113 ]] --[[ Name: Title ]]
                        -- upvalues: v35 (copy)
                        return string.format("Defeat %s %s in %s World", v36.Task.Amount, v36.Task.MobDisplayName, v35(v37.Variation.World));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DefeatMobInWorld", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = function(v38, v39) --[[ Line: 123 ]] --[[ Name: Title ]]
                        -- upvalues: v35 (copy)
                        return string.format("Defeat %s Bosses in %s World", v38.Task.Amount, v35(v39.Variation.World));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "DefeatBossInWorld", 
                        Amount = 1
                    }
                }, 
                [3] = {
                    Title = string.format("Return to %s", "Valeria"), 
                    Hint = function(_, _, _, _) --[[ Line: 134 ]] --[[ Name: Hint ]]
                        -- upvalues: v32 (copy), v12 (copy)
                        return v32(string.format("%s is in Undercity World", "Valeria")) or {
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
    GetVariation = v29
};