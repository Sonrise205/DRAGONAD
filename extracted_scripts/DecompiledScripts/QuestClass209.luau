local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = v2 and l_Sonar_0("BadgeService");
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("Log");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("QuestsService");
local v10 = l_Sonar_0("Signal");
local v11 = l_Sonar_0("Table");
local v12 = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("WorldService");
local v14 = l_Sonar_0("DisplayUtils");
local v15 = l_Sonar_0("Constants");
local function v22(v16, v17, v18, v19, v20, v21) --[[ Line: 26 ]] --[[ Name: PROGRESS_CHECK_HANDLER ]]
    -- upvalues: v2 (copy)
    if not v2 then
        return;
    else
        v17:GiveTask(v21.Progress:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 31 ]] --[[ Name: update ]]
            -- upvalues: v21 (copy), v20 (copy)
            v21.Value = v21.Progress.Value >= v20.Task.Amount;
        end));
        if not v21.Value and v21.Progress.Value >= v20.Task.Amount and v16:CanDoTask(v18, v19) then
            v21.Value = v21.Progress.Value >= v20.Task.Amount;
        end;
        return;
    end;
end;
local v178 = {
    OwnItem = function(v23, v24, v25, v26, v27, v28) --[[ Line: 46 ]]
        -- upvalues: v2 (copy), v6 (copy)
        if not v2 then
            return;
        else
            local v29 = v6.GetItemFromName(v27.Task.Target);
            if not v29 then
                warn("QUEST OwnItem INVALID ITEM", v27.Task.Target);
                return;
            else
                local v30 = nil;
                local function v33(v31) --[[ Line: 58 ]] --[[ Name: update ]]
                    -- upvalues: v23 (copy), v25 (copy), v26 (copy), v30 (ref), v27 (copy), v28 (copy)
                    if not v31 and not v23:CanDoTask(v25, v26) then
                        return;
                    else
                        local v32 = 0;
                        if v30 then
                            v32 = math.min(v30.Value, v27.Task.Amount);
                        end;
                        v28.Progress.Value = v32;
                        v28.Value = v28.Progress.Value >= v27.Task.Amount;
                        return;
                    end;
                end;
                if v29.ItemType == "Tools" then
                    local v34 = nil;
                    do
                        local l_v34_0 = v34;
                        local function v36() --[[ Line: 75 ]] --[[ Name: disconnectChangedConnection ]]
                            -- upvalues: l_v34_0 (ref)
                            if l_v34_0 then
                                l_v34_0:Disconnect();
                                l_v34_0 = nil;
                            end;
                        end;
                        local function v38() --[[ Line: 82 ]] --[[ Name: updateResourceValue ]]
                            -- upvalues: l_v34_0 (ref), v30 (ref), v23 (copy), v27 (copy), v25 (copy), v26 (copy), v28 (copy)
                            if l_v34_0 then
                                l_v34_0:Disconnect();
                                l_v34_0 = nil;
                            end;
                            v30 = v23.PlayerWrapper:_getItemIntValue(v27.Task.Target);
                            if v30 then
                                l_v34_0 = v30:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 86 ]]
                                    -- upvalues: v23 (ref), v25 (ref), v26 (ref), v30 (ref), v27 (ref), v28 (ref)
                                    if not v23:CanDoTask(v25, v26) then
                                        return;
                                    else
                                        local v37 = 0;
                                        if v30 then
                                            v37 = math.min(v30.Value, v27.Task.Amount);
                                        end;
                                        v28.Progress.Value = v37;
                                        v28.Value = v28.Progress.Value >= v27.Task.Amount;
                                        return;
                                    end;
                                end);
                            end;
                        end;
                        v24:GiveTask(v23.PlayerWrapper.PlayerData.Tools.ChildAdded:Connect(function() --[[ Line: 92 ]]
                            -- upvalues: v38 (copy), v23 (copy), v25 (copy), v26 (copy), v30 (ref), v27 (copy), v28 (copy)
                            v38();
                            if not v23:CanDoTask(v25, v26) then
                                return;
                            else
                                local v39 = 0;
                                if v30 then
                                    v39 = math.min(v30.Value, v27.Task.Amount);
                                end;
                                v28.Progress.Value = v39;
                                v28.Value = v28.Progress.Value >= v27.Task.Amount;
                                return;
                            end;
                        end));
                        v24:GiveTask(v23.PlayerWrapper.PlayerData.Tools.ChildRemoved:Connect(function() --[[ Line: 97 ]]
                            -- upvalues: v38 (copy), v23 (copy), v25 (copy), v26 (copy), v30 (ref), v27 (copy), v28 (copy)
                            v38();
                            if not v23:CanDoTask(v25, v26) then
                                return;
                            else
                                local v40 = 0;
                                if v30 then
                                    v40 = math.min(v30.Value, v27.Task.Amount);
                                end;
                                v28.Progress.Value = v40;
                                v28.Value = v28.Progress.Value >= v27.Task.Amount;
                                return;
                            end;
                        end));
                        v24:GiveTask(v36);
                        v38();
                    end;
                else
                    v30 = if v29.ItemType == "Eggs" then v23.PlayerWrapper.EggsData:FindFirstChild(v27.Task.Target) else v23.PlayerWrapper:_getResourceValue(v27.Task.Target);
                    if not v30 then
                        warn("QUEST UNABLE TO TRACK CollectItem", v27.Task.Target);
                        return;
                    else
                        v24:GiveTask(v30:GetPropertyChangedSignal("Value"):Connect(v33));
                    end;
                end;
                v24:GiveTask(v28:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 119 ]]
                    -- upvalues: v23 (copy), v25 (copy), v26 (copy), v30 (ref), v27 (copy), v28 (copy)
                    if not v23:CanDoTask(v25, v26) then
                        return;
                    else
                        local v41 = 0;
                        if v30 then
                            v41 = math.min(v30.Value, v27.Task.Amount);
                        end;
                        v28.Progress.Value = v41;
                        v28.Value = v28.Progress.Value >= v27.Task.Amount;
                        return;
                    end;
                end));
                if v23:CanDoTask(v25, v26) then
                    local v42 = 0;
                    if v30 then
                        v42 = math.min(v30.Value, v27.Task.Amount);
                    end;
                    v28.Progress.Value = v42;
                    v28.Value = v28.Progress.Value >= v27.Task.Amount;
                end;
                return;
            end;
        end;
    end, 
    CollectItem = function(v43, v44, v45, v46, v47, v48) --[[ Line: 124 ]]
        -- upvalues: v2 (copy), v6 (copy), v13 (copy)
        if not v2 then
            return;
        else
            local v49 = nil;
            v49 = if v6.GetObjectFromName(v47.Task.Target).ItemType == "Eggs" then v43.PlayerWrapper.EggsData:FindFirstChild(v47.Task.Target) else v43.PlayerWrapper:_getResourceValue(v47.Task.Target);
            if not v49 then
                warn("QUEST UNABLE TO TRACK CollectItem", v47.Task.Target);
                return;
            elseif v47.Task.World and v47.Task.World ~= v13.GetWorldName() then
                return;
            else
                v43.TasksTrackingData[v48].LastResourceAmount = v49.Value;
                v44:GiveTask(v49:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 145 ]]
                    -- upvalues: v49 (ref), v43 (copy), v48 (copy), v45 (copy), v46 (copy), v47 (copy)
                    local v50 = v49.Value - v43.TasksTrackingData[v48].LastResourceAmount;
                    v43.TasksTrackingData[v48].LastResourceAmount = v49.Value;
                    if not v43:CanDoTask(v45, v46) then
                        return;
                    elseif v50 < 0 then
                        return;
                    elseif v47.Task.CheckHasDragonEquipped and not v47.Task.CheckHasDragonEquipped(v43.PlayerWrapper) then
                        return;
                    else
                        v48.Progress.Value = math.min(v48.Progress.Value + v50, v47.Task.Amount);
                        v48.Value = v48.Progress.Value >= v47.Task.Amount;
                        return;
                    end;
                end));
                if not v48.Value and v48.Progress.Value >= v47.Task.Amount and v43:CanDoTask(v45, v46) then
                    v48.Value = true;
                end;
                return;
            end;
        end;
    end, 
    OwnDragonSpecies = function(v51, v52, v53, v54, v55, v56) --[[ Line: 171 ]]
        -- upvalues: v2 (copy), v5 (copy)
        if not v2 then
            return;
        else
            local v57 = v5.GetStartingAgeValue(v55.Task.RequiredAge);
            local function _(v58) --[[ Line: 178 ]] --[[ Name: listenForAgeChange ]]
                -- upvalues: v52 (copy), v51 (copy), v53 (copy), v54 (copy), v57 (copy), v56 (copy)
                v52:GiveTask(v58.Age:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 179 ]]
                    -- upvalues: v51 (ref), v53 (ref), v54 (ref), v58 (copy), v57 (ref), v56 (ref)
                    if not v51:CanDoTask(v53, v54) then
                        return;
                    elseif v58.Age.Value < v57 then
                        return;
                    else
                        v56.Value = true;
                        return;
                    end;
                end));
            end;
            v52:GiveTask(v51.PlayerWrapper.DragonsData.ChildAdded:Connect(function(v60) --[[ Line: 190 ]]
                -- upvalues: v56 (copy), v55 (copy), v52 (copy), v51 (copy), v53 (copy), v54 (copy), v57 (copy)
                if v56.Value then
                    return;
                elseif v60.Value ~= v55.Task.Target then
                    return;
                else
                    v52:GiveTask(v60.Age:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 179 ]]
                        -- upvalues: v51 (ref), v53 (ref), v54 (ref), v60 (copy), v57 (ref), v56 (ref)
                        if not v51:CanDoTask(v53, v54) then
                            return;
                        elseif v60.Age.Value < v57 then
                            return;
                        else
                            v56.Value = true;
                            return;
                        end;
                    end));
                    if not v51:CanDoTask(v53, v54) then
                        return;
                    else
                        if v51:DoesPlayerOwnDragonSpecies(v55.Task.Target, v57) then
                            v56.Value = true;
                        end;
                        return;
                    end;
                end;
            end));
            for _, v62 in v51.PlayerWrapper.DragonsData:GetChildren() do
                if v62.Value == v55.Task.Target then
                    v52:GiveTask(v62.Age:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 179 ]]
                        -- upvalues: v51 (copy), v53 (copy), v54 (copy), v62 (copy), v57 (copy), v56 (copy)
                        if not v51:CanDoTask(v53, v54) then
                            return;
                        elseif v62.Age.Value < v57 then
                            return;
                        else
                            v56.Value = true;
                            return;
                        end;
                    end));
                end;
            end;
            v52:GiveTask(v56:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 217 ]] --[[ Name: updateOwnedStateInit ]]
                -- upvalues: v56 (copy), v51 (copy), v53 (copy), v54 (copy), v55 (copy), v57 (copy)
                if v56.Value then
                    return;
                else
                    if v51:CanDoTask(v53, v54) then
                        v56.Value = v51:DoesPlayerOwnDragonSpecies(v55.Task.Target, v57);
                    end;
                    return;
                end;
            end));
            if v56.Value then
                return;
            else
                if v51:CanDoTask(v53, v54) then
                    v56.Value = v51:DoesPlayerOwnDragonSpecies(v55.Task.Target, v57);
                end;
                return;
            end;
        end;
    end, 
    SubtaskList = function(v63, v64, v65, v66, v67, v68) --[[ Line: 229 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            local function v72() --[[ Line: 234 ]] --[[ Name: updateCompletedState ]]
                -- upvalues: v67 (copy), v63 (copy), v65 (copy), v66 (copy), v68 (copy)
                local v69 = 0;
                local v70 = v67.Task.RequiredSubtasksComplete or #v67.Subtasks;
                for v71 in v67.Subtasks do
                    if v63:GetChapterSubTaskValue(v65, v66, v71).Value then
                        v69 = v69 + 1;
                    end;
                end;
                v68.Value = v70 <= v69;
            end;
            for v73 in v67.Subtasks do
                v64:GiveTask(v63:GetChapterSubTaskValue(v65, v66, v73):GetPropertyChangedSignal("Value"):Connect(v72));
            end;
            v72();
            return;
        end;
    end, 
    DestroyDestructibles = v22, 
    CompleteWorldMissions = function(v74, v75, v76, v77, v78, v79) --[[ Line: 256 ]]
        -- upvalues: v2 (copy), v22 (copy)
        if not v2 then
            return;
        else
            v22(v74, v75, v76, v77, v78, v79);
            v75:GiveTask(v74.PlayerWrapper.QuestsWrapper.WorldMissionCompleted:Connect(function(v80) --[[ Line: 262 ]]
                -- upvalues: v78 (copy), v74 (copy), v79 (copy)
                local v81 = true;
                if v78.Task.Target then
                    v81 = v80:IsDescendantOf(v74.PlayerWrapper.PlayerData.WorldMissions[v78.Task.Target]);
                end;
                if v81 then
                    local l_Progress_0 = v79.Progress;
                    l_Progress_0.Value = l_Progress_0.Value + 1;
                end;
            end));
            return;
        end;
    end, 
    TreasureChestDrop = function(v83, v84, _, _, v87, _) --[[ Line: 273 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v83.PlayerWrapper.QuestsWrapper:StartTreasureChestDropsListener(v87, {
                Quest = v83
            });
            v84:GiveTask(function() --[[ Line: 278 ]]
                -- upvalues: v83 (copy), v87 (copy)
                v83.PlayerWrapper.QuestsWrapper:StopTreasureChestDropsListener(v87);
            end);
            return;
        end;
    end, 
    OpenTreasureChest = function(v89, v90, _, _, v93, _) --[[ Line: 282 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v89.PlayerWrapper.QuestsWrapper:StartTreasureChestDropsListener(v93, {
                Quest = v89
            });
            v90:GiveTask(function() --[[ Line: 287 ]]
                -- upvalues: v89 (copy), v93 (copy)
                v89.PlayerWrapper.QuestsWrapper:StopTreasureChestDropsListener(v93);
            end);
            return;
        end;
    end, 
    HatchEgg = function(v95, v96, _, _, v99, v100) --[[ Line: 291 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v96:GiveTask(v95.PlayerWrapper.EggHatchedSignal:Connect(function(v101, _) --[[ Line: 296 ]]
                -- upvalues: v99 (copy), v100 (copy)
                local v103 = false;
                if v99.Task.Target then
                    if typeof(v99.Task.Target) == "table" then
                        v103 = table.find(v99.Task.Target, v101);
                    elseif typeof(v99.Task.Target) == "string" then
                        v103 = v99.Task.Target == v101;
                    end;
                else
                    v103 = true;
                end;
                if not v103 then
                    return;
                else
                    local l_Progress_1 = v100.Progress;
                    l_Progress_1.Value = l_Progress_1.Value + 1;
                    v100.Value = v100.Progress.Value >= v99.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end, 
    HatchDragon = function(v105, v106, v107, v108, v109, v110) --[[ Line: 317 ]]
        -- upvalues: v2 (copy), v5 (copy)
        if not v2 then
            return;
        else
            v106:GiveTask(v105.PlayerWrapper.EggHatchedSignal:Connect(function(v111, v112) --[[ Line: 321 ]]
                -- upvalues: v105 (copy), v107 (copy), v108 (copy), v109 (copy), v5 (ref), v110 (copy)
                if not v105:CanDoTask(v107, v108) then
                    return;
                else
                    local v113 = false;
                    if v109.Task.Target then
                        if typeof(v109.Task.Target) == "table" then
                            v113 = table.find(v109.Task.Target, v111);
                        elseif typeof(v109.Task.Target) == "string" then
                            v113 = v109.Task.Target == v111;
                        end;
                    else
                        v113 = true;
                    end;
                    if v113 and v109.Task.TargetDragon and v112.Value ~= v109.Task.TargetDragon then
                        v113 = false;
                    end;
                    if not v113 then
                        return;
                    elseif v109.Task.Rarity and v5.GetSpeciesFromName(v112.Value).Rarity.Name ~= v109.Task.Rarity then
                        return;
                    else
                        if v109.Task.LinkDragonToQuest then
                            v112.Quest.Value = v105.QuestValue.Name;
                            v105.PlayerWrapper.Analytics:AddBatchedResourceEvent({
                                FlowType = "Source", 
                                VirtualCurrency = "Dragons", 
                                ItemType = "QuestDragon", 
                                ItemId = v112.Value, 
                                Amount = 1
                            });
                        end;
                        local l_Progress_2 = v110.Progress;
                        l_Progress_2.Value = l_Progress_2.Value + 1;
                        v110.Value = v110.Progress.Value >= v109.Task.Amount;
                        return;
                    end;
                end;
            end));
            return;
        end;
    end, 
    EventSignal = function(v115, v116, v117, v118, v119, v120) --[[ Line: 369 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v116:GiveTask(v115.PlayerWrapper.QuestsWrapper.EventSignal:Connect(function(v121, v122) --[[ Line: 374 ]]
                -- upvalues: v119 (copy), v115 (copy), v117 (copy), v118 (copy), v120 (copy)
                local v123 = false;
                if typeof(v119.Task.Target) == "table" then
                    v123 = table.find(v119.Task.Target, v121);
                elseif typeof(v119.Task.Target) == "string" then
                    v123 = v119.Task.Target == v121;
                end;
                if not v123 then
                    return;
                elseif v119.Task.CheckHasDragonEquipped and not v119.Task.CheckHasDragonEquipped(v115.PlayerWrapper) then
                    return;
                elseif not v115:CanDoTask(v117, v118) then
                    return;
                else
                    if v119.Task.RequiredItemsToGive then
                        local v124 = {};
                        for _, v126 in v119.Task.RequiredItemsToGive do
                            local v127 = v115.PlayerWrapper:_getItemIntValue(v126.Item);
                            if not v127 then
                                return;
                            elseif v127.Value < v126.Amount then
                                return;
                            else
                                v124[v127] = v126.Amount;
                            end;
                        end;
                        for v128, v129 in v124 do
                            v128.Value = v128.Value - v129;
                        end;
                    end;
                    if v119.Task.RemoveQuestDragons then
                        for _, v131 in v115.PlayerWrapper.DragonsData:GetChildren() do
                            if v131.Quest.Value == v115.QuestValue.Name then
                                v115.PlayerWrapper.DragonWrapper:_unequipFromValue(v131);
                                v115.PlayerWrapper.Analytics:AddBatchedResourceEvent({
                                    FlowType = "Sink", 
                                    VirtualCurrency = "Dragons", 
                                    ItemType = "QuestDragon", 
                                    ItemId = v131.Value, 
                                    Amount = 1
                                });
                                v131:Destroy();
                            end;
                        end;
                    end;
                    local l_Progress_3 = v120.Progress;
                    l_Progress_3.Value = l_Progress_3.Value + (v122 or 1);
                    v120.Value = v120.Progress.Value >= v119.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end, 
    BondWithDragon = function(v133, v134, v135, v136, v137, v138) --[[ Line: 435 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v134:GiveTask(v133.PlayerWrapper.QuestsWrapper.BondingExpGivenSignal:Connect(function(v139, v140) --[[ Line: 440 ]]
                -- upvalues: v137 (copy), v133 (copy), v135 (copy), v136 (copy), v138 (copy)
                if v137.Task.Target ~= v140 then
                    return;
                elseif v137.Task.CheckHasDragonEquipped and not v137.Task.CheckHasDragonEquipped(v139) then
                    return;
                elseif not v133:CanDoTask(v135, v136) then
                    return;
                else
                    local l_Progress_4 = v138.Progress;
                    l_Progress_4.Value = l_Progress_4.Value + 1;
                    v138.Value = v138.Progress.Value >= v137.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end, 
    OwnCurrency = function(v142, v143, v144, v145, v146, v147) --[[ Line: 457 ]]
        -- upvalues: v2 (copy), v6 (copy)
        if not v2 then
            return;
        elseif not v6.GetCurrencyFromName(v146.Task.Target) then
            warn("QUEST OwnCurrency INVALID CURRENCY", v146.Task.Target);
            return;
        else
            local v148 = v142.PlayerWrapper:_getCurrencyValue(v146.Task.Target);
            if not v148 then
                warn("QUEST UNABLE TO TRACK OwnCurrency", v146.Task.Target);
                return;
            else
                v143:GiveTask(v148:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 474 ]] --[[ Name: update ]]
                    -- upvalues: v142 (copy), v144 (copy), v145 (copy), v148 (copy), v146 (copy), v147 (copy)
                    if not v142:CanDoTask(v144, v145) then
                        return;
                    else
                        local v149 = 0;
                        v149 = math.min(v148.Value, v146.Task.Amount);
                        v147.Progress.Value = v149;
                        v147.Value = v147.Progress.Value >= v146.Task.Amount;
                        return;
                    end;
                end));
                v143:GiveTask(v147:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 486 ]]
                    -- upvalues: v142 (copy), v144 (copy), v145 (copy), v148 (copy), v146 (copy), v147 (copy)
                    if not v142:CanDoTask(v144, v145) then
                        return;
                    else
                        local v150 = 0;
                        v150 = math.min(v148.Value, v146.Task.Amount);
                        v147.Progress.Value = v150;
                        v147.Value = v147.Progress.Value >= v146.Task.Amount;
                        return;
                    end;
                end));
                if v142:CanDoTask(v144, v145) then
                    local v151 = 0;
                    v151 = math.min(v148.Value, v146.Task.Amount);
                    v147.Progress.Value = v151;
                    v147.Value = v147.Progress.Value >= v146.Task.Amount;
                end;
                if v145 > 1 and v146.Task.RequirePriorTasksComplete then
                    v143:GiveTask(v142:GetChapterTaskValue(v144, v145 - 1):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 494 ]]
                        -- upvalues: v142 (copy), v144 (copy), v145 (copy), v148 (copy), v146 (copy), v147 (copy)
                        if not v142:CanDoTask(v144, v145) then
                            return;
                        else
                            local v152 = 0;
                            v152 = math.min(v148.Value, v146.Task.Amount);
                            v147.Progress.Value = v152;
                            v147.Value = v147.Progress.Value >= v146.Task.Amount;
                            return;
                        end;
                    end));
                end;
                return;
            end;
        end;
    end, 
    FeedDragon = function(v153, v154, v155, v156, v157, v158) --[[ Line: 499 ]]
        -- upvalues: v2 (copy)
        if not v2 then
            return;
        else
            v154:GiveTask(v153.PlayerWrapper.QuestsWrapper.FeedDragonSignal:Connect(function(v159, v160) --[[ Line: 504 ]]
                -- upvalues: v157 (copy), v153 (copy), v155 (copy), v156 (copy), v158 (copy)
                if v157.Task.Target ~= v160 then
                    return;
                elseif v157.Task.CheckHasDragonEquipped and not v157.Task.CheckHasDragonEquipped(v159) then
                    return;
                elseif not v153:CanDoTask(v155, v156) then
                    return;
                else
                    local l_Progress_5 = v158.Progress;
                    l_Progress_5.Value = l_Progress_5.Value + 1;
                    v158.Value = v158.Progress.Value >= v157.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end, 
    LunarNewYearShow = function(v162, v163, v164, v165, v166, v167) --[[ Line: 523 ]]
        -- upvalues: v2 (copy), v13 (copy)
        if not v2 then
            return;
        else
            local l_SpawnedEgg_0 = v162.PlayerWrapper.EventDataLunarNewYear.SpawnedEgg;
            v163:GiveTask(l_SpawnedEgg_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 529 ]]
                -- upvalues: l_SpawnedEgg_0 (copy), v162 (copy), v164 (copy), v165 (copy), v13 (ref), v166 (copy), v167 (copy)
                if l_SpawnedEgg_0.Value == "" then
                    return;
                elseif not v162:CanDoTask(v164, v165) then
                    return;
                elseif v13.GetWorldName() ~= v166.Task.Target then
                    return;
                else
                    local l_Progress_6 = v167.Progress;
                    l_Progress_6.Value = l_Progress_6.Value + 1;
                    v167.Value = v167.Progress.Value >= v166.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end, 
    ClaimLunarNewYearShow = function(v170, v171, v172, v173, v174, v175) --[[ Line: 546 ]]
        -- upvalues: v2 (copy), v13 (copy)
        if not v2 then
            return;
        else
            local l_SpawnedEgg_1 = v170.PlayerWrapper.EventDataLunarNewYear.SpawnedEgg;
            v171:GiveTask(l_SpawnedEgg_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 552 ]]
                -- upvalues: l_SpawnedEgg_1 (copy), v170 (copy), v172 (copy), v173 (copy), v13 (ref), v174 (copy), v175 (copy)
                if l_SpawnedEgg_1.Value ~= "" then
                    return;
                elseif not v170:CanDoTask(v172, v173) then
                    return;
                elseif v13.GetWorldName() ~= v174.Task.Target then
                    return;
                else
                    local l_Progress_7 = v175.Progress;
                    l_Progress_7.Value = l_Progress_7.Value + 1;
                    v175.Value = v175.Progress.Value >= v174.Task.Amount;
                    return;
                end;
            end));
            return;
        end;
    end
};
v0.new = function(v179, v180) --[[ Line: 574 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v10 (copy), v11 (copy), v9 (copy)
    local v181 = setmetatable({}, v0);
    v181.Maid = v8.new();
    v181.QuestValue = v179;
    v181.PlayerWrapper = v180;
    v181.CompletedValue = v181.QuestValue.Completed;
    v181.CompletedTimeValue = v181.QuestValue.CompletedTime;
    v181.PinnedValue = v181.QuestValue.Pinned;
    v181.UpdatedSinceLastViewValue = v181.QuestValue.UpdatedSinceLastView;
    v181.CompletionsValue = v181.QuestValue.Completions;
    v181.EverViewedValue = v181.QuestValue.EverViewed;
    v181.TaskValues = {};
    v181.SubtaskValues = {};
    v181.TasksTrackingData = {};
    v181.QuestChanged = v10.new();
    v181.Maid:GiveTask(v181.QuestChanged);
    v181.ChapterChangedSignal = v10.new();
    v181.Maid:GiveTask(v181.ChapterChangedSignal);
    v181.CanSeeChangedSignal = v10.new();
    v181.Maid:GiveTask(v181.CanSeeChangedSignal);
    v181.VariationChangedSignal = v10.new();
    v181.Maid:GiveTask(v181.VariationChangedSignal);
    v181.VariationMaid = v8.new();
    v181.Maid:GiveTask(v181.VariationMaid);
    v181.QuestData = v11.DeepCopy(v9.GetQuestData(v181.QuestValue.Name));
    if v181.QuestData then
        v181:UpdateVariation();
        task.defer(function() --[[ Line: 610 ]]
            -- upvalues: v181 (copy)
            v181:InitQuest();
            v181.QuestInitiated = true;
        end);
        return v181;
    else
        v181.PinnedValue.Value = false;
        return v181;
    end;
end;
v0.Destroy = function(v182) --[[ Line: 622 ]] --[[ Name: Destroy ]]
    v182.Maid:Destroy();
    setmetatable(v182, nil);
end;
v0.GetChapter = function(v183, v184) --[[ Line: 628 ]] --[[ Name: GetChapter ]]
    return v183.QuestValue.Chapters:FindFirstChild(v184);
end;
v0.GetChapterTaskValue = function(v185, v186, v187) --[[ Line: 633 ]] --[[ Name: GetChapterTaskValue ]]
    return v185:GetChapter(v186):FindFirstChild(v187);
end;
v0.GetChapterSubTaskValue = function(v188, v189, v190, v191) --[[ Line: 638 ]] --[[ Name: GetChapterSubTaskValue ]]
    return v188:GetChapter(v189):FindFirstChild(v190).Subtasks:FindFirstChild(v191);
end;
v0.GetCurrentQuestChapter = function(v192) --[[ Line: 643 ]] --[[ Name: GetCurrentQuestChapter ]]
    local v193 = 0;
    for _, v195 in v192.TaskValues do
        v193 = v193 + 1;
        local v196 = true;
        for _, v198 in v195 do
            if not v198.Value then
                v196 = false;
                break;
            end;
        end;
        if not v196 then
            break;
        end;
    end;
    return v193;
end;
v0.CanDoTask = function(v199, v200, v201, v202) --[[ Line: 664 ]] --[[ Name: CanDoTask ]]
    -- upvalues: v7 (copy)
    v7.Verbose("Checking if can do task " .. v201 .. " in chapter " .. v200);
    if v199.CompletedValue.Value then
        v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - quest already completed");
        return false;
    elseif not v199.CanSee then
        v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - prerequisites not completed");
        return false;
    elseif v199:GetChapterTaskValue(v200, v201).Value then
        v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - already did task");
        return false;
    elseif v202 and v199:GetChapterSubTaskValue(v200, v201, v202).Value then
        return false;
    elseif v199:GetCurrentQuestChapter() ~= v200 then
        v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - incorrect chapter");
        return false;
    else
        local v203 = v199.QuestData.Chapters[v200].Tasks[v201];
        if v202 then
            v203 = v203.Subtasks[v202];
        end;
        if v203.Task.RequirePriorTasksComplete and not v199.PlayerWrapper.QuestsWrapper:ArePriorTasksComplete(v199.QuestValue.Name, v200, v201) then
            v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - prior tasks not complete");
            return false;
        elseif v203.CanDoTaskCheck and not v203.CanDoTaskCheck(v199) then
            v7.Verbose("Cannot do task " .. v201 .. " in chapter " .. v200 .. " - failed CanDoTaskCheck");
            return false;
        else
            return true;
        end;
    end;
end;
v0.CanInteractWith = function(v204, v205, v206, v207, v208) --[[ Line: 709 ]] --[[ Name: CanInteractWith ]]
    -- upvalues: v7 (copy), v12 (copy)
    if not v204:CanDoTask(v206.ChapterIndex, v206.TaskIndex, v206.SubtaskIndex) then
        v7.Verbose("Cannot interact with quest " .. v204.QuestData.Name);
        return false;
    else
        if v207.Task.CooldownTime then
            local v209 = v205.Interactions[v204.PlayerWrapper.Player] or 0;
            if v12.Get() - v209 < v207.Task.CooldownTime then
                return false;
            end;
        end;
        if v207.Task.CanInteract then
            local v210 = v207.Task.CanInteract(v204.PlayerWrapper, v204.QuestData, v207, v208, v204);
            v7.Debug("CanInteract: " .. tostring(v210));
            return v210;
        else
            return true;
        end;
    end;
end;
v0.DoesPlayerOwnDragonSpecies = function(v211, v212, v213) --[[ Line: 739 ]] --[[ Name: DoesPlayerOwnDragonSpecies ]]
    for _, v215 in v211.PlayerWrapper.DragonsData:GetChildren() do
        if v215.Value == v212 and v215.Age.Value >= (v213 or 0) then
            return v215;
        end;
    end;
    return false;
end;
v0.UpdateLastResetSeed = function(v216) --[[ Line: 756 ]] --[[ Name: UpdateLastResetSeed ]]
    -- upvalues: v9 (copy)
    v216.QuestValue.LastResetSeed.Value = v9.ResetTimer.CurrentSeed;
end;
v0.UpdateQuestVersion = function(v217) --[[ Line: 761 ]] --[[ Name: UpdateQuestVersion ]]
    v217.QuestValue.QuestVersion.Value = v217.QuestData.QuestVersion;
end;
v0.Reset = function(v218, v219) --[[ Line: 766 ]] --[[ Name: Reset ]]
    for v220, v221 in v218.TaskValues do
        if v219 or not v218.QuestData.ResetFromChapter or v220 >= v218.QuestData.ResetFromChapter then
            for _, v223 in v221 do
                v223.Value = false;
                v223.Progress.Value = 0;
            end;
        end;
    end;
    for _, v225 in v218.SubtaskValues do
        for _, v227 in v225 do
            for _, v229 in v227 do
                v229.Value = false;
                v229.Progress.Value = 0;
            end;
        end;
    end;
    v218.CompletedValue.Value = false;
    v218.CompletedTimeValue.Value = 0;
    v218.UpdatedSinceLastViewValue.Value = true;
    v218:UpdateQuestVersion();
    v218:UpdateLastResetSeed();
end;
v0.ServerPreInit = function(v230) --[[ Line: 795 ]] --[[ Name: ServerPreInit ]]
    -- upvalues: v9 (copy)
    if v230.QuestValue.QuestVersion.Value == 0 then
        v230:UpdateQuestVersion();
    elseif v230.QuestValue.QuestVersion.Value ~= v230.QuestData.QuestVersion then
        v230:Reset(true);
    end;
    if v230.CompletedValue.Value then
        if not v230.QuestData.Unrepeatable and v230.QuestValue.LastResetSeed.Value ~= v9.ResetTimer.CurrentSeed then
            v230:Reset(false);
        end;
    else
        v230:UpdateLastResetSeed();
    end;
    if v230.QuestData.ResetOnCompletion then
        if v230.QuestData.MaximumResets ~= nil and v230.CompletionsValue.Value >= v230.QuestData.MaximumResets then
            if v230.CompletedValue.Value ~= true then
                for _, v232 in v230.TaskValues do
                    for _, v234 in v232 do
                        v234.Value = true;
                    end;
                end;
                v230.CompletedValue.Value = true;
            end;
            return;
        else
            if v230.CompletedValue.Value then
                task.delay(v230:GetTimeUntilReset(), function() --[[ Line: 834 ]]
                    -- upvalues: v230 (copy)
                    if not v230 or not v230.Reset then
                        return;
                    else
                        v230:Reset(false);
                        return;
                    end;
                end);
            end;
            return;
        end;
    else
        if not v230.QuestData.Unrepeatable then
            v230.Maid:GiveTask(v9.ResetTimer.SeedChanged:Connect(function() --[[ Line: 848 ]]
                -- upvalues: v230 (copy)
                if v230.CompletedValue.Value then
                    v230:Reset(false);
                    return;
                else
                    v230:UpdateLastResetSeed();
                    return;
                end;
            end));
        end;
        return;
    end;
end;
v0.InitQuest = function(v235) --[[ Line: 860 ]] --[[ Name: InitQuest ]]
    -- upvalues: v2 (copy), v13 (copy), v8 (copy), v178 (copy)
    if not v235.Destroy then
        return;
    else
        for v236, v237 in v235.QuestData.Chapters do
            v235.TaskValues[v236] = {};
            for v238, v239 in v237.Tasks do
                v235.TaskValues[v236][v238] = v235:GetChapterTaskValue(v236, v238);
                if v239.Subtasks then
                    if not v235.SubtaskValues[v236] then
                        v235.SubtaskValues[v236] = {};
                    end;
                    v235.SubtaskValues[v236][v238] = {};
                    for v240 in v239.Subtasks do
                        v235.SubtaskValues[v236][v238][v240] = v235:GetChapterSubTaskValue(v236, v238, v240);
                    end;
                end;
            end;
        end;
        if v2 then
            v235:ServerPreInit();
        end;
        local function v246(v241, v242, v243) --[[ Line: 890 ]] --[[ Name: startDropsListeners ]]
            -- upvalues: v2 (ref), v13 (ref), v235 (copy)
            if not v2 then
                return;
            else
                local v244 = v241.MobDrops or v241.MobDropsAfterKilledAmount;
                if v244 then
                    if v244.World and v13.GetWorldName() ~= v244.World then
                        return;
                    else
                        local function v245() --[[ Line: 902 ]] --[[ Name: update ]]
                            -- upvalues: v243 (copy), v235 (ref), v244 (copy), v241 (copy)
                            if v243.Value then
                                v235.PlayerWrapper.QuestsWrapper:StopMobDropsListener(v244);
                                return;
                            else
                                v235.PlayerWrapper.QuestsWrapper:StartMobDropsListener(v244, {
                                    ListenerType = v241.MobDrops and "MobDrops" or "MobDropsAfterKilledAmount", 
                                    TaskData = v241, 
                                    TaskValue = v243
                                });
                                return;
                            end;
                        end;
                        v242:GiveTask(v243:GetPropertyChangedSignal("Value"):Connect(v245));
                        v245();
                        v242:GiveTask(function() --[[ Line: 915 ]]
                            -- upvalues: v235 (ref), v244 (copy)
                            v235.PlayerWrapper.QuestsWrapper:StopMobDropsListener(v244);
                        end);
                    end;
                end;
                return;
            end;
        end;
        v235:SetCanSee(v235:_getCanSee());
        if v235.QuestData.StartNPCQuest then
            v235:_listenForStartNPCQuest();
        end;
        if v235.QuestData.Prerequisites then
            v235:_listenForPrerequisites();
        end;
        if v235.QuestData.NPC then
            v235:_listenForNPC();
        end;
        for v247, v248 in v235.QuestData.Chapters do
            for v249, v250 in v248.Tasks do
                local l_v235_ChapterTaskValue_0 = v235:GetChapterTaskValue(v247, v249);
                local v252 = v8.new();
                v235.Maid:GiveTask(v252);
                v235.TasksTrackingData[l_v235_ChapterTaskValue_0] = {};
                local function _() --[[ Line: 943 ]] --[[ Name: canStart ]]
                    -- upvalues: v235 (copy), v247 (copy)
                    local v253 = false;
                    if v235:GetCurrentQuestChapter() == v247 then
                        v253 = v235.CanSee;
                    end;
                    return v253;
                end;
                local function v259() --[[ Line: 947 ]] --[[ Name: start ]]
                    -- upvalues: v178 (ref), v250 (copy), v235 (copy), v252 (copy), v247 (copy), v249 (copy), l_v235_ChapterTaskValue_0 (copy), v246 (copy)
                    if v178[v250.Task.Type] then
                        v178[v250.Task.Type](v235, v252, v247, v249, v250, l_v235_ChapterTaskValue_0);
                    end;
                    v246(v250, v252, l_v235_ChapterTaskValue_0);
                    local l_Subtasks_0 = l_v235_ChapterTaskValue_0:FindFirstChild("Subtasks");
                    if v250.Subtasks and l_Subtasks_0 then
                        for v256, v257 in v250.Subtasks do
                            local l_v235_ChapterSubTaskValue_0 = v235:GetChapterSubTaskValue(v247, v249, v256);
                            v235.TasksTrackingData[l_v235_ChapterSubTaskValue_0] = {};
                            if v178[v257.Task.Type] then
                                v178[v257.Task.Type](v235, v252, v247, v249, v257, l_v235_ChapterSubTaskValue_0);
                            end;
                            v246(v257, v252, l_v235_ChapterSubTaskValue_0);
                        end;
                    end;
                    if v250.Task.OnProgression then
                        v252:GiveTask(l_v235_ChapterTaskValue_0.Progress:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 974 ]]
                            -- upvalues: v250 (ref), v235 (ref), v252 (ref), v247 (ref), v249 (ref), l_v235_ChapterTaskValue_0 (ref)
                            v250.Task.OnProgression(v235, v252, v247, v249, v250, l_v235_ChapterTaskValue_0);
                        end));
                    end;
                end;
                v235.Maid:GiveTask(v235.ChapterChangedSignal:Connect(function() --[[ Line: 980 ]]
                    -- upvalues: v252 (copy), v235 (copy), v247 (copy), v259 (copy)
                    v252:DoCleaning();
                    local v260 = false;
                    if v235:GetCurrentQuestChapter() == v247 then
                        v260 = v235.CanSee;
                    end;
                    if v260 then
                        v259();
                    end;
                end));
                v235.Maid:GiveTask(v235.VariationChangedSignal:Connect(function() --[[ Line: 987 ]]
                    -- upvalues: v252 (copy), v235 (copy), v247 (copy), v259 (copy)
                    v252:DoCleaning();
                    local v261 = false;
                    if v235:GetCurrentQuestChapter() == v247 then
                        v261 = v235.CanSee;
                    end;
                    if v261 then
                        v259();
                    end;
                end));
                v235.Maid:GiveTask(v235.CanSeeChangedSignal:Connect(function() --[[ Line: 994 ]]
                    -- upvalues: v252 (copy), v235 (copy), v247 (copy), v259 (copy)
                    v252:DoCleaning();
                    local v262 = false;
                    if v235:GetCurrentQuestChapter() == v247 then
                        v262 = v235.CanSee;
                    end;
                    if v262 then
                        v259();
                    end;
                end));
                v235.Maid:GiveTask(l_v235_ChapterTaskValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1001 ]]
                    -- upvalues: v235 (copy), l_v235_ChapterTaskValue_0 (copy), v247 (copy), v249 (copy)
                    v235.QuestChanged:Fire(l_v235_ChapterTaskValue_0, false, v247, v249);
                end));
            end;
        end;
        for _, v264 in v235.SubtaskValues do
            for _, v266 in v264 do
                for _, v268 in v266 do
                    v235.Maid:GiveTask(v268:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1011 ]]
                        -- upvalues: v235 (copy), v268 (copy)
                        v235.QuestChanged:Fire(v268, true);
                    end));
                end;
            end;
        end;
        local l_v235_CurrentQuestChapter_0 = v235:GetCurrentQuestChapter();
        v235.Maid:GiveTask(v235.QuestChanged:Connect(function() --[[ Line: 1019 ]]
            -- upvalues: v235 (copy), l_v235_CurrentQuestChapter_0 (ref)
            local l_v235_CurrentQuestChapter_1 = v235:GetCurrentQuestChapter();
            if l_v235_CurrentQuestChapter_0 == l_v235_CurrentQuestChapter_1 then
                return;
            else
                if l_v235_CurrentQuestChapter_0 and l_v235_CurrentQuestChapter_0 < l_v235_CurrentQuestChapter_1 then
                    v235:ChapterCompleted(l_v235_CurrentQuestChapter_0);
                end;
                l_v235_CurrentQuestChapter_0 = l_v235_CurrentQuestChapter_1;
                v235.ChapterChangedSignal:Fire();
                return;
            end;
        end));
        v235.ChapterChangedSignal:Fire();
        if v2 then
            v235:InitServer();
        else
            v235:InitClient();
        end;
        if v235.QuestData.OnInitialized then
            v235.Maid:GiveTask(task.spawn(function() --[[ Line: 1043 ]]
                -- upvalues: v235 (copy)
                v235.QuestData.OnInitialized(v235);
            end));
        end;
        return;
    end;
