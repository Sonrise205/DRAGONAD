local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local v7 = {};
v7.__index = v7;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local v11 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v13 = l_Sonar_0("Binder");
local v14 = l_Sonar_0("GameUtils");
local v15 = l_Sonar_0("Maid");
local v16 = l_Sonar_0("PlayerWrapper");
local v17 = l_Sonar_0("QuestsService");
local v18 = l_Sonar_0("Signal");
local v19 = l_Sonar_0("TimeUtils");
local v20 = not v11 and l_Sonar_0("InteractMenu");
local v21 = not v11 and l_Sonar_0("HarvestNodeClassClient");
local v22 = not v11 and l_Sonar_0("ItemDropClass");
local v23 = nil;
local v24 = not v11 and l_Sonar_0("MyDragonsGui");
local v25 = l_Sonar_0("DragonService");
local v26 = not v11 and l_Sonar_0("DiscoverIndicator");
local v27 = l_Sonar_0("Constants");
local v28 = {
    InteractRemote = "RemoteFunction"
};
local v29 = l_Players_0.LocalPlayer and v16.GetClient();
local v30 = {};
v7.new = function(v31) --[[ Line: 42 ]] --[[ Name: new ]]
    -- upvalues: v7 (copy), v15 (copy), v17 (copy), v28 (copy), v11 (copy), v18 (copy), v30 (copy)
    local v32 = setmetatable({}, v7);
    v32.Maid = v15.new();
    v32.Model = v31.Parent;
    v32.PrimaryPart = v31;
    v32.Reference = v17.QuestInteractWithModelReferences[v32.Model.Name];
    if not v32.Reference then
        warn("Unable to find Quest Reference for", v32.Model);
        return v32;
    else
        v32.QuestData = v17.GetQuestData(v32.Reference.QuestName);
        if v32.Reference.InteractionTask then
            v32.InteractionTask = v32.Reference.InteractionTask;
        elseif v32.Reference.SubtaskIndex then
            v32.InteractionTask = v32.QuestData.Chapters[v32.Reference.ChapterIndex].Tasks[v32.Reference.TaskIndex].Subtasks[v32.Reference.SubtaskIndex];
        else
            v32.InteractionTask = v32.QuestData.Chapters[v32.Reference.ChapterIndex].Tasks[v32.Reference.TaskIndex];
        end;
        v32.Remotes = {};
        for v33, v34 in pairs(v28) do
            if v11 then
                local v35 = Instance.new(v34);
                v35.Name = v33;
                v35.Parent = v32.PrimaryPart;
            end;
            v32.Remotes[v33] = v32.PrimaryPart:WaitForChild(v33);
        end;
        v32.Interactions = {};
        v32.InteractionsChanged = v18.new();
        v32.Maid:GiveTask(v32.InteractionsChanged);
        v32.HiddenStateChangedSignal = v18.new();
        v32.Maid:GiveTask(v32.HiddenStateChangedSignal);
        if v11 then
            v32:InitServer();
        else
            v32:InitClient();
        end;
        v30[v32.PrimaryPart] = v32;
        return v32;
    end;
end;
v7.Destroy = function(v36) --[[ Line: 99 ]] --[[ Name: Destroy ]]
    -- upvalues: v30 (copy)
    v30[v36.PrimaryPart] = nil;
    v36.Maid:Destroy();
    setmetatable(v36, nil);
end;
v7.CanInteractWith = function(v37, v38, v39) --[[ Line: 106 ]] --[[ Name: CanInteractWith ]]
    local l_Quest_0 = v38.QuestsWrapper:GetQuest(v37.Reference.QuestName);
    if not l_Quest_0 then
        return false;
    else
        return l_Quest_0:CanInteractWith(v37, v37.Reference, v37.InteractionTask, v39);
    end;
