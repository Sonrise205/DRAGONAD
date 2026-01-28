local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Maid");
local v6 = l_Sonar_0("MissionsService");
local v7 = l_Sonar_0("PinnedMissionsUtil");
local v8 = l_Sonar_0("PinnedUIAnimationUtil");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("StorageUtils");
local v11 = l_Sonar_0("TaskHints");
local v12 = l_Sonar_0("WorldMissionsService");
local v13 = l_Sonar_0("EventService");
local v14 = v13.IsActiveEvent("EventChristmas") and l_Sonar_0("WinterMissionsService") or nil;
local v15 = v13.IsActiveEvent("EventChristmas") and l_Sonar_0("SnowdownMissionsService") or nil;
local v16 = v13.IsActiveEvent("EventChristmas") and l_Sonar_0("AncientTosknirMissionsService") or nil;
local v17 = v13.IsActiveEvent("EventChristmas") and l_Sonar_0("AncientSkriffeiMissionsService") or nil;
local v18 = v13.IsActiveEvent("EventChristmas") and l_Sonar_0("WinterClashMissionsService") or nil;
local v19 = l_Sonar_0(v10.Get("Missions"));
local _ = l_Sonar_0(v10.Get("WorldMissions"));
local v21 = l_Sonar_0("Constants");
local l_DifficultyImages_0 = v19.DifficultyImages;
local l_AllPinned_0 = v21.AllPinned;
local l_MissionsFrame_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("MissionsFrame");
local l_MobileMissionsFrame_0 = l_MissionsFrame_0:WaitForChild("MobileMissionsFrame");
local l_OtherMissionsFrame_0 = l_MissionsFrame_0:WaitForChild("OtherMissionsFrame");
local v27 = v9.GetRemoteEvent("FocusMissionRemote");
local v28 = nil;
local v29 = {
    Mobile = l_MobileMissionsFrame_0, 
    Other = l_OtherMissionsFrame_0
};
local function v32() --[[ Line: 56 ]] --[[ Name: removeFirst ]]
    -- upvalues: l_AllPinned_0 (copy), v7 (copy)
    if #l_AllPinned_0.Other >= v7.GetMaxPinned() then
        for _, v31 in l_AllPinned_0.Other do
            if not v31.TutorialMission then
                v31:Destroy();
                return;
            end;
        end;
    end;