end;
v0.ChapterCompleted = function(v271, v272) --[[ Line: 1049 ]] --[[ Name: ChapterCompleted ]]
    if v271.QuestData.Chapters[v272].OnCompleted then
        v271.QuestData.Chapters[v272].OnCompleted(v271);
    end;
end;
v0._listenForStartNPCQuest = function(v273) --[[ Line: 1055 ]] --[[ Name: _listenForStartNPCQuest ]]
    for _, v275 in v273.PlayerWrapper.PlayerData.DynamicNPCs:GetChildren() do
        local l_Quest_0 = v275:FindFirstChild("Quest");
        if l_Quest_0 then
            v273.Maid:GiveTask(l_Quest_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1062 ]]
                -- upvalues: v273 (copy)
                v273:SetCanSee(v273:_getCanSee());
            end));
        end;
    end;
end;
v0._getCanSee = function(v277) --[[ Line: 1068 ]] --[[ Name: _getCanSee ]]
    if v277.QuestData.StartNPCQuest then
        for _, v279 in v277.PlayerWrapper.PlayerData.DynamicNPCs:GetChildren() do
            local l_Quest_1 = v279:FindFirstChild("Quest");
            if l_Quest_1 and (#l_Quest_1.Value == v277.QuestData.StartNPCQuest or #l_Quest_1.Value > 0 and v277.QuestData.StartNPCQuest == "Any") then
                return false;
            end;
        end;
    end;
    if v277.QuestData.Prerequisites == nil and v277.QuestData.NPC == nil then
        return true;
    else
        return false;
    end;
end;
v0.UpdateVariation = function(v281, v282) --[[ Line: 1092 ]] --[[ Name: UpdateVariation ]]
    if not v281.QuestData.GetVariation then
        return;
    else
        v281.VariationMaid:DoCleaning();
        v281.Variation = v281.QuestData.GetVariation(v282 or v281);
        if v281.Variation.TaskAdjustments then
            for v283, v284 in v281.Variation.TaskAdjustments do
                for v285, v286 in v284 do
                    local v287 = v281.QuestData.Chapters[v283].Tasks[v285];
                    v287.Variation = v286;
                    if v286.Task then
                        for v288, v289 in v286.Task do
                            v287.Task[v288] = v289;
                        end;
                    end;
                end;
            end;
        end;
        if v281.Variation.ChangedSignal then
            v281.VariationMaid:GiveTask(v281.Variation.ChangedSignal:Connect(function() --[[ Line: 1117 ]]
                -- upvalues: v281 (copy)
                v281:UpdateVariation();
                v281.VariationChangedSignal:Fire();
            end));
        end;
        return;
    end;
end;
v0.SetCanSee = function(v290, v291) --[[ Line: 1124 ]] --[[ Name: SetCanSee ]]
    if v290.CanSee == v291 then
        return;
    else
        v290.CanSee = v291;
        v290.CanSeeChangedSignal:Fire();
        return;
    end;
end;
v0._updatePrerequisites = function(v292, v293) --[[ Line: 1133 ]] --[[ Name: _updatePrerequisites ]]
    -- upvalues: v2 (copy), l_Sonar_0 (copy), v14 (copy)
    local v294 = true;
    for _, v296 in v292.QuestData.Prerequisites do
        if v292.PlayerWrapper.QuestsWrapper:GetQuest(v296).CompletionsValue.Value <= 0 then
            v294 = false;
            break;
        end;
    end;
    if v294 and not v293 and not v2 then
        l_Sonar_0("NotificationsClient").Notify({
            Type = "QuestUnlocked", 
            Message = "You have unlocked a new quest! " .. v14.GetDisplayName(v292.QuestData.Name, v292.QuestData), 
            Preset = "Yellow", 
            KeepVisible = true
        });
    end;
    v292:SetCanSee(v294);
end;
v0._connectPrerequisites = function(v297) --[[ Line: 1157 ]] --[[ Name: _connectPrerequisites ]]
    if v297.PrerequisitesConnected then
        return;
    else
        local v298 = true;
        for _, v300 in v297.QuestData.Prerequisites do
            if not v297.PlayerWrapper.QuestsWrapper:GetQuest(v300) then
                v298 = false;
                break;
            end;
        end;
        if not v298 then
            return;
        else
            v297.PrerequisitesConnected = true;
            for _, v302 in v297.QuestData.Prerequisites do
                local l_Quest_2 = v297.PlayerWrapper.QuestsWrapper:GetQuest(v302);
                v297.Maid:GiveTask(l_Quest_2.CompletionsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1180 ]]
                    -- upvalues: v297 (copy)
                    v297:_updatePrerequisites(false);
                end));
            end;
            v297:_updatePrerequisites(true);
            return;
        end;
    end;
