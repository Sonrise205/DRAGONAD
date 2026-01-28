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
local _ = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("DragonService");
local v13 = l_Sonar_0("Constants");
local v14 = {};
local v15 = {};
for _, v17 in v7.IndexedWorlds do
    if v17.WorldEggName then
        for v18 in v6.GetItemFromCategory(v17.WorldEggName, "Eggs").Dragons do
            local v19 = v12.GetSpeciesFromName(v18);
            if table.find({
                "Common", 
                "Uncommon"
            }, v19.Rarity.Name) then
                table.insert(v14, v18);
                v15[v18] = v17.WorldEggName;
            end;
        end;
    end;
end;
table.sort(v14, function(v20, v21) --[[ Line: 37 ]]
    return #v20:lower() < #v21:lower();
end);
local function v29(v22) --[[ Line: 41 ]] --[[ Name: getVariation ]]
    -- upvalues: l_Sonar_0 (copy), v14 (copy), v15 (copy), v5 (copy), v6 (copy), v12 (copy)
    local v23 = l_Sonar_0("DynamicNPCService");
    local v24 = false;
    if typeof(v22) ~= "number" then
        v24 = v23.GetNPCDataFolder(v22.PlayerWrapper, v22.QuestData.NPC or "Valeria");
    end;
    local v25 = typeof(v22) == "number" and v22 or v24.Quest.Seed.Value;
    local v26 = {};
    local v27 = Random.new(v25);
    v26.Seed = v25;
    v26.ChangedSignal = v24 and v24.Quest.Seed:GetPropertyChangedSignal("Value");
    v26.RewardAmount = v27:NextInteger(6500, 9000);
    v26.TargetDragon = v14[v27:NextInteger(1, #v14)];
    v26.TargetDragonEgg = v15[v26.TargetDragon];
    v26.EggDisplayName = v5.GetDisplayName(v26.TargetDragonEgg, v6.GetItemFromCategory(v26.TargetDragonEgg, "Eggs"));
    local v28 = v12.GetSpeciesFromName(v26.TargetDragon);
    v26.TargetDragonDisplayName = v5.GetDisplayName(v28.Name, v28);
    v26.Level = v27:NextInteger(5, 8);
    v26.TaskAdjustments = {
        [1] = {
            [1] = {
                Task = {
                    TargetDragon = v26.TargetDragon, 
                    Target = v26.TargetDragonEgg, 
                    TargetDragonDisplayName = v26.TargetDragonDisplayName, 
                    EggDisplayName = v26.EggDisplayName
                }
            }, 
            [3] = {
                Task = {
                    Amount = v26.Level
                }
            }
        }
    };
    return v26;
end;
local function v32(v30) --[[ Line: 84 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v13 (copy)
    if v7.GetWorldName() == "Prehistoric" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v30, 
            NotificationChatColor = v13.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
return {
    ForcedDisplayName = "Legacy of the Hatchling", 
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
            JournalEntry = string.format("%s has tasked me with hatching and leveling a dragon for her!", "Valeria"), 
            Tasks = {
                [1] = {
                    Title = function(v33, _) --[[ Line: 116 ]] --[[ Name: Title ]]
                        return string.format("Hatch a %s from a %s", v33.Task.TargetDragonDisplayName, v33.Task.EggDisplayName);
                    end, 
                    Task = {
                        Type = "HatchDragon", 
                        Target = "", 
                        TargetDragon = "", 
                        Amount = 1, 
                        LinkDragonToQuest = true
                    }
                }, 
                [2] = {
                    Title = function(_, v36) --[[ Line: 128 ]] --[[ Name: Title ]]
                        return string.format("Grow the %s to Adult", v36.Variation.TargetDragonDisplayName);
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = string.format("GrowQuestDragon_%s_Adult", script.Name), 
                        Amount = 1
                    }
                }, 
                [3] = {
                    Title = function(_, v38) --[[ Line: 138 ]] --[[ Name: Title ]]
                        return string.format("Level up the %s", v38.Variation.TargetDragonDisplayName);
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "LevelUpQuestDragon_" .. script.Name, 
                        Amount = 1
                    }
                }, 
                [4] = {
                    Title = string.format("Return to %s", "Valeria"), 
                    Hint = function(_, _, _, _) --[[ Line: 149 ]] --[[ Name: Hint ]]
                        -- upvalues: v32 (copy), v13 (copy)
                        return v32(string.format("%s is in Undercity World", "Valeria")) or {
                            Notification = string.format("Talk to %s in the Heroes League", "Valeria"), 
                            NotificationChatColor = v13.PresetColors.Yellow.TextColor, 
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
                        RequirePriorTasksComplete = true, 
                        RemoveQuestDragons = true
                    }
                }
            }
        }
    }, 
    OtherInteractions = {}, 
    GetVariation = v29
};