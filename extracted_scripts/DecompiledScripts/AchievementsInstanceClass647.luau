local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0(script.AchievementCategoryClass);
local v4 = l_Sonar_0("AchievementsService");
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("PlayerWrapper");
local v11 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("StorageUtils");
local v13 = l_Sonar_0("TitlesService");
local v14 = l_Sonar_0("ToolTipClient");
local v15 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("Time");
local v16 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v18 = v10.GetClient();
local l_AchievementsGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("AchievementsGui");
local v23 = {
    Locked = function(v20) --[[ Line: 38 ]] --[[ Name: Locked ]]
        -- upvalues: v16 (copy), v6 (copy)
        v20.Image = v16.GreyButtonImage;
        v20.ImageColor3 = v16.GreyButtonColor;
        v20.UpperLabel.Image = v16.GreyButtonUpperImage;
        v20.UpperLabel.ImageColor3 = v16.GreyButtonUpperColor;
        v20.UpperLabel.TextLabel.TextColor3 = v16.GreyButtonColor;
        v20:SetAttribute(v16.SelectedAttribute, true);
        v20.UpperLabel.TextLabel.Text = "Locked";
        v6.SetClickInfo(v20, {
            HoverColor = Color3.fromRGB(169, 163, 183), 
            HoverReleaseColor = Color3.fromRGB(169, 163, 183)
        });
    end, 
    Unequip = function(v21) --[[ Line: 52 ]] --[[ Name: Unequip ]]
        -- upvalues: v16 (copy), v6 (copy)
        v21.Image = "rbxassetid://15160590069";
        v21.ImageColor3 = Color3.fromRGB(13, 11, 105);
        v21.UpperLabel.Image = "rbxassetid://15108957403";
        v21.UpperLabel.ImageColor3 = Color3.fromRGB(28, 215, 255);
        v21.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(7, 30, 130);
        v21.UpperLabel.TextLabel.Text = "Unequip";
        v21:SetAttribute(v16.SelectedAttribute, false);
        v6.SetClickInfo(v21, {
            HoverColor = Color3.fromRGB(28, 215, 255), 
            HoverReleaseColor = Color3.fromRGB(28, 215, 255)
        });
    end, 
    Equip = function(v22) --[[ Line: 66 ]] --[[ Name: Equip ]]
        -- upvalues: v16 (copy), v6 (copy)
        v22.Image = "rbxassetid://15169825226";
        v22.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v22.UpperLabel.Image = "rbxassetid://15169825226";
        v22.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v22.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v22.UpperLabel.TextLabel.Text = "Equip";
        v22:SetAttribute(v16.SelectedAttribute, false);
        v6.SetClickInfo(v22, {
            HoverColor = Color3.fromRGB(136, 217, 42), 
            HoverReleaseColor = Color3.fromRGB(136, 217, 42)
        });
    end
};
local v24 = v11.GetRemoteEvent("ChangeTitleRemote");
v0.new = function(v25, v26, v27) --[[ Line: 83 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), v8 (copy), l_AchievementsGui_0 (copy), v3 (copy), v4 (copy), v6 (copy)
    local v28 = setmetatable({}, v0);
    v28.Maid = v9.new();
    v28.PlayerWrapper = v25;
    v28.OpenToCategory = v26;
    v28.OpenToSubcategory = v27;
    if not v28.PlayerWrapper.IsLocalPlayer then
        v28.Maid:GiveTask(v28.PlayerWrapper.Player.AncestryChanged:Connect(function() --[[ Line: 92 ]]
            -- upvalues: v28 (copy), v8 (ref)
            if v28.PlayerWrapper.IsLocalPlayer then
                return;
            else
                v8.CloseMainFrame(v28.ContainerFrame);
                return;
            end;
        end));
    end;
    v28.SelectedCategoryMaid = v9.new();
    v28.Maid:GiveTask(v28.SelectedCategoryMaid);
    v28.ContainerFrame = l_AchievementsGui_0.ContainerFrame:Clone();
    v28.Maid:GiveTask(function() --[[ Line: 104 ]]
        -- upvalues: v28 (copy)
        local v29 = tick();
        while v28.ContainerFrame.Visible and tick() - v29 <= 2 do
            task.wait();
        end;
        v28.ContainerFrame:Destroy();
    end);
    v28.ContainerFrame.Name = v25.Player.Name;
    v28.ContainerFrame.Parent = l_AchievementsGui_0;
    v8.AddFrame(v28.ContainerFrame, {
        TweenAnimation = true
    });
    v28.ContainerFrame.Position = UDim2.fromScale(0.5, -1.5);
    v8.AddStateCallback(v28.ContainerFrame, "OnClose", function() --[[ Line: 125 ]]
        -- upvalues: v28 (copy)
        v28:Destroy();
    end);
    v28.ContainerFrame.Header.UpperLabel.Text = v28.PlayerWrapper.IsLocalPlayer and "ACHIEVEMENTS" or "ACHIEVEMENTS DIARY";
    v28.TabButtonsScrollingFrame = v28.ContainerFrame.TabButtons.ScrollingFrame;
    v28.HeaderTemplate = v28.TabButtonsScrollingFrame.Default;
    v28.SubheaderTemplate = v28.TabButtonsScrollingFrame.SubheaderDefault;
    v28.HeaderTemplate.Visible = false;
    v28.SubheaderTemplate.Visible = false;
    v28.ProgressContainerScrollingFrame = v28.ContainerFrame.AllTabFrame.ProgressContainer.ScrollingFrame;
    v28.ProgressTemplate = v28.ProgressContainerScrollingFrame.SectionProgress;
    v28.ProgressTemplate.Visible = false;
    v28.ScrollingFrame = v28.ContainerFrame.AllTabFrame.ScrollContainer.ScrollingFrame;
    v28.DefaultTitleTemplate = v28.ScrollingFrame.DefaultTitle;
    v28.DefaultNoTitleTemplate = v28.ScrollingFrame.DefaultNoTitle;
    v28.DefaultTitleTemplate.Visible = false;
    v28.DefaultNoTitleTemplate.Visible = false;
    v28.AllProgressFrame = v28.ProgressContainerScrollingFrame.AllProgress;
    v28.Maid:GiveTask(v28.ScrollingFrame.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 151 ]]
        -- upvalues: v28 (copy)
        v28:UpdateCanvasSize();
    end));
    v28:UpdateCanvasSize();
    v28.CreatedCategories = {};
    local function v33(v30, v31) --[[ Line: 159 ]] --[[ Name: trackAchievementCategory ]]
        -- upvalues: v3 (ref), v28 (copy)
        local v32 = v3.new(v28, v31);
        v28.CreatedCategories[v32] = true;
        v28.Maid:GiveTask(v32);
        if v28.OpenToCategory then
            if v31 == v28.OpenToCategory then
                v32:Select(v28.OpenToSubcategory);
                return;
            end;
        elseif v30 == 1 then
            v32:Select();
        end;
    end;
    v28.Maid:GiveTask(v28.PlayerWrapper.AchievementsWrapper.AchievementsChanged:Connect(function(v34, v35) --[[ Line: 176 ]]
        -- upvalues: v28 (copy), v4 (ref), v33 (copy)
        v28:UpdateAchievementPoints();
        v28:UpdateAllProgressTracker();
        if not table.find({
            "Legacy", 
            "Custom"
        }, v35) then
            return;
        elseif v35 == "Custom" and not v28.PlayerWrapper.IsLocalPlayer then
            return;
        else
            if v34 then
                local v36 = table.find(v4.Order, v35);
                if v36 then
                    v33(v36, v35);
                    return;
                end;
            elseif v28.CreatedCategories[v35] then
                v28.CreatedCategories[v35]:Destroy();
                v28.CreatedCategories[v35] = nil;
            end;
            return;
        end;
    end));
    v28:UpdateAchievementPoints();
    v28:UpdateAllProgressTracker();
    for v37, v38 in v4.Order do
        if not table.find({
            "Legacy", 
            "Custom"
        }, v38) or (v38 ~= "Custom" or v28.PlayerWrapper.IsLocalPlayer) and v28:HasAchievementProgressInCategory(v38) then
            v33(v37, v38);
        end;
    end;
    v6.new(v28.ContainerFrame:WaitForChild("CloseButton"));
    v6:RegisterClick(v28.ContainerFrame:WaitForChild("CloseButton"), function() --[[ Line: 220 ]]
        -- upvalues: v8 (ref), v28 (copy)
        v8.CloseMainFrame(v28.ContainerFrame);
    end);
    v8.OpenMainFrame(v28.ContainerFrame);
    return v28;