end;
v0._listenForNPC = function(v304) --[[ Line: 1187 ]] --[[ Name: _listenForNPC ]]
    v304.NPCFolder = v304.PlayerWrapper.PlayerData.DynamicNPCs:FindFirstChild(v304.QuestData.NPC);
    v304.NPCQuestValue = v304.NPCFolder and v304.NPCFolder:FindFirstChild("Quest");
    if not v304.NPCQuestValue then
        return;
    else
        v304.Maid:GiveTask(v304.NPCQuestValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1194 ]]
            -- upvalues: v304 (copy)
            v304:SetCanSee(v304.NPCQuestValue.Value == v304.QuestData.Name);
        end));
        v304:SetCanSee(v304.NPCQuestValue.Value == v304.QuestData.Name);
        return;
    end;
end;
v0._listenForPrerequisites = function(v305) --[[ Line: 1201 ]] --[[ Name: _listenForPrerequisites ]]
    v305.Maid:GiveTask(v305.PlayerWrapper.QuestsWrapper.QuestCreatedSignal:Connect(function() --[[ Line: 1202 ]]
        -- upvalues: v305 (copy)
        v305:_connectPrerequisites();
    end));
    v305:_connectPrerequisites();
end;
v0._updateQuestCompleted = function(v306) --[[ Line: 1208 ]] --[[ Name: _updateQuestCompleted ]]
    -- upvalues: v12 (copy), v6 (copy), v15 (copy), v4 (copy)
    if v306.CompletedValue.Value then
        return;
    else
        local v307 = true;
        for _, v309 in v306.TaskValues do
            local v310 = true;
            for _, v312 in v309 do
                if not v312.Value then
                    v310 = false;
                    break;
                end;
            end;
            if not v310 then
                v307 = false;
                break;
            end;
        end;
        if not v307 then
            return;
        else
            local l_v306_CurrentReward_0 = v306:GetCurrentReward();
            v306.CompletedValue.Value = true;
            v306.CompletedTimeValue.Value = v12.Get();
            local l_CompletionsValue_0 = v306.CompletionsValue;
            l_CompletionsValue_0.Value = l_CompletionsValue_0.Value + 1;
            v306.PlayerWrapper.QuestsWrapper.QuestCompleted:Fire(v306);
            if not v306.QuestData.DontGiveReward then
                l_CompletionsValue_0 = v6.GetObjectFromName(l_v306_CurrentReward_0);
                local l_v306_CurrentRewardAmount_0 = v306:GetCurrentRewardAmount();
                v306.PlayerWrapper:GiveItem(l_CompletionsValue_0.ItemType, l_v306_CurrentReward_0, l_v306_CurrentRewardAmount_0, v306.QuestData.Name);
            end;
            v306:ChapterCompleted(v306:GetCurrentQuestChapter());
            v306.PlayerWrapper.Analytics:AddDesignEvent({
                EventId = "QuestCompleted:" .. v306.QuestData.Name, 
                Value = v306.CompletionsValue.Value
            });
            if v306.QuestData.OnCompleteCallback then
                v306.QuestData.OnCompleteCallback(v306);
            end;
            if v306.QuestData.Badge and not v15.IsTestGame and not v15.IsLiveTestGame then
                v4.GiveBadgeToPlayer(v306.PlayerWrapper.Player, v306.QuestData.Badge);
            end;
            if v306.QuestData.ResetOnCompletion then
                if v306.QuestData.MaximumResets and v306.CompletionsValue.Value >= v306.QuestData.MaximumResets then
                    return;
                else
                    task.delay(v306.QuestData.ResetOnCompletion, function() --[[ Line: 1265 ]]
                        -- upvalues: v306 (copy)
                        if not v306 or not v306.Reset then
                            return;
                        else
                            v306:Reset(false);
                            return;
                        end;
                    end);
                end;
            end;
            return;
        end;
    end;
