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
local v10 = l_Sonar_0("FormatNumber");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Constants");
local _ = l_Sonar_0(v11.Get("Mobs"));
local function v20(v14) --[[ Line: 23 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy)
    local v15 = l_Sonar_0("DynamicNPCService");
    local v16 = false;
    if typeof(v14) ~= "number" then
        v16 = v15.GetNPCDataFolder(v14.PlayerWrapper, v14.QuestData.NPC or "Patrick");
    end;
    local v17 = typeof(v14) == "number" and v14 or v16.Quest.Seed.Value;
    local v18 = {};
    local v19 = Random.new(v17);
    v18.Seed = v17;
    v18.ChangedSignal = v16 and v16.Quest.Seed:GetPropertyChangedSignal("Value");
    v18.RewardAmount = v19:NextInteger(6500, 9000);
    v18.NumberOfCoins = 100 * v19:NextInteger(9, 12);
    v18.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    Amount = v18.NumberOfCoins
                }
            }
        }
    };
    return v18;
end;
local function v23(v21) --[[ Line: 49 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Undercity" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v21, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function _(v24) --[[ Line: 63 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v25 = v7.GetWorldFromName(v24);
    return v5.GetDisplayName(v24, v25);
end;
return {
    ForcedDisplayName = "Merchant's Oath", 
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
            JournalEntry = string.format("%s has tasked me with selling crops to the Farm Merchant!", "Patrick"), 
            Tasks = {
                [1] = {
                    Title = function(v27, _) --[[ Line: 86 ]] --[[ Name: Title ]]
                        -- upvalues: v10 (copy)
                        return string.format("Sell %s Coins worth of crops to the Farm Merchant", v10.splice(v27.Task.Amount));
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "EarnCoinsFromFarmStall", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = string.format("Return to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 97 ]] --[[ Name: Hint ]]
                        -- upvalues: v23 (copy), v12 (copy)
                        return v23(string.format("%s is in Undercity World", "Patrick")) or {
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
    GetVariation = v20
};