local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local v3 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("TreasureChestsService");
local _ = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("FormatNumber");
local _ = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Constants");
local v13 = v6.GetObjectFromName("SpiritOfTheWaters");
if not v13 or not v5.GetDisplayName(v13.Name, v13) then
    local _ = "SpiritOfTheWaters";
end;
local function v17(v15) --[[ Line: 26 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v6 (copy), v12 (copy)
    if v7.GetWorldName() == "Shinrin" then
        return;
    else
        local l_Attribute_0 = v6.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v15, 
            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function _(v18) --[[ Line: 40 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v7 (copy), v5 (copy)
    local v19 = v7.GetWorldFromName(v18);
    return v5.GetDisplayName(v18, v19);
end;
local function v22() --[[ Line: 45 ]] --[[ Name: returnToQuest ]]
    -- upvalues: l_Sonar_0 (copy)
    local v21 = l_Sonar_0("PlayerWrapper").GetClient();
    v21.QuestsWrapper:OpenToQuest(v21.QuestsWrapper:GetQuest(script.Name).QuestValue);
end;
local function v26(v23) --[[ Line: 50 ]] --[[ Name: checkWeather ]]
    -- upvalues: v3 (copy), v7 (copy), l_ReplicatedStorage_0 (copy)
    if not v3 then
        return;
    elseif v7.GetWorldName() ~= "Shinrin" then
        return;
    else
        local function _() --[[ Line: 57 ]] --[[ Name: inWeather ]]
            -- upvalues: v23 (copy)
            v23.PlayerWrapper.QuestsWrapper.EventSignal:Fire("KiriFogActive");
        end;
        local l_KiriFog_0 = l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild("KiriFog");
        if l_KiriFog_0.Value then
            v23.PlayerWrapper.QuestsWrapper.EventSignal:Fire("KiriFogActive");
        end;
        return l_KiriFog_0.Value;
    end;
end;
return {
    ForcedDisplayName = "Embracing The Mist", 
    HideUntilVisitWorld = "Shinrin", 
    LayoutOrder = 10, 
    QuestVersion = 1, 
    Reward = "PotentSakuraTreeSeed", 
    QuestTokens = 0, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://99350208657544", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Fondamento.json", 
    ResetOnCompletion = 72000, 
    Chapters = {
        [1] = {
            Title = "Patrick", 
            JournalEntry = string.format("%s is here in Shinrin World. He's been uncovering Shinrin's mysteries.", "Patrick"), 
            Tasks = {
                [1] = {
                    Title = string.format("Talk to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 88 ]] --[[ Name: Hint ]]
                        -- upvalues: v17 (copy), v12 (copy)
                        return v17(string.format("%s is in Shinrin World", "Patrick")) or {
                            Notification = string.format("Talk to %s", "Patrick"), 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-288.9849853515625, 462.1159973144531, -215.28599548339844, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "EmbracingTheMistStart", 
                        Amount = 1, 
                        OnProgression = function(v31, _, _, _, _, _) --[[ Line: 102 ]] --[[ Name: OnProgression ]]
                            -- upvalues: v3 (copy), v26 (copy)
                            if not v3 then
                                return;
                            else
                                task.defer(v26, v31);
                                return;
                            end;
                        end
                    }
                }
            }
        }, 
        [2] = {
            Title = "Kiri Fog", 
            JournalEntry = string.format("%s has tasked me with finding the legendary Spirit Of The Waters!", "Patrick"), 
            Tasks = {
                [1] = {
                    Title = "Wait for the Kiri Fog", 
                    Hint = function(_, _, _, _) --[[ Line: 118 ]] --[[ Name: Hint ]]
                        -- upvalues: v17 (copy), v12 (copy), l_Sonar_0 (copy), v22 (copy)
                        return v17("Return to Shinrin World") or {
                            Notification = "The Kiri Fog occurs twice a day.", 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            Run = function() --[[ Line: 122 ]] --[[ Name: Run ]]
                                -- upvalues: l_Sonar_0 (ref), v22 (ref)
                                l_Sonar_0("GuidebookGui"):Open("Tutorials", "KiriFog", v22);
                            end
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "KiriFogActive", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = "Find and open the Legendary Ghost chest during Kiri Fog", 
                    Hint = function(_, _, _, _) --[[ Line: 131 ]] --[[ Name: Hint ]]
                        -- upvalues: v17 (copy), v12 (copy), l_Sonar_0 (copy), v22 (copy)
                        return v17("Return to Shinrin World") or {
                            Notification = "Kiri Fog Chests only appear when the Kiri Fog weather event is active.", 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            Run = function() --[[ Line: 135 ]] --[[ Name: Run ]]
                                -- upvalues: l_Sonar_0 (ref), v22 (ref)
                                l_Sonar_0("GuidebookGui"):Open("Tutorials", "KiriFog", v22);
                            end
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "OpenKiriFogChest", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }, 
                [3] = {
                    Title = string.format("Talk to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 150 ]] --[[ Name: Hint ]]
                        -- upvalues: v17 (copy), v12 (copy)
                        return v17(string.format("%s is in Shinrin World", "Patrick")) or {
                            Notification = string.format("Talk to %s", "Patrick"), 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = Vector3.new(-288.9849853515625, 462.1159973144531, -215.28599548339844, 0), 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "EmbracingTheMistEnd", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }
    }, 
    OnInitialized = function(v49) --[[ Line: 171 ]] --[[ Name: OnInitialized ]]
        -- upvalues: v3 (copy), v26 (copy)
        if not v3 then
            return;
        else
            if not v26(v49) and v49:CanDoTask(2, 2) then
                v49.TaskValues[2][1].Value = false;
                v49.TaskValues[2][1].Progress.Value = 0;
            end;
            return;
        end;
    end
};