local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("AchievementsService");
local v4 = l_Sonar_0("Button3D");
local _ = l_Sonar_0("GuiManager");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Achievements"));
local v8 = l_Sonar_0("Constants");
local _ = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("AchievementsGui");
local function v11(v10) --[[ Line: 26 ]] --[[ Name: makeYellow ]]
    -- upvalues: v8 (copy), v4 (copy)
    v10.ImageColor3 = Color3.fromRGB(118, 33, 0);
    v10.UpperLabel.ImageColor3 = Color3.fromRGB(255, 190, 33);
    v10.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(150, 54, 0);
    v10:SetAttribute(v8.SelectedAttribute, false);
    v4.SetClickInfo(v10, {
        HoverColor = Color3.fromRGB(255, 190, 33), 
        HoverReleaseColor = Color3.fromRGB(255, 190, 33)
    });
end;
local function v13(v12) --[[ Line: 38 ]] --[[ Name: makeGreen ]]
    -- upvalues: v8 (copy), v4 (copy)
    v12.ImageColor3 = Color3.fromRGB(0, 93, 34);
    v12.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
    v12.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
    v12:SetAttribute(v8.SelectedAttribute, false);
    v4.SetClickInfo(v12, {
        HoverColor = Color3.fromRGB(136, 217, 42), 
        HoverReleaseColor = Color3.fromRGB(136, 217, 42)
    });
end;
local function v15(v14) --[[ Line: 50 ]] --[[ Name: makeBlue ]]
    -- upvalues: v8 (copy), v4 (copy)
    v14.ImageColor3 = Color3.fromRGB(13, 11, 105);
    v14.UpperLabel.ImageColor3 = Color3.fromRGB(28, 215, 255);
    v14.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(7, 30, 130);
    v14:SetAttribute(v8.SelectedAttribute, true);
    v14.UpperLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    v4.SetClickInfo(v14, {
        HoverColor = Color3.fromRGB(28, 215, 255), 
        HoverReleaseColor = Color3.fromRGB(28, 215, 255)
    });
