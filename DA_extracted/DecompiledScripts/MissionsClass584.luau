local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("Maid");
local v9 = l_Sonar_0("MissionsService");
local v10 = l_Sonar_0("NotificationsClient");
local v11 = l_Sonar_0("PinnedMissionClass");
local v12 = l_Sonar_0("PinnedMissionsUtil");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("StorageUtils");
local v15 = l_Sonar_0("ToolTipClient");
local v16 = l_Sonar_0("ViewportUtils");
local v17 = l_Sonar_0(v14.Get("Missions"));
local v18 = l_Sonar_0("Constants");
local l_Points_0 = l_Sonar_0(v14.Get("ChallengeSeason")).Points;
local l_DifficultyImages_0 = v17.DifficultyImages;
local l_AllTiers_0 = v17.AllTiers;
local l_DifficultyTiers_0 = v17.DifficultyTiers;
local l_DifficultyPresets_0 = v17.DifficultyPresets;
local v24 = #l_AllTiers_0;
local l_PinImages_0 = v18.PinImages;
local v26 = {
    Daily = Color3.fromRGB(130, 255, 123), 
    Weekly = Color3.fromRGB(130, 226, 255), 
    Tutorial = Color3.fromRGB(255, 255, 255)
};
local v27 = {
    Daily = "Complete missions of the previous difficulty to unlock.", 
    Weekly = "Complete daily missions to unlock."
};
local v28 = {
    Accessories = "accessories"
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v30 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Difficulty_0 = v30.PlayerData.Missions.Difficulty;
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("MissionsGui"):WaitForChild("ContainerFrame");
local l_TabFrames_0 = l_ContainerFrame_0:WaitForChild("TabFrames");
local l_DiscardFrame_0 = l_ContainerFrame_0:WaitForChild("DiscardFrame");
local l_InnerFrame_0 = l_DiscardFrame_0:WaitForChild("InnerFrame");
local l_Default_0 = l_TabFrames_0:WaitForChild("Season"):WaitForChild("DailyMissions"):WaitForChild("ScrollFrame"):WaitForChild("ScrollingFrame"):WaitForChild("Default");
local v37 = v13.GetRemoteFunction("ClaimMissionRemote");
local v38 = v13.GetRemoteEvent("FocusMissionRemote");
local v39 = {};
local v40 = {};
local v41 = {};
local function _(v42) --[[ Line: 86 ]] --[[ Name: getLayoutOrderFromDifficulty ]]
    -- upvalues: v24 (copy), l_DifficultyTiers_0 (copy)
    if v42 == "Tutorial" then
        return 0;
    else
        return v24 - (table.find(l_DifficultyTiers_0, v42) or 1);
    end;
end;
local function v47(v44) --[[ Line: 95 ]] --[[ Name: setRewardsForMissionType ]]
    -- upvalues: v41 (ref), v0 (copy), v39 (copy), v9 (copy), v40 (copy)
    if v41[1] == v44 then
        v0.CloseDiscardPrompt();
    end;
    v39[v44] = v9.GetRewardsInMission(v44);
    for v45, _ in v40 do
        v45:_setReward();
    end;
end;
local function _(v48) --[[ Line: 108 ]] --[[ Name: isMissionTooDifficult ]]
    -- upvalues: l_DifficultyTiers_0 (copy), l_Difficulty_0 (copy)
    if v48 == "Tutorial" then
        return false;
    else
        return table.find(l_DifficultyTiers_0, v48) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value);
    end;
end;
local function v50() --[[ Line: 118 ]] --[[ Name: closeDiscardPrompt ]]
    -- upvalues: l_DiscardFrame_0 (copy)
    l_DiscardFrame_0.Visible = false;
end;
local function v54(v51, v52, v53) --[[ Line: 123 ]] --[[ Name: notifySeasonPoints ]]
    -- upvalues: v10 (copy), l_Points_0 (copy), v9 (copy)
    v10.Notify({
        Type = "MissionClaimed" .. v51 .. v52 .. v53, 
        Preset = "Green", 
        Message = string.format("You have earned %s season points.", (l_Points_0[v52] or l_Points_0[v51]) * (v9.IsDoublePoints() and 2 or 1))
    });