end;
v0.new = function(v33, v34, v35, v36) --[[ Line: 69 ]] --[[ Name: new ]]
    -- upvalues: v32 (copy), v0 (copy), v5 (copy), v29 (copy), l_DifficultyImages_0 (copy), v4 (copy), v9 (copy), l_Sonar_0 (copy), v27 (copy), v12 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v18 (copy), l_AllPinned_0 (copy)
    v32();
    local v37 = setmetatable({}, v0);
    v37.Maid = v5.new();
    v37.FrameType = v35;
    v37.MissionValue = v33;
    v37.Difficulty = v34 == "WorldMission" and v37.MissionValue.Parent.Parent.Name or v34 == "WinterMission" and "WinterMission" or v34 == "SnowdownMission" and "SnowdownMission" or v34 == "AncientTosknirMission" and "AncientTosknirMission" or v34 == "AncientSkriffeiMission" and "AncientSkriffeiMission" or v34 == "WinterClashMission" and "WinterClashMission" or v37.MissionValue.Parent.Name;
    v37.MissionType = v34;
    v37.IsTutorialMission = v37.Difficulty == "Tutorial";
    v37.MissionFrame = v29[v35].ClipsContainer.Missions.Default:Clone();
    v37.MissionFrame.Name = v33.Name .. v37.Difficulty;
    v37.Maid:GiveTask(v37.MissionFrame);
    v37.RightSideFrame = v37.MissionFrame.RightSideFrame;
    v37.MissionFrame.DifficultyLabel.Image = v36 or l_DifficultyImages_0[v37.Difficulty] or l_DifficultyImages_0.Novice;
    v37.DescriptionLabel = v37.MissionFrame.DescriptionLabel;
    v37:_setDescription();
    v37.QuestButton = v4.new(v37.MissionFrame);
    v37.QuestButton.Active = true;
    v37.Maid:GiveTask(v37.QuestButton);
    v4:RegisterClick(v37.MissionFrame, function() --[[ Line: 106 ]]
        -- upvalues: v37 (copy), v9 (ref), l_Sonar_0 (ref)
        if not v37.FocusedValue.Value then
            return;
        elseif table.find({
            "WinterMission", 
            "SnowdownMission"
        }, v37.Difficulty) then
            v9.GetRemoteEvent((("Focus%*Remote"):format(v37.Difficulty))):FireServer((tonumber(v37.MissionValue.Name)));
            return;
        elseif v37.Difficulty == "TaskValues" then
            l_Sonar_0("MissionsGui").OpenMainFrame({
                CallbackArgs = {
                    "Tasks"
                }
            });
            return;
        else
            if v37.CompletedValue.Value then
                l_Sonar_0("MissionsGui").OpenMainFrame({
                    CallbackArgs = {
                        "Season"
                    }
                });
            end;
            if v37.MissionType ~= "WorldMission" then
                return;
            else
                l_Sonar_0("MissionsGui").OpenMainFrame({
                    CallbackArgs = {
                        "World"
                    }
                });
                l_Sonar_0("WorldMissionsGui").SelectWorld(v37.Difficulty);
                return;
            end;
        end;
    end);
    v4:RegisterHover(v37.MissionFrame, function() --[[ Line: 138 ]]
        -- upvalues: v37 (copy)
        v37:_setDifficultyImage(true);
    end);
    v4:RegisterLeave(v37.MissionFrame, function() --[[ Line: 141 ]]
        -- upvalues: v37 (copy)
        v37:_setDifficultyImage(false);
    end);
    v37:_setDifficultyImage(false);
    v37.UnpinButton = v4.new(v37.MissionFrame.UnpinButton);
    v37.UnpinButton.Active = true;
    v37.UnpinButton.AutoButtonColor = false;
    v37.Maid:GiveTask(v37.UnpinButton);
    v4:RegisterClick(v37.MissionFrame.UnpinButton, function() --[[ Line: 151 ]]
        -- upvalues: v37 (copy), v9 (ref), v27 (ref)
        if not v37.FocusedValue.Value then
            return;
        elseif v37.Difficulty == "SnowdownMission" then
            v9.GetRemoteEvent("FocusSnowdownMissionRemote"):FireServer(tonumber(v37.MissionValue.Name), true);
            return;
        elseif v37.Difficulty == "WinterMission" then
            v9.GetRemoteEvent("FocusWinterMissionRemote"):FireServer(tonumber(v37.MissionValue.Name), true);
            return;
        elseif v37.Difficulty == "AncientTosknirMission" then
            v9.GetRemoteEvent("FocusAncientTosknirMissionRemote"):FireServer(tonumber(v37.MissionValue.Name), true);
            return;
        elseif v37.Difficulty == "AncientSkriffeiMission" then
            v9.GetRemoteEvent("FocusAncientSkriffeiMissionRemote"):FireServer(tonumber(v37.MissionValue.Name), true);
            return;
        elseif v37.Difficulty == "WinterClashMission" then
            v9.GetRemoteEvent("FocusWinterClashMissionRemote"):FireServer(tonumber(v37.MissionValue.Name), true);
            return;
        else
            v27:FireServer(v37.MissionType, v37.Difficulty, v37.MissionValue.Name, true);
            return;
        end;
    end);
    v37.ClaimedValue = v37.MissionValue:FindFirstChild("Claimed") or v37.MissionValue;
    v37.Maid:GiveTask(v37.ClaimedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 173 ]]
        -- upvalues: v37 (copy)
        v37:_setClaimed();
    end));
    v37.ProgressLabel = v37.RightSideFrame.ProgressLabel;
    v37.AmountValue = v37.MissionValue:FindFirstChild("Amount") or v37.MissionValue:FindFirstChild("Progress");
    if v34 == "WorldMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v12.GetRequiredAmount(v37.MissionValue);
        v37.Maid:GiveTask(v37.TargetAmountValue);
    elseif v34 == "WinterMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v14.Missions[tonumber(v37.MissionValue.Name)].Amount;
        v37.Maid:GiveTask(v37.TargetAmountValue);
    elseif v34 == "SnowdownMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v15.Missions[tonumber(v37.MissionValue.Name)].Amount;
        v37.Maid:GiveTask(v37.TargetAmountValue);
    elseif v34 == "AncientTosknirMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v16.Missions[tonumber(v37.MissionValue.Name)].Amount;
        v37.Maid:GiveTask(v37.TargetAmountValue);
    elseif v34 == "AncientSkriffeiMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v17.Missions[tonumber(v37.MissionValue.Name)].Amount;
        v37.Maid:GiveTask(v37.TargetAmountValue);
    elseif v34 == "WinterClashMission" then
        v37.TargetAmountValue = Instance.new("IntValue");
        v37.TargetAmountValue.Value = v18.Missions[tonumber(v37.MissionValue.Name)].Amount;
        v37.Maid:GiveTask(v37.TargetAmountValue);
    else
        v37.TargetAmountValue = v37.MissionValue.TargetAmount;
    end;
    v37.CompletedValue = v37.MissionValue:FindFirstChild("Completed") or v37.MissionValue;
    v37.Maid:GiveTask(v37.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 210 ]]
        -- upvalues: v37 (copy)
        v37:_setAmount();
        if not v37.Destroy then
            return;
        else
            v37:_setClaimed();
            return;
        end;
    end));
    v37.Maid:GiveTask(v37.AmountValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 217 ]]
        -- upvalues: v37 (copy)
        v37:_setAmount();
    end));
    v37.Maid:GiveTask(v37.TargetAmountValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 220 ]]
        -- upvalues: v37 (copy)
        v37:_setAmount();
    end));
    v37:_setAmount();
    v37.FocusedValue = v37.MissionValue.Focused;
    v37.Maid:GiveTask(v37.FocusedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 227 ]]
        -- upvalues: v37 (copy)
        if v37.FocusedValue.Value then
            return;
        elseif not v37.Destroy then
            return;
        else
            v37:Destroy();
            return;
        end;
    end));
    v37.MissionFrame.Visible = true;
    v37.MissionFrame.Parent = v29[v35].ClipsContainer.Missions;
    for _, v39 in v37.MissionValue:GetChildren() do
        if not v39:IsA("Folder") then
            v37.Maid:GiveTask(v39:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 247 ]]
                -- upvalues: v37 (copy)
                v37:_setDescription();
            end));
        end;
    end;
    v37:_setClaimed();
    if v37.MissionType == "Tasks" then
        v37:_setupHint();
    end;
    table.insert(l_AllPinned_0[v35], v37);
    return v37;