end;
v0.Destroy = function(v39) --[[ Line: 229 ]] --[[ Name: Destroy ]]
    v39.Maid:Destroy();
    setmetatable(v39, nil);
end;
v0.HasAchievementProgressInCategory = function(v40, v41) --[[ Line: 234 ]] --[[ Name: HasAchievementProgressInCategory ]]
    -- upvalues: v4 (copy)
    for _, v43 in v4.AchievementsByCategory[v41] do
        if v40.PlayerWrapper.AchievementsWrapper:IsCompleted(v43) then
            return true;
        else
            local l_AchievementProgressValue_0 = v40.PlayerWrapper.AchievementsWrapper:GetAchievementProgressValue(v43);
            if l_AchievementProgressValue_0 and l_AchievementProgressValue_0.Value > 0 then
                return true;
            end;
        end;
    end;
end;
v0.UpdateAllProgressTracker = function(v45) --[[ Line: 253 ]] --[[ Name: UpdateAllProgressTracker ]]
    -- upvalues: v4 (copy)
    v45.AllProgressFrame.ProgressLabel.Text = string.format("%s/%s", v45.PlayerWrapper.AchievementsWrapper.NumberCompleted, v4.TotalAchievements);
    v45.AllProgressFrame.ProgressBar.Movebar.Size = UDim2.fromScale(v45.PlayerWrapper.AchievementsWrapper.NumberCompleted / v4.TotalAchievements, 1);
