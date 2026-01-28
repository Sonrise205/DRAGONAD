local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Binder");
local v6 = l_Sonar_0("EventUtils");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("Log");
local v9 = l_Sonar_0("LoreStoneInteraction");
local v10 = l_Sonar_0("LoreStoneQuestHandler");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("T");
local v13 = l_Sonar_0("PlayerWrapper");
local v14 = l_RunService_0:IsServer();
local v15 = {};
local l_Stones_0 = l_Sonar_0(v11.Get("LoreStones")).Stones;
local v17 = {};
local v18 = {};
local function v27(v19) --[[ Line: 43 ]] --[[ Name: updateLoreStoneVisibility ]]
    -- upvalues: v14 (copy), v8 (copy), v18 (copy), v10 (copy), l_Workspace_0 (copy), v17 (copy)
    if not v14 then
        return;
    else
        v8.Debug("Updating lore stone visibility for week", v19);
        for _, v21 in v18 do
            local l_v21_Attribute_0 = v21:GetAttribute("Id");
            if not l_v21_Attribute_0 then
                warn(string.format("LoreStone model '%s' is missing Id attribute", v21.Name));
            else
                local v23 = v10.GetStoneReleaseWeek(l_v21_Attribute_0);
                local v24 = v23 <= v19;
                local v25 = v21:IsDescendantOf(l_Workspace_0);
                local v26 = v17[l_v21_Attribute_0] ~= nil;
                if v24 and not v25 and v26 then
                    v8.Debug(string.format("Showing lore stone '%s' for week %d (release week: %d)", l_v21_Attribute_0, v19, v23));
                    v21.Parent = l_Workspace_0;
                    v17[l_v21_Attribute_0] = nil;
                elseif not v24 and v25 and not v26 then
                    v8.Debug(string.format("Hiding lore stone '%s' for week %d (release week: %d)", l_v21_Attribute_0, v19, v23));
                    v21.Parent = nil;
                    v17[l_v21_Attribute_0] = v21;
                end;
            end;
        end;
        return;
    end;
end;
local function v33() --[[ Line: 78 ]] --[[ Name: setupBinders ]]
    -- upvalues: v5 (copy), v9 (copy), v14 (copy)
    for _, v29 in {
        "LoreStone", 
        "LegendaryLoreStone"
    } do
        local v31 = v5.new(v29, v9, function(v30) --[[ Line: 80 ]]
            -- upvalues: v14 (ref)
            if v14 then
                return true;
            else
                assert(v30:GetAttribute("Id"), "LoreStone model is missing Id attribute");
                return true;
            end;
        end);
        v31:GetClassAddedSignal():Connect(function(v32) --[[ Line: 89 ]]
            v32:Init();
        end);
        v31:Init();
    end;
end;
local function v38() --[[ Line: 98 ]] --[[ Name: initializeWorldStones ]]
    -- upvalues: v14 (copy), v7 (copy)
    if not v14 then
        return;
    else
        local v34 = v7.GetWorkspaceInteraction("LoreStones", 0);
        if not v34 then
            return;
        else
            for _, v36 in v34:GetChildren() do
                if v36:IsA("Model") and v36.PrimaryPart then
                    v36:AddTag(v36:GetAttribute("IsLegendary") == true and "LegendaryLoreStone" or "LoreStone");
                    local l_ModelStreamingMode_0 = v36.ModelStreamingMode;
                    if not table.find({
                        "Atomic", 
                        "Persistent"
                    }, l_ModelStreamingMode_0.Name) then
                        warn(string.format("LoreStone '%s' should use ModelStreamingMode.Atomic or Persistent for proper streaming", v36.Name));
                    end;
                end;
            end;
            return;
        end;
    end;
end;
local function v44() --[[ Line: 134 ]] --[[ Name: initializeLoreStoneVisibility ]]
    -- upvalues: v14 (copy), v8 (copy), v6 (copy), v18 (copy), v12 (copy), v10 (copy), v27 (copy)
    if not v14 then
        return;
    else
        v8.Debug("Initializing lore stone visibility system");
        for _, v40 in {
            "LoreStone", 
            "LegendaryLoreStone"
        } do
            v6.BindToTag(v40, function(v41) --[[ Line: 142 ]]
                -- upvalues: v18 (ref)
                table.insert(v18, v41);
            end, nil, v12.instanceIsA("Model"));
        end;
        local v42 = v10.GetCurrentContentWeek();
        v27(v42);
        v10.WeeklyTimer.SeedChanged:Connect(function() --[[ Line: 152 ]]
            -- upvalues: v10 (ref), v8 (ref), v27 (ref)
            local v43 = v10.GetCurrentContentWeek();
            v8.Debug("Weekly timer changed, updating lore stone visibility for week", v43);
            v27(v43);
        end);
        return;
    end;