end;
v0.Destroy = function(v40) --[[ Line: 265 ]] --[[ Name: Destroy ]]
    -- upvalues: l_AllPinned_0 (copy), v9 (copy), v27 (copy)
    local v41 = table.find(l_AllPinned_0[v40.FrameType], v40);
    if v41 then
        if v40.FocusedValue.Value then
            if v40.Difficulty == "SnowdownMission" then
                v9.GetRemoteEvent("FocusSnowdownMissionRemote"):FireServer(tonumber(v40.MissionValue.Name), true);
            elseif v40.Difficulty == "WinterMission" then
                v9.GetRemoteEvent("FocusWinterMissionRemote"):FireServer(tonumber(v40.MissionValue.Name), true);
            elseif v40.Difficulty == "AncientTosknirMission" then
                v9.GetRemoteEvent("FocusAncientTosknirMissionRemote"):FireServer(tonumber(v40.MissionValue.Name), true);
            elseif v40.Difficulty == "AncientSkriffeiMission" then
                v9.GetRemoteEvent("FocusAncientSkriffeiMissionRemote"):FireServer(tonumber(v40.MissionValue.Name), true);
            elseif v40.Difficulty == "WinterClashMission" then
                v9.GetRemoteEvent("FocusWinterClashMissionRemote"):FireServer(tonumber(v40.MissionValue.Name), true);
            else
                v27:FireServer(v40.MissionType, v40.Difficulty, v40.MissionValue.Name);
            end;
        end;
        table.remove(l_AllPinned_0[v40.FrameType], v41);
    end;
    v40.Maid:Destroy();
    setmetatable(v40, nil);
end;
v0._setupHint = function(v42) --[[ Line: 291 ]] --[[ Name: _setupHint ]]
    -- upvalues: v11 (copy), v5 (copy), v28 (ref), v4 (copy)
    v42.HintButton = v42.RightSideFrame.HintButton;
    local v43 = v11[v42.MissionValue.Name];
    if not v43 then
        v42.RightSideFrame.HintButton.Visible = false;
        return;
    else
        local v44 = false;
        v42.HintMaid = v5.new();
        v42.Maid:GiveTask(function() --[[ Line: 301 ]]
            -- upvalues: v28 (ref), v42 (copy)
            if v28 == v42 then
                v28 = nil;
            end;
            v42.HintMaid:Destroy();
        end);
        local function _() --[[ Line: 308 ]] --[[ Name: updateHintButtonVisibility ]]
            -- upvalues: v42 (copy), v44 (ref)
            v42.HintButton.Visible = not v44 and not v42.CompletedValue.Value;
        end;
        v42.HintButtonClass = v4.new(v42.HintButton);
        v42.Maid:GiveTask(v42.HintButtonClass);
        v4:RegisterClick(v42.HintButton, function() --[[ Line: 314 ]]
            -- upvalues: v44 (ref), v42 (copy), v28 (ref), v43 (copy)
            if v44 then
                v42.HintMaid:DoCleaning();
                return;
            else
                if v28 then
                    v28.HintMaid:DoCleaning();
                end;
                v44 = true;
                v28 = v42;
                v42.HintMaid:GiveTask(task.defer(function() --[[ Line: 327 ]]
                    -- upvalues: v43 (ref), v42 (ref)
                    v43(v42.HintMaid);
                    v42.HintMaid:DoCleaning();
                end));
                v42.HintMaid:GiveTask(function() --[[ Line: 332 ]]
                    -- upvalues: v44 (ref), v28 (ref), v42 (ref)
                    v44 = false;
                    v28 = nil;
                    v42.HintButton.Visible = not v44 and not v42.CompletedValue.Value;
                end);
                v42.HintButton.Visible = not v44 and not v42.CompletedValue.Value;
                return;
            end;
        end);
        v42.HintMaid:GiveTask(v42.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 341 ]]
            -- upvalues: v42 (copy), v44 (ref)
            v42.HintButton.Visible = not v44 and not v42.CompletedValue.Value;
        end));
        v42.HintButton.Visible = not v44 and not v42.CompletedValue.Value;
        return;
    end;
