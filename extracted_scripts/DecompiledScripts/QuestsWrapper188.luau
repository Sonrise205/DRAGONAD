local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_StarterGui_0 = game:GetService("StarterGui");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = not v5 and l_Sonar_0("ContextualUtils");
local v8 = l_Sonar_0("DataUtils");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonService");
local v11 = l_Sonar_0("GameUtils");
local v12 = l_Sonar_0("Maid");
local v13 = not v5 and l_Sonar_0("NotificationsClient");
local v14 = not v5 and l_Sonar_0("PromptClient");
local v15 = l_Sonar_0("PushNotificationsService");
local v16 = l_Sonar_0("QuestClass");
local v17 = l_Sonar_0("QuestsService");
local v18 = l_Sonar_0("RemoteUtils");
local v19 = l_Sonar_0("Signal");
local v20 = not v5 and l_Sonar_0("TextChatClient");
local v21 = l_Sonar_0("TimeUtils");
local v22 = not v5 and l_Sonar_0("TranslationHelper");
local v23 = l_Sonar_0("WorldService");
local v24 = l_Sonar_0("TutorialService");
local v25 = l_Sonar_0("MutationUtils");
local v26 = nil;
local v27 = nil;
local v28 = nil;
local v29 = l_Sonar_0("Constants");
local v30 = v11.GetCurrencyFromName("QuestToken");
local v31 = not v5 and game:GetService("Players").LocalPlayer;
local v32 = Random.new();
local v33 = false;
local v34 = {};
local v35 = v18.GetRemoteEvent("QuestSendDropsRemote");
local v36 = v18.GetRemoteEvent("PinQuestRemote");
local v37 = v18.GetRemoteEvent("QuestViewedRemote");
local v38 = v18.GetRemoteFunction("QuestOfferDragonRemote");
local v39 = v18.GetRemoteEvent("AbandonQuestRemote");
local function v40() --[[ Line: 56 ]] --[[ Name: LoadQuestModules ]]
    -- upvalues: v5 (copy), l_Players_0 (copy), v26 (ref), l_Sonar_0 (copy), v27 (ref), v28 (ref), v33 (ref)
    if not v5 then
        while not l_Players_0.LocalPlayer:GetAttribute("LoadedWrappers") do
            task.wait();
        end;
    end;
    v26 = l_Sonar_0("QuestInteractionClass");
    v27 = not v5 and l_Sonar_0("ItemDropClass");
    v28 = not v5 and l_Sonar_0("PinnedQuestClass");
    l_Sonar_0("QuestAreaTriggerClass");
    l_Sonar_0("QuestOpenableDoorClass");
    v33 = true;
