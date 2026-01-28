local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = v2 and l_Sonar_0("ChatService");
local v5 = l_Sonar_0("Octree");
local _ = l_Sonar_0("QuestTypes");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0("TimeSeedClass");
local v9 = l_Sonar_0("TimeUtils");
local v10 = l_Sonar_0(v7.Get("Quests"));
local v11 = {};
local v12 = {};
local v13 = {};
local v14 = {};
local v15 = nil;
if v2 then
    v15 = Instance.new("Folder");
    v15.Name = "QuestInteractionTrackers";
    v15.Parent = script;
else
    v15 = script:WaitForChild("QuestInteractionTrackers", 9000000000);
end;
local function _(v16, v17, v18) --[[ Line: 42 ]] --[[ Name: addSingleReference ]]
    v16[v17] = v18;
end;
local function _(v20, v21, v22) --[[ Line: 46 ]] --[[ Name: addMultiChanceReference ]]
    if not v20[v21] then
        v20[v21] = {};
    end;
    table.insert(v20[v21], v22);
end;
for v24, v25 in v10 do
    for v26, v27 in v25.Chapters do
        for v28, v29 in v27.Tasks do
            if v29.Task.Type == "InteractWithModel" then
                v11[v29.Task.Target] = {
                    QuestName = v24, 
                    ChapterIndex = v26, 
                    TaskIndex = v28
                };
            elseif v29.Task.Type == "OpenDoorClass" then
                v12[v29.Task.Target] = {
                    QuestName = v24, 
                    ChapterIndex = v26, 
                    TaskIndex = v28
                };
            elseif v29.Task.Type == "SubtaskList" then
                for v30, v31 in ipairs(v29.Subtasks) do
                    if v31.Task.Type == "InteractWithModel" then
                        v11[v31.Task.Target] = {
                            QuestName = v24, 
                            ChapterIndex = v26, 
                            TaskIndex = v28, 
                            SubtaskIndex = v30
                        };
                    elseif v31.Task.Type == "OpenDoorClass" then
                        v12[v31.Task.Target] = {
                            QuestName = v24, 
                            ChapterIndex = v26, 
                            TaskIndex = v28, 
                            SubtaskIndex = v30
                        };
                    end;
                end;
            end;
        end;
    end;
    if v25.OtherInteractions then
        for _, v33 in ipairs(v25.OtherInteractions) do
            v11[v33.Task.Target] = {
                QuestName = v24, 
                ChapterIndex = v33.ChapterIndex, 
                TaskIndex = v33.TaskIndex, 
                InteractionTask = v33
            };
        end;
    end;
end;
for v34, v35 in pairs(v10) do
    for v36, v37 in ipairs(v35.Chapters) do
        for v38, v39 in ipairs(v37.Tasks) do
            if v39.Task.Type == "DestroyDestructibles" then
                local l_Target_0 = v39.Task.Target;
                local v41 = {
                    QuestName = v34, 
                    ChapterIndex = v36, 
                    TaskIndex = v38
                };
                if not v13[l_Target_0] then
                    v13[l_Target_0] = {};
                end;
                table.insert(v13[l_Target_0], v41);
            elseif v39.Task.Type == "AreaTrigger" then
                local l_Target_1 = v39.Task.Target;
                local v43 = {
                    QuestName = v34, 
                    ChapterIndex = v36, 
                    TaskIndex = v38
                };
                if not v14[l_Target_1] then
                    v14[l_Target_1] = {};
                end;
                table.insert(v14[l_Target_1], v43);
            elseif v39.Task.Type == "LoreStone" then
                local l_Target_2 = v39.Task.Target;
                local v45 = {
                    QuestName = v34, 
                    ChapterIndex = v36, 
                    TaskIndex = v38
                };
                if not v11[l_Target_2] then
                    v11[l_Target_2] = {};
                end;
                table.insert(v11[l_Target_2], v45);
            elseif v39.Task.Type == "SubtaskList" then
                for v46, v47 in ipairs(v39.Subtasks) do
                    if v47.Task.Type == "DestroyDestructibles" then
                        local l_Target_3 = v47.Task.Target;
                        local v49 = {
                            QuestName = v34, 
                            ChapterIndex = v36, 
                            TaskIndex = v38, 
                            SubtaskIndex = v46
                        };
                        if not v13[l_Target_3] then
                            v13[l_Target_3] = {};
                        end;
                        table.insert(v13[l_Target_3], v49);
                    elseif v47.Task.Type == "AreaTrigger" then
                        local l_Target_4 = v47.Task.Target;
                        local v51 = {
                            QuestName = v34, 
                            ChapterIndex = v36, 
                            TaskIndex = v38, 
                            SubtaskIndex = v46
                        };
                        if not v14[l_Target_4] then
                            v14[l_Target_4] = {};
                        end;
                        table.insert(v14[l_Target_4], v51);
                    end;
                end;
            end;
        end;
    end;