end;
v0.InitServer = function() --[[ Line: 162 ]] --[[ Name: InitServer ]]
    -- upvalues: v33 (copy), v8 (copy), v38 (copy), v44 (copy), v13 (copy), v10 (copy)
    v33();
    v8.Debug("Initializing world stones");
    v38();
    v44();
    v13.bindToPlayers(function(v45) --[[ Line: 173 ]]
        -- upvalues: v13 (ref), v10 (ref)
        local v46 = v13.getWrapperFromPlayer(v45);
        local l_StonesFound_0 = v46.PlayerData.LoreStones.StonesFound;
        local l_Quest_0 = v46.QuestsWrapper:GetQuest("LoreStoneQuest");
        local l_Task_0 = l_Quest_0.QuestData.Chapters[2].Tasks[1].Task;
        local l_Task_1 = l_Quest_0.QuestData.Chapters[3].Tasks[1].Task;
        local l_Task_2 = l_Quest_0.QuestData.Chapters[4].Tasks[1].Task;
        local l_Task_3 = l_Quest_0.QuestData.Chapters[5].Tasks[1].Task;
        local l_Task_4 = l_Quest_0.QuestData.Chapters[6].Tasks[1].Task;
        local l_Task_5 = l_Quest_0.QuestData.Chapters[7].Tasks[1].Task;
        local l_l_Quest_0_ChapterTaskValue_0 = l_Quest_0:GetChapterTaskValue(2, 1);
        local l_l_Quest_0_ChapterTaskValue_1 = l_Quest_0:GetChapterTaskValue(3, 1);
        local l_l_Quest_0_ChapterTaskValue_2 = l_Quest_0:GetChapterTaskValue(4, 1);
        local l_l_Quest_0_ChapterTaskValue_3 = l_Quest_0:GetChapterTaskValue(5, 1);
        local l_l_Quest_0_ChapterTaskValue_4 = l_Quest_0:GetChapterTaskValue(6, 1);
        local l_l_Quest_0_ChapterTaskValue_5 = l_Quest_0:GetChapterTaskValue(7, 1);
        local function v62() --[[ Line: 191 ]] --[[ Name: updateQuest ]]
            -- upvalues: v10 (ref), v46 (copy), l_StonesFound_0 (copy), l_l_Quest_0_ChapterTaskValue_0 (copy), l_Task_0 (copy), l_l_Quest_0_ChapterTaskValue_1 (copy), l_Task_1 (copy), l_l_Quest_0_ChapterTaskValue_2 (copy), l_Task_2 (copy), l_l_Quest_0_ChapterTaskValue_3 (copy), l_Task_3 (copy), l_l_Quest_0_ChapterTaskValue_4 (copy), l_Task_4 (copy), l_l_Quest_0_ChapterTaskValue_5 (copy), l_Task_5 (copy)
            local v61 = v10.GetCollectionCount(v46);
            l_StonesFound_0.Value = v61;
            l_l_Quest_0_ChapterTaskValue_0.Progress.Value = v61;
            l_l_Quest_0_ChapterTaskValue_0.Value = l_l_Quest_0_ChapterTaskValue_0.Progress.Value >= l_Task_0.Amount;
            l_l_Quest_0_ChapterTaskValue_1.Progress.Value = math.max(0, v61 - l_Task_0.Amount);
            l_l_Quest_0_ChapterTaskValue_1.Value = l_l_Quest_0_ChapterTaskValue_1.Progress.Value >= l_Task_1.Amount;
            l_l_Quest_0_ChapterTaskValue_2.Progress.Value = math.max(0, v61 - l_Task_0.Amount - l_Task_1.Amount);
            l_l_Quest_0_ChapterTaskValue_2.Value = l_l_Quest_0_ChapterTaskValue_2.Progress.Value >= l_Task_2.Amount;
            l_l_Quest_0_ChapterTaskValue_3.Progress.Value = math.max(0, v61 - l_Task_0.Amount - l_Task_1.Amount - l_Task_2.Amount);
            l_l_Quest_0_ChapterTaskValue_3.Value = l_l_Quest_0_ChapterTaskValue_3.Progress.Value >= l_Task_3.Amount;
            l_l_Quest_0_ChapterTaskValue_4.Progress.Value = math.max(0, v61 - l_Task_0.Amount - l_Task_1.Amount - l_Task_2.Amount - l_Task_3.Amount);
            l_l_Quest_0_ChapterTaskValue_4.Value = l_l_Quest_0_ChapterTaskValue_4.Progress.Value >= l_Task_4.Amount;
            l_l_Quest_0_ChapterTaskValue_5.Progress.Value = math.max(0, v61 - l_Task_0.Amount - l_Task_1.Amount - l_Task_2.Amount - l_Task_3.Amount - l_Task_4.Amount);
            l_l_Quest_0_ChapterTaskValue_5.Value = l_l_Quest_0_ChapterTaskValue_5.Progress.Value >= l_Task_5.Amount;
        end;
        v46.Maid:GiveTask(l_StonesFound_0:GetPropertyChangedSignal("Value"):Connect(v62));
        v62();
    end);
end;
v0.InitClient = function() --[[ Line: 221 ]] --[[ Name: InitClient ]]
    -- upvalues: v33 (copy)
    v33();
end;
v0.GetStoneInteraction = function(v63) --[[ Line: 231 ]] --[[ Name: GetStoneInteraction ]]
    -- upvalues: v15 (copy)
    return v15[v63];
end;
v0.GetAllStoneInteractions = function() --[[ Line: 240 ]] --[[ Name: GetAllStoneInteractions ]]
    -- upvalues: v15 (copy)
    return v15;
end;
v0.GetStoneData = function(v64) --[[ Line: 250 ]] --[[ Name: GetStoneData ]]
    -- upvalues: l_Stones_0 (copy)
    return l_Stones_0[v64];
end;
v0.IsStoneAvailable = function(v65) --[[ Line: 260 ]] --[[ Name: IsStoneAvailable ]]
    -- upvalues: l_Stones_0 (copy), v10 (copy)
    if not l_Stones_0[v65] then
        return false;
    else
        return v10.GetCurrentContentWeek() >= v10.GetStoneReleaseWeek(v65);
    end;
end;
v0.SonarStart = function() --[[ Line: 273 ]] --[[ Name: SonarStart ]]
    -- upvalues: v14 (copy), v0 (copy)
    if v14 then
        v0.InitServer();
        return;
    else
        v0.InitClient();
        return;
    end;
end;
return v0;