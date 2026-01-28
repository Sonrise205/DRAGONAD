local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("QuestTypes");
local v5 = l_Sonar_0("WorldService");
local v6 = l_Sonar_0("Constants");
local l_quest_0 = v4.quest;
local l_questChapter_0 = v4.questChapter;
local l_questTask_0 = v4.questTask;
local function _() --[[ Line: 21 ]] --[[ Name: getRodgerPosition ]]
    -- upvalues: v6 (copy)
    return v6.RodgerPosition;
end;
local function v13(v11) --[[ Line: 25 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v5 (copy), v3 (copy), v6 (copy)
    if v5.GetWorldName() == "Lobby" then
        return;
    else
        local l_Attribute_0 = v3.GetWorkspaceInteraction("WorldTeleports"):GetAttribute("PadPosition");
        return {
            Notification = v11, 
            NotificationChatColor = v6.PresetColors.Yellow.TextColor, 
            PointToPosition = l_Attribute_0 and {
                Target = l_Attribute_0, 
                Distance = 100
            } or nil
        };
    end;
end;
return (l_quest_0({
    BackgroundImage = "rbxassetid://88214137927848", 
    BackgroundImageColor = Color3.new(1, 1, 1), 
    ForcedDisplayName = "Ancient Lore Stones", 
    Unrepeatable = true, 
    LayoutOrder = 0, 
    QuestVersion = 1, 
    Description = "Discover ancient lore stones scattered across the worlds. Complete Rodger's introductory quest to begin your journey of going back in time.", 
    EndJournalEntry = "Congratulations! You have collected all ancient lore stones and earned the prestigious Timekeeper title. The secrets of the past are now yours to guard.", 
    FontFace = "rbxassetid://12187368843", 
    StartNPCQuest = "Rodger", 
    Reward = "Timekeeper", 
    DisplayRewards = {
        {
            Item = "Timekeeper", 
            Amount = 1, 
            Type = "Completion"
        }, 
        {
            Item = "Coins", 
            Amount = 64000, 
            Type = "Progression", 
            Tooltip = function(v14) --[[ Line: 64 ]] --[[ Name: Tooltip ]]
                -- upvalues: l_Sonar_0 (copy)
                local v15 = l_Sonar_0("LoreStoneQuestHandler");
                local v16 = l_Sonar_0("FormatNumber");
                local v17 = v15.GetCoinsEarned(v14);
                local v18 = v15.GetTotalPossibleCoins();
                return string.format("Rewarded %s/%s coins", v16.splice(v17), v16.splice(v18));
            end
        }
    }, 
    Chapters = {
        l_questChapter_0({
            Title = "The Scholar's Invitation", 
            JournalEntry = "A scholar named Rodger in Origins has been researching ancient lore stones scattered across the worlds.\nIf I want to learn about these mysterious artifacts and begin collecting them, I should speak with him first.", 
            Tasks = {
                l_questTask_0({
                    Title = "Talk to Rodger in Origins.", 
                    Description = "Visit Rodger in Origins to learn about the ancient lore stones", 
                    Hint = function() --[[ Line: 89 ]] --[[ Name: Hint ]]
                        -- upvalues: v13 (copy), v6 (copy)
                        return v13("Rodger is in Origins World") or {
                            Notification = "Talk to Rodger to learn about ancient lore stones", 
                            NotificationChatColor = v6.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = v6.RodgerPosition, 
                                Distance = 60
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "RodgerLoreStonesStart", 
                        Amount = 1, 
                        OnProgression = function(v19, _, _, _, _, _) --[[ Line: 104 ]] --[[ Name: OnProgression ]]
                            -- upvalues: v1 (copy)
                            if not v1 then
                                return;
                            else
                                v19.PlayerWrapper.QuestsWrapper:PinQuest(v19.QuestValue);
                                return;
                            end;
                        end
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Ancient Foundations", 
            JournalEntry = "Rodger has tasked you with finding your first five ancient lore stones. These artifacts will unlock your understanding of the deeper mysteries.", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect Your First 5 Lore Stones", 
                    Description = "Find and collect 5 ancient lore stones to complete Rodger's initial quest", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 5, 
                        DontCompleteOnInteract = true
                    }, 
                    Hint = function(v25, v26, v27) --[[ Line: 129 ]] --[[ Name: Hint ]]
                        -- upvalues: v13 (copy), v6 (copy)
                        local l_ChapterTaskValue_0 = v25.QuestsWrapper:GetQuest(v26.Name):GetChapterTaskValue(v27.ChapterIndex, v27.TaskIndex);
                        local v29 = l_ChapterTaskValue_0 and l_ChapterTaskValue_0.Progress.Value or 0;
                        return v13("Return to Origins World!") or {
                            Notification = "Lore Stones are hidden around the world!", 
                            NotificationChatColor = v6.PresetColors.Yellow.TextColor, 
                            PointToPosition = v29 == 0 and {
                                Target = Vector3.new(-746.5579833984375, 72.08499908447266, -195.4949951171875, 0), 
                                Distance = 35
                            } or nil
                        };
                    end
                }), 
                l_questTask_0({
                    Title = "Return to Rodger in Origins.", 
                    Description = "Return to Rodger in Origins with your findings", 
                    Hint = function() --[[ Line: 149 ]] --[[ Name: Hint ]]
                        -- upvalues: v13 (copy), v6 (copy)
                        return v13("Rodger is in Origins World") or {
                            Notification = "Return to Rodger to report on your findings", 
                            NotificationChatColor = v6.PresetColors.Yellow.TextColor, 
                            PointToPosition = {
                                Target = v6.RodgerPosition, 
                                Distance = 50
                            }
                        };
                    end, 
                    Task = {
                        Type = "EventSignal", 
                        Target = "RodgerLoreStonesReturn", 
                        Amount = 1, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        OnProgression = function(v30, _, _, _, _, _) --[[ Line: 166 ]] --[[ Name: OnProgression ]]
                            -- upvalues: v1 (copy)
                            if not v1 then
                                return;
                            else
                                v30.PlayerWrapper:GiveItem("Currency", "Coins", 10000, v30.QuestData.Name);
                                return;
                            end;
                        end
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Ongoing Journey", 
            JournalEntry = "Five more Ancient Lore Stones have appeared in Grasslands. I should go and study them.", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect 5 More Lore Stones", 
                    Description = "Find and collect 5 ancient lore stones", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 5, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Jungle and Volcano Rumors", 
            JournalEntry = "Rumors of Lore Stones in Jungle and Volcano Worlds have been circulating... Are they true?", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect 10 More Lore Stones", 
                    Description = "Find and collect 10 ancient lore stones", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 10, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Tundra and Ocean", 
            JournalEntry = "Lore Stones have appeared in Tundra and Ocean Worlds. ", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect 10 More Lore Stones", 
                    Description = "Find and collect 10 ancient lore stones", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 10, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Desert, Fantasy, and Wasteland", 
            JournalEntry = "Lore Stones have appeared in Desert, Fantasy, and Wasteland Worlds. ", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect 15 More Lore Stones", 
                    Description = "Find and collect 15 ancient lore stones", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 15, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Prehistoric", 
            JournalEntry = "Lore Stones have appeared in Prehistoric World. ", 
            Tasks = {
                l_questTask_0({
                    Title = "Collect 5 More Lore Stones", 
                    Description = "Find and collect 5 ancient lore stones", 
                    Task = {
                        Type = "LoreStone", 
                        Target = "LoreStone", 
                        Amount = 5, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        }), 
        l_questChapter_0({
            Title = "Coming Soon....", 
            JournalEntry = "More Lore Stones coming next week!", 
            Tasks = {
                l_questTask_0({
                    Title = "Come back next week to continue", 
                    Description = "Come back next week to continue", 
                    Task = {
                        Type = "EventSignal", 
                        Target = "LoreStoneNeverCallLol", 
                        Amount = 1, 
                        DontCompleteOnInteract = true
                    }
                })
            }
        })
    }
}));