end;
v0.ApplyQuestFont = function(v52, v53) --[[ Line: 149 ]] --[[ Name: ApplyQuestFont ]]
    if v52.FontFace then
        v53.FontFace = Font.new(v52.FontFace);
        return;
    else
        if v52.Font then
            v53.Font = v52.Font;
        end;
        return;
    end;
end;
v0.GetQuestData = function(v54) --[[ Line: 158 ]] --[[ Name: GetQuestData ]]
    -- upvalues: v10 (copy)
    return v10[v54];
end;
local function _(v55, v56, v57) --[[ Line: 163 ]] --[[ Name: createItemOfClass ]]
    local v58 = Instance.new(v55);
    v58.Name = v56;
    v58.Parent = v57;
    return v58;
end;
v0.SetUpQuestDataValue = function(v60, v61) --[[ Line: 171 ]] --[[ Name: SetUpQuestDataValue ]]
    -- upvalues: v0 (copy)
    if not v61 then
        v61 = {};
    end;
    if not v61.Chapters then
        v61.Chapters = {};
    end;
    local v62 = v0.GetQuestData(v60.Name);
    if not v62 then
        v62 = {
            Chapters = {}
        };
        for v63, v64 in pairs(v61.Chapters) do
            local v65 = {
                Tasks = {}
            };
            for v66, v67 in pairs(v64) do
                v65.Tasks[tonumber(v66)] = {};
                if v67.Subtasks then
                    v65.Tasks[tonumber(v66)].Subtasks = {};
                    for v68 in pairs(v67.Subtasks) do
                        v65.Tasks[tonumber(v66)].Subtasks[tonumber(v68)] = {};
                    end;
                end;
                if v67.bgs then
                    v65.Tasks[tonumber(v66)].MobDropsAfterKilledAmount = 0;
                end;
            end;
            v62.Chapters[tonumber(v63)] = v65;
        end;
    end;
    for v69, v70 in ipairs(v62.Chapters) do
        local l_Chapters_0 = v60.Chapters;
        local l_Folder_0 = Instance.new("Folder");
        l_Folder_0.Name = v69;
        l_Folder_0.Parent = l_Chapters_0;
        local l_l_Folder_0_0 = l_Folder_0;
        for v74, v75 in ipairs(v70.Tasks) do
            local l_BoolValue_0 = Instance.new("BoolValue");
            l_BoolValue_0.Name = v74;
            l_BoolValue_0.Parent = l_l_Folder_0_0;
            local l_l_BoolValue_0_0 = l_BoolValue_0;
            l_BoolValue_0 = Instance.new("IntValue");
            l_BoolValue_0.Name = "Progress";
            l_BoolValue_0.Parent = l_l_BoolValue_0_0;
            if v75.Subtasks then
                local l_Folder_1 = Instance.new("Folder");
                l_Folder_1.Name = "Subtasks";
                l_Folder_1.Parent = l_l_BoolValue_0_0;
                l_BoolValue_0 = l_Folder_1;
                for v79 in ipairs(v75.Subtasks) do
                    local l_BoolValue_1 = Instance.new("BoolValue");
                    l_BoolValue_1.Name = v79;
                    l_BoolValue_1.Parent = l_BoolValue_0;
                    local l_l_BoolValue_1_0 = l_BoolValue_1;
                    l_BoolValue_1 = Instance.new("IntValue");
                    l_BoolValue_1.Name = "Progress";
                    l_BoolValue_1.Parent = l_l_BoolValue_1_0;
                end;
            end;
            if v75.MobDropsAfterKilledAmount then
                l_BoolValue_0 = Instance.new("IntValue");
                l_BoolValue_0.Name = "MobsKilled";
                l_BoolValue_0.Parent = l_l_BoolValue_0_0;
            end;
        end;
    end;
    for v82, v83 in pairs(v61.Chapters) do
        local l_FirstChild_0 = v60.Chapters:FindFirstChild(v82);
        if l_FirstChild_0 then
            for v85, v86 in pairs(v83) do
                local l_l_FirstChild_0_FirstChild_0 = l_FirstChild_0:FindFirstChild(v85);
                if l_l_FirstChild_0_FirstChild_0 then
                    l_l_FirstChild_0_FirstChild_0.Value = v86.TOP or false;
                    l_l_FirstChild_0_FirstChild_0.Progress.Value = v86.aue or 0;
                    local l_Subtasks_0 = l_l_FirstChild_0_FirstChild_0:FindFirstChild("Subtasks");
                    if l_Subtasks_0 and v86.Subtasks then
                        for v89, v90 in pairs(v86.Subtasks) do
                            local l_l_Subtasks_0_FirstChild_0 = l_Subtasks_0:FindFirstChild(v89);
                            if l_l_Subtasks_0_FirstChild_0 then
                                l_l_Subtasks_0_FirstChild_0.Value = v90.TOP or false;
                                l_l_Subtasks_0_FirstChild_0.Progress.Value = v90.aue or 0;
                            end;
                        end;
                    end;
                    local l_MobsKilled_0 = l_l_FirstChild_0_FirstChild_0:FindFirstChild("MobsKilled");
                    if l_MobsKilled_0 then
                        l_MobsKilled_0.Value = v86.bgs or 0;
                    end;
                end;
            end;
        end;
    end;