end;
v0.new = function(v41) --[[ Line: 74 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v12 (copy), v31 (copy), v5 (copy), v19 (copy), v33 (ref), v34 (copy)
    local v42 = setmetatable({}, v0);
    v42.Maid = v12.new();
    v42.Player = v41.Player;
    v42.IsLocalPlayer = v31 and v42.Player == v31;
    if not v5 and not v42.IsLocalPlayer then
        return v42;
    else
        v42.PlayerWrapper = v41;
        v42.PlayerWrapper.QuestsWrapper = v42;
        v42.Data = v42.PlayerWrapper.PlayerData:WaitForChild("Quests");
        v42.Quests = {};
        v42.PinnedQuestChanged = v19.new();
        v42.Maid:GiveTask(v42.PinnedQuestChanged);
        v42.UpdatedSinceLastViewChanged = v19.new();
        v42.Maid:GiveTask(v42.UpdatedSinceLastViewChanged);
        v42.QuestCompleted = v19.new();
        v42.Maid:GiveTask(v42.QuestCompleted);
        v42.Drops = {};
        v42.QuestCreatedSignal = v19.new();
        v42.Maid:GiveTask(v42.QuestCreatedSignal);
        if v5 then
            v42:InitServer();
        else
            task.spawn(function() --[[ Line: 109 ]]
                -- upvalues: v33 (ref), v42 (copy)
                if not v33 then
                    repeat
                        task.wait();
                    until v33;
                end;
                v42:InitClient();
            end);
        end;
        v42:InitQuestListener();
        if v5 then
            v42:StartDragonListener();
        end;
        v42.PlayerWrapper.OnRemovedSignal:Connect(function() --[[ Line: 126 ]]
            -- upvalues: v42 (copy)
            v42:_Destroy();
        end);
        v34[v42.Player] = v42;
        return v42;
    end;
end;
v0.Destroy = function(_) --[[ Line: 136 ]] --[[ Name: Destroy ]]

end;
v0._Destroy = function(v44) --[[ Line: 140 ]] --[[ Name: _Destroy ]]
    -- upvalues: v34 (copy)
    v34[v44.Player] = nil;
    v44.Maid:Destroy();
    setmetatable(v44, nil);
end;
v0.Notify = function(_, v46, v47, v48, v49) --[[ Line: 147 ]] --[[ Name: Notify ]]
    -- upvalues: v13 (copy), v20 (copy), v22 (copy), l_StarterGui_0 (copy)
    if not v13 then
        return;
    else
        v13.Notify({
            Message = v47, 
            Type = v48 or "QuestNotification", 
            Preset = v46
        });
        if v49 then
            task.spawn(function() --[[ Line: 157 ]]
                -- upvalues: v20 (ref), v22 (ref), v47 (copy), v49 (copy), l_StarterGui_0 (ref)
                v20.DisplayBroadcastedMessage(v22.Translate(v47), "QU", v49);
                l_StarterGui_0:SetCore("ChatMakeSystemMessage", {
                    Text = ("[Quest] %s"):format(v22.Translate(v47)), 
                    Color = v49
                });
            end);
        end;
        return;
    end;
end;
v0.CreateQuest = function(v50, v51) --[[ Line: 168 ]] --[[ Name: CreateQuest ]]
    -- upvalues: v16 (copy), v5 (copy)
    if table.find({
        "CuratedQuests", 
        "DailyQuests", 
        "auw", 
        "auy"
    }, v51.Name) then
        return;
    else
        v50.Quests[v51] = v16.new(v51, v50.PlayerWrapper);
        v50.Quests[v51].Maid:GiveTask(function() --[[ Line: 175 ]]
            -- upvalues: v50 (copy), v51 (copy)
            v50.Quests[v51] = nil;
        end);
        v50.Quests[v51].PinnedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 178 ]]
            -- upvalues: v50 (copy)
            v50.PinnedQuestChanged:Fire();
        end);
        v50.Quests[v51].UpdatedSinceLastViewValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 181 ]]
            -- upvalues: v50 (copy)
            v50.UpdatedSinceLastViewChanged:Fire();
        end);
        v50.Quests[v51].CanSeeChangedSignal:Connect(function() --[[ Line: 184 ]]
            -- upvalues: v50 (copy)
            v50.UpdatedSinceLastViewChanged:Fire();
        end);
        if v50.Quests[v51].QuestData and v50.Quests[v51].QuestData.HideUntilVisitWorld then
            if not v50.ConnectedEnteredWorlds then
                v50.ConnectedEnteredWorlds = {};
            end;
            if not v50.ConnectedEnteredWorlds[v50.Quests[v51].QuestData.HideUntilVisitWorld] then
                v50.ConnectedEnteredWorlds[v50.Quests[v51].QuestData.HideUntilVisitWorld] = true;
                local l_FirstChild_0 = v50.PlayerWrapper.PlayerData.Worlds:FindFirstChild(v50.Quests[v51].QuestData.HideUntilVisitWorld);
                local v53 = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("Entered");
                if v53 then
                    v50.Maid:GiveTask(v53:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 200 ]]
                        -- upvalues: v50 (copy)
                        v50.UpdatedSinceLastViewChanged:Fire();
                    end));
                end;
            end;
        end;
        if v50.Quests[v51].QuestData and v50.Quests[v51].QuestData.AlertQuestExists and not v5 then
            local v54 = "Alert_" .. v51.Name;
            if v50.PlayerWrapper.AlertsWrapper:HasAlert(v54) then
                v50:RunQuestAlert(v50.Quests[v51].QuestData.AlertQuestExists, v54);
            end;
        end;
        v50.QuestCreatedSignal:Fire();
        return;
    end;
end;
v0.RunQuestAlert = function(v55, v56, v57) --[[ Line: 220 ]] --[[ Name: RunQuestAlert ]]
    -- upvalues: v24 (copy), v13 (copy), v29 (copy)
    local function v58() --[[ Line: 221 ]] --[[ Name: run ]]
        -- upvalues: v24 (ref), v55 (copy), v13 (ref), v56 (copy), v57 (copy)
        if not v24.HasCompletedPrimaryTutorial(v55.PlayerWrapper) then
            return;
        else
            v55.Maid:GiveTask(task.delay(10, function() --[[ Line: 226 ]]
                -- upvalues: v13 (ref), v56 (ref), v55 (ref), v57 (ref)
                v13.Notify({
                    Message = v56, 
                    Type = "QuestAlertNotification", 
                    Preset = "Yellow", 
                    KeepVisible = true
                });
                v55.PlayerWrapper.AlertsWrapper:MarkAlertSeen(v57);
            end));
            return;
        end;
    end;
    local function v59() --[[ Line: 237 ]] --[[ Name: connectToTutorialCompletion ]]
        -- upvalues: v55 (copy), v58 (copy)
        v55.Maid:GiveTask(v55.PlayerWrapper.PrimaryTutorialStageValue:GetPropertyChangedSignal("Value"):Connect(v58));
        v58();
    end;
    if v29.HadIntro then
        v55.Maid:GiveTask(task.spawn(v59));
        return;
    else
        v55.Maid:GiveTask(v29.HadIntroSignal:Connect(function() --[[ Line: 245 ]]
            -- upvalues: v55 (copy), v59 (copy)
            v55.Maid:GiveTask(task.spawn(v59));
        end));
        return;
    end;
end;
v0.ArePriorTasksComplete = function(v60, v61, v62, v63) --[[ Line: 252 ]] --[[ Name: ArePriorTasksComplete ]]
    local l_v60_Quest_0 = v60:GetQuest(v61);
    if not l_v60_Quest_0 then
        return false;
    else
        for v65, v66 in l_v60_Quest_0.TaskValues do
            if v62 >= v65 then
                for v67, v68 in v66 do
                    if v65 == v62 and v67 == v63 then
                        return true;
                    elseif not v68.Value then
                        return false;
                    end;
                end;
            else
                break;
            end;
        end;
        return true;
    end;
