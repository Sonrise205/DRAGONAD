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
local function v24(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Patrick");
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
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.World = v23;
    v18.NumberCoins = v19:NextInteger(150, 250);
    v18.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Target = "HarvestCurrencyNodeInWorld_Coins_" .. v18.World, 
                    Amount = v18.NumberCoins
                }
            }
        }
    };
    return v18;
end;
local function v27(v25) --[[ Line: 57 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v25, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function v30(v28) --[[ Line: 71 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v29 = v7.GetWorldFromName(v28);
    return v5.GetDisplayName(v28, v29);
end;
return {
    ForcedDisplayName = "Ascended Bounty", 
    Unrepeatable = true, 
    LayoutOrder = 10, 
    QuestVersion = 1, 
    Reward = "Coins", 
    QuestTokens = 1, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://131658415862952", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Balthazar.json", 
    Chapters = {
        [1] = {
            Title = "Patrick", 
            JournalEntry = string.format("%s has tasked me with collecting floating Coins!", "Patrick"), 
            Tasks = {
                [1] = {
                    Title = function(v31, v32) --[[ Line: 94 ]] --[[ Name: Title ]]
                        -- upvalues: v30 (copy)
                        return string.format("Collect %s floating Coins in %s World", v31.Task.Amount, v30(v32.Variation.World));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "HarvestCurrencyNodeInWorld_DropType_WorldName", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = string.format("Return to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 105 ]] --[[ Name: Hint ]]
                        -- upvalues: v27 (copy), v12 (copy)
                        return v27(string.format("%s is in Undercity World", "Patrick")) or {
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
    GetVariation = v24
};