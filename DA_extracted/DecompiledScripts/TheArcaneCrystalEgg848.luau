local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local v3 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("WorldService");
local v8 = not v3 and l_Sonar_0("CutsceneDialogueClient");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("Constants");
local v11 = {
    "A faint pulse stirs within the fragment...", 
    "The silhouette of an ancient egg shimmers.", 
    "The Arcane Crystal Egg, hidden but yearning to be found.", 
    "You feel a connection \226\128\148 it calls to you across time.", 
    "The spirit's memory returns."
};
local l_MaxOwned_0 = v6.GetObjectFromName("MagicalSpores").MaxOwned;
local v13 = {
    Species = "Taihoa", 
    RequiredAge = "Adult"
};
local v14 = l_Sonar_0(v9.Get("Mobs"));
local v15 = {};
for v16 in v14.Fantasy.Mobs do
    table.insert(v15, v16);
end;
local function v34(v17) --[[ Line: 38 ]] --[[ Name: CreateCrystalShardTask ]]
    -- upvalues: v3 (copy), v11 (copy)
    return {
        Task = {
            Type = "InteractWithModel", 
            Target = "TheArcaneCrystalEggShardFragment" .. v17, 
            HideWhenCantInteract = true, 
            HideOnTaskCompletion = true, 
            TweenOutOnInteraction = true, 
            CanInteract = function(_, _, _, _, _) --[[ Line: 46 ]] --[[ Name: CanInteract ]]
                return true;
            end, 
            OnInteract = function(v23, v24, v25, _, _) --[[ Line: 56 ]] --[[ Name: OnInteract ]]
                -- upvalues: v3 (ref), v11 (ref), v17 (copy)
                if not v3 then
                    local v28 = 0;
                    local l_Quest_0 = v23.QuestsWrapper:GetQuest(v24.Name);
                    for v30 in ipairs(v11) do
                        if v30 == v25.SubtaskIndex or l_Quest_0:GetChapterSubTaskValue(v25.ChapterIndex, v25.TaskIndex, v30).Value then
                            v28 = v28 + 1;
                        end;
                    end;
                    local v31 = v11[v28];
                    if v31 then
                        v23.QuestsWrapper:Notify("Green", v31, "CrystalEggShardFragment" .. v17);
                    end;
                    local v32 = script["Forgotten Worlds Boom"]:Clone();
                    v32.SoundId = v32:GetAttribute("SoundId");
                    v32.Parent = script;
                    do
                        local l_v32_0 = v32;
                        task.delay(1, function() --[[ Line: 75 ]]
                            -- upvalues: l_v32_0 (ref)
                            l_v32_0:Play();
                        end);
                        l_v32_0.Ended:Wait();
                        l_v32_0:Destroy();
                        l_v32_0 = nil;
                    end;
                end;
                return true;
            end
        }
    };
end;
local function _(v35) --[[ Line: 89 ]] --[[ Name: HintIfOutOfWorld ]]
    -- upvalues: v7 (copy), v10 (copy)
    if v7.GetWorldName() == "Fantasy" then
        return;
    else
        return {
            Notification = v35, 
            NotificationChatColor = v10.PresetColors.Yellow.TextColor
        };
    end;