end;
v0.GetQuest = function(v69, v70) --[[ Line: 274 ]] --[[ Name: GetQuest ]]
    for v71, v72 in v69.Quests do
        if v71.Name == v70 then
            if not v72.QuestInitiated then
                repeat
                    task.wait();
                until v72.QuestInitiated;
            end;
            return v72;
        end;
    end;
end;
v0.InitQuestListener = function(v73) --[[ Line: 288 ]] --[[ Name: InitQuestListener ]]
    -- upvalues: v17 (copy)
    v73.Maid:GiveTask(function() --[[ Line: 289 ]]
        -- upvalues: v73 (copy)
        for _, v75 in v73.Quests do
            v75:Destroy();
        end;
        table.clear(v73.Quests);
    end);
    v73.Maid:GiveTask(task.spawn(function() --[[ Line: 295 ]]
        -- upvalues: v17 (ref), v73 (copy)
        for v76, _ in v17.Quests do
            local v78 = v73.Data:WaitForChild(v76);
            v73:CreateQuest(v78);
        end;
    end));
end;
v0.CreateQuestValue = function(v79, v80) --[[ Line: 304 ]] --[[ Name: CreateQuestValue ]]
    -- upvalues: v8 (copy), v17 (copy)
    local v81 = v8.CreateDataValueFromType("Quests");
    v81.Name = v80;
    v17.SetUpQuestDataValue(v81);
    v81.Parent = v79.Data;
end;
v0.GetEquippedDragon = function(v82, v83, v84) --[[ Line: 312 ]] --[[ Name: GetEquippedDragon ]]
    -- upvalues: v10 (copy)
    for _, v86 in v82.PlayerWrapper.DragonsFolder:GetChildren() do
        local l_FirstChild_1 = v82.PlayerWrapper.DragonData:FindFirstChild(v86.Name);
        if l_FirstChild_1 and l_FirstChild_1.Value == v83 and l_FirstChild_1.Age.Value >= v10.GetStartingAgeValue(v84) then
            return l_FirstChild_1, v86;
        end;
    end;
end;
v0._DestructibleDestroyed = function(v88, v89) --[[ Line: 329 ]] --[[ Name: _DestructibleDestroyed ]]
    -- upvalues: v17 (copy)
    local v90 = v17.QuestDestructibleReferences[v89.Model.Name];
    if not v90 then
        return;
    else
        for _, v92 in v90 do
            local l_v88_Quest_0 = v88:GetQuest(v92.QuestName);
            if l_v88_Quest_0 and l_v88_Quest_0:CanDoTask(v92.ChapterIndex, v92.TaskIndex, v92.SubtaskIndex) then
                local l_Progress_0 = (v92.SubtaskIndex and l_v88_Quest_0:GetChapterSubTaskValue(v92.ChapterIndex, v92.TaskIndex, v92.SubtaskIndex) or l_v88_Quest_0:GetChapterTaskValue(v92.ChapterIndex, v92.TaskIndex)).Progress;
                l_Progress_0.Value = l_Progress_0.Value + 1;
            end;
        end;
        return;
    end;
end;
v0.GetPinnedQuest = function(v95) --[[ Line: 350 ]] --[[ Name: GetPinnedQuest ]]
    for v96, v97 in v95.Quests do
        if v97.PinnedValue.Value then
            return v95:GetQuest(v96.Name);
        end;
    end;
end;
v0.UnpinAllQuests = function(v98) --[[ Line: 359 ]] --[[ Name: UnpinAllQuests ]]
    for v99 in v98.Quests do
        v99.Pinned.Value = false;
    end;
end;
v0.PinQuest = function(v100, v101) --[[ Line: 366 ]] --[[ Name: PinQuest ]]
    -- upvalues: v5 (copy), v36 (copy)
    local v102 = v100.Quests[v101];
    if not v102 then
        return;
    elseif v102.CompletedValue.Value then
        return;
    elseif not v102.CanSee then
        return;
    elseif v5 then
        v100:UnpinAllQuests();
        v101.Pinned.Value = true;
        return;
    else
        v36:FireServer(v101, true);
        return;
    end;
end;
v0.UnpinQuest = function(v103, v104) --[[ Line: 386 ]] --[[ Name: UnpinQuest ]]
    -- upvalues: v5 (copy), v36 (copy)
    if not v103.Quests[v104] then
        return;
    elseif v5 then
        v104.Pinned.Value = false;
        return;
    else
        v36:FireServer(v104, false);
        return;
    end;
end;
v0.StartMobDropsListener = function(v105, v106, v107) --[[ Line: 399 ]] --[[ Name: StartMobDropsListener ]]
    v105.MobDropsListeners[v106] = v107;
