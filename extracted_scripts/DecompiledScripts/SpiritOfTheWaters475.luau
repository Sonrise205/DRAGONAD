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
local v14 = v13 and v5.GetDisplayName(v13.Name, v13) or "SpiritOfTheWaters";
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
    ForcedDisplayName = "Spirit of The Waters", 
    HideUntilVisitWorld = "Shinrin", 
    LayoutOrder = 10, 
    QuestVersion = 1337, 
    Reward = "PotentSakuraTreeSeed", 
    QuestTokens = 0, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://118004935841186", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Kalam.json", 
    ResetOnCompletion = 72000, 
    Chapters = {
        [1] = {
            Title = "Patrick", 
            JournalEntry = string.format("%s is here in Shinrin World! I wonder what he's up to.", "Patrick"), 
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
                        Target = "SpiritOfTheWatersStart", 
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
            Title = "Spirit Of The Waters", 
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
                    Title = function(v41) --[[ Line: 130 ]] --[[ Name: Title ]]
                        -- upvalues: v14 (copy)
                        return string.format("Fish %s %s during the Kiri Fog", v41.Task.Amount, v14);
                    end, 
                    Hint = function(_, _, _, _) --[[ Line: 133 ]] --[[ Name: Hint ]]
                        -- upvalues: v17 (copy), v12 (copy), l_Sonar_0 (copy), v22 (copy)
                        return v17("Return to Shinrin World") or {
                            Notification = "The Spirit Of The Waters will only appear during the Kiri Fog weather event.", 
                            NotificationChatColor = v12.PresetColors.Yellow.TextColor, 
                            Run = function() --[[ Line: 137 ]] --[[ Name: Run ]]
                                -- upvalues: l_Sonar_0 (ref), v22 (ref)
                                l_Sonar_0("GuidebookGui"):Open("Tutorials", "KiriFog", v22);
                            end
                        };
                    end, 
                    Task = {
                        Type = "CollectItem", 
                        Target = "SpiritOfTheWaters", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }, 
                [3] = {
                    Title = string.format("Talk to %s", "Patrick"), 
                    Hint = function(_, _, _, _) --[[ Line: 152 ]] --[[ Name: Hint ]]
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
                        Target = "SpiritOfTheWatersEnd", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }
    }, 
    OnInitialized = function(v50) --[[ Line: 173 ]] --[[ Name: OnInitialized ]]
        -- upvalues: v3 (copy), v7 (copy), l_ReplicatedStorage_0 (copy), v26 (copy)
        if not v3 then
            return;
        elseif v7.GetWorldName() ~= "Shinrin" then
            return;
        else
            local l_KiriFog_1 = l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild("KiriFog");
            if not v26(v50) and v50:CanDoTask(2, 2) then
                v50.TaskValues[2][1].Value = false;
                v50.TaskValues[2][1].Progress.Value = 0;
            end;
            v50.Maid:GiveTask(l_KiriFog_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 192 ]]
                -- upvalues: l_KiriFog_1 (copy), v26 (ref), v50 (copy)
                if l_KiriFog_1.Value then
                    v26(v50);
                end;
            end));
            return;
        end;
    end
};