local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local v4 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Binder");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("RemoteUtils");
local v11 = not v4 and l_Sonar_0("InteractMenu");
if not v4 then
    local _ = l_Sonar_0("NotificationsClient");
end;
local v13 = l_Sonar_0("QuestsService");
local v14 = l_Sonar_0("Signal");
local v15 = nil;
local v16 = l_Sonar_0("Constants");
local v17 = {
    InteractRemote = "RemoteFunction"
};
local v18 = game:GetService("Players").LocalPlayer and v9.GetClient();
v0.new = function(v19) --[[ Line: 41 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v13 (copy), v17 (copy), v4 (copy)
    local v20 = setmetatable({}, v0);
    v20.Maid = v8.new();
    v20.PrimaryPart = v19;
    v20.Model = v20.PrimaryPart.Parent;
    v20.Reference = v13.QuestOpenableDoorClassReferences[v20.Model.Name];
    if not v20.Reference then
        warn("Unable to find Quest Reference for", v20.Model);
        return v20;
    else
        v20.QuestData = v13.GetQuestData(v20.Reference.QuestName);
        if v20.Reference.InteractionTask then
            v20.InteractionTask = v20.Reference.InteractionTask;
        elseif v20.Reference.SubtaskIndex then
            v20.InteractionTask = v20.QuestData.Chapters[v20.Reference.ChapterIndex].Tasks[v20.Reference.TaskIndex].Subtasks[v20.Reference.SubtaskIndex];
        else
            v20.InteractionTask = v20.QuestData.Chapters[v20.Reference.ChapterIndex].Tasks[v20.Reference.TaskIndex];
        end;
        v20.Remotes = {};
        for v21, v22 in pairs(v17) do
            if v4 then
                local v23 = Instance.new(v22);
                v23.Name = v21;
                v23.Parent = v20.PrimaryPart;
            end;
            v20.Remotes[v21] = v20.PrimaryPart:WaitForChild(v21);
        end;
        if v4 then
            v20:InitServer();
            return v20;
        else
            v20:InitClient();
            return v20;
        end;
    end;
end;
v0.Destroy = function(v24) --[[ Line: 88 ]] --[[ Name: Destroy ]]
    v24.Destroyed = true;
    v24.Maid:Destroy();
    setmetatable(v24, nil);
end;
v0.GetTaskValue = function(v25, v26) --[[ Line: 95 ]] --[[ Name: GetTaskValue ]]
    local l_Quest_0 = v26.QuestsWrapper:GetQuest(v25.Reference.QuestName);
    return v25.Reference.SubtaskIndex and l_Quest_0:GetChapterSubTaskValue(v25.Reference.ChapterIndex, v25.Reference.TaskIndex, v25.Reference.SubtaskIndex) or l_Quest_0:GetChapterTaskValue(v25.Reference.ChapterIndex, v25.Reference.TaskIndex);
end;
v0.InitServer = function(v28) --[[ Line: 107 ]] --[[ Name: InitServer ]]
    -- upvalues: v9 (copy), v13 (copy)
    v28.Remotes.InteractRemote.OnServerInvoke = function(v29) --[[ Line: 108 ]]
        -- upvalues: v9 (ref), v28 (copy)
        local v30 = v9.getWrapperFromPlayer(v29);
        if not v30 then
            return false;
        elseif not v28:CanInteractWith(v30, false) then
            return false;
        else
            local v31 = v28.InteractionTask.Task.OnInteract(v30, v28.QuestData, v28.InteractionTask, v28);
            if v31 and not v28.InteractionTask.Task.DontCompleteOnInteract then
                v28:GetTaskValue(v30).Value = true;
            end;
            return v31;
        end;
    end;
    v28.Maid:GiveTask(function() --[[ Line: 125 ]]
        -- upvalues: v28 (copy)
        v28.Remotes.InteractRemote.OnServerInvoke = nil;
    end);
    v13.TrackQuestInteraction(v28);
end;
v0.InitClient = function(v32) --[[ Line: 133 ]] --[[ Name: InitClient ]]
    -- upvalues: v15 (ref), l_Sonar_0 (copy), v14 (copy), v18 (copy), v11 (copy)
    if not v15 then
        v15 = l_Sonar_0("DragonControlsClient");
    end;
    v32.DoorModel = v32.Model:WaitForChild("Door", 9000000000);
    v32.DoorPrimaryPart = v32.DoorModel.PrimaryPart or v32.DoorModel:WaitForChild("Door", 9000000000);
    v32.OriginalCFrame = v32.DoorPrimaryPart.CFrame;
    v32.LockPart = v32.Model:FindFirstChild("LockPart", true);
    v32.OpenNumberValue = Instance.new("NumberValue");
    v32.OpenNumberValue.Parent = v32.PrimaryPart;
    v32.Maid:GiveTask(v32.OpenNumberValue);
    v32.DoorOpenCFrame = v32.PrimaryPart:WaitForChild("DoorOpenPositionAttachment").WorldCFrame;
    v32.OpenNumberValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 149 ]]
        -- upvalues: v32 (copy)
        v32:_updateDoorPosition();
    end);
    v32.DoorOpenedSignal = v14.new();
    v32.Maid:GiveTask(v32.DoorOpenedSignal);
    v32.Quest = v18.QuestsWrapper:GetQuest(v32.Reference.QuestName);
    v32.TaskValue = v32:GetTaskValue(v18);
    v32:_createBillboard();
    v32.Maid:GiveTask(v32.TaskValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 161 ]]
        -- upvalues: v32 (copy)
        v32:_updateOpen();
    end));
    v32:_updateOpen(true);
    v32.Maid:GiveTask(v11.new(v32.LockPart or v32.DoorPrimaryPart, {
        Hint = function() --[[ Line: 167 ]] --[[ Name: Hint ]]
            return "Insert Key";
        end, 
        Run = function() --[[ Line: 170 ]] --[[ Name: Run ]]
            -- upvalues: v32 (copy), v18 (ref)
            if v32.InsertKeyBusy then
                return;
            else
                v32.InsertKeyBusy = true;
                local v33 = true;
                v33 = if v32.InteractionTask.Task.ClientPreinteract then v32.InteractionTask.Task.ClientPreinteract(v18, v32.QuestData, v32.InteractionTask, v32) else v32.InteractionTask.Task.CanInteract(v18, v32.QuestData, v32.InteractionTask, true, v32);
                if v33 then
                    v32:_keyInserted();
                end;
                if v33 and v32.Remotes.InteractRemote:InvokeServer() then
                    v32.InteractionTask.Task.OnInteract(v18, v32.QuestData, v32.InteractionTask, v32);
                end;
                v32.InsertKeyBusy = false;
                return;
            end;
        end, 
        GetRange = function() --[[ Line: 206 ]] --[[ Name: GetRange ]]
            -- upvalues: v15 (ref)
            local v34 = v15.GetMountedEntity();
            if not v34 then
                return 40;
            else
                return (math.min(40 * v34.RealSizeMultiplier, 75));
            end;
        end, 
        GetPriority = function() --[[ Line: 214 ]] --[[ Name: GetPriority ]]
            return 999;
        end, 
        Visibility = function() --[[ Line: 217 ]] --[[ Name: Visibility ]]
            -- upvalues: v32 (copy)
            return not v32.KeyAnimating and v32.Quest:CanDoTask(v32.InteractionTask.ChapterIndex, v32.InteractionTask.TaskIndex, v32.InteractionTask.SubtaskIndex);
        end
    }));