end;
return {
    LayoutOrder = 200, 
    QuestVersion = 1, 
    Reward = "ArcaneCrystalEgg", 
    HideUntilVisitWorld = "Fantasy", 
    QuestTokens = 1, 
    EndJournalEntry = "An ominous presence fills the chamber as I entered. Eyes watching me, and waiting... What do they want?\nI have finally found an Arcane Crystal Egg! It hums with magical energy! My search is at an end.", 
    FontFace = "rbxassetid://12187375716", 
    BackgroundImage = "rbxassetid://10997974038", 
    Chapters = {
        [1] = {
            Title = "Chapter 1 - Proving My Worth", 
            JournalEntry = "The hunt for the Arcane Crystal Egg begins. I must prove my worth before I will be granted an audience with the Spirits.", 
            Tasks = {
                [1] = {
                    Title = function(v37) --[[ Line: 113 ]] --[[ Name: Title ]]
                        return string.format("Complete %s World Missions in Fantasy World", v37.Task.Amount);
                    end, 
                    Task = {
                        Type = "CompleteWorldMissions", 
                        Target = "Fantasy", 
                        Amount = 4
                    }
                }
            }
        }, 
        [2] = {
            Title = "Chapter 2 - The Forest Calls", 
            JournalEntry = "I\226\128\153ve proven my worth to the spirits, and my journey now takes me to the forest.\nI\226\128\153ll make my way to the forest shrine. Communing with the forest spirit there will open new paths... that\226\128\153s what the whispering winds seem to suggest.", 
            JournalImage = "rbxassetid://130971641507308", 
            Tasks = {
                [1] = {
                    Title = "Travel to the the Forest Shrine", 
                    Task = {
                        Type = "AreaTrigger", 
                        Target = "FantasyForestAltar", 
                        HideOnTaskCompletion = true, 
                        HideWhenCantInteract = true, 
                        CanInteract = function(_, _, _, _, _) --[[ Line: 131 ]] --[[ Name: CanInteract ]]
                            return true;
                        end, 
                        OnInteract = function(_, _, _, _, _) --[[ Line: 134 ]] --[[ Name: OnInteract ]]
                            return true;
                        end
                    }, 
                    Hint = function(_, _, _, _) --[[ Line: 138 ]] --[[ Name: Hint ]]
                        -- upvalues: v7 (copy), v10 (copy)
                        return (if v7.GetWorldName() == "Fantasy" then nil else {
                            Notification = "Find the Forest Shrine in Fantasy World", 
                            NotificationChatColor = v10.PresetColors.Yellow.TextColor
                        }) or {
                            PointToClosestInteraction = {
                                Target = "FantasyForestAltar", 
                                Distance = 150, 
                                SearchRadius = 9999
                            }
                        };
                    end
                }, 
                [2] = {
                    Title = function(v52) --[[ Line: 149 ]] --[[ Name: Title ]]
                        -- upvalues: v6 (copy), v5 (copy)
                        local v53 = v6.GetObjectFromName(v52.Task.Target);
                        local v54 = v53 and v5.GetDisplayName(v53.Name, v53) or v52.Task.Target;
                        return string.format("Collect %s %s for the Forest Spirits", v52.Task.Amount, v54);
                    end, 
                    Task = {
                        Type = "OwnItem", 
                        Target = "MagicalSpores", 
                        Amount = l_MaxOwned_0
                    }
                }, 
                [3] = {
                    Title = string.format("Tame and grow a %s Dragon to %s age", v13.Species, v13.RequiredAge), 
                    Task = {
                        Type = "OwnDragonSpecies", 
                        Target = v13.Species, 
                        RequiredAge = v13.RequiredAge
                    }
                }, 
                [4] = {
                    Title = "Offer a Taihoa and Magical Spores to the Forest Spirits", 
                    Hint = function(_, _, v57, _) --[[ Line: 162 ]] --[[ Name: Hint ]]
                        -- upvalues: v13 (copy), v7 (copy), v10 (copy)
                        local v59 = string.format("Offer an %s %s and Magical Spores to the Forest Spirits in Fantasy World", v13.RequiredAge, v13.Species);
                        return (if v7.GetWorldName() == "Fantasy" then nil else {
                            Notification = v59, 
                            NotificationChatColor = v10.PresetColors.Yellow.TextColor
                        }) or {
                            PointToClosestInteraction = {
                                Target = v57.Task.Target, 
                                Distance = 150, 
                                SearchRadius = 9999
                            }
                        };
                    end, 
                    Task = {
                        Type = "InteractWithModel", 
                        Target = "FantasyForestAltar", 
                        HideOnTaskCompletion = true, 
                        HideOutOfChapter = true, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        OfferDragonInteraction = v13, 
                        CanInteract = function(v60, v61, v62, v63, _) --[[ Line: 177 ]] --[[ Name: CanInteract ]]
                            -- upvalues: v6 (copy), v5 (copy)
                            if not v60.QuestsWrapper:ArePriorTasksComplete(script.Name, v62.ChapterIndex, v62.TaskIndex) then
                                if v63 then
                                    v60.QuestsWrapper:Notify("Red", "You must complete the prior tasks to do this");
                                end;
                                return;
                            else
                                local l_Task_0 = v61.Chapters[2].Tasks[2].Task;
                                local v66 = v6.GetObjectFromName(l_Task_0.Target);
                                local v67 = v66 and v5.GetDisplayName(v66.Name, v66) or l_Task_0.Target;
                                local v68 = v60:_getResourceValue(l_Task_0.Target);
                                local l_Amount_0 = l_Task_0.Amount;
                                if not v68 or l_Amount_0 > v68.Value then
                                    if v63 then
                                        v60.QuestsWrapper:Notify("Red", string.format("You are missing %s %ss", l_Amount_0 - v68.Value, v67));
                                    end;
                                    return;
                                else
                                    return true;
                                end;
                            end;
                        end, 
                        OnInteract = function(v70, v71, _, _, v74) --[[ Line: 199 ]] --[[ Name: OnInteract ]]
                            -- upvalues: v3 (copy), v6 (copy), v8 (copy)
                            if v3 then
                                local l_Task_1 = v71.Chapters[2].Tasks[2].Task;
                                local _ = v6.GetObjectFromName(l_Task_1.Target);
                                local v77 = v70:_getResourceValue(l_Task_1.Target);
                                if not v77 or v77.Value < l_Task_1.Amount then
                                    return false;
                                elseif not v74 then
                                    return false;
                                elseif not v74.DragonValue then
                                    return false;
                                else
                                    v70.DragonWrapper:_unequip(v74.DragonValue.Name);
                                    v77.Value = v77.Value - l_Task_1.Amount;
                                    v74.DragonValue:Destroy();
                                    return true;
                                end;
                            else
                                local v78 = script.Cutscene1:Clone();
                                v78.Parent = workspace;
                                for _, v80 in ipairs(v78.SpawnParticles:GetChildren()) do
                                    v80:Emit(25);
                                end;
                                v78.ForestSpirit.AnimationController.Animator:LoadAnimation(v78.ForestSpirit.AnimationController.Animation):Play();
                                v8.CreateSequence({
                                    Type = "ForestSpirit", 
                                    Sequence = {
                                        {
                                            FieldOfView = 50, 
                                            PointName = "ForestSpiritStart", 
                                            Dialogue = {
                                                {
                                                    Text = "A new hand touches the forest shrine!", 
                                                    Wait = 6
                                                }, 
                                                {
                                                    Text = "Adventurer. I sense your intentions. But my memory is fragmented.", 
                                                    Wait = 7
                                                }, 
                                                {
                                                    Text = "My memory fragments are scattered across the world. Retrieve them, and I will remember where the Arcane Crystal Egg is.", 
                                                    Wait = 7
                                                }, 
                                                {
                                                    Text = "Be warned... a malignant corruption has entrapped these burrows. The Darkvine.", 
                                                    Wait = 7
                                                }
                                            }
                                        }
                                    }, 
                                    OnEnd = function() --[[ Line: 254 ]] --[[ Name: OnEnd ]]
                                        -- upvalues: v78 (copy)
                                        for _, v82 in ipairs(v78.SpawnParticles:GetChildren()) do
                                            v82:Emit(25);
                                        end;
                                        v78.ForestSpirit:Destroy();
                                        game.Debris:AddItem(v78, 5);
                                    end
                                });
                                return;
                            end;
                        end, 
                        RequiredItemsBillboardItems = {
                            {
                                Dragon = v13.Species
                            }, 
                            {
                                Item = "MagicalSpores", 
                                Amount = l_MaxOwned_0
                            }
                        }
                    }
                }
            }
        }, 
        [3] = {
            Title = "Chapter 3 - The Spirit of the Forest", 
            JournalEntry = "The forest spirit is real, but its memory is fractured, scattered across the land.\nI\226\128\153m searching for its memory fragments, hidden in burrows around the world.\nThey warn of a dark presence in the burrows. A twisted vine that corrupts everything it touches. I must be very careful. What is this evil vine, and why is it here?", 
            Tasks = {
                [1] = {
                    Title = "Obtain the Spirit's Memory Fragments from the Burrows", 
                    Task = {
                        Type = "SubtaskList", 
                        RequiredSubtasksComplete = 5
                    }, 
                    Subtasks = {
                        [1] = v34(1), 
                        [2] = v34(2), 
                        [3] = v34(3), 
                        [4] = v34(4), 
                        [5] = v34(5), 
                        [6] = v34(6), 
                        [7] = v34(7), 
                        [8] = v34(8)
                    }, 
                    Hint = function(_, _, _, _) --[[ Line: 294 ]] --[[ Name: Hint ]]
                        -- upvalues: v10 (copy)
                        return {
                            Notification = "You can find Memory Fragments hidden in burrows around Fantasy World.", 
                            NotificationChatColor = v10.PresetColors.Yellow.TextColor
                        };
                    end
                }, 
                [2] = {
                    Title = function(v87) --[[ Line: 302 ]] --[[ Name: Title ]]
                        return string.format("Destroy %s Darkvines", v87.Task.Amount);
                    end, 
                    Task = {
                        Type = "DestroyDestructibles", 
                        Amount = 20, 
                        Target = "Destructible_EvilRoot"
                    }, 
                    CompletionMessage = "The evil has been cleansed!"
                }, 
                [3] = {
                    Title = "Return to the Forest Spirit", 
                    Task = {
                        Type = "InteractWithModel", 
                        Target = "FantasyForestAltar2", 
                        HideOnTaskCompletion = true, 
                        HideWhenCantInteract = true, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        CanInteract = function(v88, _, v90, v91, _) --[[ Line: 314 ]] --[[ Name: CanInteract ]]
                            if not v88.QuestsWrapper:ArePriorTasksComplete(script.Name, v90.ChapterIndex, v90.TaskIndex) then
                                if v91 then
                                    v88.QuestsWrapper:Notify("Red", "You must complete the prior tasks to do this");
                                end;
                                return;
                            else
                                return true;
                            end;
                        end, 
                        OnInteract = function(_, _, _, _, _) --[[ Line: 324 ]] --[[ Name: OnInteract ]]
                            -- upvalues: v3 (copy), v8 (copy)
                            if v3 then
                                return true;
                            else
                                local v98 = script.Cutscene1:Clone();
                                v98.Parent = workspace;
                                for _, v100 in ipairs(v98.SpawnParticles:GetChildren()) do
                                    v100:Emit(25);
                                end;
                                v98.ForestSpirit.AnimationController.Animator:LoadAnimation(v98.ForestSpirit.AnimationController.Animation):Play();
                                v8.CreateSequence({
                                    Type = "ForestSpirit", 
                                    Sequence = {
                                        {
                                            FieldOfView = 50, 
                                            PointName = "ForestSpiritStart", 
                                            Dialogue = {
                                                {
                                                    Text = "Adventurer! I remember everything.", 
                                                    Wait = 6
                                                }, 
                                                {
                                                    Text = "The egg you seek, it is located atop the highest peak in Fantasy, deep within the ancient ruins.", 
                                                    Wait = 7
                                                }, 
                                                {
                                                    Text = "Go and retrieve your egg. But be careful. A dark presence lays within...", 
                                                    Wait = 7
                                                }
                                            }
                                        }
                                    }, 
                                    OnEnd = function() --[[ Line: 358 ]] --[[ Name: OnEnd ]]
                                        -- upvalues: v98 (copy)
                                        for _, v102 in ipairs(v98.SpawnParticles:GetChildren()) do
                                            v102:Emit(25);
                                        end;
                                        v98.ForestSpirit:Destroy();
                                        game.Debris:AddItem(v98, 5);
                                    end
                                });
                                return true;
                            end;
                        end, 
                        PointToLocation = Vector3.new()
                    }
                }
            }
        }, 
        [4] = {
            Title = "Chapter 4 - Ruins of the Ancients", 
            JournalEntry = "The spirit\226\128\153s memory has returned, and its led me to the forgotten ancient ruins, high in the fantasy world\226\128\153s misty peaks.\nAt the heart of the ruins is a locked door, and something tells me the Arcane Crystal Egg lies beyond. \nThe key, however, is elusive; it seems bound to the creatures haunting these ruins. I\226\128\153ve started clearing the enemies, one of them must hold the key.", 
            JournalImage = "rbxassetid://127838418285724", 
            Tasks = {
                [1] = {
                    Title = "Find the Ancient Ruins", 
                    Task = {
                        Type = "AreaTrigger", 
                        Target = "TheArcaneCrystalAncientRuins", 
                        HideOnTaskCompletion = true, 
                        HideWhenCantInteract = true, 
                        TweenOutOnInteraction = true, 
                        CanInteract = function(v103, _, v105, _, _) --[[ Line: 388 ]] --[[ Name: CanInteract ]]
                            if not v103.QuestsWrapper:ArePriorTasksComplete(script.Name, v105.ChapterIndex, v105.TaskIndex) then
                                return false;
                            else
                                return true;
                            end;
                        end, 
                        OnInteract = function(_, _, _, _, _) --[[ Line: 392 ]] --[[ Name: OnInteract ]]
                            return true;
                        end
                    }, 
                    Hint = function(_, _, _, _) --[[ Line: 396 ]] --[[ Name: Hint ]]
                        -- upvalues: v7 (copy), v10 (copy)
                        return (if v7.GetWorldName() == "Fantasy" then nil else {
                            Notification = "Find the Ancient Ruins in Fantasy World", 
                            NotificationChatColor = v10.PresetColors.Yellow.TextColor
                        }) or {
                            PointToClosestInteraction = {
                                Target = "TheArcaneCrystalEggDoor", 
                                Distance = 150, 
                                SearchRadius = 9999
                            }
                        };
                    end
                }, 
                [2] = {
                    Title = "Unlock the door to the Ancient Ruins", 
                    Task = {
                        Type = "OpenDoorClass", 
                        Target = "TheArcaneCrystalEggDoor", 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        RequiredItems = {
                            {
                                Item = "KeyArcaneCrystal", 
                                Amount = 1
                            }
                        }, 
                        CanInteract = function(v117, _, v119, _, _) --[[ Line: 417 ]] --[[ Name: CanInteract ]]
                            -- upvalues: v6 (copy), v5 (copy)
                            for _, v123 in ipairs(v119.Task.RequiredItems) do
                                local v124 = v6.GetObjectFromName(v123.Item);
                                local v125 = v124 and v5.GetDisplayName(v124.Name, v124) or v123.Item;
                                local v126 = v117:_getResourceValue(v123.Item);
                                local l_Amount_1 = v123.Amount;
                                if not v126 or l_Amount_1 > v126.Value then
                                    v117.QuestsWrapper:Notify("Red", string.format("You are missing %s %s", l_Amount_1 - v126.Value, v125));
                                    return false;
                                end;
                            end;
                            return true;
                        end, 
                        OnInteract = function(v128, _, v130, _, _) --[[ Line: 430 ]] --[[ Name: OnInteract ]]
                            for _, v134 in ipairs(v130.Task.RequiredItems) do
                                local v135 = v128:_getResourceValue(v134.Item);
                                local l_Amount_2 = v134.Amount;
                                v135.Value = math.clamp(v135.Value - l_Amount_2, 0, v135.Value);
                            end;
                            return true;
                        end
                    }, 
                    MobDropsAfterKilledAmount = {
                        World = "Fantasy", 
                        Mobs = v15, 
                        Amount = 5, 
                        Items = {
                            {
                                Item = "KeyArcaneCrystal", 
                                DropAmount = NumberRange.new(1, 1), 
                                DropChance = 100, 
                                MaxOwned = 1
                            }
                        }
                    }, 
                    Hint = function(_, _, _, _) --[[ Line: 464 ]] --[[ Name: Hint ]]
                        -- upvalues: v10 (copy)
                        return {
                            Notification = "To get the key, defeat monsters in Fantasy World!", 
                            NotificationChatColor = v10.PresetColors.Yellow.TextColor
                        };
                    end
                }, 
                [3] = {
                    Title = "Claim the Arcane Crystal Egg", 
                    Task = {
                        Type = "InteractWithModel", 
                        Target = "TheArcaneCrystalEggNest", 
                        InteractRange = {
                            Min = 80, 
                            Max = 100
                        }, 
                        HideOnTaskCompletion = true, 
                        HideWhenCantInteract = true, 
                        IsNestInteraction = "ArcaneCrystalEgg", 
                        TweenOutOnInteraction = true, 
                        HideTaskFrameWhenCantInteract = true, 
                        RequirePriorTasksComplete = true, 
                        CanInteract = function(v141, _, v143, _, _) --[[ Line: 481 ]] --[[ Name: CanInteract ]]
                            if not v141.QuestsWrapper:ArePriorTasksComplete(script.Name, v143.ChapterIndex, v143.TaskIndex) then
                                return false;
                            else
                                return true;
                            end;
                        end, 
                        OnInteract = function(_, _, _, _, _) --[[ Line: 485 ]] --[[ Name: OnInteract ]]
                            -- upvalues: v3 (copy)
                            if v3 then
                                return true;
                            else
                                return true;
                            end;
                        end, 
                        EggNestBeforeEggDrop = function() --[[ Line: 492 ]] --[[ Name: EggNestBeforeEggDrop ]]
                            -- upvalues: v6 (copy), l_Sonar_0 (copy), v8 (copy), l_TweenService_0 (copy)
                            local l_Eyes_0 = v6.GetWorkspaceInteraction("Quests"):WaitForChild("Cutscenes"):WaitForChild("Eyes");
                            local v152 = l_Sonar_0("CameraShaker");
                            local l_CurrentCamera_0 = workspace.CurrentCamera;
                            local v155 = v152.new(Enum.RenderPriority.Camera.Value, "Quest_" .. tick(), function(v154) --[[ Line: 496 ]]
                                -- upvalues: l_CurrentCamera_0 (copy)
                                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v154;
                            end);
                            v155:Start();
                            local v156 = nil;
                            v8.CreateSequence({
                                Type = "", 
                                Sequence = {
                                    {
                                        FieldOfView = 50, 
                                        PointName = "ArcaneEyesStart", 
                                        Dialogue = {
                                            {
                                                Text = "*Rumbles*", 
                                                Wait = 6, 
                                                CanSkip = false, 
                                                Before = function() --[[ Line: 512 ]] --[[ Name: Before ]]
                                                    -- upvalues: v156 (ref), l_CurrentCamera_0 (copy), v155 (copy), v152 (copy), l_Eyes_0 (copy), l_TweenService_0 (ref)
                                                    v156 = l_CurrentCamera_0.CFrame;
                                                    v155:ShakeSustain(v152.Presets.Vibration);
                                                    for _, v158 in ipairs(l_Eyes_0.Wall:GetChildren()) do
                                                        if v158.ClassName == "Sound" then
                                                            v158.SoundId = v158:GetAttribute("SoundId") or "";
                                                        end;
                                                    end;
                                                    l_Eyes_0.Wall.BreathHit.Volume = 0;
                                                    l_Eyes_0.Wall.BreathHit:Play();
                                                    l_TweenService_0:Create(l_Eyes_0.Wall.BreathHit, TweenInfo.new(0.2), {
                                                        Volume = 1
                                                    }):Play();
                                                end
                                            }, 
                                            {
                                                Before = function() --[[ Line: 527 ]] --[[ Name: Before ]]
                                                    -- upvalues: l_TweenService_0 (ref), l_Eyes_0 (copy), v155 (copy)
                                                    l_TweenService_0:Create(l_Eyes_0.Wall.BreathHit, TweenInfo.new(0.5), {
                                                        Volume = 1
                                                    }):Play();
                                                    task.delay(1, function() --[[ Line: 529 ]]
                                                        -- upvalues: l_Eyes_0 (ref), v155 (ref)
                                                        l_Eyes_0.Wall.Transparency = 1;
                                                        l_Eyes_0.Wall.Destroyed.SoundId = l_Eyes_0.Wall.Destroyed:GetAttribute("SoundId") or "";
                                                        l_Eyes_0.Wall.Destroyed:Play();
                                                        l_Eyes_0.Wall.BreathHit:Stop();
                                                        for _, v160 in ipairs(l_Eyes_0.ParticlesPart:GetChildren()) do
                                                            v160:Emit(v160:GetAttribute("Emit") or 25);
                                                        end;
                                                        task.wait(0.1);
                                                        v155:StopSustained(2);
                                                        l_Eyes_0.Wall.SummonSound.SoundId = l_Eyes_0.Wall.SummonSound:GetAttribute("SoundId") or "";
                                                        l_Eyes_0.Wall.SummonSound:Play();
                                                    end);
                                                end, 
                                                Text = "*The wall crumbles*", 
                                                Wait = 2, 
                                                CanSkip = false
                                            }, 
                                            {
                                                Text = "The eyes appear to be following you...", 
                                                Wait = 6, 
                                                CanSkip = false, 
                                                Before = function() --[[ Line: 551 ]] --[[ Name: Before ]]
                                                    -- upvalues: v155 (copy), l_TweenService_0 (ref), l_CurrentCamera_0 (copy), v156 (ref)
                                                    v155:Destroy();
                                                    l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(0.25), {
                                                        CFrame = v156
                                                    }):Play();
                                                end
                                            }
                                        }
                                    }
                                }, 
                                OnEnd = function() --[[ Line: 559 ]] --[[ Name: OnEnd ]]
                                    -- upvalues: l_Eyes_0 (copy)
                                    l_Eyes_0.Wall.Transparency = 0;
                                end
                            });
                            task.wait(16);
                        end
                    }
                }
            }
        }
    }, 
    OtherInteractions = {
        {
            ChapterIndex = 2, 
            TaskIndex = 2, 
            Task = {
                Target = "TheArcaneCrystalEggMagicalSpores", 
                InteractRange = {
                    Min = 30, 
                    Max = 40
                }, 
                CooldownTime = 300, 
                HideOnCooldown = true, 
                DontCompleteOnInteract = true, 
                TweenOutOnInteraction = true, 
                GetCanInteractSignals = function(v161, v162, v163, _, _) --[[ Line: 581 ]] --[[ Name: GetCanInteractSignals ]]
                    return {
                        v161:_getResourceValue(v162.Chapters[v163.ChapterIndex].Tasks[v163.TaskIndex].Task.Target):GetPropertyChangedSignal("Value")
                    };
                end, 
                CanInteract = function(v166, v167, v168, _, v170) --[[ Line: 589 ]] --[[ Name: CanInteract ]]
                    if not v170 then
                        return false;
                    else
                        local v171 = v167.Chapters[v168.ChapterIndex].Tasks[v168.TaskIndex];
                        local v172 = v166:_getResourceValue(v171.Task.Target);
                        if not v172 then
                            return false;
                        elseif v172.Value >= v171.Task.Amount then
                            return false;
                        else
                            return true;
                        end;
                    end;
                end, 
                OnInteract = function(v173, v174, v175, v176, _) --[[ Line: 597 ]] --[[ Name: OnInteract ]]
                    -- upvalues: v3 (copy)
                    if v3 then
                        local v178 = v174.Chapters[v175.ChapterIndex].Tasks[v175.TaskIndex];
                        local v179 = Random.new():NextInteger(1, 3);
                        v173.QuestsWrapper:CreateDrops({
                            {
                                Item = v178.Task.Target, 
                                Amount = v179
                            }
                        }, v176.PrimaryPart);
                        return true;
                    else
                        return;
                    end;
                end, 
                HideWhenCantInteract = true, 
                HideOnTaskCompletion = true
            }
        }
    }
};