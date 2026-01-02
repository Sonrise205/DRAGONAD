local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local _ = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("TreasureChestsService");
local _ = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("FormatNumber");
local _ = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Constants");
local function v19(v13) --[[ Line: 22 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy)
    local v14 = l_Sonar_0("DynamicNPCService");
    local v15 = false;
    if typeof(v13) ~= "number" then
        v15 = v14.GetNPCDataFolder(v13.PlayerWrapper, v13.QuestData.NPC or "Valeria");
    end;
    local v16 = typeof(v13) == "number" and v13 or v15.Quest.Seed.Value;
    local v17 = {};
    local v18 = Random.new(v16);
    v17.Seed = v16;
    v17.ChangedSignal = v15 and v15.Quest.Seed:GetPropertyChangedSignal("Value");
    v17.RewardAmount = v18:NextInteger(6500, 9000);
    v17.Duels = v18:NextInteger(3, 6);
    v17.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Amount = v17.Duels
                }
            }
        }
    };
    return v17;
end;
local function v22(v20) --[[ Line: 48 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Prehistoric" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v20, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
return {
    ForcedDisplayName = "Battle of the Skyborn", 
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
            JournalEntry = string.format("%s has tasked me with defeating other players in Duels!", "Valeria"), 
            Tasks = {
                [1] = {
                    Title = function(v23, _) --[[ Line: 80 ]] --[[ Name: Title ]]
                        return string.format("Win %s Duels against other players", v23.Task.Amount);
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "WinDuel", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = string.format("Return to %s", "Valeria"), 
                    Hint = function(_, _, _, _) --[[ Line: 91 ]] --[[ Name: Hint ]]
                        -- upvalues: v22 (copy), v12 (copy)
                        return v22(string.format("%s is in Undercity World", "Valeria")) or {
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
    GetVariation = v19
};