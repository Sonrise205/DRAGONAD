local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("TranslationHelper");
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("DynamicNPCService");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("QuestsService");
local v11 = l_Sonar_0("TimeUtils");
local v12 = l_Sonar_0("TitlesService");
local v13 = l_Sonar_0("DisplayUtils");
local v14 = l_Sonar_0("WorldService");
local v15 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v17 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ScrollingFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("MissionsGui"):WaitForChild("ContainerFrame"):WaitForChild("TabFrames"):WaitForChild("Quests"):WaitForChild("SelectQuestFrame"):WaitForChild("Content"):WaitForChild("ScrollingFrame");
local l_Template_0 = l_ScrollingFrame_0.Template;
l_Template_0.Visible = false;
local v20 = {};
v0.new = function(v21, v22) --[[ Line: 44 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), v17 (copy), l_Template_0 (copy), v13 (copy), v10 (copy), v6 (copy), v5 (copy), l_ScrollingFrame_0 (copy), v20 (copy)
    local v23 = setmetatable({}, v0);
    v23.Maid = v9.new();
    v23.QuestData = v21;
    v23.Quest = v17.QuestsWrapper:GetQuest(v21.Name);
    v23.Frame = l_Template_0:Clone();
    v23.Maid:GiveTask(v23.Frame);
    v23.Frame.Name = v23.QuestData.Name;
    v23.IsUnlocked = true;
    if v21.HideUntilVisitWorld ~= nil then
        local l_FirstChild_0 = v17.PlayerData.Worlds:FindFirstChild(v21.HideUntilVisitWorld);
        local v25 = l_FirstChild_0 and l_FirstChild_0:FindFirstChild("Entered");
        if v25 and not v25.Value then
            v23.IsUnlocked = false;
            if l_FirstChild_0.Value ~= true then
                v23.Maid:GiveTask(l_FirstChild_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 63 ]]
                    -- upvalues: v23 (copy)
                    v23:UpdateProgress();
                end));
            end;
            local l_v25_0 = v25 --[[ copy: 4 -> 5 ]];
            v23.Maid:GiveTask(v25:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 68 ]]
                -- upvalues: v23 (copy), l_v25_0 (copy)
                v23.IsUnlocked = l_v25_0.Value;
                v23:_updateViewState();
                v23:UpdateProgress();
            end));
        end;
    end;
    v23.Frame.Title.Text = v13.GetDisplayName(v23.QuestData.Name, v23.QuestData);
    v10.ApplyQuestFont(v23.QuestData, v23.Frame.Title);
    if v23.QuestData.TitleGradient then
        v23.QuestData.TitleGradient:Clone().Parent = v23.Frame.Title;
    end;
    v23.Maid:GiveTask(v23.Quest.CompletionsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 84 ]]
        -- upvalues: v23 (copy)
        v23:UpdateReward();
    end));
    v23.Maid:GiveTask(v23.Quest.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 88 ]]
        -- upvalues: v23 (copy)
        v23:UpdateReward();
    end));
    v23:UpdateReward();
    v23.Frame.Background.Image = v23.QuestData.BackgroundImage or "";
    v23.Frame.Background.ImageColor3 = v23.QuestData.BackgroundImageColor or Color3.new(1, 1, 1);
    v23.Maid:GiveTask(v6.new(v23.Frame.ViewButton));
    v6:RegisterClick(v23.Frame.ViewButton, function() --[[ Line: 100 ]]
        -- upvalues: v22 (copy), v23 (copy)
        v22(v23.Quest);
    end);
    v23:_updateViewState();
    v23.ProgressLabel = v23.Frame.ProgressLabel;
    v23.Maid:GiveTask(v23.Quest.QuestChanged:Connect(function() --[[ Line: 108 ]]
        -- upvalues: v23 (copy)
        v23:UpdateProgress();
    end));
    v23:UpdateProgress();
    v23.PinButton = v23.Frame.PinButton;
    v23.Maid:GiveTask(v23.Quest.PinnedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 116 ]]
        -- upvalues: v23 (copy)
        v23:UpdatePinButton();
    end));
    v23:UpdatePinButton();
    v23.Maid:GiveTask(v17.QuestsWrapper.UpdatedSinceLastViewChanged:Connect(function() --[[ Line: 123 ]]
        -- upvalues: v23 (copy)
        v23:UpdateNotificationLabel();
    end));
    v23:UpdateNotificationLabel();
    v23.Maid:GiveTask(v5.new(v23.Frame.ResetOverlay));
    v5:RegisterClick(v23.Frame.ResetOverlay, function() --[[ Line: 131 ]]
        -- upvalues: v22 (copy), v23 (copy)
        v22(v23.Quest);
    end);
    local function _() --[[ Line: 135 ]] --[[ Name: pinVisible ]]
        -- upvalues: v23 (copy)
        local v27 = not v23.Quest.CompletedValue.Value;
        v23.Frame.ResetOverlay.Visible = not v27;
        v23.PinButton.Visible = v27 and v23.IsUnlocked;
    end;
    v23.Maid:GiveTask(v23.Quest.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 141 ]]
        -- upvalues: v23 (copy)
        local v29 = not v23.Quest.CompletedValue.Value;
        v23.Frame.ResetOverlay.Visible = not v29;
        v23.PinButton.Visible = v29 and v23.IsUnlocked;
    end));
    local v30 = not v23.Quest.CompletedValue.Value;
    v23.Frame.ResetOverlay.Visible = not v30;
    v23.PinButton.Visible = v30 and v23.IsUnlocked;
    v23.Maid:GiveTask(v5.new(v23.PinButton));
    v5:RegisterClick(v23.PinButton, function() --[[ Line: 148 ]]
        -- upvalues: v23 (copy), v17 (ref)
        if v23.Quest.PinnedValue.Value then
            v17.QuestsWrapper:UnpinQuest(v23.Quest.QuestValue);
            return;
        else
            v17.QuestsWrapper:PinQuest(v23.Quest.QuestValue);
            return;
        end;
    end);
    v23:UpdateResetTimer();
    v23:UpdateVisibility();
    v23.Maid:GiveTask(v23.Quest.CanSeeChangedSignal:Connect(function() --[[ Line: 159 ]]
        -- upvalues: v23 (copy)
        v23:UpdateVisibility();
    end));
    v23:UpdateLayoutOrder();
    v23.Frame.Parent = l_ScrollingFrame_0;
    v20[v23.Frame] = v23;
    return v23;
