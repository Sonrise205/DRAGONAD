local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local l_CollectionService_0 = game:GetService("CollectionService");
local v4 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("WorldService");
local v9 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("FormatNumber");
local _ = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("Maid");
local v13 = l_Sonar_0("MinimapService");
local v14 = l_Sonar_0("RemoteUtils");
local v15 = nil;
local v16 = nil;
local v17 = l_Sonar_0("Constants");
local v18 = v7.GetObjectFromName("GingerbreadDragonCookie");
local v19 = v18 and v6.GetDisplayName(v18.Name, v18) or "GingerbreadDragonCookie";
local v20 = CFrame.new(81.699501, 9.20000458, 669.365784, 1.00000191, 0, -1.63912773E-6, 0, 1, 0, -1.63912773E-6, 0, 0.999999404);
local v21 = CFrame.new(-2388.35034, 408.554993, 2410.3396, -0.170751646, 0, -0.985313535, 0, 1, 0, 0.985315084, 0, -0.170753047);
local function v24(v22) --[[ Line: 38 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v8 (copy), v7 (copy), v17 (copy)
    if v8.GetWorldName() == "Christmas2025" then
        return;
    else
        local l_Attribute_0 = v7.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v22, 
            NotificationChatColor = v17.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
local function _(v25) --[[ Line: 52 ]] --[[ Name: getWorldDisplayName ]]
    -- upvalues: v8 (copy), v6 (copy)
    local v26 = v8.GetWorldFromName(v25);
    return v6.GetDisplayName(v25, v26);
end;
local function _() --[[ Line: 57 ]] --[[ Name: returnToQuest ]]
    -- upvalues: l_Sonar_0 (copy)
    local v28 = l_Sonar_0("PlayerWrapper").GetClient();
    v28.QuestsWrapper:OpenToQuest(v28.QuestsWrapper:GetQuest(script.Name).QuestValue);
end;
local function _() --[[ Line: 62 ]] --[[ Name: getTimeUntilNextDrop ]]
    -- upvalues: v16 (ref), v9 (copy)
    if not v16 then
        return 0;
    else
        local v30, v31 = v16.GetNextWinterAirdropTime();
        local v32 = v9.Get();
        if v32 < v31 + v16.WinterPresent.WeatherEventDuration and v31 <= v32 then
            return 0;
        else
            return v30 - v32;
        end;
    end;
end;
local function v40() --[[ Line: 78 ]] --[[ Name: getTimeUntilNextDropText ]]
    -- upvalues: v16 (ref), v9 (copy)
    if not v16 then
        return "INACTIVE";
    else
        local v34 = 0;
        local v35;
        if not v16 then
            v35 = 0;
        else
            local v36, v37 = v16.GetNextWinterAirdropTime();
            local v38 = v9.Get();
            v35 = v38 < v37 + v16.WinterPresent.WeatherEventDuration and v37 <= v38 and 0 or v36 - v38;
        end;
        local v39 = math.max(v34, v35);
        if v39 == 0 then
            return string.format("%s is delivering presents from his sleigh in Winter Wonderland World right now!", "Rodger");
        else
            return string.format("%s drops presents from the sky several times a day! The next drop will occur in %s", "Rodger", v9.FormatString(v39));
        end;
    end;
end;
local function v41() --[[ Line: 92 ]] --[[ Name: getVariation ]]
    return {
        Seed = 1, 
        RewardAmount = 200
    };
end;
local function v47(v42) --[[ Line: 101 ]] --[[ Name: listenForSantasSleigh ]]
    -- upvalues: v16 (ref), v15 (ref), v12 (copy), v9 (copy), v13 (copy), v14 (copy)
    if not v16 or not v15.InWorld("EventChristmas") then
        return;
    else
        local v43 = v12.new();
        local v44 = 0;
        local function v46() --[[ Line: 108 ]] --[[ Name: update ]]
            -- upvalues: v43 (copy), v42 (copy), v9 (ref), v13 (ref), v44 (ref), v14 (ref)
            v43:DoCleaning();
            if not v42:CanDoTask(2, 1) then
                return;
            else
                v43:GiveTask(v9.AttachToTime(function() --[[ Line: 114 ]]
                    -- upvalues: v13 (ref), v42 (ref), v44 (ref), v14 (ref)
                    local l_RodgerSleigh_0 = v13.MinimapPointsOfInterestFolder:FindFirstChild("RodgerSleigh");
                    if not l_RodgerSleigh_0 then
                        return;
                    else
                        if v42.PlayerWrapper:IsInRange(l_RodgerSleigh_0.Value, 650) then
                            if tick() - v44 < 5 then
                                return;
                            else
                                v44 = tick();
                                v14.GetRemoteEvent("WinterAirdropNearSleighRemote"):FireServer();
                            end;
                        end;
                        return;
                    end;
                end));
                return;
            end;
        end;
        v42.Maid:GiveTask(v43);
        v42.Maid:GiveTask(v42.QuestChanged:Connect(v46));
        v46();
        return;
    end;
end;
local function v62(v48) --[[ Line: 135 ]] --[[ Name: listenForRodger ]]
    -- upvalues: v16 (ref), v15 (ref), l_ReplicatedStorage_0 (copy), v7 (copy), l_CollectionService_0 (copy), l_Sonar_0 (copy), v20 (copy), v21 (copy)
    if not v16 or not v15.InWorld("EventChristmas") then
        return;
    else
        local v49 = l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild(v16.WinterPresent.WeatherEvent);
        local l_WinterAirdrop_0 = v7.GetWorkspaceInteraction("ChristmasEvent"):WaitForChild("WinterAirdrop");
        local l_RodgerSantaPortal_0 = l_WinterAirdrop_0:WaitForChild("RodgerSantaPortal");
        local l_RodgerSanta_0 = l_WinterAirdrop_0:WaitForChild("RodgerSanta");
        local l_Exclamation_0 = l_RodgerSanta_0:WaitForChild("RootPart"):WaitForChild("NPCOverheadAttachment"):WaitForChild("NPCOverheadGUI"):WaitForChild("Exclamation");
        local l_Exclamation_1 = l_RodgerSantaPortal_0:WaitForChild("1"):WaitForChild("NPCOverheadAttachment"):WaitForChild("NPCOverheadGUI"):WaitForChild("Exclamation");
        l_RodgerSantaPortal_0.Name = "RodgerSanta";
        l_RodgerSantaPortal_0:AddTag("DynamicNPC");
        local v55 = nil;
        repeat
            v55 = l_CollectionService_0:GetTagged("WinterAirdropPOI")[1];
            task.wait();
        until v55;
        local v56 = l_Sonar_0("EventIntroClient");
        v56.AddGuide("RodgerSantaGuide");
        local v57 = v48:CanDoTask(1, 1);
        local function v61() --[[ Line: 166 ]] --[[ Name: update ]]
            -- upvalues: v48 (copy), v57 (ref), v56 (copy), v55 (ref), v20 (ref), v21 (ref), l_RodgerSantaPortal_0 (copy), l_RodgerSanta_0 (copy), l_WinterAirdrop_0 (copy), v49 (copy), l_Exclamation_0 (copy), l_Exclamation_1 (copy)
            local v58 = v48:CanDoTask(1, 1);
            local v59 = v48:CanDoTask(2, 4);
            if v57 and not v58 then
                v56.Lead("RodgerSantaGuide");
            end;
            v57 = v58;
            v55.Value = v58 and v20.Position or v21.Position;
            if v58 then
                l_RodgerSantaPortal_0.Parent = nil;
                l_RodgerSanta_0.Parent = l_WinterAirdrop_0;
                l_RodgerSanta_0:PivotTo(v20);
            else
                l_RodgerSantaPortal_0.Parent = v49.Value and l_WinterAirdrop_0 or nil;
                l_RodgerSanta_0.Parent = not v49.Value and l_WinterAirdrop_0 or nil;
                l_RodgerSanta_0:PivotTo(v21);
            end;
            local v60 = v58 or v59;
            l_Exclamation_0.Visible = v60;
            l_Exclamation_1.Visible = v60;
        end;
        v48.Maid:GiveTask(v48.QuestChanged:Connect(v61));
        v48.Maid:GiveTask(l_CollectionService_0:GetInstanceAddedSignal("DynamicNPC"):Connect(v61));
        v48.Maid:GiveTask(v49:GetPropertyChangedSignal("Value"):Connect(v61));
        v61();
        return;
    end;
end;
local v100 = {
    ForcedDisplayName = "Rodger & Yulereinn: Winter Gingerbread Airdrop!", 
    HideUntilVisitWorld = "Christmas2025", 
    LayoutOrder = -1, 
    QuestVersion = 2, 
    Reward = "Snowflakes", 
    QuestTokens = 0, 
    Badge = nil, 
    EndJournalEntry = "Quest complete!", 
    BackgroundImage = "rbxassetid://76606915541408", 
    BackgroundImageColor = Color3.fromRGB(255, 255, 255), 
    FontFace = "rbxasset://fonts/families/Fondamento.json", 
    ResetOnCompletion = v9.Cycles.Hour * 20, 
    Chapters = {
        [1] = {
            Title = "Rodger", 
            JournalEntry = string.format("Speak to %s Winter Wonderland World.", "Rodger"), 
            Tasks = {
                [1] = {
                    Title = string.format("Talk to %s", "Rodger"), 
                    Hint = function(v63, _, _, _) --[[ Line: 221 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v17 (copy), v20 (copy), v21 (copy)
                        return v24(string.format("%s is in Winter Wonderland World", "Rodger")) or {
                            Notification = string.format("Talk to %s", "Rodger"), 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = v63.QuestsWrapper:GetQuest(script.Name):CanDoTask(1, 1) and v20.Position or v21.Position, 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "WinterAirdropStart", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = string.format("Meet %s at the Airfield", "Rodger"), 
                    Hint = function(_, _, _, _) --[[ Line: 239 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v17 (copy), v21 (copy)
                        return v24(string.format("%s is in Winter Wonderland World", "Rodger")) or {
                            Notification = string.format("Talk to %s", "Rodger"), 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = v21.Position, 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "WinterAirdropInAirfield", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }
                }
            }
        }, 
        [2] = {
            Title = "Rodger", 
            JournalEntry = string.format("%s is dropping presents in Winter Wonderland World several times a day!\nSome of these presents contain %s. %s has tasked me with collecting %s of them!", "Rodger", v19, "Rodger", 2), 
            Tasks = {
                [1] = {
                    Title = function(_) --[[ Line: 264 ]] --[[ Name: Title ]]
                        return string.format("Discover %s flying across the Winter sky on his sleigh", "Rodger");
                    end, 
                    Hint = function(_, _, _, _) --[[ Line: 267 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v40 (copy), v17 (copy)
                        return v24("Return to Winter Wonderland World") or {
                            Notification = v40(), 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "WinterAirdropNearSleigh", 
                        Amount = 1
                    }
                }, 
                [2] = {
                    Title = function(v76) --[[ Line: 280 ]] --[[ Name: Title ]]
                        return string.format("Open %s Festive Presents", v76.Task.Amount);
                    end, 
                    Hint = function(_, _, _, _) --[[ Line: 283 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v17 (copy)
                        return v24("Return to Winter Wonderland World") or {
                            Notification = "Follow Rodger when he is delivering presents and collect the dropped Festive Presents!", 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "OpenWinterAirdrop", 
                        Amount = 4
                    }
                }, 
                [3] = {
                    Title = function(v81) --[[ Line: 296 ]] --[[ Name: Title ]]
                        -- upvalues: v19 (copy)
                        return string.format("Collect %s %s from Festive Presents", v81.Task.Amount, v19);
                    end, 
                    Hint = function(_, _, _, _) --[[ Line: 299 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v40 (copy), v17 (copy)
                        return v24("Return to Winter Wonderland World") or {
                            Notification = v40(), 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor
                        };
                    end, 
                    Task = {
                        Type = "Custom", 
                        Target = "GingerbreadDragonCookie", 
                        Amount = 2
                    }
                }, 
                [4] = {
                    Title = string.format("Talk to %s at the Airfield", "Rodger"), 
                    Hint = function(_, _, _, _) --[[ Line: 313 ]] --[[ Name: Hint ]]
                        -- upvalues: v24 (copy), v17 (copy), v21 (copy)
                        return v24(string.format("%s is in Winter Wonderland World", "Rodger")) or {
                            Notification = string.format("Talk to %s", "Rodger"), 
                            NotificationChatColor = v17.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = v21.Position, 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "WinterAirdropEnd", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true
                    }, 
                    CanDoTaskCheck = function(v90) --[[ Line: 330 ]] --[[ Name: CanDoTaskCheck ]]
                        local v91 = v90.PlayerWrapper:_getResourceValue("GingerbreadDragonCookie");
                        if not v91 or v91.Value <= 0 then
                            return false;
                        else
                            return true;
                        end;
                    end
                }
            }
        }
    }, 
    OnInitialized = function(v92) --[[ Line: 342 ]] --[[ Name: OnInitialized ]]
        -- upvalues: v15 (ref), l_Sonar_0 (copy), v16 (ref), v4 (copy), v47 (copy), v62 (copy)
        if not v15 then
            v15 = l_Sonar_0("EventService");
            v16 = v15.IsActiveEvent("EventChristmas") and v15.GetService("EventChristmas");
        end;
        if not v4 then
            task.spawn(v47, v92);
            task.spawn(v62, v92);
            return;
        else
            local l_AchievementProgressValue_0 = v92.PlayerWrapper.AchievementsWrapper:GetAchievementProgressValue("RodgersHelper");
            v92.Maid:GiveTask(v92.CompletionsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 355 ]] --[[ Name: updateAchievement ]]
                -- upvalues: l_AchievementProgressValue_0 (copy), v92 (copy)
                l_AchievementProgressValue_0.Value = v92.CompletionsValue.Value;
            end));
            l_AchievementProgressValue_0.Value = v92.CompletionsValue.Value;
            local l_v92_ChapterTaskValue_0 = v92:GetChapterTaskValue(1, 1);
            local v95 = v92.QuestData.Chapters[2].Tasks[3];
            local l_v92_ChapterTaskValue_1 = v92:GetChapterTaskValue(v95.ChapterIndex, v95.TaskIndex);
            local v97 = v92.PlayerWrapper:_getResourceValue(v95.Task.Target);
            v92.CookieValue = v97;
            local function v98() --[[ Line: 366 ]] --[[ Name: updateCookieOwnedProgress ]]
                -- upvalues: l_v92_ChapterTaskValue_1 (copy), v92 (copy), v97 (copy), l_v92_ChapterTaskValue_0 (copy), v95 (copy)
                l_v92_ChapterTaskValue_1.Progress.Value = v92.CompletedValue.Value and 2 or v97.Value;
                l_v92_ChapterTaskValue_1.Value = l_v92_ChapterTaskValue_0.Value and l_v92_ChapterTaskValue_1.Progress.Value >= v95.Task.Amount or false;
            end;
            v92.Maid:GiveTask(l_v92_ChapterTaskValue_0:GetPropertyChangedSignal("Value"):Connect(v98));
            v92.Maid:GiveTask(v97:GetPropertyChangedSignal("Value"):Connect(v98));
            v92.Maid:GiveTask(v92.CompletedValue:GetPropertyChangedSignal("Value"):Connect(v98));
            v92.Maid:GiveTask(l_v92_ChapterTaskValue_1:GetPropertyChangedSignal("Value"):Connect(v98));
            l_v92_ChapterTaskValue_1.Progress.Value = v92.CompletedValue.Value and 2 or v97.Value;
            l_v92_ChapterTaskValue_1.Value = l_v92_ChapterTaskValue_0.Value and l_v92_ChapterTaskValue_1.Progress.Value >= v95.Task.Amount or false;
            return;
        end;
    end, 
    OnCompleteCallback = function(v99) --[[ Line: 376 ]] --[[ Name: OnCompleteCallback ]]
        -- upvalues: v4 (copy)
        if not v4 then
            return;
        else
            if v99.CookieValue then
                v99.CookieValue.Value = math.max(0, v99.CookieValue.Value - 2);
            end;
            return;
        end;
    end, 
    GetVariation = v41
};
if v4 then
    v14.GetRemoteEvent("WinterAirdropNearSleighRemote").OnServerEvent:Connect(function(v101) --[[ Line: 388 ]]
        -- upvalues: l_Sonar_0 (copy)
        local v102 = l_Sonar_0("PlayerWrapper").getWrapperFromPlayer(v101);
        if not v102 then
            return;
        else
            v102.QuestsWrapper.EventSignal:Fire("WinterAirdropNearSleigh");
            return;
        end;
    end);
end;
return v100;