end;
v0.IsUpdatedSinceLastView = function(v316) --[[ Line: 1275 ]] --[[ Name: IsUpdatedSinceLastView ]]
    if not v316.UpdatedSinceLastViewValue.Value then
        return false;
    else
        if v316.QuestData.HideUntilVisitWorld then
            local l_FirstChild_0 = v316.PlayerWrapper.PlayerData.Worlds:FindFirstChild(v316.QuestData.HideUntilVisitWorld);
            local v318 = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("Entered");
            if v318 and not v318.Value then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.GetCurrentRewardAmount = function(v319) --[[ Line: 1291 ]] --[[ Name: GetCurrentRewardAmount ]]
    if v319.Variation and v319.Variation.RewardAmount then
        return v319.Variation.RewardAmount;
    elseif v319.QuestData.RewardAmount then
        return v319.QuestData.RewardAmount;
    else
        return 1;
    end;
end;
v0.GetCurrentReward = function(v320) --[[ Line: 1303 ]] --[[ Name: GetCurrentReward ]]
    if typeof(v320.QuestData.Reward) == "table" then
        local l_Value_0 = v320.CompletionsValue.Value;
        if v320.CompletedValue.Value then
            l_Value_0 = l_Value_0 - 1;
        end;
        local v322 = l_Value_0 % #v320.QuestData.Reward + 1;
        return v320.QuestData.Reward[v322];
    elseif typeof(v320.QuestData.Reward) == "function" then
        return v320.QuestData.Reward(v320);
    else
        return v320.QuestData.Reward;
    end;