end;
v0.AbandonQuest = function(v108, v109) --[[ Line: 404 ]] --[[ Name: AbandonQuest ]]
    -- upvalues: v5 (copy), v14 (copy), v39 (copy), v13 (copy), v9 (copy)
    local v110 = v108.Quests[v109];
    if not v110 then
        return;
    elseif v110.CompletedValue.Value then
        return;
    elseif not v110.CanSee then
        return;
    elseif not v110.QuestData.Abandon then
        return;
    elseif v5 then
        v108.PlayerWrapper.Analytics:AddDesignEvent({
            EventId = "QuestAbandoned:" .. v110.QuestData.Name
        });
        v110.QuestData.Abandon(v110);
        return;
    else
        v14.Prompt({
            Type = "YesNo", 
            Run = function() --[[ Line: 426 ]] --[[ Name: Run ]]
                -- upvalues: v39 (ref), v109 (copy), v13 (ref)
                v39:FireServer(v109);
                v13.Notify({
                    Message = "You have abandoned a quest!", 
                    Type = "QuestAbandoned", 
                    Preset = "White"
                });
                return true;
            end, 
            Cancel = function() --[[ Line: 435 ]] --[[ Name: Cancel ]]
                return true;
            end, 
            Setup = function(v111) --[[ Line: 438 ]] --[[ Name: Setup ]]
                -- upvalues: v9 (ref), v110 (copy)
                v111.DescriptionLabel.Text = string.format("Abandon '%s'? You will lose Standing with %s", v9.GetDisplayName(v110.QuestData.Name, v110.QuestData), v110.QuestData.NPC);
                v111.Header.HeaderText.Text = "ABANDON QUEST";
                v111.Header.HeaderText.UpperLabel.Text = v111.Header.HeaderText.Text;
            end
        });
        return;
    end;
end;
v0.StartDragonListener = function(v112) --[[ Line: 453 ]] --[[ Name: StartDragonListener ]]
    -- upvalues: v12 (copy)
    v112.TrackedDragons = {};
    local function v114(v113) --[[ Line: 456 ]] --[[ Name: _untrackDragon ]]
        -- upvalues: v112 (copy)
        if v112.TrackedDragons[v113] then
            v112.TrackedDragons[v113]:Destroy();
        end;
        v112.TrackedDragons[v113] = nil;
    end;
    local function v128(v115) --[[ Line: 462 ]] --[[ Name: _trackDragon ]]
        -- upvalues: v112 (copy), v12 (ref)
        if v112.TrackedDragons[v115] then
            v112.TrackedDragons[v115]:Destroy();
        end;
        v112.TrackedDragons[v115] = nil;
        local l_Quest_0 = v115:WaitForChild("Quest");
        local l_Level_0 = v115:WaitForChild("Level");
        local v118 = v12.new();
        local v119 = v12.new();
        v118:GiveTask(v119);
        v112.TrackedDragons[v115] = v118;
        local v120 = false;
        local function _() --[[ Line: 474 ]] --[[ Name: stopListening ]]
            -- upvalues: v120 (ref), v119 (copy)
            if not v120 then
                return;
            else
                v119:DoCleaning();
                v120 = false;
                return;
            end;
        end;
        local function v126() --[[ Line: 482 ]] --[[ Name: startListening ]]
            -- upvalues: v120 (ref), v119 (copy), v112 (ref), l_Quest_0 (copy), v115 (copy), l_Level_0 (copy)
            if v120 then
                v119:DoCleaning();
                v120 = false;
            end;
            local l_v112_Quest_0 = v112:GetQuest(l_Quest_0.Value);
            if not l_v112_Quest_0 or not l_v112_Quest_0.CanSee then
                l_Quest_0.Value = "";
                return;
            else
                v120 = true;
                local function v123() --[[ Line: 495 ]] --[[ Name: fireGrown ]]
                    -- upvalues: v112 (ref), v115 (ref)
                    v112.PlayerWrapper.QuestsWrapper.EventSignal:Fire(string.format("GrowQuestDragon_%s_%s", v115.Quest.Value, v115.CurrentAge.Value));
                end;
                local l_Value_0 = l_Level_0.Value;
                v119:GiveTask(l_Level_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 502 ]]
                    -- upvalues: l_Level_0 (ref), l_Value_0 (ref), v112 (ref), v115 (ref)
                    local v125 = l_Level_0.Value - l_Value_0;
                    l_Value_0 = l_Level_0.Value;
                    if v125 > 0 then
                        v112.PlayerWrapper.QuestsWrapper.EventSignal:Fire(string.format("LevelUpQuestDragon_%s", v115.Quest.Value), v125);
                    end;
                end));
                v119:GiveTask(v115.CurrentAge:GetPropertyChangedSignal("Value"):Connect(v123));
                v112.PlayerWrapper.QuestsWrapper.EventSignal:Fire(string.format("GrowQuestDragon_%s_%s", v115.Quest.Value, v115.CurrentAge.Value));
                return;
            end;
        end;
        local function v127() --[[ Line: 518 ]] --[[ Name: update ]]
            -- upvalues: l_Quest_0 (copy), v126 (copy), v120 (ref), v119 (copy)
            if l_Quest_0.Value ~= "" then
                v126();
                return;
            elseif not v120 then
                return;
            else
                v119:DoCleaning();
                v120 = false;
                return;
            end;
        end;
        v118:GiveTask(l_Quest_0:GetPropertyChangedSignal("Value"):Connect(v127));
        if l_Quest_0.Value ~= "" then
            v126();
        elseif v120 then
            v119:DoCleaning();
            v120 = false;
        end;
    end;
    v112.Maid:GiveTask(v112.PlayerWrapper.DragonsData.ChildAdded:Connect(v128));
    v112.Maid:GiveTask(v112.PlayerWrapper.DragonsData.ChildRemoved:Connect(v114));
    for _, v130 in v112.PlayerWrapper.DragonsData:GetChildren() do
        v128(v130);
    end;