end;
v7.InitiateModelVisibilityLogic = function(v41) --[[ Line: 115 ]] --[[ Name: InitiateModelVisibilityLogic ]]
    -- upvalues: v29 (copy), v19 (copy)
    v41.ModelInstances = {};
    v41.PlayOnHideInstances = {};
    for _, v43 in ipairs(v41.Model:GetDescendants()) do
        if v43:HasTag("PlayOnHide") then
            table.insert(v41.PlayOnHideInstances, v43);
        elseif v43:IsA("BasePart") then
            v41.ModelInstances[v43] = {
                Transparency = v43.Transparency, 
                CanCollide = v43.CanCollide
            };
        elseif table.find({
            "ParticleEmitter", 
            "Beam"
        }, v43.ClassName) then
            v41.ModelInstances[v43] = v43.Enabled;
        end;
    end;
    v41:_setModelState();
    local l_ipairs_0 = ipairs;
    local v45 = {};
    local v46 = false;
    if v41.TaskValue ~= v41.ChapterTaskIndex then
        v46 = v41.TaskValue;
    end;
    local l_ChapterTaskValue_0 = v41.ChapterTaskValue;
    v6(v45, 1, v46, l_ChapterTaskValue_0);
    for _, v49 in l_ipairs_0(v45) do
        v41.Maid:GiveTask(v49:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 132 ]]
            -- upvalues: v41 (copy)
            v41:_setModelState();
        end));
    end;
    v41.Maid:GiveTask(v41.InteractionsChanged:Connect(function() --[[ Line: 139 ]]
        -- upvalues: v41 (copy)
        v41:_setModelState();
    end));
    if v41.InteractionTask.Task.HideOutOfChapter then
        v41.Maid:GiveTask(v41.Quest.ChapterChangedSignal:Connect(function() --[[ Line: 144 ]]
            -- upvalues: v41 (copy)
            v41:_setModelState();
        end));
    end;
    v41.Maid:GiveTask(v41.Quest.CanSeeChangedSignal:Connect(function() --[[ Line: 149 ]]
        -- upvalues: v41 (copy)
        v41:_setModelState();
    end));
    if v41.InteractionTask.Task.HideWhenCantInteract then
        if v41.InteractionTask.Task.GetCanInteractSignals then
            for _, v51 in ipairs(v41.InteractionTask.Task.GetCanInteractSignals(v29, v41.QuestData, v41.InteractionTask, v41)) do
                v41.Maid:GiveTask(v51:Connect(function() --[[ Line: 165 ]]
                    -- upvalues: v41 (copy)
                    v41:_setModelState();
                end));
            end;
            return;
        else
            v41.Maid:GiveTask(v19.AttachToTime(function() --[[ Line: 170 ]]
                -- upvalues: v41 (copy)
                v41:_setModelState();
            end));
        end;
    end;
end;
v7._getHiddenState = function(v52) --[[ Line: 178 ]] --[[ Name: _getHiddenState ]]
    -- upvalues: v29 (copy)
    if not v52.Quest.CanSee then
        return true;
    elseif v52.InteractionTask.Task.HideOnCooldown and v52.Interactions[v29.Player] then
        return true;
    elseif v52.InteractionTask.Task.HideOnTaskCompletion and (v52.ChapterTaskValue.Value or v52.TaskValue.Value) then
        return true;
    elseif v52.InteractionTask.Task.HideOutOfChapter and v52.Quest:GetCurrentQuestChapter() ~= v52.Reference.ChapterIndex then
        return true;
    elseif v52.InteractionTask.Task.HideWhenCantInteract then
        return not v52:CanInteractWith(v29, false);
    else
        return false;
    end;
end;
v7._setModelState = function(v53) --[[ Line: 202 ]] --[[ Name: _setModelState ]]
    -- upvalues: v29 (copy), l_TweenService_0 (copy)
    local v54 = v53:_getHiddenState();
    if v53.Hidden ~= nil and v53.Hidden == v54 then
        return;
    else
        v53.Hidden = v54;
        v53.HiddenStateChangedSignal:Fire();
        v53:UpdateBillboard();
        local v55 = v53.Interactions[v29.Player];
        local v56 = v55 and v53.InteractionTask.Task.TweenOutOnInteraction;
        for v57, v58 in pairs(v53.ModelInstances) do
            if v57:IsA("BasePart") then
                local v59 = not v53.Hidden and v58.Transparency or 1;
                v57.CanCollide = not v53.Hidden and (v58.CanCollide or false);
                if v56 then
                    l_TweenService_0:Create(v57, TweenInfo.new(0.2), {
                        Transparency = v59
                    }):Play();
                else
                    v57.Transparency = v59;
                end;
            elseif table.find({
                "ParticleEmitter", 
                "Beam"
            }, v57.ClassName) then
                v57.Enabled = not v53.Hidden and (v58 or false);
            end;
        end;
        if v53.Hidden and v55 then
            for _, v61 in ipairs(v53.PlayOnHideInstances) do
                if v61.ClassName == "Sound" then
                    v61.SoundId = v61:GetAttribute("SoundId") or v61.SoundId;
                    v61:Play();
                elseif v61.ClassName == "ParticleEmitter" then
                    v61:Emit(v61:GetAttribute("Emit") or 10);
                end;
            end;
        end;
        v53:HandleEggNestLogic();
        return;
    end;