end;
local function v57() --[[ Line: 136 ]] --[[ Name: checkIfTutorialMissions ]]
    -- upvalues: v11 (copy), v12 (copy)
    if #v11.GetPinned("Other") >= v12.GetMaxPinned() then
        for _, v56 in v11.GetPinned("Other") do
            if v56.TutorialMission then
                return true;
            end;
        end;
        return false;
    else
        return false;
    end;
end;
v0.new = function(v58, v59, v60) --[[ Line: 150 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), l_Default_0 (copy), v26 (copy), l_DifficultyImages_0 (copy), v4 (copy), l_DifficultyTiers_0 (copy), l_Difficulty_0 (copy), v57 (copy), v38 (copy), v15 (copy), v27 (copy), v5 (copy), v9 (copy), v30 (copy), v10 (copy), v41 (ref), l_InnerFrame_0 (copy), v28 (copy), l_DiscardFrame_0 (copy), v37 (copy), v54 (copy), v40 (copy)
    local v61 = setmetatable({}, v0);
    v61.Maid = v8.new();
    v61.ViewportMaid = v8.new();
    v61.MissionValue = v58;
    v61.Difficulty = v61.MissionValue.Parent.Name;
    v61.MissionType = v60;
    v61.ActiveValue = v61.MissionValue:FindFirstChild("Active");
    v61.MissionFrame = l_Default_0:Clone();
    l_Default_0.Visible = false;
    v61.MissionFrame.Name = v58.Name .. v61.Difficulty;
    v61.Maid:GiveTask(v61.MissionFrame);
    v61.IsTutorialMission = v61.Difficulty == "Tutorial";
    v61.MissionFrame.ImageColor3 = v61.IsTutorialMission and v26.Tutorial or v26[v61.MissionType];
    v61.MissionFrame.DifficultyLabel.Image = l_DifficultyImages_0[v61.Difficulty] or l_DifficultyImages_0.Novice;
    v61.MissionFrame.DifficultyLabel.DifficultyNameLabel.Text = v61.IsTutorialMission and "Rodger Recommends" or v61.Difficulty;
    v61.DescriptionLabel = v61.MissionFrame.DescriptionLabel;
    v61:_setDescription();
    v61.ClaimedButton = v61.MissionFrame.ClaimedButton;
    v61.ClaimedValue = v61.MissionValue.Claimed;
    v61.Maid:GiveTask(v61.ClaimedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 182 ]]
        -- upvalues: v61 (copy)
        v61:_setClaimed();
        v61:_setPinned();
    end));
    if v61.ActiveValue then
        v61.Maid:GiveTask(v61.ActiveValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 189 ]]
            -- upvalues: v61 (copy)
            v61:_setVisibility();
        end));
    end;
    v61.Maid:GiveTask(v58:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 193 ]]
        -- upvalues: v61 (copy)
        v61:_setVisibility();
    end));
    v61:_setVisibility();
    v61.InProgressButton = v61.MissionFrame.InProgressButton;
    v61.ProgressLabel = v61.MissionFrame.ProgressLabel;
    v61.ProgressBarLabel = v61.ProgressLabel.BarLabel;
    v61.ProgressMoverLabel = v61.ProgressBarLabel.MoverLabel;
    v61.AmountValue = v58.Amount;
    v61.TargetAmountValue = v58.TargetAmount;
    v61.CompletedValue = v58.Completed;
    v61.Maid:GiveTask(v61.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 208 ]]
        -- upvalues: v61 (copy)
        v61:_setAmount();
        v61:_setClaimed();
        v61:_setPinned();
    end));
    v61.Maid:GiveTask(v61.AmountValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 213 ]]
        -- upvalues: v61 (copy)
        v61:_setAmount();
    end));
    v61.Maid:GiveTask(v61.TargetAmountValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 216 ]]
        -- upvalues: v61 (copy)
        v61:_setAmount();
    end));
    v61:_setAmount();
    v61.FocusedValue = v61.MissionValue.Focused;
    v61.PinButton = v61.MissionFrame.PinButton;
    v61.PinButton.Visible = true;
    v61.Maid:GiveTask(v4.new(v61.PinButton));
    v4:RegisterClick(v61.PinButton, function() --[[ Line: 227 ]]
        -- upvalues: v61 (copy), l_DifficultyTiers_0 (ref), l_Difficulty_0 (ref), v57 (ref), v38 (ref)
        local l_Difficulty_1 = v61.Difficulty;
        if l_Difficulty_1 ~= "Tutorial" and table.find(l_DifficultyTiers_0, l_Difficulty_1) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value) then
            return;
        elseif v57() then
            return;
        else
            v38:FireServer(v61.MissionType, v61.Difficulty, v61.MissionValue.Name, true);
            return;
        end;
    end);
    v61.Maid:GiveTask(v61.FocusedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 239 ]]
        -- upvalues: v61 (copy)
        v61:_setPinned();
    end));
    v61:_setPinned();
    v61.RewardContainer = v61.MissionFrame.RewardContainer;
    v61.ItemImageLabel = v61.RewardContainer.ItemLabel;
    v61.AmountLabel = v61.RewardContainer.AmountLabel;
    v61:_setReward();
    local v63 = v4.new(v61.RewardContainer);
    v61.Maid:GiveTask(v63);
    v15.AddToolTip(v63, {
        Type = "SingleName", 
        Get = function() --[[ Line: 256 ]] --[[ Name: Get ]]
            -- upvalues: v61 (copy)
            return v61.Reward;
        end
    });
    v61.MissionFrame.Parent = v59.ScrollingFrame;
    for _, v65 in v61.MissionValue:GetChildren() do
        if not v65:IsA("Folder") then
            v61.Maid:GiveTask(v65:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 268 ]]
                -- upvalues: v61 (copy)
                v61:_setDescription();
            end));
        end;
    end;
    v61.IssueLabel = v61.MissionFrame.IssueLabel;
    v61.IssueLabel.ReasonLabel.Text = v27[v61.MissionType];
    v61.IssueLabel.DifficultyLabel.Image = v61.MissionFrame.DifficultyLabel.Image;
    v61.Maid:GiveTask(l_Difficulty_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 277 ]]
        -- upvalues: v61 (copy)
        v61:_setFocus();
        v61:_setClaimed();
    end));
    v61:_setFocus();
    v61.ClaimButton = v61.MissionFrame.ClaimButton;
    v61.Maid:GiveTask(v5.new(v61.ClaimButton));
    v5:RegisterClick(v61.ClaimButton, function() --[[ Line: 286 ]]
        -- upvalues: v61 (copy), l_DifficultyTiers_0 (ref), l_Difficulty_0 (ref), v9 (ref), v30 (ref), v10 (ref), v41 (ref), l_InnerFrame_0 (ref), v28 (ref), l_DiscardFrame_0 (ref), v37 (ref), v54 (ref)
        if not v61.CompletedValue.Value then
            return;
        else
            local l_Difficulty_2 = v61.Difficulty;
            if l_Difficulty_2 ~= "Tutorial" and table.find(l_DifficultyTiers_0, l_Difficulty_2) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value) then
                return;
            else
                local v67 = v9.CanClaimReward(v30, v61.RewardData);
                if v67 ~= true then
                    v10.Notify({
                        Type = "MissionIssue" .. v61.MissionType .. v61.Difficulty .. v61.MissionValue.Name .. v67, 
                        Preset = "Red", 
                        Message = v9.GetIssueFromReason(v67, v61.RewardData.ItemType)
                    });
                    if v67 == "MaxOwned" then
                        v41 = {
                            v61.MissionType, 
                            v61.Difficulty, 
                            v61.MissionValue.Name, 
                            true
                        };
                        l_InnerFrame_0.WarningLabel.Text = string.format("You are at <font color=\"rgb(227, 50, 66)\">max</font> capacity for %s.", v28[v61.RewardData.ItemType]);
                        l_DiscardFrame_0.Visible = true;
                    end;
                    return;
                else
                    if v37:InvokeServer(v61.MissionType, v61.Difficulty, v61.MissionValue.Name) then
                        v54(v61.MissionType, v61.Difficulty, v61.MissionValue.Name);
                    end;
                    return;
                end;
            end;
        end;
    end);
    v61:_setClaimed();
    v40[v61] = true;
    return v61;