end;
v0.GetDisplayRewards = function(v323) --[[ Line: 1319 ]] --[[ Name: GetDisplayRewards ]]
    if v323.QuestData.DisplayRewards then
        return typeof(v323.QuestData.DisplayRewards) == "function" and v323.QuestData.DisplayRewards(v323) or v323.QuestData.DisplayRewards;
    else
        local l_v323_CurrentReward_0 = v323:GetCurrentReward();
        if l_v323_CurrentReward_0 then
            return {
                {
                    Item = l_v323_CurrentReward_0, 
                    Amount = v323:GetCurrentRewardAmount()
                }
            };
        else
            return {};
        end;
    end;
end;
v0.GetTimeUntilReset = function(v325) --[[ Line: 1334 ]] --[[ Name: GetTimeUntilReset ]]
    -- upvalues: v12 (copy), v9 (copy)
    if v325.QuestData.Unrepeatable then
        return -1;
    elseif v325.QuestData.MaximumResets and v325.CompletionsValue.Value >= v325.QuestData.MaximumResets then
        return -1;
    elseif v325.QuestData.ResetOnCompletion then
        local v326 = v12.Get() - v325.CompletedTimeValue.Value;
        return (math.max(0, v325.QuestData.ResetOnCompletion - v326));
    else
        return v9.ResetTimer:GetTime();
    end;