end;
v0.Destroy = function(v31) --[[ Line: 172 ]] --[[ Name: Destroy ]]
    -- upvalues: v20 (copy)
    v20[v31.Frame] = nil;
    v31.Maid:Destroy();
    setmetatable(v31, nil);
end;
v0.UpdateVisibility = function(v32) --[[ Line: 178 ]] --[[ Name: UpdateVisibility ]]
    v32.Frame.Visible = v32.Quest.CanSee;
end;
v0.UpdateNotificationLabel = function(v33) --[[ Line: 182 ]] --[[ Name: UpdateNotificationLabel ]]
    v33.Frame.RewardLabel.NotificationLabel.Visible = v33.Quest:IsUpdatedSinceLastView();
end;
v0.UpdateReward = function(v34) --[[ Line: 186 ]] --[[ Name: UpdateReward ]]
    -- upvalues: v7 (copy), v8 (copy), v12 (copy)
    if v34.QuestData.NPC then
        v34.Frame.RewardLabel.Image = v7.GetByName(v34.QuestData.NPC).Image;
        return;
    elseif v34.QuestData.SelectFrameImage then
        v34.Frame.RewardLabel.Image = v34.QuestData.SelectFrameImage;
        return;
    else
        local l_CurrentReward_0 = v34.Quest:GetCurrentReward();
        local v36 = v8.GetObjectFromName(l_CurrentReward_0);
        v34.Frame.RewardLabel.Image = v36 and v36.Image or "";
        v34.Frame.RewardLabel.RewardNameLabel.Text = v36 and v36.ItemType == "Title" and l_CurrentReward_0 or "";
        if v36 and v36.ItemType == "Title" then
            v12.AddTitleDataToLabel(v34.Frame.RewardLabel.RewardNameLabel, v36);
        end;
        return;
    end;
end;
v0.UpdateLayoutOrder = function(v37) --[[ Line: 205 ]] --[[ Name: UpdateLayoutOrder ]]
    v37.Frame.LayoutOrder = v37.QuestData.LayoutOrder + (v37.IsUnlocked and 0 or 1000);
