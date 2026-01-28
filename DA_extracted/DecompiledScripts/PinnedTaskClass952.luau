local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button");
local v4 = l_Sonar_0("GuildWarsService");
local v5 = l_Sonar_0("Maid");
local v6 = l_Sonar_0("PinnedMissionsUtil");
local v7 = l_Sonar_0("PinnedUIAnimationUtil");
local v8 = l_Sonar_0("RemoteUtils");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("TimeUtils");
local l_AllPinned_0 = l_Sonar_0("Constants").AllPinned;
local v12 = l_Sonar_0(v9.Get("GuildTasks"));
local l_MissionsFrame_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("MissionsFrame");
local l_MobileMissionsFrame_0 = l_MissionsFrame_0:WaitForChild("MobileMissionsFrame");
local l_OtherMissionsFrame_0 = l_MissionsFrame_0:WaitForChild("OtherMissionsFrame");
local v16 = v8.GetRemoteEvent("FocusTaskRemote");
local v17 = {
    Mobile = l_MobileMissionsFrame_0, 
    Other = l_OtherMissionsFrame_0
};
local function v20() --[[ Line: 43 ]] --[[ Name: removeFirst ]]
    -- upvalues: l_AllPinned_0 (copy), v6 (copy)
    if #l_AllPinned_0.Other >= v6.GetMaxPinned() then
        for _, v19 in l_AllPinned_0.Other do
            if not v19.TutorialMission then
                v19:Destroy();
                return;
            end;
        end;
    end;
end;
v0.new = function(v21, v22, v23) --[[ Line: 56 ]] --[[ Name: new ]]
    -- upvalues: v20 (copy), v0 (copy), v5 (copy), v12 (copy), v17 (copy), v3 (copy), v16 (copy), l_Sonar_0 (copy), v10 (copy), l_AllPinned_0 (copy)
    v20();
    local v24 = setmetatable({}, v0);
    v24.Maid = v5.new();
    v24.FrameType = v22;
    v24.TaskValue = v21;
    v24.TaskType = v21.Name;
    v24.TaskData = v23 or v12[v24.TaskType];
    v24.TaskFrame = v17[v22].ClipsContainer.Missions.DefaultGuildTask:Clone();
    v24.TaskFrame.Name = v24.TaskType;
    v24.Maid:GiveTask(v24.TaskFrame);
    v24.TaskButton = v3.new(v24.TaskFrame);
    v24.TaskButton.Active = true;
    v24.Maid:GiveTask(v24.TaskButton);
    if v24.TaskData.Image then
        v24.TaskFrame.DifficultyLabel.Image = v24.TaskData.Image;
    end;
    v24.DescriptionLabel = v24.TaskFrame.DescriptionLabel;
    v24:_setDescription();
    v24.UnpinButton = v3.new(v24.TaskFrame.UnpinButton);
    v24.Maid:GiveTask(v24.UnpinButton);
    v3:RegisterClick(v24.TaskFrame.UnpinButton, function() --[[ Line: 88 ]]
        -- upvalues: v24 (copy), v16 (ref)
        if not v24.FocusedValue.Value then
            return;
        elseif v24.TaskData.ClickCallback then
            v24.TaskData.ClickCallback();
            return;
        else
            v16:FireServer(v24.TaskType, nil, true);
            return;
        end;
    end);
    v3:RegisterClick(v24.TaskFrame, function() --[[ Line: 98 ]]
        -- upvalues: v24 (copy), l_Sonar_0 (ref)
        if not v24.FocusedValue.Value then
            return;
        else
            l_Sonar_0("GuildWarsGui").Open();
            return;
        end;
    end);
    v3:RegisterHover(v24.TaskFrame, function() --[[ Line: 104 ]]
        -- upvalues: v24 (copy)
        v24:_setPinVisible(true);
    end);
    v3:RegisterLeave(v24.TaskFrame, function() --[[ Line: 107 ]]
        -- upvalues: v24 (copy)
        v24:_setPinVisible(false);
    end);
    v24:_setPinVisible(false);
    v24.CompletedAmountLabel = v24.TaskFrame.CompletedAmountLabel;
    if not v24.TaskData.NoComplete then
        v24.CompletedValue = v24.TaskData.CompletedValue or v24.TaskValue.Completed;
        v24.Maid:GiveTask(v24.TaskValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 116 ]]
            -- upvalues: v24 (copy)
            v24:_setCompletedAmount();
        end));
        v24.Maid:GiveTask(v24.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 119 ]]
            -- upvalues: v24 (copy)
            v24:_setCompletedAmount();
        end));
    else
        v24.CompletedAmountLabel.Visible = false;
    end;
    v24.ProgressLabel = v24.TaskFrame.ProgressLabel;
    v24.AmountValue = v24.TaskData.AmountValue or v21.Amount;
    v24.Maid:GiveTask(v24.AmountValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 129 ]]
        -- upvalues: v24 (copy)
        v24:_setAmount();
    end));
    if v24.TaskData.Time then
        for _, v26 in {
            v10.OnTimeChanged, 
            v21.Last:GetPropertyChangedSignal("Value")
        } do
            v24.Maid:GiveTask(v26:Connect(function() --[[ Line: 134 ]]
                -- upvalues: v24 (copy)
                v24:_setAmount();
            end));
        end;
    end;
    v24:_setAmount();
    v24.ClaimedValue = v24.TaskData.ClaimedValue or v24.TaskValue.Claimed;
    v24.Maid:GiveTask(v24.ClaimedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 143 ]]
        -- upvalues: v24 (copy)
        v24:_setClaimed();
    end));
    v24.FocusedValue = v24.TaskData.FocusedValue or v24.TaskValue.Focused;
    v24.Maid:GiveTask(v24.FocusedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 149 ]]
        -- upvalues: v24 (copy)
        if v24.FocusedValue.Value then
            return;
        else
            v24:Destroy();
            return;
        end;
    end));
    v24.TaskFrame.Visible = true;
    v24.TaskFrame.Parent = v17[v22].ClipsContainer.Missions;
    if not v24.TaskData.NoComplete then
        v24:_setCompletedAmount();
    end;
    table.insert(l_AllPinned_0[v22], v24);
    return v24;