end;
v0.PlayTaskHint = function(v327, v328, v329) --[[ Line: 1354 ]] --[[ Name: PlayTaskHint ]]
    -- upvalues: v9 (copy)
    local l_v327_ChapterTaskValue_0 = v327:GetChapterTaskValue(v328, v329);
    local v331 = v327.QuestData.Chapters[v328].Tasks[v329];
    local v332 = v331.Hint(v327.PlayerWrapper, v327.QuestData, v331);
    if v332 then
        if v332.Notification then
            local v333 = not v327.ChatNotifications[l_v327_ChapterTaskValue_0];
            v327.ChatNotifications[l_v327_ChapterTaskValue_0] = true;
            v327.PlayerWrapper.QuestsWrapper:Notify("Yellow", v332.Notification, nil, v333 and v332.NotificationChatColor);
        end;
        local v334 = nil;
        local v335 = nil;
        if v332.PointToClosestInteraction then
            local v336 = v9.GetClosestInteraction(v332.PointToClosestInteraction.Target, v327.PlayerWrapper.PrimaryPart.Position, v332.PointToClosestInteraction.SearchRadius);
            if v336 then
                v334 = v336;
                v335 = v332.PointToClosestInteraction.Distance;
            end;
        elseif v332.PointToPosition then
            v334 = v332.PointToPosition.Target;
            v335 = v332.PointToPosition.Distance;
        end;
        if v334 then
            v332.OpenHUD = true;
            v327.PlayerWrapper.QuestsWrapper:LeadToPosition(v334, v335);
        end;
        if v332.Run then
            v332.Run(v327);
        end;
    end;
    return v332;