end;
v0.ListenForRiyu = function(v131) --[[ Line: 539 ]] --[[ Name: ListenForRiyu ]]
    -- upvalues: v25 (copy), v29 (copy)
    local function _() --[[ Line: 540 ]] --[[ Name: riyuMaxed ]]
        -- upvalues: v131 (copy)
        v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
            Task = "MaxLevelRiyu", 
            Amount = 1
        });
    end;
    local function _(v133) --[[ Line: 547 ]] --[[ Name: riyuMutationsMaxedCheck ]]
        -- upvalues: v25 (ref), v131 (copy)
        if not v25.IsDragonFullyMutated(v133) then
            return;
        else
            v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                Task = "MaxMutationRiyu", 
                Amount = 1
            });
            return;
        end;
    end;
    local function v139(v135) --[[ Line: 557 ]] --[[ Name: dragonAdded ]]
        -- upvalues: v29 (ref), v131 (copy), v25 (ref)
        if v135.Value ~= "Riyu" then
            return;
        else
            if v135.Level.Value == v29.MaxLevel then
                v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                    Task = "MaxLevelRiyu", 
                    Amount = 1
                });
            else
                v131.Maid:GiveTask(v135.Level:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 565 ]]
                    -- upvalues: v135 (copy), v29 (ref), v131 (ref)
                    if v135.Level.Value == v29.MaxLevel then
                        v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                            Task = "MaxLevelRiyu", 
                            Amount = 1
                        });
                    end;
                end));
            end;
            if v25.IsDragonFullyMutated(v135) then
                v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                    Task = "MaxMutationRiyu", 
                    Amount = 1
                });
            end;
            for _, v137 in v25.MutationValues do
                v131.Maid:GiveTask(v135[v137]:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 574 ]]
                    -- upvalues: v135 (copy), v25 (ref), v131 (ref)
                    local l_v135_0 = v135;
                    if not v25.IsDragonFullyMutated(l_v135_0) then
                        return;
                    else
                        v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                            Task = "MaxMutationRiyu", 
                            Amount = 1
                        });
                        return;
                    end;
                end));
            end;
            return;
        end;
    end;
    for _, v141 in v131.PlayerWrapper.DragonsData:GetChildren() do
        v139(v141);
    end;
    v131.Maid:GiveTask(v131.PlayerWrapper.DragonsData.ChildAdded:Connect(v139));
    v131.Maid:GiveTask(v131.BondingExpGivenSignal:Connect(function(v142) --[[ Line: 585 ]]
        -- upvalues: v131 (copy)
        if v142.Value ~= "Riyu" then
            return;
        else
            v131.PlayerWrapper.AchievementsWrapper:_incrementTask({
                Task = "BondRiyu", 
                Amount = 1
            });
            return;
        end;
    end));
end;
v0.StopMobDropsListener = function(v143, v144) --[[ Line: 598 ]] --[[ Name: StopMobDropsListener ]]
    v143.MobDropsListeners[v144] = nil;
end;
v0.StartTreasureChestDropsListener = function(v145, v146, v147) --[[ Line: 604 ]] --[[ Name: StartTreasureChestDropsListener ]]
    v145.TreasureChestDropsListeners[v146] = v147;
end;
v0.StopTreasureChestDropsListener = function(v148, v149) --[[ Line: 610 ]] --[[ Name: StopTreasureChestDropsListener ]]
    v148.TreasureChestDropsListeners[v149] = nil;