end;
v0.UpdateAchievementPoints = function(v46) --[[ Line: 265 ]] --[[ Name: UpdateAchievementPoints ]]
    -- upvalues: v7 (copy)
    v46.ContainerFrame.PointContainer.PointsLabel.Text = v7.splice(v46.PlayerWrapper.AchievementsWrapper.AchievementPoints);
end;
v0.UpdateCanvasSize = function(v47) --[[ Line: 270 ]] --[[ Name: UpdateCanvasSize ]]
    v47.ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v47.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y);
end;
v0.OpenAchievements = function(v48, v49) --[[ Line: 274 ]] --[[ Name: OpenAchievements ]]
    -- upvalues: v7 (copy), v23 (copy), v15 (copy), v18 (copy), v5 (copy), v14 (copy), v13 (copy), v6 (copy), v24 (copy)
    v48.SelectedCategoryMaid:DoCleaning();
    v48.ScrollingFrame.CanvasPosition = Vector2.zero;
    local v50 = {};
    local v51 = nil;
    local v52 = nil;
    v48.SelectedCategoryMaid:GiveTask(function() --[[ Line: 281 ]]
        -- upvalues: v51 (ref), v52 (ref), v48 (copy), v50 (copy)
        if not v51 or not v52 then
            return;
        elseif not v48.PlayerWrapper.IsLocalPlayer then
            return;
        else
            local v53 = nil;
            for _, v55 in v50 do
                if v55.Value and not v55.Viewed.Value then
                    v53 = true;
                    break;
                end;
            end;
            if not v53 then
                return;
            else
                v48.PlayerWrapper.AchievementsWrapper:ViewedCategory(v51, v52);
                return;
            end;
        end;
    end);
    for v56, v57 in v49 do
        if v56 == 1 then
            v51 = v57.Category;
            v52 = v57.Subcategory;
        end;
        local v58 = (v57.Title and v48.DefaultTitleTemplate or v48.DefaultNoTitleTemplate):Clone();
        v48.SelectedCategoryMaid:GiveTask(v58);
        local l_AchievementValue_0 = v48.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v57.KEY);
        local l_AchievementProgressValue_1 = v48.PlayerWrapper.AchievementsWrapper:GetAchievementProgressValue(v57.KEY);
        table.insert(v50, l_AchievementValue_0);
        local function v62() --[[ Line: 320 ]] --[[ Name: update ]]
            -- upvalues: l_AchievementValue_0 (copy), v57 (copy), l_AchievementProgressValue_1 (copy), v58 (copy), v7 (ref), v48 (copy), v23 (ref), v15 (ref)
            local v61 = l_AchievementValue_0.Value and v57.RequirementAmount or math.clamp(l_AchievementProgressValue_1.Value, 0, v57.RequirementAmount);
            if v57.DisplayPercentage then
                v58.ProgressBar.ProgressLabel.Text = string.format("%d%%", (math.floor(v61 / v57.RequirementAmount * 100)));
            else
                v58.ProgressBar.ProgressLabel.Text = string.format("%s/%s", v7.splice(v61), v7.splice(v57.RequirementAmount));
            end;
            v58.ProgressBar.Movebar.Size = UDim2.fromScale(v61 / v57.RequirementAmount, 1);
            v58.RewardContainer.NotificationLabel.Visible = l_AchievementValue_0.Value and not l_AchievementValue_0.Viewed.Value and v48.PlayerWrapper.IsLocalPlayer;
            v58.ImageColor3 = l_AchievementValue_0.Value and Color3.new(1, 1, 1) or Color3.fromRGB(150, 150, 150);
            if v57.Title and v48.PlayerWrapper.IsLocalPlayer then
                if v48.PlayerWrapper.AchievementsWrapper.TitleValue.Value == v57.Title then
                    v23.Unequip(v58.EquipButton);
                elseif l_AchievementValue_0.Value then
                    v23.Equip(v58.EquipButton);
                else
                    v23.Locked(v58.EquipButton);
                end;
                v58.EquipButton.Visible = true;
            else
                v58.EquipButton.Visible = false;
            end;
            v58.DateCompletedLabel.Text = l_AchievementValue_0.Value and string.format("Completion Date: %s", v15.GetFormattedTime("j F o", l_AchievementValue_0.CompletionTime.Value)) or "";
        end;
        v48.SelectedCategoryMaid:GiveTask(v48.PlayerWrapper.AchievementsWrapper.TitleValue:GetPropertyChangedSignal("Value"):Connect(v62));
        v48.SelectedCategoryMaid:GiveTask(l_AchievementValue_0:GetPropertyChangedSignal("Value"):Connect(v62));
        v48.SelectedCategoryMaid:GiveTask(l_AchievementValue_0.Viewed:GetPropertyChangedSignal("Value"):Connect(v62));
        v48.SelectedCategoryMaid:GiveTask(l_AchievementValue_0.CompletionTime:GetPropertyChangedSignal("Value"):Connect(v62));
        v48.SelectedCategoryMaid:GiveTask(l_AchievementProgressValue_1:GetPropertyChangedSignal("Value"):Connect(v62));
        v62();
        local l_Mystery_0 = v57.Mystery;
        if v48.PlayerWrapper.IsLocalPlayer then
            v58.RewardContainer.SharedLabel.Visible = false;
            if l_AchievementValue_0.Value then
                l_Mystery_0 = false;
            end;
        else
            local l_AchievementValue_1 = v18.AchievementsWrapper:GetAchievementValue(v57.KEY);
            v58.RewardContainer.SharedLabel.Visible = l_AchievementValue_1.Value and l_AchievementValue_0.Value;
            if l_AchievementValue_0.Value and l_AchievementValue_1.Value then
                l_Mystery_0 = false;
            end;
            local v65 = v5.new(v58.RewardContainer.SharedLabel);
            v48.SelectedCategoryMaid:GiveTask(v65);
            v14.AddToolTip(v65, {
                Type = "String", 
                Get = function() --[[ Line: 397 ]] --[[ Name: Get ]]
                    return "You both have this achievement!";
                end
            });
        end;
        v58.DescriptionLabel.Text = l_Mystery_0 and "? ? ? ? ? ?" or v57.Name;
        local v66 = v5.new(v58);
        v48.SelectedCategoryMaid:GiveTask(v66);
        v58.LayoutOrder = v56;
        v58.TitleLabel.Text = v57.Title or "";
        if v57.Title then
            local v67 = v13.GetTitleFromName(v57.Title);
            v13.AddTitleDataToLabel(v58.TitleLabel, v67);
            v48.SelectedCategoryMaid:GiveTask(v6.new(v58.EquipButton));
            v6:RegisterClick(v58.EquipButton, function() --[[ Line: 415 ]]
                -- upvalues: v48 (copy), v57 (copy), v13 (ref), v24 (ref)
                if v48.PlayerWrapper.AchievementsWrapper.TitleValue.Value ~= v57.Title and not v13.DoesPlayerOwnTitle(v48.PlayerWrapper.PlayerData.Titles, v57.Title) then
                    return;
                else
                    v24:FireServer(v48.PlayerWrapper.AchievementsWrapper.TitleValue.Value ~= v57.Title and v57.Title or nil);
                    return;
                end;
            end);
        end;
        v58.PointsLabel.Text = v57.AchievementPoints and v57.AchievementPoints > 0 and string.format("+%s", v7.splice(v57.AchievementPoints)) or "";
        v58.PointsLabel.PointsImage.Visible = v58.PointsLabel.Text ~= "";
        v58.Visible = true;
        v58.Parent = v48.ScrollingFrame;
    end;
end;
return v0;