end;
v0.InitServer = function(v337) --[[ Line: 1399 ]] --[[ Name: InitServer ]]
    -- upvalues: v15 (copy), v4 (copy)
    v337.Maid:GiveTask(v337.QuestChanged:Connect(function(v338, v339, v340, v341) --[[ Line: 1400 ]]
        -- upvalues: v337 (copy)
        if v339 then
            return;
        elseif not v338.Value then
            return;
        else
            v337.PlayerWrapper.Analytics:AddProgressionEvent({
                status = "Complete", 
                progression1 = "Quest", 
                progression2 = v337.QuestData.Name, 
                progression3 = "Chapter " .. v340 .. "_Task " .. v341, 
                score = v337.CompletionsValue.Value
            });
            v337.UpdatedSinceLastViewValue.Value = true;
            v337:_updateQuestCompleted();
            return;
        end;
    end));
    v337:_updateQuestCompleted();
    v337.Maid:GiveTask(v337.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1419 ]]
        -- upvalues: v337 (copy)
        if not v337.CompletedValue.Value then
            return;
        else
            v337.PlayerWrapper.QuestsWrapper:UnpinQuest(v337.QuestValue);
            return;
        end;
    end));
    v337.Maid:GiveTask(v337.CanSeeChangedSignal:Connect(function() --[[ Line: 1427 ]]
        -- upvalues: v337 (copy)
        if v337.CanSee then
            return;
        else
            v337.PlayerWrapper.QuestsWrapper:UnpinQuest(v337.QuestValue);
            return;
        end;
    end));
    if v337.QuestData.Badge and not v15.IsTestGame and not v15.IsLiveTestGame and v337.CompletionsValue.Value > 0 then
        v4.GiveBadgeToPlayer(v337.PlayerWrapper.Player, v337.QuestData.Badge);
    end;