end;
v0.Destroy = function(v68) --[[ Line: 332 ]] --[[ Name: Destroy ]]
    -- upvalues: v40 (copy)
    v40[v68] = nil;
    v68.Maid:Destroy();
    v68.ViewportMaid:Destroy();
    setmetatable(v68, nil);
end;
v0._setFocus = function(v69) --[[ Line: 339 ]] --[[ Name: _setFocus ]]
    -- upvalues: l_DifficultyTiers_0 (copy), l_Difficulty_0 (copy)
    local l_IssueLabel_0 = v69.IssueLabel;
    local l_Difficulty_3 = v69.Difficulty;
    l_IssueLabel_0.Visible = l_Difficulty_3 ~= "Tutorial" and table.find(l_DifficultyTiers_0, l_Difficulty_3) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value);
end;
v0._isTooDifficult = function(v72) --[[ Line: 343 ]] --[[ Name: _isTooDifficult ]]
    -- upvalues: l_DifficultyTiers_0 (copy), l_Difficulty_0 (copy)
    local l_Difficulty_4 = v72.Difficulty;
    if l_Difficulty_4 == "Tutorial" then
        return false;
    else
        return table.find(l_DifficultyTiers_0, l_Difficulty_4) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value);
    end;
end;
v0._setClaimed = function(v74) --[[ Line: 347 ]] --[[ Name: _setClaimed ]]
    -- upvalues: l_DifficultyTiers_0 (copy), l_Difficulty_0 (copy), v24 (copy)
    v74.MissionFrame.CompletedOverlay.Visible = v74.ClaimedValue.Value;
    local l_Difficulty_5 = v74.Difficulty;
    if l_Difficulty_5 ~= "Tutorial" and table.find(l_DifficultyTiers_0, l_Difficulty_5) > table.find(l_DifficultyTiers_0, l_Difficulty_0.Value) then
        v74.MissionFrame.LayoutOrder = table.find(l_DifficultyTiers_0, v74.Difficulty) + v24;
        return;
    elseif v74.ClaimedValue.Value then
        v74.ClaimedButton.Visible = true;
        v74.ClaimButton.Visible = false;
        v74.InProgressButton.Visible = false;
        if v74.IsTutorialMission then
            v74.MissionFrame.Visible = false;
        end;
        local l_MissionFrame_0 = v74.MissionFrame;
        local l_Difficulty_6 = v74.Difficulty;
        l_MissionFrame_0.LayoutOrder = (l_Difficulty_6 == "Tutorial" and 0 or v24 - (table.find(l_DifficultyTiers_0, l_Difficulty_6) or 1)) + 99999;
        return;
    elseif v74.CompletedValue.Value then
        v74.ClaimedButton.Visible = false;
        v74.ClaimButton.Visible = true;
        v74.InProgressButton.Visible = false;
        v74.MissionFrame.LayoutOrder = -1;
        v74.MissionFrame.Visible = true;
        return;
    else
        v74.ClaimedButton.Visible = false;
        v74.ClaimButton.Visible = false;
        v74.InProgressButton.Visible = true;
        local l_MissionFrame_1 = v74.MissionFrame;
        local l_Difficulty_7 = v74.Difficulty;
        l_MissionFrame_1.LayoutOrder = l_Difficulty_7 == "Tutorial" and 0 or v24 - (table.find(l_DifficultyTiers_0, l_Difficulty_7) or 1);
        v74:_setVisibility();
        return;
    end;