end;
v0._MobKilled = function(v150, v151, v152) --[[ Line: 616 ]] --[[ Name: _MobKilled ]]
    -- upvalues: v32 (copy), v11 (copy)
    for v153, v154 in v150.MobDropsListeners do
        if table.find(v153.Mobs, v151.Name) then
            local v155 = true;
            if v154.ListenerType == "MobDropsAfterKilledAmount" then
                local l_MobsKilled_0 = v154.TaskValue.MobsKilled;
                l_MobsKilled_0.Value = l_MobsKilled_0.Value + 1;
                v155 = v154.TaskValue.MobsKilled.Value >= v154.TaskData.MobDropsAfterKilledAmount.Amount;
                if v155 then
                    l_MobsKilled_0 = v154.TaskValue.MobsKilled;
                    l_MobsKilled_0.Value = l_MobsKilled_0.Value - v154.TaskData.MobDropsAfterKilledAmount.Amount;
                end;
            end;
            if v155 then
                for _, v158 in v153.Items do
                    if v32:NextNumber(0, 100) <= v158.DropChance then
                        local v159 = v150.PlayerWrapper:_getResourceValue(v158.Item);
                        if v159 then
                            local v160 = v32:NextInteger(v158.DropAmount.Min, v158.DropAmount.Max);
                            if v158.MaxOwned then
                                v160 = math.min(v158.MaxOwned - v159.Value, v160);
                            end;
                            if v160 > 0 then
                                local v161 = v11.GetObjectFromName(v158.Item);
                                v152[#v152 + 1] = {
                                    ItemType = v161.ItemType, 
                                    Name = v158.Item, 
                                    Amount = v160
                                };
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;
v0._TreasureChestOpened = function(v162, _, v164) --[[ Line: 667 ]] --[[ Name: _TreasureChestOpened ]]
    -- upvalues: v23 (copy), v32 (copy), v11 (copy)
    for v165, v166 in v162.TreasureChestDropsListeners do
        local v167 = true;
        if v165.Task.Target and v23.GetWorldName() ~= v165.Task.Target then
            v167 = false;
        end;
        if v167 and v166.Quest:CanDoTask(v165.ChapterIndex, v165.TaskIndex, v165.SubtaskIndex) and (not v165.Task.CheckHasDragonEquipped or v165.Task.CheckHasDragonEquipped(v162.PlayerWrapper)) then
            if v165.Task.Items then
                for _, v169 in v165.Task.Items do
                    if v32:NextNumber(0, 100) <= v169.DropChance then
                        local v170 = v162.PlayerWrapper:_getResourceValue(v169.Item);
                        if v170 then
                            local v171 = v32:NextInteger(v169.DropAmount.Min, v169.DropAmount.Max);
                            if v169.MaxOwned then
                                v171 = math.min(v169.MaxOwned - v170.Value, v171);
                            end;
                            if v171 > 0 then
                                local v172 = v11.GetObjectFromName(v169.Item);
                                v164[#v164 + 1] = {
                                    ItemType = v172.ItemType, 
                                    Name = v169.Item, 
                                    Amount = v171
                                };
                            end;
                        end;
                    end;
                end;
            end;
            if v165.Task.Type == "TreasureChestDrop" then
                if v165.SubtaskIndex then
                    v166.Quest:GetChapterSubTaskValue(v165.ChapterIndex, v165.TaskIndex, v165.SubtaskIndex).Value = true;
                else
                    v166.Quest:GetChapterTaskValue(v165.ChapterIndex, v165.TaskIndex).Value = true;
                end;
            elseif v165.Task.Type == "OpenTreasureChest" then
                local l_ChapterTaskValue_0 = v166.Quest:GetChapterTaskValue(v165.ChapterIndex, v165.TaskIndex);
                local l_Progress_1 = l_ChapterTaskValue_0.Progress;
                l_Progress_1.Value = l_Progress_1.Value + 1;
                l_ChapterTaskValue_0.Value = l_ChapterTaskValue_0.Progress.Value >= v165.Task.Amount;
            end;
        end;
    end;
end;
v0.CreateDrops = function(v175, v176, v177) --[[ Line: 737 ]] --[[ Name: CreateDrops ]]
    -- upvalues: v11 (copy), v35 (copy)
    if not v175.Drops[v177] then
        v175.Drops[v177] = {};
    end;
    for _, v179 in v176 do
        if v175.PlayerWrapper:_getResourceValue(v179.Item) then
            local v180 = v11.GetObjectFromName(v179.Item);
            v175.Drops[v177][#v175.Drops[v177] + 1] = {
                ItemType = v180.ItemType, 
                Name = v179.Item, 
                Amount = v179.Amount
            };
        end;
    end;
    v35:FireClient(v175.Player, v177, v175.Drops[v177]);
end;
v0._updatePinnedClass = function(v181) --[[ Line: 758 ]] --[[ Name: _updatePinnedClass ]]
    -- upvalues: v28 (ref)
    local l_v181_PinnedQuest_0 = v181:GetPinnedQuest();
    if v181.PinnedQuest == l_v181_PinnedQuest_0 then
        return;
    else
        if v181.PinnedQuestClass then
            v181.PinnedQuestClass:Destroy();
            v181.PinnedQuestClass = nil;
        end;
        if l_v181_PinnedQuest_0 then
            v181.PinnedQuestClass = v28.new(l_v181_PinnedQuest_0);
        end;
        v181.PinnedQuest = l_v181_PinnedQuest_0;
        return;
    end;
end;
v0.HasStartedQuestsForNPC = function(v183, _) --[[ Line: 777 ]] --[[ Name: HasStartedQuestsForNPC ]]
    for _, v186 in v183.Quests do
        if v186.NPCQuestValue and #v186.NPCQuestValue.Value > 0 then
            return true;
        end;
    end;
    return false;