end;
v0.new = function(v16, v17) --[[ Line: 63 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v7 (copy), v3 (copy), v4 (copy)
    local v18 = setmetatable({}, v0);
    v18.Maid = v6.new();
    v18.AchievementsInstanceClass = v16;
    v18.CategoryName = v17;
    v18.CategoryData = v7[v18.CategoryName];
    v18.HeaderButton = v18.AchievementsInstanceClass.HeaderTemplate:Clone();
    v18.Maid:GiveTask(v18.HeaderButton);
    v18.HeaderButton.Name = v18.CategoryName;
    v18.HeaderButton.UpperLabel.TextLabel.Text = v18.CategoryName;
    v18.HeaderButton.LayoutOrder = (table.find(v3.Order, v18.CategoryName) or 1) * 500;
    v18.HeaderButton.Visible = true;
    v18.HeaderButton.Parent = v18.AchievementsInstanceClass.TabButtonsScrollingFrame;
    v18.ProgressFrame = v18.AchievementsInstanceClass.ProgressTemplate:Clone();
    v18.Maid:GiveTask(v18.ProgressFrame);
    v18.ProgressFrame.Name = v18.CategoryName;
    v18.ProgressFrame.Title.Text = v18.CategoryName;
    v18.ProgressFrame.LayoutOrder = v18.HeaderButton.LayoutOrder;
    v18.ProgressFrame.Visible = true;
    v18.ProgressFrame.Parent = v18.AchievementsInstanceClass.ProgressContainerScrollingFrame;
    local v19 = not v18.CategoryData.All;
    v18.FirstSubheader = "All";
    v18.SubheaderButtons = {};
    local v20 = 0;
    local function v26() --[[ Line: 93 ]] --[[ Name: updateProgressFrame ]]
        -- upvalues: v18 (copy), v20 (ref)
        local v21 = 0;
        for _, v23 in v18.CategoryData do
            for _, v25 in v23.Achievements do
                if v18.AchievementsInstanceClass.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v25.KEY).Value then
                    v21 = v21 + 1;
                end;
            end;
        end;
        v18.ProgressFrame.ProgressLabel.Text = string.format("%s/%s", v21, v20);
        v18.ProgressFrame.ProgressBar.Movebar.Size = UDim2.fromScale(v21 / v20, 1);
        v18.HeaderButton.UpperLabel.ProgressBar.Movebar.Size = UDim2.fromScale(v21 / v20, 1);
    end;
    local function v33() --[[ Line: 113 ]] --[[ Name: updateNotificationLabel ]]
        -- upvalues: v18 (copy)
        local v27 = false;
        if v18.AchievementsInstanceClass.PlayerWrapper.IsLocalPlayer then
            for _, v29 in v18.CategoryData do
                for _, v31 in v29.Achievements do
                    local l_AchievementValue_0 = v18.AchievementsInstanceClass.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v31.KEY);
                    if not l_AchievementValue_0.Viewed.Value and l_AchievementValue_0.Value then
                        v27 = true;
                        break;
                    end;
                end;
            end;
        end;
        v18.HeaderButton.UpperLabel.NotificationLabel.Visible = v27;
    end;
    if v19 then
        for v34, v35 in v18.CategoryData do
            local v36 = v35.DisplayName or v34;
            local v37 = v18.AchievementsInstanceClass.SubheaderTemplate:Clone();
            v18.Maid:GiveTask(v37);
            v37.Name = v34;
            v37.Button.UpperLabel.TextLabel.Text = v36;
            v37.LayoutOrder = v18.HeaderButton.LayoutOrder + v35.LayoutOrder;
            v37.Visible = false;
            v37.Parent = v18.AchievementsInstanceClass.TabButtonsScrollingFrame;
            v18.SubheaderButtons[v34] = v37;
            if v35.LayoutOrder == 1 then
                v18.FirstSubheader = v34;
            end;
            v4.new(v37.Button);
            v4:RegisterClick(v37.Button, function() --[[ Line: 156 ]]
                -- upvalues: v18 (copy), v34 (copy)
                v18:Select(v34);
            end);
            local function v42() --[[ Line: 160 ]] --[[ Name: updateSubheaderNotificationLabel ]]
                -- upvalues: v18 (copy), v35 (copy), v37 (copy)
                local v38 = false;
                if v18.AchievementsInstanceClass.PlayerWrapper.IsLocalPlayer then
                    for _, v40 in v35.Achievements do
                        local l_AchievementValue_1 = v18.AchievementsInstanceClass.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v40.KEY);
                        if l_AchievementValue_1.Value and not l_AchievementValue_1.Viewed.Value then
                            v38 = true;
                            break;
                        end;
                    end;
                end;
                v37.Button.UpperLabel.NotificationLabel.Visible = v38;
            end;
            for _, v44 in v35.Achievements do
                local l_AchievementValue_2 = v18.AchievementsInstanceClass.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v44.KEY);
                v18.Maid:GiveTask(l_AchievementValue_2:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 186 ]]
                    -- upvalues: v42 (copy), v26 (copy)
                    v42();
                    v26();
                end));
                v18.Maid:GiveTask(l_AchievementValue_2.Viewed:GetPropertyChangedSignal("Value"):Connect(v42));
            end;
            v42();
        end;
    end;
    v4.new(v18.HeaderButton);
    v4:RegisterClick(v18.HeaderButton, function() --[[ Line: 199 ]]
        -- upvalues: v18 (copy)
        v18:Select(v18.FirstSubheader);
    end);
    for _, v47 in v18.CategoryData do
        for _, v49 in v47.Achievements do
            local l_AchievementValue_3 = v18.AchievementsInstanceClass.PlayerWrapper.AchievementsWrapper:GetAchievementValue(v49.KEY);
            v18.Maid:GiveTask(l_AchievementValue_3:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 209 ]]
                -- upvalues: v33 (copy), v26 (copy)
                v33();
                v26();
            end));
            v18.Maid:GiveTask(l_AchievementValue_3.Viewed:GetPropertyChangedSignal("Value"):Connect(v33));
            v20 = v20 + 1;
        end;
    end;
    v33();
    v26();
    return v18;
end;
v0.Destroy = function(v51) --[[ Line: 226 ]] --[[ Name: Destroy ]]
    v51.Maid:Destroy();
    setmetatable(v51, nil);
end;
v0.Deselect = function(v52) --[[ Line: 231 ]] --[[ Name: Deselect ]]
    -- upvalues: v11 (copy), v13 (copy)
    v52.Selected = false;
    v52.SelectedCategory = nil;
    v11(v52.HeaderButton);
    for _, v54 in v52.SubheaderButtons do
        v13(v54.Button);
        v54.Visible = false;
    end;
end;
v0.Select = function(v55, v56) --[[ Line: 242 ]] --[[ Name: Select ]]
    -- upvalues: v15 (copy)
    local v57 = v56 or v55.FirstSubheader;
    if v55.SelectedCategory and v55.SelectedCategory == v57 then
        return;
    else
        if v55.AchievementsInstanceClass.SelectedCategory then
            v55.AchievementsInstanceClass.SelectedCategory:Deselect();
        end;
        v55.AchievementsInstanceClass.SelectedCategory = v55;
        v55.Selected = true;
        v55.SelectedCategory = v57;
        v15(v55.HeaderButton);
        for v58, v59 in v55.SubheaderButtons do
            if v58 == v55.SelectedCategory then
                v15(v59.Button);
            end;
            v59.Visible = true;
        end;
        v55.AchievementsInstanceClass:OpenAchievements(v55.CategoryData[v55.SelectedCategory].Achievements);
        return;
    end;
end;
return v0;