end;
v0.UpdateProgress = function(v38) --[[ Line: 209 ]] --[[ Name: UpdateProgress ]]
    -- upvalues: v17 (copy), v14 (copy), v13 (copy), v4 (copy)
    local l_Title_0 = v38.ProgressLabel.Title;
    if v38.IsUnlocked == false then
        if v38.QuestData.HideUntilVisitWorld then
            local l_FirstChild_1 = v17.PlayerData.Worlds:FindFirstChild(v38.QuestData.HideUntilVisitWorld);
            local v41 = v14.GetWorldFromName(v38.QuestData.HideUntilVisitWorld);
            local v42 = v41 and v13.GetDisplayName(v41.Name, v41) or v38.QuestData.HideUntilVisitWorld;
            local v43 = l_FirstChild_1.Value == false and "discover" or "visit";
            l_Title_0.Text = v4.Translate((("You must %* %* World to unlock this quest."):format(v43, v42)));
        else
            l_Title_0.Text = "<Locked>";
        end;
        l_Title_0.Size = UDim2.fromScale(0.7, 0.9);
        l_Title_0.TextTransparency = 0.2;
        v38.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(0, 1);
        v38:UpdateLayoutOrder();
        return;
    else
        local v44 = 0;
        local v45 = 0;
        for _, v47 in v38.Quest.TaskValues do
            for _, v49 in v47 do
                v44 = v44 + 1;
                if v49.Value then
                    v45 = v45 + 1;
                end;
            end;
        end;
        l_Title_0.Size = UDim2.fromScale(0.9, 0.9);
        l_Title_0.TextTransparency = 0;
        local v50 = math.clamp(v38.Quest.CompletedValue.Value and 1 or v45 / v44, 0, 1);
        l_Title_0.Text = math.floor(v50 * 100) .. "%";
        v38.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(v50, 1);
        v38:UpdateLayoutOrder();
        return;
    end;
end;
v0.UpdatePinButton = function(v51) --[[ Line: 258 ]] --[[ Name: UpdatePinButton ]]
    -- upvalues: v15 (copy)
    v51.PinButton.Image = v51.Quest.PinnedValue.Value and v15.PinImages.Unpin or v15.PinImages.Pin;
end;
v0.UpdateResetTimer = function(v52) --[[ Line: 262 ]] --[[ Name: UpdateResetTimer ]]
    -- upvalues: v11 (copy)
    local l_TimeUntilReset_0 = v52.Quest:GetTimeUntilReset();
    v52.Frame.ResetOverlay.Timer.Text = l_TimeUntilReset_0 == -1 and "" or v11.FormatString(l_TimeUntilReset_0);
    v52.Frame.ResetOverlay.TextLabel.Visible = l_TimeUntilReset_0 ~= -1;
end;
v0._updateViewState = function(v54) --[[ Line: 268 ]] --[[ Name: _updateViewState ]]
    -- upvalues: v4 (copy), v15 (copy)
    local l_ViewButton_0 = v54.Frame.ViewButton;
    if v54.IsUnlocked then
        v54.Frame.PinButton.Visible = true;
        l_ViewButton_0.Image = "rbxassetid://15169825226";
        l_ViewButton_0.ImageColor3 = Color3.fromRGB(41, 92, 55);
        l_ViewButton_0.Interactable = true;
        l_ViewButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_ViewButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_ViewButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(26, 77, 46);
        l_ViewButton_0.UpperLabel.TextLabel.Text = v4.Translate("View");
        l_ViewButton_0:SetAttribute(v15.SelectedAttribute, false);
        return;
    else
        v54.Frame.PinButton.Visible = false;
        l_ViewButton_0.Image = v15.GreyButtonImage;
        l_ViewButton_0.ImageColor3 = v15.GreyButtonColor;
        l_ViewButton_0.Interactable = false;
        l_ViewButton_0.UpperLabel.Image = v15.GreyButtonUpperImage;
        l_ViewButton_0.UpperLabel.ImageColor3 = v15.GreyButtonUpperColor;
        l_ViewButton_0.UpperLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        l_ViewButton_0.UpperLabel.TextLabel.TextColor3 = v15.GreyButtonColor;
        l_ViewButton_0.UpperLabel.TextLabel.Text = v4.Translate("Locked");
        l_ViewButton_0:SetAttribute(v15.SelectedAttribute, true);
        return;
    end;
end;
v10.ResetTimer.TimeChanged:Connect(function() --[[ Line: 297 ]]
    -- upvalues: v20 (copy)
    for _, v57 in v20 do
        v57:UpdateResetTimer();
    end;
end);
return v0;