end;
v0.ActivateHint = function(v46) --[[ Line: 348 ]] --[[ Name: ActivateHint ]]
    for _, v48 in v46.HintButtonClass.OnClick do
        v48();
    end;
end;
v0._setDifficultyImage = function(v49, v50) --[[ Line: 354 ]] --[[ Name: _setDifficultyImage ]]
    v49.MissionFrame.UnpinButton.Visible = v50;
    v49.MissionFrame.DifficultyLabel.Visible = not v50;
end;
v0._setClaimed = function(v51) --[[ Line: 359 ]] --[[ Name: _setClaimed ]]
    if v51.ClaimedValue.Value then
        v51:Destroy();
        return;
    elseif v51.CompletedValue.Value or v51.AmountValue.Value >= v51.TargetAmountValue.Value then
        v51.MissionFrame.ImageColor3 = Color3.fromRGB(90, 217, 21);
        v51.UnpinButton.OriginalColor = v51.MissionFrame.ImageColor3;
        v51.RightSideFrame.CompletedLabel.Visible = true;
        v51.ProgressLabel.Visible = false;
        return;
    else
        v51.MissionFrame.ImageColor3 = Color3.fromRGB(53, 44, 67);
        v51.UnpinButton.OriginalColor = v51.MissionFrame.ImageColor3;
        v51.RightSideFrame.CompletedLabel.Visible = false;
        v51.ProgressLabel.Visible = true;
        return;
    end;
end;
v0._setAmount = function(v52) --[[ Line: 376 ]] --[[ Name: _setAmount ]]
    -- upvalues: v8 (copy)
    v52.ProgressLabel.Text = v52.AmountValue.Value .. "/" .. v52.TargetAmountValue.Value;
    if not v52.LastAmount then
        v52.LastAmount = v52.AmountValue.Value;
    end;
    if v52.AmountValue.Value >= v52.TargetAmountValue.Value or v52.CompletedValue.Value then
        v52:_setClaimed();
        return;
    else
        if v52.AmountValue.Value > v52.LastAmount and not v52.CompletedValue.Value then
            for _, v54 in (v8.animateProgressUpdate(v52.ProgressLabel, v52.MissionFrame)) do
                v52.Maid:GiveTask(v54);
            end;
        end;
        return;
    end;
end;
v0._setDescription = function(v55) --[[ Line: 393 ]] --[[ Name: _setDescription ]]
    -- upvalues: v12 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v18 (copy), v6 (copy)
    v55.DescriptionLabel.Text = v55.MissionType == "WorldMission" and v12.GetDescriptionForMission(v55.MissionValue) or v55.MissionType == "WinterMission" and v14.Missions[tonumber(v55.MissionValue.Name)].Description or v55.MissionType == "SnowdownMission" and v15.Missions[tonumber(v55.MissionValue.Name)].Description or v55.MissionType == "AncientTosknirMission" and v16.Missions[tonumber(v55.MissionValue.Name)].Description or v55.MissionType == "AncientSkriffeiMission" and v17.Missions[tonumber(v55.MissionValue.Name)].Description or v55.MissionType == "WinterClashMission" and v18.Missions[tonumber(v55.MissionValue.Name)].Description or v6.GetDescriptionForMission(v55.MissionValue);
end;
v0.GetPinned = function(v56) --[[ Line: 403 ]] --[[ Name: GetPinned ]]
    -- upvalues: l_AllPinned_0 (copy)
    return l_AllPinned_0[v56];
end;
v0.GetAllPinned = function() --[[ Line: 407 ]] --[[ Name: GetAllPinned ]]
    -- upvalues: l_AllPinned_0 (copy)
    return l_AllPinned_0;
end;
return v0;