end;
v7.GetTaskValue = function(v62, v63) --[[ Line: 248 ]] --[[ Name: GetTaskValue ]]
    local l_Quest_1 = v63.QuestsWrapper:GetQuest(v62.Reference.QuestName);
    return v62.Reference.SubtaskIndex and l_Quest_1:GetChapterSubTaskValue(v62.Reference.ChapterIndex, v62.Reference.TaskIndex, v62.Reference.SubtaskIndex) or l_Quest_1:GetChapterTaskValue(v62.Reference.ChapterIndex, v62.Reference.TaskIndex);
end;
v7.PlayerInteracted = function(v65, v66) --[[ Line: 260 ]] --[[ Name: PlayerInteracted ]]
    -- upvalues: v19 (copy)
    v65.Interactions[v66] = v19.Get();
    v65.InteractionsChanged:Fire();
    if v65.InteractionTask.Task.CooldownTime then
        task.delay(v65.InteractionTask.Task.CooldownTime, function() --[[ Line: 265 ]]
            -- upvalues: v65 (copy), v66 (copy)
            if not v65.Destroy or not v65.Interactions then
                return;
            else
                v65.Interactions[v66] = nil;
                v65.InteractionsChanged:Fire();
                return;
            end;
        end);
    end;
end;
v7.HandleEggNestLogic = function(v67) --[[ Line: 276 ]] --[[ Name: HandleEggNestLogic ]]
    -- upvalues: v21 (copy), v22 (copy), v29 (copy)
    if not v67.InteractionTask.Task.IsNestInteraction then
        return;
    else
        if v67.HarvestNodeClass then
            if v67.HarvestNodeClass.Destroy then
                v67.HarvestNodeClass:Destroy();
            end;
            v67.HarvestNodeClass = nil;
        end;
        if v67.Hidden then
            return;
        else
            local l_Position_0 = v67.Model.EggModel.PrimaryPart.Position;
            v67.HarvestNodeClass = v21.new(v67.Model.EggModel, {
                NodeType = "Eggs", 
                Local = true, 
                OnHarvest = function() --[[ Line: 297 ]] --[[ Name: OnHarvest ]]
                    -- upvalues: v67 (copy), v22 (ref), l_Position_0 (copy), v29 (ref)
                    if v67.InteractionTask.Task.EggNestBeforeEggDrop then
                        v67.InteractionTask.Task.EggNestBeforeEggDrop();
                    end;
                    local v69 = typeof(v67.InteractionTask.Task.IsNestInteraction) == "function" and v67.InteractionTask.Task.IsNestInteraction(v67.Quest) or v67.InteractionTask.Task.IsNestInteraction;
                    v22.new({
                        Name = v69, 
                        Amount = 1
                    }, l_Position_0, function() --[[ Line: 304 ]]
                        -- upvalues: v67 (ref), v29 (ref)
                        if v67.Remotes.InteractRemote:InvokeServer() then
                            v67.InteractionTask.Task.OnInteract(v29, v67.QuestData, v67.InteractionTask, v67);
                        end;
                    end, true, 99999);
                end, 
                OnStarted = function() --[[ Line: 311 ]] --[[ Name: OnStarted ]]
                    -- upvalues: v67 (copy), v29 (ref)
                    v67:PlayerInteracted(v29.Player);
                end
            });
            return;
        end;
    end;
end;
v7.UpdateBillboard = function(v70) --[[ Line: 318 ]] --[[ Name: UpdateBillboard ]]
    if not v70.RequiredItemsBillboardGui then
        return;
    else
        v70.RequiredItemsBillboardGui.Enabled = not v70.Hidden;
        return;
    end;