end;
v0._createBillboard = function(v35) --[[ Line: 229 ]] --[[ Name: _createBillboard ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v7 (copy), v18 (copy), v16 (copy)
    v35.RequiredItemsBillboardGui = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("BillboardGuis"):WaitForChild("RequiredItemsBillboardGui"):Clone();
    v35.RequiredItemsBillboardGui.Adornee = v35.LockPart or v35.DoorPrimaryPart;
    v35.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList.Default.Visible = false;
    for _, v37 in ipairs(v35.InteractionTask.Task.RequiredItems) do
        local v38 = v7.GetObjectFromName(v37.Item);
        local v39 = v18:_getResourceValue(v37.Item);
        local v40 = v35.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList.Default:Clone();
        v40.Visible = true;
        v40.ValueLabel.Text = string.format("x%s", v37.Amount);
        v40.ImageLabel.Image = v38.Image;
        local function v42() --[[ Line: 246 ]] --[[ Name: update ]]
            -- upvalues: v39 (copy), v37 (copy), v16 (ref), v40 (copy)
            local v41 = v39.Value >= v37.Amount and v16.PresetColors.Green or v16.PresetColors.Red;
            v40.ValueLabel.TextColor3 = v41.TextColor;
            v40.ValueLabel.UIStroke.Color = v41.TextStrokeColor;
        end;
        v35.Maid:GiveTask(v39:GetPropertyChangedSignal("Value"):Connect(v42));
        local v43 = v39.Value >= v37.Amount and v16.PresetColors.Green or v16.PresetColors.Red;
        v40.ValueLabel.TextColor3 = v43.TextColor;
        v40.ValueLabel.UIStroke.Color = v43.TextStrokeColor;
        v40.Parent = v35.RequiredItemsBillboardGui.ContainerFrame.InsertedItemsList;
    end;
    v35.RequiredItemsBillboardGui.Parent = v35.RequiredItemsBillboardGui.Adornee;
end;
v0.CanInteractWith = function(v44, v45, v46) --[[ Line: 261 ]] --[[ Name: CanInteractWith ]]
    local l_Quest_1 = v45.QuestsWrapper:GetQuest(v44.Reference.QuestName);
    if not l_Quest_1 then
        return false;
    else
        return l_Quest_1:CanInteractWith(v44, v44.Reference, v44.InteractionTask, v46);
    end;
end;
v0._canInsertKey = function(v48) --[[ Line: 270 ]] --[[ Name: _canInsertKey ]]
    if v48.InsertKeyBusy or v48.KeyAnimating then
        return false, "Busy";
    else
        return true;
    end;
end;
v0._updateOpen = function(v49, v50) --[[ Line: 278 ]] --[[ Name: _updateOpen ]]
    -- upvalues: l_TweenService_0 (copy)
    if v49.WasOpen == nil then
        v49.WasOpen = false;
    end;
    v49.Open = v49.TaskValue.Value;
    v49.RequiredItemsBillboardGui.Enabled = not v49.Open;
    if v49.WasOpen == v49.Open then
        return;
    else
        v49.WasOpen = v49.Open;
        v49.DoorOpenedSignal:Fire();
        if v50 then
            v49.OpenNumberValue.Value = v49.Open and 1 or 0;
            return;
        else
            if v49.KeyAnimating then
                repeat
                    task.wait();
                until not v49.KeyAnimating;
            end;
            local v51 = {};
            for _, v53 in ipairs(v49.Model:GetDescendants()) do
                if v53:HasTag("PlayWhileMoving") then
                    table.insert(v51, v53);
                    if v53:IsA("Sound") then
                        v53:Play();
                        v53.SoundId = v53:GetAttribute("SoundId") or v53.SoundId;
                    elseif v53:IsA("ParticleEmitter") then
                        v53.Enabled = true;
                    end;
                end;
            end;
            local v54 = l_TweenService_0:Create(v49.OpenNumberValue, TweenInfo.new(3), {
                Value = v49.Open and 1 or 0
            });
            v54:Play();
            v54.Completed:Wait();
            v54 = nil;
            for _, v56 in ipairs(v51) do
                if v56:IsA("Sound") then
                    v56:Stop();
                elseif v56:IsA("ParticleEmitter") then
                    v56.Enabled = false;
                end;
            end;
            return;
        end;
    end;
end;
v0._keyInserted = function(v57) --[[ Line: 330 ]] --[[ Name: _keyInserted ]]
    v57.KeyAnimating = true;
    v57:_playKeyAnimation();
    v57.KeyAnimating = false;
end;
v0._playKeyAnimation = function(v58) --[[ Line: 337 ]] --[[ Name: _playKeyAnimation ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v18 (copy), l_TweenService_0 (copy)
    if not v58.LockPart then
        return;
    else
        local v59 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Models"):WaitForChild("SilverKey"):Clone();
        v59.CFrame = CFrame.lookAt(v18.PrimaryPart.Position + Vector3.new(0, 4, 0, 0), v58.LockPart.KeyPos1.WorldPosition);
        v59.Transparency = 1;
        v59.Parent = workspace;
        l_TweenService_0:Create(v59, TweenInfo.new(0.1), {
            Transparency = 0
        }):Play();
        task.wait(0.1);
        l_TweenService_0:Create(v59, TweenInfo.new(0.5), {
            CFrame = v58.LockPart.KeyPos1.WorldCFrame
        }):Play();
        task.wait(0.5);
        l_TweenService_0:Create(v59, TweenInfo.new(0.5), {
            CFrame = v58.LockPart.KeyPos2.WorldCFrame
        }):Play();
        task.wait(0.5);
        l_TweenService_0:Create(v59, TweenInfo.new(0.25), {
            CFrame = v58.LockPart.KeyPos3.WorldCFrame
        }):Play();
        task.wait(0.3);
        l_TweenService_0:Create(v59, TweenInfo.new(0.1), {
            Transparency = 1
        }):Play();
        task.wait(0.2);
        v59:Destroy();
        return;
    end;
end;
v0._updateDoorPosition = function(v60) --[[ Line: 362 ]] --[[ Name: _updateDoorPosition ]]
    v60.DoorModel:SetPrimaryPartCFrame(v60.OriginalCFrame:Lerp(v60.DoorOpenCFrame, v60.OpenNumberValue.Value));
end;
if v4 and workspace.Interactions:FindFirstChild("Quests") then
    local l_OpenableDoors_0 = v7.GetWorkspaceInteraction("Quests"):FindFirstChild("OpenableDoors");
    if not l_OpenableDoors_0 then
        return {};
    else
        for _, v63 in ipairs(l_OpenableDoors_0:GetChildren()) do
            if not v63.PrimaryPart then
                error("Quests.OpenableDoors." .. v63.Name .. " is missing a PrimaryPart");
            end;
            if not table.find({
                "Atomic", 
                "Persistent"
            }, v63.ModelStreamingMode.Name) then
                error("Quests.OpenableDoors." .. v63.Name .. " is must be set to ModelStreamingModel.Atomic or ModelStreamingModel.Persistent");
            end;
            v63.PrimaryPart:AddTag(v13.QuestOpenableDoorTag);
        end;
    end;
end;
task.defer(function() --[[ Line: 389 ]]
    -- upvalues: v6 (copy), v13 (copy), v0 (copy)
    v6.new(v13.QuestOpenableDoorTag, v0):Init();
end);
return v0;