end;
v0._setAmount = function(v80) --[[ Line: 377 ]] --[[ Name: _setAmount ]]
    v80.ProgressLabel.Text = (v80.CompletedValue.Value and v80.TargetAmountValue.Value or v80.AmountValue.Value) .. "/" .. v80.TargetAmountValue.Value;
    local v81 = math.clamp(v80.CompletedValue.Value and 1 or v80.AmountValue.Value / v80.TargetAmountValue.Value, 0, 1);
    v80.ProgressMoverLabel.Size = UDim2.new(v81, 0, 0.8, 0);
end;
v0._setVisibility = function(v82) --[[ Line: 386 ]] --[[ Name: _setVisibility ]]
    if v82.IsTutorialMission and v82.ClaimedValue.Value or v82.ActiveValue and not v82.ActiveValue.Value then
        v82.MissionFrame.Visible = false;
        return;
    else
        v82.MissionFrame.Visible = #v82.MissionValue.Value > 0;
        return;
    end;
end;
v0._setPinned = function(v83) --[[ Line: 395 ]] --[[ Name: _setPinned ]]
    -- upvalues: l_PinImages_0 (copy)
    if v83.ClaimedValue.Value then
        v83.PinButton.Visible = false;
    elseif v83.CompletedValue.Value then
        v83.PinButton.Visible = v83.FocusedValue.Value or false;
    else
        v83.PinButton.Visible = true;
    end;
    v83.PinButton.Image = v83.FocusedValue.Value and l_PinImages_0.Unpin or l_PinImages_0.Pin;
