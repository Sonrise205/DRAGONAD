local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("TweenService");
local v4 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Binder");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("PlayerWrapper");
local v10 = l_Sonar_0("QuestsService");
local _ = l_Sonar_0("Signal");
local v12 = l_Sonar_0("Table");
local v13 = l_Sonar_0("TimeUtils");
local v14 = not v4 and l_Sonar_0("Octree");
if not v4 then
    local _ = l_Sonar_0("InteractMenu");
end;
local _ = l_Sonar_0("Constants");
local v17 = {
    EnterAreaRemote = "RemoteEvent", 
    ExitAreaRemote = "RemoteEvent"
};
local v18 = l_Players_0.LocalPlayer and v9.GetClient();
local v19 = not v4 and v14.new("QuestAreaTriggers");
local v20 = not v4 and {};
v0.new = function(v21) --[[ Line: 41 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v10 (copy), v12 (copy), v17 (copy), v4 (copy)
    local v22 = setmetatable({}, v0);
    v22.Maid = v8.new();
    v22.PrimaryPart = v21;
    v22.References = v10.QuestAreaTriggerReferences[v22.PrimaryPart.Name] and v12.DeepCopy(v10.QuestAreaTriggerReferences[v22.PrimaryPart.Name]);
    if not v22.References then
        warn("Unable to find Quest Reference for", v22.PrimaryPart);
        return v22;
    else
        for _, v24 in ipairs(v22.References) do
            v24.QuestData = v10.GetQuestData(v24.QuestName);
            if v24.SubtaskIndex then
                v24.InteractionTask = v24.QuestData.Chapters[v24.ChapterIndex].Tasks[v24.TaskIndex].Subtasks[v24.SubtaskIndex];
            else
                v24.InteractionTask = v24.QuestData.Chapters[v24.ChapterIndex].Tasks[v24.TaskIndex];
            end;
        end;
        v22.Remotes = {};
        for v25, v26 in pairs(v17) do
            if v4 then
                local v27 = Instance.new(v26);
                v27.Name = v25;
                v27.Parent = v22.PrimaryPart;
            end;
            v22.Remotes[v25] = v22.PrimaryPart:WaitForChild(v25);
        end;
        v22.PlayersInTrigger = {};
        if v4 then
            v22:InitServer();
            return v22;
        else
            v22:InitClient();
            return v22;
        end;
    end;
end;
v0.Destroy = function(v28) --[[ Line: 91 ]] --[[ Name: Destroy ]]
    v28.Maid:Destroy();
    setmetatable(v28, nil);
end;
v0.Enter = function(v29, v30) --[[ Line: 97 ]] --[[ Name: Enter ]]
    -- upvalues: v4 (copy), v9 (copy)
    if v29.PlayersInTrigger[v30] then
        return;
    else
        if not v4 then
            v29.Remotes.EnterAreaRemote:FireServer();
        end;
        v29.PlayersInTrigger[v30] = true;
        local v31 = v9.getWrapperFromPlayer(v30);
        if v31 then
            local v32, v33 = v29:HasQuestInArea(v31);
            if v32 and v33 then
                (v32.SubtaskIndex and v33:GetChapterSubTaskValue(v32.ChapterIndex, v32.TaskIndex, v32.SubtaskIndex) or v33:GetChapterTaskValue(v32.ChapterIndex, v32.TaskIndex)).Value = true;
            end;
        end;
        return;
    end;
end;
v0.Exit = function(v34, v35) --[[ Line: 123 ]] --[[ Name: Exit ]]
    -- upvalues: v4 (copy)
    if not v34.PlayersInTrigger[v35] then
        return;
    else
        if not v4 then
            v34.Remotes.ExitAreaRemote:FireServer();
        end;
        v34.PlayersInTrigger[v35] = nil;
        return;
    end;
end;
v0.HasQuestInArea = function(v36, v37) --[[ Line: 134 ]] --[[ Name: HasQuestInArea ]]
    for _, v39 in ipairs(v36.References) do
        local l_Quest_0 = v37.QuestsWrapper:GetQuest(v39.QuestName);
        if l_Quest_0:CanInteractWith(v36, v39, v39.InteractionTask, false) then
            return v39, l_Quest_0;
        end;
    end;
    return nil;
end;
v0.InitServer = function(v41) --[[ Line: 145 ]] --[[ Name: InitServer ]]
    -- upvalues: l_Players_0 (copy)
    v41.Maid:GiveTask(v41.Remotes.EnterAreaRemote.OnServerEvent:Connect(function(v42) --[[ Line: 146 ]]
        -- upvalues: v41 (copy)
        v41:Enter(v42);
    end));
    v41.Maid:GiveTask(v41.Remotes.ExitAreaRemote.OnServerEvent:Connect(function(v43) --[[ Line: 149 ]]
        -- upvalues: v41 (copy)
        v41:Exit(v43);
    end));
    v41.Maid:GiveTask(l_Players_0.PlayerRemoving:Connect(function(v44) --[[ Line: 152 ]]
        -- upvalues: v41 (copy)
        v41:Exit(v44);
    end));
end;
v0.InitClient = function(v45) --[[ Line: 158 ]] --[[ Name: InitClient ]]
    -- upvalues: v19 (copy)
    v19:Add(v45, v45.PrimaryPart.Position);
    v45.Maid:GiveTask(function() --[[ Line: 161 ]]
        -- upvalues: v19 (ref), v45 (copy)
        v19:Remove(v45);
    end);
end;
v0.IsPositionInTrigger = function(v46, v47) --[[ Line: 167 ]] --[[ Name: IsPositionInTrigger ]]
    local l_SpecialMesh_0 = v46.PrimaryPart:FindFirstChildOfClass("SpecialMesh");
    local v49 = "";
    local l_Size_0 = v46.PrimaryPart.Size;
    if l_SpecialMesh_0 then
        v49 = l_SpecialMesh_0.MeshType.Name;
        l_Size_0 = l_Size_0 * l_SpecialMesh_0.Scale;
    else
        v49 = v46.PrimaryPart.Shape.Name;
    end;
    if v49 == "Ball" or v49 == "Sphere" then
        return (v47 - v46.PrimaryPart.Position).Magnitude <= l_Size_0.X / 2;
    elseif v49 == "Cylinder" then
        local v51 = Vector3.new(v47.X, v46.PrimaryPart.Position.Y, v47.Z);
        local v52 = false;
        if v47.Y <= v46.PrimaryPart.Position.Y + l_Size_0.X / 2 then
            v52 = v47.Y >= v46.PrimaryPart.Position.Y - l_Size_0.X / 2;
        end;
        local v53 = false;
        if (v51 - v46.PrimaryPart.Position).Magnitude <= l_Size_0.Z / 2 then
            v53 = v52;
        end;
        return v53;
    else
        local v54 = v46.PrimaryPart.CFrame:ToObjectSpace(CFrame.new(v47));
        local v55 = math.abs(v54.X) <= l_Size_0.X / 2;
        local v56 = math.abs(v54.Y) <= l_Size_0.Y / 2;
        local v57 = math.abs(v54.Z) <= l_Size_0.Z / 2;
        return v55 and v56 and v57;
    end;
end;
if v4 and workspace.Interactions:FindFirstChild("Quests") then
    local l_AreaTriggers_0 = v7.GetWorkspaceInteraction("Quests"):FindFirstChild("AreaTriggers");
    if not l_AreaTriggers_0 then
        return {};
    else
        for _, v60 in ipairs(l_AreaTriggers_0:GetChildren()) do
            if not v60:IsA("BasePart") then
                error("Quests.AreaTrigger." .. v60.Name .. " can only  be a BasePart");
            end;
            v60:AddTag(v10.QuestAreaTriggerTag);
        end;
    end;
elseif not v4 then
    local function _(v61, v62) --[[ Line: 212 ]] --[[ Name: setInTrigger ]]
        -- upvalues: v20 (copy), v18 (copy)
        if v62 then
            if v20[v61] then
                return;
            end;
        elseif not v20[v61] then
            return;
        end;
        v20[v61] = v62;
        if v62 then
            v61:Enter(v18);
            return;
        else
            v61:Exit(v18);
            return;
        end;
    end;
    v13.AttachToTime(function() --[[ Line: 231 ]]
        -- upvalues: v18 (copy), v19 (copy), v20 (copy)
        local v64 = v18.PrimaryPart and v18.PrimaryPart.Position or Vector3.new(0, 0, 0, 0);
        local v65 = v19:RadiusSearch(v64, 250);
        for v66 in pairs(v20) do
            if not table.find(v65, v66) and v20[v66] then
                v20[v66] = nil;
                v66:Exit(v18);
            end;
        end;
        for _, v68 in ipairs(v65) do
            local v69 = v68:IsPositionInTrigger(v64) and (v68:HasQuestInArea(v18) or false) or nil;
            if v69 then
                if v20[v68] then
                    continue;
                end;
            elseif not v20[v68] then
                continue;
            end;
            v20[v68] = v69;
            if v69 then
                v68:Enter(v18);
            else
                v68:Exit(v18);
            end;
        end;
    end);
end;
task.defer(function() --[[ Line: 252 ]]
    -- upvalues: v6 (copy), v10 (copy), v0 (copy)
    v6.new(v10.QuestAreaTriggerTag, v0):Init();
end);
return v0;