end;
v7._createBillboard = function(v71) --[[ Line: 326 ]] --[[ Name: _createBillboard ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v14 (copy), v25 (copy), v27 (copy)
    v71.RequiredItemsBillboardGui = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("BillboardGuis"):WaitForChild("RequiredItemsBillboardGui"):Clone();
    v71:UpdateBillboard();
    v71.RequiredItemsBillboardGui.Adornee = v71.PrimaryPart;
    v71.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList.Default.Visible = false;
    for _, v73 in ipairs(v71.InteractionTask.Task.RequiredItemsBillboardItems) do
        local v74 = v73.Item and v14.GetObjectFromName(v73.Item) or v73.Dragon and v25.GetSpeciesFromName(v73.Dragon);
        if v74 then
            local v75 = v71.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList.Default:Clone();
            v75.Visible = true;
            v75.ValueLabel.Text = v73.Amount and string.format("x%s", v73.Amount) or "";
            v75.ImageLabel.Image = v73.Item and v74.Image or string.format(v27.AssetString, v74.Image);
            v75.Parent = v71.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList;
        end;
    end;
    v71.RequiredItemsBillboardGui.Parent = v71.RequiredItemsBillboardGui.Adornee;
end;
v7.InitServer = function(v76) --[[ Line: 365 ]] --[[ Name: InitServer ]]
    -- upvalues: v16 (copy), l_Players_0 (copy), v17 (copy)
    v76.Remotes.InteractRemote.OnServerInvoke = function(v77) --[[ Line: 366 ]]
        -- upvalues: v16 (ref), v76 (copy)
        local v78 = v16.getWrapperFromPlayer(v77);
        if not v78 then
            return false;
        elseif not v76:CanInteractWith(v78, false) then
            return false;
        else
            local v79 = v76.InteractionTask.Task.OnInteract(v78, v76.QuestData, v76.InteractionTask, v76);
            if v79 then
                local l_Progress_0 = v76:GetTaskValue(v78).Progress;
                l_Progress_0.Value = l_Progress_0.Value + 1;
                if not v76.InteractionTask.Task.DontCompleteOnInteract then
                    v76:GetTaskValue(v78).Value = true;
                end;
                v76:PlayerInteracted(v78.Player);
            end;
            return v79;
        end;
    end;
    v76.Maid:GiveTask(function() --[[ Line: 385 ]]
        -- upvalues: v76 (copy)
        v76.Remotes.InteractRemote.OnServerInvoke = nil;
    end);
    v76.Maid:GiveTask(l_Players_0.PlayerRemoving:Connect(function(v81) --[[ Line: 388 ]]
        -- upvalues: v76 (copy)
        v76.Interactions[v81] = nil;
    end));
    v17.TrackQuestInteraction(v76);
end;
v7.InitClient = function(v82) --[[ Line: 396 ]] --[[ Name: InitClient ]]
    -- upvalues: v23 (ref), l_Sonar_0 (copy), v29 (copy), v26 (copy), v20 (copy), v24 (copy), v25 (copy)
    if not v23 then
        v23 = l_Sonar_0("DragonControlsClient");
    end;
    v82.Quest = v29.QuestsWrapper:GetQuest(v82.Reference.QuestName);
    v82.ChapterTaskValue = v82.Quest:GetChapterTaskValue(v82.Reference.ChapterIndex, v82.Reference.TaskIndex);
    v82.TaskValue = v82:GetTaskValue(v29);
    v82.InteractRange = v82.InteractionTask.Task.InteractRange or {
        Min = 40, 
        Max = 70
    };
    if v82.InteractionTask.Task.DragonTrackingSense then
        local function v83() --[[ Line: 410 ]] --[[ Name: remove ]]
            -- upvalues: v82 (copy)
            if v82.DiscoverIndicator and v82.DiscoverIndicator.Destroy then
                v82.DiscoverIndicator:Destroy();
            end;
            v82.DiscoverIndicator = nil;
        end;
        local function v84() --[[ Line: 416 ]] --[[ Name: add ]]
            -- upvalues: v82 (copy), v26 (ref), v83 (copy)
            if v82.DiscoverIndicator then
                return;
            else
                v82.DiscoverIndicator = v26.new(v82.Model, {
                    ObjectType = "QuestInteraction", 
                    ObjectValue = v82.InteractionTask.Task.DragonTrackingSenseGiveExperience and v82.PrimaryPart or nil
                });
                v82.DiscoverIndicator.Maid:GiveTask(v83);
                return;
            end;
        end;
        v82.Maid:GiveTask(v82.HiddenStateChangedSignal:Connect(function() --[[ Line: 426 ]]
            -- upvalues: v82 (copy), v84 (copy)
            if v82.Hidden then
                if v82.DiscoverIndicator and v82.DiscoverIndicator.Destroy then
                    v82.DiscoverIndicator:Destroy();
                end;
                v82.DiscoverIndicator = nil;
                return;
            else
                v84();
                return;
            end;
        end));
        if not v82.Hidden then
            v84();
        end;
        v82.Maid:GiveTask(v83);
    end;
    if v82.InteractionTask.Task.IsNestInteraction then
        v82:HandleEggNestLogic();
    else
        v82.InteractMenu = v20.new(v82.PrimaryPart, {
            Hint = function() --[[ Line: 444 ]] --[[ Name: Hint ]]
                return "Interact";
            end, 
            Visibility = function() --[[ Line: 447 ]] --[[ Name: Visibility ]]
                -- upvalues: v82 (copy)
                return not v82.Hidden and not v82.Busy;
            end, 
            Run = function() --[[ Line: 450 ]] --[[ Name: Run ]]
                -- upvalues: v82 (copy), v29 (ref), v24 (ref), v25 (ref)
                if v82.Busy then
                    return;
                elseif not v82:CanInteractWith(v29, true) then
                    return;
                else
                    v82.Busy = true;
                    local v85 = true;
                    if v82.InteractionTask.Task.ClientPreinteract then
                        v85 = v82.InteractionTask.Task.ClientPreinteract(v29, v82.QuestData, v82.InteractionTask, v82);
                    end;
                    if v85 then
                        v82:PlayerInteracted(v29.Player);
                    end;
                    if v82.InteractionTask.Task.OfferDragonInteraction then
                        v82.Busy = false;
                        if not v85 then
                            return;
                        else
                            v29.QuestsWrapper:SetQuestOfferReference(v82.Reference);
                            v24.SetSelectFrame("QuestOffer");
                            v24.SetIssueCheck(function(v86, _) --[[ Line: 484 ]]
                                -- upvalues: v82 (ref), v25 (ref)
                                local v88 = false;
                                if v86.Value == v82.InteractionTask.Task.OfferDragonInteraction.Species then
                                    v88 = v86.Age.Value >= v25.GetStartingAgeValue(v82.InteractionTask.Task.OfferDragonInteraction.RequiredAge);
                                end;
                                return not v88;
                            end);
                            v24.OpenWithReturnFrame();
                            return;
                        end;
                    else
                        local v89 = v85 and v82.Remotes.InteractRemote:InvokeServer();
                        if v89 then
                            v82.InteractionTask.Task.OnInteract(v29, v82.QuestData, v82.InteractionTask, v82, v89);
                        end;
                        v82.Busy = false;
                        return;
                    end;
                end;
            end, 
            GetRange = function() --[[ Line: 512 ]] --[[ Name: GetRange ]]
                -- upvalues: v23 (ref), v82 (copy)
                local v90 = v23.GetMountedEntity();
                if not v90 then
                    return v82.InteractRange.Min;
                else
                    return (math.min(v82.InteractRange.Min * v90.RealSizeMultiplier, v82.InteractRange.Max));
                end;
            end
        });
        v82.Maid:GiveTask(v82.InteractMenu);
    end;
    if v82.InteractionTask.Task.HideWhenCantInteract or v82.InteractionTask.Task.HideOnTaskCompletion or v82.InteractionTask.Task.HideOutOfChapter then
        v82:InitiateModelVisibilityLogic();
    end;
    if v82.InteractionTask.Task.RequiredItemsBillboardItems then
        v82:_createBillboard();
    end;
end;
v7.GetQuestInteraction = function(v91) --[[ Line: 539 ]] --[[ Name: GetQuestInteraction ]]
    -- upvalues: v30 (copy)
    return v30[v91];
end;
if v11 and workspace.Interactions:FindFirstChild("Quests") then
    local l_InteractWithModel_0 = v14.GetWorkspaceInteraction("Quests"):FindFirstChild("InteractWithModel");
    if not l_InteractWithModel_0 then
        return v7;
    else
        for _, v94 in ipairs(l_InteractWithModel_0:GetChildren()) do
            if not v94.PrimaryPart then
                error("Quests.InteractWithModel." .. v94.Name .. " is missing a PrimaryPart");
            end;
            if not table.find({
                "Atomic", 
                "Persistent"
            }, v94.ModelStreamingMode.Name) then
                error("Quests.InteractWithModel." .. v94.Name .. " is must be set to ModelStreamingModel.Atomic or ModelStreamingModel.Persistent");
            end;
            v94.PrimaryPart:AddTag(v17.QuestInteractionTag);
        end;
    end;
end;
task.defer(function() --[[ Line: 565 ]]
    -- upvalues: v13 (copy), v17 (copy), v7 (copy)
    v13.new(v17.QuestInteractionTag, v7):Init();
end);
return v7;