end;
v0.TrackQuestInteraction = function(v93) --[[ Line: 259 ]] --[[ Name: TrackQuestInteraction ]]
    -- upvalues: v15 (ref)
    local l_v15_FirstChild_0 = v15:FindFirstChild(v93.Model.Name);
    if not l_v15_FirstChild_0 then
        l_v15_FirstChild_0 = Instance.new("Folder");
        l_v15_FirstChild_0.Name = v93.Model.Name;
        l_v15_FirstChild_0.Parent = v15;
    end;
    v93.PositionReplicationValue = Instance.new("Vector3Value");
    v93.Maid:GiveTask(v93.PositionReplicationValue);
    v93.PositionReplicationValue.Value = v93.PrimaryPart.Position;
    v93.PositionReplicationValue.Name = v93.Model.Name;
    v93.PositionReplicationValue.Parent = l_v15_FirstChild_0;
end;
local v95 = {};
v0.GetClosestInteraction = function(v96, v97, v98) --[[ Line: 276 ]] --[[ Name: GetClosestInteraction ]]
    -- upvalues: v95 (copy)
    local v99 = v95[v96];
    if not v99 then
        return nil;
    else
        local v100 = v99:RadiusSearch(v97, v98);
        if not next(v100) then
            return nil;
        else
            local v101 = {};
            for _, v103 in ipairs(v100) do
                v101[v103] = (v97 - v103.Value).Magnitude;
            end;
            table.sort(v100, function(v104, v105) --[[ Line: 289 ]]
                -- upvalues: v101 (copy)
                return v101[v104] < v101[v105];
            end);
            return v100[1].Value;
        end;
    end;
end;
local function v108(v106) --[[ Line: 295 ]] --[[ Name: trackInteraction ]]
    -- upvalues: v95 (copy)
    local v107 = v95[v106.Parent.Name];
    v107:Add(v106, v106.Value);
    v106.AncestryChanged:Once(function() --[[ Line: 298 ]]
        -- upvalues: v107 (copy), v106 (copy)
        v107:Remove(v106);
    end);
end;
local function v113(v109) --[[ Line: 303 ]] --[[ Name: trackInteractionFolder ]]
    -- upvalues: v95 (copy), v5 (copy), v108 (copy)
    v95[v109.Name] = v5.new("QuestInteractions" .. v109.Name, 4, 4000);
    for _, v111 in ipairs(v109:GetChildren()) do
        local v112 = v95[v111.Parent.Name];
        v112:Add(v111, v111.Value);
        v111.AncestryChanged:Once(function() --[[ Line: 298 ]]
            -- upvalues: v112 (copy), v111 (copy)
            v112:Remove(v111);
        end);
    end;
    v109.ChildAdded:Connect(v108);
end;
for _, v115 in ipairs(v15:GetChildren()) do
    v113(v115);
end;
v15.ChildAdded:Connect(v113);
v0.ResetTimer = v8.new({
    Duration = v9.Cycles.Week, 
    Start = 1730548800, 
    OnSeedChanged = function() --[[ Line: 319 ]] --[[ Name: OnSeedChanged ]]

    end
});
v0.Quests = v10;
v0.QuestInteractionTag = "QuestInteraction";
v0.QuestAreaTriggerTag = "QuestArea";
v0.QuestOpenableDoorTag = "OpenableDoor";
v0.QuestInteractWithModelReferences = v11;
v0.QuestDestructibleReferences = v13;
v0.QuestAreaTriggerReferences = v14;
v0.QuestOpenableDoorClassReferences = v12;
if v2 then
    v0.ResetTimer.SeedChanged:Connect(function() --[[ Line: 333 ]]
        -- upvalues: v4 (copy)
        v4:BroadcastMessage("Completed quests have been reset!", "Quests");
    end);
end;
return v0;