end;
v0.OpenToQuest = function(_, v188) --[[ Line: 791 ]] --[[ Name: OpenToQuest ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("MissionsGui").OpenMainFrame({
        CallbackArgs = {
            "Quests", 
            {
                v188.Name
            }
        }
    });
end;
v0._questViewed = function(v189, v190) --[[ Line: 799 ]] --[[ Name: _questViewed ]]
    -- upvalues: v5 (copy), v37 (copy)
    if v5 then
        local v191 = v189.Quests[v190];
        if not v191 then
            return;
        else
            v191.UpdatedSinceLastViewValue.Value = false;
            if not v191.EverViewedValue.Value then
                v191.EverViewedValue.Value = true;
                v189.PlayerWrapper.Analytics:AddDesignEvent({
                    EventId = "QuestViewedFirstTime:" .. v191.QuestData.Name
                });
                return;
            end;
        end;
    else
        local l_v189_Quest_0 = v189:GetQuest(v190);
        if not l_v189_Quest_0 then
            return;
        else
            v37:FireServer(l_v189_Quest_0.QuestValue);
        end;
    end;
end;
v0.HasNewQuestUpdate = function(v193) --[[ Line: 823 ]] --[[ Name: HasNewQuestUpdate ]]
    local v194 = 0;
    for _, v196 in v193.Quests do
        if v196.QuestData and v196:IsUpdatedSinceLastView() and v196.CanSee then
            v194 = v194 + 1;
        end;
    end;
    return v194 > 0, v194;
end;
v0.LeadToPosition = function(v197, v198, v199) --[[ Line: 842 ]] --[[ Name: LeadToPosition ]]
    -- upvalues: v7 (copy), v21 (copy)
    v197.LeadingToPositionMaid:DoCleaning();
    v7.SetGuiWorldspacePointTo(v198);
    if not v198 then
        return;
    else
        if v199 then
            v197.LeadingToPositionMaid:GiveTask(v21.AttachToTime(function() --[[ Line: 849 ]]
                -- upvalues: v197 (copy), v198 (copy), v199 (copy)
                if ((v197.PlayerWrapper.PrimaryPart and v197.PlayerWrapper.PrimaryPart.Position or Vector3.new(0, 0, 0, 0)) - v198).Magnitude > v199 then
                    return;
                else
                    v197:LeadToPosition();
                    return;
                end;
            end));
        end;
        return;
    end;
end;
v0.SetQuestOfferReference = function(v200, v201) --[[ Line: 863 ]] --[[ Name: SetQuestOfferReference ]]
    v200.QuestOfferReference = v201;
end;
v0.CanOfferSelectedDragon = function(v202, v203, v204, v205, v206) --[[ Line: 868 ]] --[[ Name: CanOfferSelectedDragon ]]
    -- upvalues: v10 (copy)
    if not v203 then
        return;
    else
        local l_v202_Quest_0 = v202:GetQuest(v204);
        if not l_v202_Quest_0:CanDoTask(v205, v206) then
            return;
        else
            local v208 = l_v202_Quest_0.QuestData.Chapters[v205].Tasks[v206];
            if not v208 then
                return;
            else
                local l_OfferDragonInteraction_0 = v208.Task.OfferDragonInteraction;
                if not l_OfferDragonInteraction_0 then
                    return;
                elseif v203.Value ~= l_OfferDragonInteraction_0.Species then
                    return;
                elseif l_OfferDragonInteraction_0.RequiredAge and v203.Age.Value < v10.GetStartingAgeValue(l_OfferDragonInteraction_0.RequiredAge) then
                    return;
                else
                    return true;
                end;
            end;
        end;
    end;
end;
v0.OfferDragon = function(v210, v211, v212, v213, v214) --[[ Line: 897 ]] --[[ Name: OfferDragon ]]
    -- upvalues: v5 (copy), v38 (copy)
    local l_FirstChild_2 = v210.PlayerWrapper.DragonsData:FindFirstChild(v211);
    if not l_FirstChild_2 then
        return false;
    elseif not v210:CanOfferSelectedDragon(l_FirstChild_2, v212, v213, v214) then
        return false;
    else
        local l_v210_Quest_0 = v210:GetQuest(v212);
        local v217 = l_v210_Quest_0.QuestData.Chapters[v213].Tasks[v214];
        if v5 then
            local v218 = v217.Task.OnInteract(v210.PlayerWrapper, l_v210_Quest_0.QuestData, v217, nil, {
                DragonValue = l_FirstChild_2
            });
            if v218 then
                l_v210_Quest_0:GetChapterTaskValue(v213, v214).Value = true;
            end;
            return v218;
        else
            local v219 = v38:InvokeServer(v211, v212, v213, v214);
            if v219 and v217.Task.OnInteract then
                v217.Task.OnInteract(v210.PlayerWrapper, l_v210_Quest_0.QuestData, l_v210_Quest_0.QuestData.Chapters[v213].Tasks[v214], nil, v219);
            end;
            return v219;
        end;
    end;
end;
v0.InitServer = function(v220) --[[ Line: 932 ]] --[[ Name: InitServer ]]
    -- upvalues: v19 (copy), v30 (copy), v15 (copy), v17 (copy)
    v220.MobDropsListeners = {};
    v220.TreasureChestDropsListeners = {};
    v220.WorldMissionCompleted = v19.new(v220.Maid);
    v220.TaskMissionCompleted = v19.new(v220.Maid);
    v220.EventSignal = v19.new(v220.Maid);
    v220.BondingExpGivenSignal = v19.new(v220.Maid);
    v220.FeedDragonSignal = v19.new(v220.Maid);
    v220.Maid:GiveTask(v220.QuestCompleted:Connect(function(v221) --[[ Line: 942 ]]
        -- upvalues: v220 (copy), v30 (ref), v15 (ref), v17 (ref)
        local l_QuestTokens_0 = v221.QuestData.QuestTokens;
        if l_QuestTokens_0 > 0 then
            v220.PlayerWrapper:GiveItem(v30.ItemType, v30.Name, l_QuestTokens_0, v221.QuestData.Name);
        end;
        v15:QueuePushNotificationTime(v220.PlayerWrapper.Player, "QuestsReset", v17.ResetTimer:GetTime());
    end));
    for v223 in v17.Quests do
        if not v220.Data:FindFirstChild(v223) then
            v220:CreateQuestValue(v223);
        end;
    end;
    v220:ListenForRiyu();
end;
v0.InitClient = function(v224) --[[ Line: 972 ]] --[[ Name: InitClient ]]
    -- upvalues: v12 (copy), v35 (copy), v26 (ref), v27 (ref), v9 (copy), l_ReplicatedStorage_0 (copy), v31 (copy)
    v224.LeadingToPositionMaid = v12.new();
    v224.Maid:GiveTask(v224.LeadingToPositionMaid);
    v224.Maid:GiveTask(v35.OnClientEvent:Connect(function(v225, v226) --[[ Line: 976 ]]
        -- upvalues: v26 (ref), v27 (ref), v35 (ref)
        if not v26 then
            repeat
                task.wait();
            until v26;
        end;
        local v227 = v26.GetQuestInteraction(v225);
        if not v227 then
            warn("Unable to find QuestInteraction from", v225);
            return;
        elseif not v227 or not v227.PrimaryPart then
            warn("QuestInteraction doesn't have PrimaryPart", v225, v227.Model);
            return;
        else
            for v228, v229 in v226 do
                v27.new(v229, v227.PrimaryPart.Position, function() --[[ Line: 995 ]]
                    -- upvalues: v35 (ref), v225 (copy), v228 (copy)
                    v35:FireServer(v225, v228);
                end, true, 9999, (v227.PrimaryPart.CFrame * CFrame.new(0, 0, -15)).Position);
            end;
            return;
        end;
    end));
    v224.Maid:GiveTask(v224.PinnedQuestChanged:Connect(function() --[[ Line: 1001 ]]
        -- upvalues: v224 (copy)
        v224:_updatePinnedClass();
    end));
    v224:_updatePinnedClass();
    v224.Maid:GiveTask(v224.QuestCompleted:Connect(function(v230) --[[ Line: 1006 ]]
        -- upvalues: v224 (copy), v9 (ref), l_ReplicatedStorage_0 (ref), v31 (ref)
        local v231 = "";
        if v230.QuestData.MaximumResets then
            v231 = string.format(" (%s/%s)", v230.CompletionsValue.Value, v230.QuestData.MaximumResets);
        end;
        v224:Notify("Green", string.format("You have completed %s!%s", v9.GetDisplayName(v230.QuestData.Name, v230.QuestData), v231));
        local v232 = l_ReplicatedStorage_0.Assets.Audio.Quest.QuestCompleted:Clone();
        v232.SoundId = v232:GetAttribute("SoundId") or "";
        v232.Parent = v31.PlayerGui;
        v232.Ended:Once(function() --[[ Line: 1015 ]]
            -- upvalues: v232 (ref)
            v232:Destroy();
            v232 = nil;
        end);
        v232:Play();
    end));
end;
if v5 then
    v35.OnServerEvent:Connect(function(v233, v234, v235) --[[ Line: 1025 ]]
        -- upvalues: v34 (copy)
        local v236 = v34[v233];
        if not v236 then
            return;
        else
            local v237 = v236.Drops[v234];
            if not v237 then
                return;
            elseif not v237[v235] then
                return;
            else
                local v238 = v237[v235];
                v236.PlayerWrapper:GiveItem(v238.ItemType, v238.Name, v238.Amount, "QuestDrops");
                v237[v235] = nil;
                if not next(v237) then
                    v236.Drops[v234] = nil;
                end;
                return;
            end;
        end;
    end);
    v36.OnServerEvent:Connect(function(v239, v240, v241) --[[ Line: 1048 ]]
        -- upvalues: v34 (copy)
        local v242 = v34[v239];
        if not v242 then
            return;
        elseif v241 then
            v242:PinQuest(v240);
            return;
        else
            v242:UnpinQuest(v240);
            return;
        end;
    end);
    v37.OnServerEvent:Connect(function(v243, v244) --[[ Line: 1060 ]]
        -- upvalues: v34 (copy)
        local v245 = v34[v243];
        if not v245 then
            return;
        else
            v245:_questViewed(v244);
            return;
        end;
    end);
    v38.OnServerInvoke = function(v246, v247, v248, v249, v250) --[[ Line: 1068 ]]
        -- upvalues: v34 (copy)
        local v251 = v34[v246];
        if not v251 then
            return;
        elseif typeof(v247) ~= "string" then
            return;
        elseif typeof(v249) ~= "number" then
            return;
        elseif typeof(v250) ~= "number" then
            return;
        else
            return v251:OfferDragon(v247, v248, v249, v250);
        end;
    end;
    v39.OnServerEvent:Connect(function(v252, v253) --[[ Line: 1085 ]]
        -- upvalues: v34 (copy)
        local v254 = v34[v252];
        if not v254 then
            return;
        else
            v254:AbandonQuest(v253);
            return;
        end;
    end);
end;
task.spawn(v40);
return v0;