end;
v0.Destroy = function(v27) --[[ Line: 169 ]] --[[ Name: Destroy ]]
    -- upvalues: l_AllPinned_0 (copy), v16 (copy)
    local v28 = table.find(l_AllPinned_0[v27.FrameType], v27);
    if v28 then
        if v27.FocusedValue.Value then
            v16:FireServer(v27.TaskType, false);
            if v27.TaskData.ClickCallback then
                v27.TaskData.ClickCallback();
            end;
        end;
        table.remove(l_AllPinned_0[v27.FrameType], v28);
    end;
    v27.Maid:Destroy();
    setmetatable(v27, nil);
end;
v0._setPinVisible = function(v29, v30) --[[ Line: 186 ]] --[[ Name: _setPinVisible ]]
    v29.TaskFrame.UnpinButton.Visible = v30;
    v29.TaskFrame.DifficultyLabel.Visible = not v30;
end;
v0._setClaimed = function(v31) --[[ Line: 191 ]] --[[ Name: _setClaimed ]]
    if v31.ClaimedValue.Value then
        v31:Destroy();
    end;
end;
v0._setCompletedAmount = function(v32) --[[ Line: 197 ]] --[[ Name: _setCompletedAmount ]]
    -- upvalues: v7 (copy)
    v32.CompletedAmountLabel.Text = v32.TaskValue.Value .. "/" .. v32.TaskData.Limit;
    if not v32.LastCompletedAmount then
        v32.LastCompletedAmount = v32.TaskValue.Value;
    end;
    local v33 = false;
    if not v32.TaskData.NoComplete then
        local v34 = true;
        if v32.TaskValue.Value < v32.TaskData.Limit then
            v34 = v32.CompletedValue.Value;
        end;
        v33 = v34;
    end;
    if v32.TaskValue.Value > v32.LastCompletedAmount then
        for _, v36 in (v7.animateProgressUpdate(v32.CompletedAmountLabel, v32.TaskFrame, {
            textColor = Color3.fromRGB(255, 190, 33), 
            strokeColor = Color3.fromRGB(150, 54, 0), 
            skipBackgroundAnimation = v33
        })) do
            v32.Maid:GiveTask(v36);
        end;
    end;
    if v33 then
        v32.TaskFrame.ImageColor3 = Color3.fromRGB(255, 171, 14);
        v32.UnpinButton.OriginalColor = v32.TaskFrame.ImageColor3;
        v32.TaskFrame.CompletedLabel.Visible = true;
        v32.ProgressLabel.Visible = false;
        return;
    else
        v32.TaskFrame.ImageColor3 = Color3.fromRGB(53, 44, 67);
        v32.UnpinButton.OriginalColor = v32.TaskFrame.ImageColor3;
        v32.TaskFrame.CompletedLabel.Visible = false;
        v32.ProgressLabel.Visible = true;
        return;
    end;
end;
v0._setAmount = function(v37) --[[ Line: 233 ]] --[[ Name: _setAmount ]]
    -- upvalues: v10 (copy), v7 (copy)
    if v37.TaskData.Time then
        local v38 = v37.TaskData.Time - (v10.Get() - v37.TaskValue.Last.Value);
        v37.ProgressLabel.Text = v10.FormatString(v38);
        return;
    else
        v37.ProgressLabel.Text = v37.AmountValue.Value .. "/" .. v37.TaskData.Target;
        if not v37.LastAmount then
            v37.LastAmount = v37.AmountValue.Value;
        end;
        if v37.AmountValue.Value >= v37.TaskData.Target then
            return;
        else
            if v37.AmountValue.Value > v37.LastAmount and v37.TaskValue.Value < v37.TaskData.Limit then
                print("[PinnedTaskClass] Progress amount increased for task:", v37.TaskData.Name);
                for _, v40 in (v7.animateProgressUpdate(v37.ProgressLabel, v37.TaskFrame, {
                    textColor = Color3.fromRGB(136, 217, 42), 
                    strokeColor = Color3.fromRGB(0, 56, 37)
                })) do
                    v37.Maid:GiveTask(v40);
                end;
            end;
            return;
        end;
    end;
end;
v0._setDescription = function(v41) --[[ Line: 259 ]] --[[ Name: _setDescription ]]
    -- upvalues: v4 (copy)
    v41.DescriptionLabel.Text = v41.TaskData.Text or v4.GetDescriptionForTask(v41.TaskData);
end;
v0.GetPinned = function(v42) --[[ Line: 263 ]] --[[ Name: GetPinned ]]
    -- upvalues: l_AllPinned_0 (copy)
    return l_AllPinned_0[v42];
end;
return v0;