end;
v0._setDescription = function(v84) --[[ Line: 407 ]] --[[ Name: _setDescription ]]
    -- upvalues: v9 (copy)
    v84.DescriptionLabel.Text = v9.GetDescriptionForMission(v84.MissionValue);
end;
v0._setReward = function(v85) --[[ Line: 411 ]] --[[ Name: _setReward ]]
    -- upvalues: v39 (copy), v7 (copy), v6 (copy), v9 (copy), v16 (copy)
    v85.ViewportMaid:DoCleaning();
    local v86 = v39[v85.MissionType][v85.Difficulty][tonumber(v85.MissionValue.Name)];
    local v87 = v7.GetObjectNameFromData(v86);
    local v88 = v7.GetObjectFromName(v87);
    v85.RewardData = v88;
    local v89 = v6.splice(v9.GetRewardAmountForItem(v86, v88));
    local v90 = {
        {
            Item = v87, 
            Amount = v89
        }
    };
    local v91 = v90[#v90 > 1 and v9.RewardsTimer.CurrentSeed % #v90 + 1 or 1];
    if v88 then
        local v92 = v16.CreateItemImage(v85.ItemImageLabel, v91.Item, true);
        v85.ViewportMaid:GiveTask(v92);
        v85.ItemImageLabel.ImageTransparency = 1;
        v85.AmountLabel.Visible = v88.Category ~= "Accessories";
    else
        v85.ItemImageLabel.ImageTransparency = 0;
        v85.AmountLabel.Visible = true;
    end;
    v85.Reward = v88;
    v85.AmountLabel.Text = "x" .. v91.Amount;
end;
v0.CloseDiscardPrompt = function() --[[ Line: 449 ]] --[[ Name: CloseDiscardPrompt ]]
    -- upvalues: l_DiscardFrame_0 (copy)
    l_DiscardFrame_0.Visible = false;
end;
v4.new(l_DiscardFrame_0, {
    NoHoverColor = true
});
v4:RegisterClick(l_DiscardFrame_0, v50);
v5.new(l_InnerFrame_0.CloseButton);
v5:RegisterClick(l_InnerFrame_0.CloseButton, v50);
v5.new(l_InnerFrame_0.DeclineButton);
v5:RegisterClick(l_InnerFrame_0.DeclineButton, v50);
v5.new(l_InnerFrame_0.AcceptButton);
v5:RegisterClick(l_InnerFrame_0.AcceptButton, function() --[[ Line: 467 ]]
    -- upvalues: v37 (copy), v41 (ref), v54 (copy), l_DiscardFrame_0 (copy)
    if v37:InvokeServer(table.unpack(v41)) then
        v54(table.unpack(v41));
    end;
    l_DiscardFrame_0.Visible = false;
end);
for v93, _ in l_DifficultyPresets_0 do
    v9.GetRewardsCycledSignal(v93):Connect(function() --[[ Line: 475 ]]
        -- upvalues: v47 (copy), v93 (copy)
        v47(v93);
    end);
    v47(v93);
end;
v10.AddNotificationCallback("NewDaily", function() --[[ Line: 482 ]]
    return "New daily missions available!", "Purple";
end);
v10.AddNotificationCallback("NewWeekly", function() --[[ Line: 486 ]]
    return "New weekly missions available!", "Purple";
end);
return v0;