end;
v0.InitClient = function(v342) --[[ Line: 1442 ]] --[[ Name: InitClient ]]
    v342.ChatNotifications = {};
    v342.Maid:GiveTask(v342.QuestChanged:Connect(function(v343, v344, v345, v346) --[[ Line: 1445 ]]
        -- upvalues: v342 (copy)
        if v344 or not v343.Value then
            return;
        else
            local v347 = true;
            for _, v349 in v342.TaskValues do
                local v350 = true;
                for _, v352 in v349 do
                    if not v352.Value then
                        v350 = false;
                        break;
                    end;
                end;
                if not v350 then
                    v347 = false;
                    break;
                end;
            end;
            if not v347 then
                local v353 = v342.QuestData.Chapters[v345].Tasks[v346];
                v342.PlayerWrapper.QuestsWrapper:Notify("Green", v353.CompletionMessage or "Your quest journal has been updated!");
            end;
            return;
        end;
    end));
    v342.LastCompletionsValue = v342.CompletionsValue.Value;
    v342.Maid:GiveTask(v342.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1479 ]]
        -- upvalues: v342 (copy)
        if not v342.CompletedValue.Value then
            return;
        else
            local l_Value_1 = v342.CompletionsValue.Value;
            if l_Value_1 == v342.LastCompletionsValue then
                repeat
                    task.wait();
                until v342.CompletionsValue.Value ~= v342.LastCompletionsValue;
                l_Value_1 = v342.CompletionsValue.Value;
            end;
            v342.LastCompletionsValue = l_Value_1;
            v342.PlayerWrapper.QuestsWrapper.QuestCompleted:Fire(v342);
            v342.PlayerWrapper.QuestsWrapper:OpenToQuest(v342.QuestValue);
            if v342.QuestData.OnCompleteCallback then
                v342.QuestData.OnCompleteCallback(v342);
            end;
            return;
        end;
    end));
end;
return v0;