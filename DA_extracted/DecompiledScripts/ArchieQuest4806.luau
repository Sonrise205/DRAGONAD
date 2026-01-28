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
local _ = l_Sonar_0(v11.Get("Nodes"));
local v15 = {};
for _, v17 in v7.IndexedWorlds do
    if v17.WorldEggName then
        table.insert(v15, v17.WorldEggName);
    end;
end;
local function v24(v18) --[[ Line: 31 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy)
    local v19 = l_Sonar_0("DynamicNPCService");
    local v20 = false;
    if typeof(v18) ~= "number" then
        v20 = v19.GetNPCDataFolder(v18.PlayerWrapper, v18.QuestData.NPC or "Archie");
    end;
    local v21 = typeof(v18) == "number" and v18 or v20.Quest.Seed.Value;
    local v22 = {};
    local v23 = Random.new(v21);
    v23:NextInteger(0, 4);
    v22.Seed = v21;
    v22.ChangedSignal = v20 and v20.Quest.Seed:GetPropertyChangedSignal("Value");
    v22.RewardAmount = v23:NextInteger(6500, 9000);
    return v22;
end;
local function v27(v25) --[[ Line: 47 ]] --[[ Name: HintIfOutOfWorld ]]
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
local function _(v28) --[[ Line: 61 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v29 = v7.GetWorldFromName(v28);
    return v5.GetDisplayName(v28, v29);
end;
return {
    ForcedDisplayName = "Wings of the Legacy", 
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
            JournalEntry = string.format("%s has tasked me with hatching a Rare dragon for him!", "Archie"), 
            Tasks = {
                [1] = {
                    Title = function(v31, _) --[[ Line: 84 ]] --[[ Name: Title ]]
                        return string.format("Hatch a %s Dragon from any World Egg", v31.Task.Rarity);
                    end, 
                    Task = {
                        Type = "HatchDragon", 
                        Target = v15, 
                        Rarity = "Rare", 
                        Amount = 1, 
                        LinkDragonToQuest = true
                    }
                }, 
                [2] = {
                    Title = string.format("Return to %s", "Archie"), 
                    Hint = function(_, _, _, _) --[[ Line: 97 ]] --[[ Name: Hint ]]
                        -- upvalues: v27 (copy), v12 (copy)
                        return v27(string.format("%s is in Undercity World", "Archie")) or {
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
                        RemoveQuestDragons = true
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v24
};