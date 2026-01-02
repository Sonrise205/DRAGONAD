local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("DragonService");
local v7 = l_Sonar_0("FormatNumber");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("GuiManager");
local v10 = l_Sonar_0("Maid");
local v11 = l_Sonar_0("QuestsService");
local v12 = l_Sonar_0("TabManager");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("ToolTipClient");
local v15 = l_Sonar_0("TitlesService");
local v16 = l_Sonar_0("DisplayUtils");
local v17 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v19 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Quests_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("MissionsGui"):WaitForChild("ContainerFrame"):WaitForChild("TabFrames"):WaitForChild("Quests");
local l_QuestSelectedFrame_0 = l_Quests_0:WaitForChild("QuestSelectedFrame");
local l_SelectQuestFrame_0 = l_Quests_0:WaitForChild("SelectQuestFrame");
local l_DiaryFrame_0 = l_QuestSelectedFrame_0:WaitForChild("DiaryFrame");
local l_ScrollingFrame_0 = l_DiaryFrame_0:WaitForChild("ScrollingFrame");
local l_RewardsFrame_0 = l_DiaryFrame_0:WaitForChild("RewardsFrame");
local l_Default_0 = l_RewardsFrame_0:WaitForChild("Default");
l_Default_0.Visible = false;
local l_ScrollingFrame_1 = l_QuestSelectedFrame_0:WaitForChild("ChaptersFrame"):WaitForChild("ScrollingFrame");
local l_ChapterTemplate_0 = l_ScrollingFrame_1:WaitForChild("ChapterTemplate");
local l_TaskTemplate_0 = l_ScrollingFrame_1:WaitForChild("TaskTemplate");
local l_TaskHintTemplate_0 = l_ScrollingFrame_1:WaitForChild("TaskHintTemplate");
l_ChapterTemplate_0.Visible = false;
l_TaskTemplate_0.Visible = false;
l_TaskHintTemplate_0.Visible = false;
local l_CrypticChapterTemplate_0 = l_ScrollingFrame_1:WaitForChild("CrypticChapterTemplate");
local l_CrypticTaskTemplate_0 = l_ScrollingFrame_1:WaitForChild("CrypticTaskTemplate");
l_CrypticChapterTemplate_0.Visible = false;
l_CrypticTaskTemplate_0.Visible = false;
local l_Default_1 = l_ScrollingFrame_0:WaitForChild("Default");
local l_Divider_0 = l_ScrollingFrame_0:WaitForChild("Divider");
l_Default_1.Visible = false;
l_Divider_0.Visible = false;
local v35 = false;
local v36 = v10.new();
local v37 = nil;
local v38 = 0;
local v39 = nil;
local v40 = {};
local function v48(v41, v42) --[[ Line: 76 ]] --[[ Name: scrollToCard ]]
    -- upvalues: v10 (copy), l_TweenService_0 (copy)
    if v41:GetAttribute("CanvasScrollActive") then
        repeat
            task.wait();
        until not v41:GetAttribute("CanvasScrollActive");
    end;
    if not v42 or not v42.Parent then
        return;
    else
        v41:SetAttribute("CanvasScrollActive", true);
        v41.ScrollingEnabled = false;
        v41.CanvasPosition = Vector2.zero;
        local l_CanvasPosition_0 = v41.CanvasPosition;
        local v44 = Vector2.new(0, v42.AbsolutePosition.Y - v42.Parent.AbsolutePosition.Y);
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 0;
        local v46 = v10.new();
        v46:GiveTask(function() --[[ Line: 95 ]]
            -- upvalues: l_NumberValue_0 (copy), v41 (copy)
            l_NumberValue_0:Destroy();
            v41:SetAttribute("CanvasScrollActive", nil);
            v41.ScrollingEnabled = true;
        end);
        v46:GiveTask(l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 100 ]]
            -- upvalues: v41 (copy), l_CanvasPosition_0 (copy), v44 (copy), l_NumberValue_0 (copy)
            v41.CanvasPosition = l_CanvasPosition_0:Lerp(v44, l_NumberValue_0.Value);
        end));
        local v47 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(1), {
            Value = 1
        });
        v47.Completed:Connect(function() --[[ Line: 104 ]]
            -- upvalues: v46 (copy), v47 (ref)
            v46:Destroy();
            v47:Destroy();
            v47 = nil;
        end);
        v47:Play();
        return;
    end;
end;
v0.OpenToQuest = function(v49, v50) --[[ Line: 113 ]] --[[ Name: OpenToQuest ]]
    -- upvalues: v19 (copy), v12 (copy), l_QuestSelectedFrame_0 (copy)
    v19.QuestsWrapper:_questViewed(v49.QuestData.Name);
    v12.OpenTab(l_QuestSelectedFrame_0, {
        v49, 
        v50
    });
end;
local function _(v51, v52) --[[ Line: 119 ]] --[[ Name: incrementDragonCycle ]]
    -- upvalues: v38 (ref)
    v38 = v38 + 1;
    if not v51[v38] then
        v38 = 1;
    end;
    v52.Image = v51[v38];
end;
local function v80(v54, v55, v56, v57, v58) --[[ Line: 128 ]] --[[ Name: setupRewardDisplay ]]
    -- upvalues: v10 (copy), v7 (copy), v15 (copy), v4 (copy), v14 (copy), v19 (copy), l_Default_0 (copy), l_RewardsFrame_0 (copy), v40 (copy), v17 (copy), v6 (copy), v38 (ref), v13 (copy)
    local v59 = v10.new();
    v54.Image = v55 and v55.Image or "";
    v54.AmountLabel.Text = v56 and v56 > 1 and string.format("x%s", v7.splice(v56)) or "";
    v54.Visible = v55 ~= nil;
    v54.RewardNameLabel.Text = v55 and v55.ItemType == "Title" and v55.Name or "";
    if v55 and v55.ItemType == "Title" then
        v15.AddTitleDataToLabel(v54.RewardNameLabel, v55);
    end;
    if not v55 then
        return v59;
    else
        local v60 = v4.new(v54);
        v59:GiveTask(v60);
        if v58 and v58.Tooltip then
            v14.AddToolTip(v60, {
                Type = "Description", 
                Get = function() --[[ Line: 157 ]] --[[ Name: Get ]]
                    -- upvalues: v58 (copy), v19 (ref)
                    return v58.Tooltip(v19);
                end
            });
        else
            v14.AddToolTip(v60, {
                Type = function() --[[ Line: 163 ]] --[[ Name: Type ]]
                    -- upvalues: v55 (copy)
                    if v55.ItemType == "Title" then
                        return "SingleName";
                    elseif v55.Category == "Eggs" then
                        return "InventoryEgg";
                    elseif v55.Category == "Potions" then
                        return "InventoryPotions";
                    else
                        return "Inventory";
                    end;
                end, 
                SubType = function() --[[ Line: 172 ]] --[[ Name: SubType ]]
                    -- upvalues: v55 (copy)
                    if v55.Category == "Food" or v55.Category == "Resources" or v55.Category == "Tools" or v55.Category == "Tokens" then
                        return "Basic";
                    else
                        return v55.Category;
                    end;
                end, 
                Get = function() --[[ Line: 184 ]] --[[ Name: Get ]]
                    -- upvalues: v55 (copy)
                    return v55;
                end
            });
        end;
        if v57 and v55.Dragons then
            local v61 = l_Default_0:Clone();
            v61.Name = "DragonPreview";
            v61.LayoutOrder = v54.LayoutOrder + 0.5;
            v61.Visible = true;
            v61.Size = UDim2.fromScale(v61.Size.X.Scale * 0.8, v61.Size.Y.Scale * 0.8);
            v61.BackgroundColor3 = Color3.fromRGB(73, 41, 130);
            v61.BackgroundTransparency = 0;
            for _, v63 in v61:GetChildren() do
                if v63.Name ~= "Overlay" and v63:IsA("GuiObject") then
                    v63.Visible = false;
                end;
            end;
            v61.Parent = l_RewardsFrame_0;
            table.insert(v40, v61);
            v59:GiveTask(v61);
            local v64 = {};
            for v65, v66 in pairs(v55.Dragons) do
                table.insert(v64, {
                    SpeciesName = v65, 
                    P = v66.P
                });
            end;
            table.sort(v64, function(v67, v68) --[[ Line: 219 ]]
                return (v67.P or 0) > (v68.P or 0);
            end);
            local v69 = {};
            local function _(v70) --[[ Line: 224 ]] --[[ Name: addImage ]]
                -- upvalues: v69 (copy), v17 (ref)
                table.insert(v69, string.format(v17.AssetString, v70));
            end;
            for _, v73 in v64 do
                local v74 = v6.GetSpeciesFromName(v73.SpeciesName);
                if v74 then
                    if v74.RewardImages then
                        for _, v76 in v74.RewardImages do
                            table.insert(v69, string.format(v17.AssetString, v76));
                        end;
                    else
                        local l_Image_0 = v74.Image;
                        table.insert(v69, string.format(v17.AssetString, l_Image_0));
                    end;
                end;
            end;
            v38 = 0;
            v38 = v38 + 1;
            if not v69[v38] then
                v38 = 1;
            end;
            v61.Image = v69[v38];
            v59:GiveTask(v13.AttachToTime(function() --[[ Line: 244 ]]
                -- upvalues: v69 (copy), v61 (copy), v38 (ref)
                local l_v69_0 = v69;
                local l_v61_0 = v61;
                v38 = v38 + 1;
                if not l_v69_0[v38] then
                    v38 = 1;
                end;
                l_v61_0.Image = l_v69_0[v38];
            end));
        end;
        return v59;
    end;
end;
local function v106(v81) --[[ Line: 253 ]] --[[ Name: createRewardsDisplay ]]
    -- upvalues: l_RewardsFrame_0 (copy), l_Default_0 (copy), v40 (copy), v8 (copy), v80 (copy), v36 (copy), v10 (copy), v13 (copy)
    for _, v83 in l_RewardsFrame_0:GetChildren() do
        if v83 ~= l_Default_0 and not v83:IsA("UIListLayout") then
            v83:Destroy();
        end;
    end;
    table.clear(v40);
    local v84 = 0;
    local function v90(v85, v86, v87) --[[ Line: 264 ]] --[[ Name: createReward ]]
        -- upvalues: v8 (ref), v84 (ref), l_Default_0 (ref), v80 (ref), v36 (ref), v40 (ref)
        local v88 = v8.GetObjectFromName(v85.Item);
        if v85.CustomReward then
            v88 = v85.CustomReward;
        end;
        if not v88 then
            return;
        else
            v84 = v84 + 1;
            local v89 = l_Default_0:Clone();
            v89.Name = "RewardFrame" .. v84;
            v89.LayoutOrder = v84;
            v89.Visible = true;
            if v84 ~= 1 then
                v89.Size = UDim2.fromScale(v89.Size.X.Scale * 0.8, v89.Size.Y.Scale * 0.8);
            end;
            v89.Parent = v86;
            v87:GiveTask((v80(v89, v88, v85.Amount, v84 == 1, v85)));
            v36:GiveTask(v89);
            table.insert(v40, v89);
            return v89;
        end;
    end;
    local function v98(v91, v92) --[[ Line: 298 ]] --[[ Name: setupCycle ]]
        -- upvalues: v10 (ref), v36 (ref), v90 (copy), v13 (ref), v8 (ref), v80 (ref)
        local v93 = v10.new();
        v36:GiveTask(v93);
        local v94 = 1;
        local v95 = v90(v91.Cycle[v94], v92, v93);
        local v96 = 0;
        v36:GiveTask(v13.AttachToTime(function() --[[ Line: 306 ]]
            -- upvalues: v96 (ref), v94 (ref), v91 (copy), v93 (copy), v8 (ref), v80 (ref), v95 (copy)
            v96 = v96 + 1;
            if v96 <= 2 then
                return;
            else
                v96 = 0;
                v94 = v94 + 1;
                if not v91.Cycle[v94] then
                    v94 = 1;
                end;
                v93:DoCleaning();
                local v97 = v8.GetObjectFromName(v91.Cycle[v94].Item);
                v93:GiveTask((v80(v95, v97, v91.Cycle[v94].Amount, false, v91.Cycle[v94])));
                return;
            end;
        end));
    end;
    for _, v100 in v81 do
        if v100.Item then
            v90(v100, l_RewardsFrame_0, v36);
        end;
        if v100.Grid then
            v84 = v84 + 1;
            local l_Frame_0 = Instance.new("Frame");
            l_Frame_0.LayoutOrder = v84;
            l_Frame_0.ZIndex = l_RewardsFrame_0.ZIndex;
            l_Frame_0.Size = UDim2.fromScale(0.2, 1);
            l_Frame_0.BackgroundTransparency = 1;
            l_Frame_0.Parent = l_RewardsFrame_0;
            v36:GiveTask(l_Frame_0);
            for _, v103 in v100.Grid do
                v90(v103, l_Frame_0, v36);
            end;
        end;
        if v100.Cycle then
            v98(v100, l_RewardsFrame_0);
        end;
    end;
    if #v40 >= 3 then
        for _, v105 in v40 do
            v105.Size = UDim2.fromScale(v105.Size.X.Scale * 0.8, v105.Size.Y.Scale * 0.8);
        end;
    end;
    l_RewardsFrame_0.Visible = true;
end;
local function _() --[[ Line: 360 ]] --[[ Name: startDragonsCycle ]]
    -- upvalues: v37 (ref), v106 (copy)
    local l_v37_DisplayRewards_0 = v37:GetDisplayRewards();
    v106(l_v37_DisplayRewards_0);
end;
onFirstOpened = function() --[[ Line: 366 ]] --[[ Name: onFirstOpened ]]
    -- upvalues: v5 (copy), l_QuestSelectedFrame_0 (copy), v12 (copy), l_SelectQuestFrame_0 (copy)
    v5.new(l_QuestSelectedFrame_0.BackButton);
    v5:RegisterClick(l_QuestSelectedFrame_0.BackButton, function() --[[ Line: 368 ]]
        -- upvalues: v12 (ref), l_SelectQuestFrame_0 (ref)
        v12.OpenTab(l_SelectQuestFrame_0);
    end);
end;
local function v109() --[[ Line: 374 ]] --[[ Name: onClose ]]
    -- upvalues: v36 (copy), v37 (ref), v39 (ref)
    v36:DoCleaning();
    v37 = nil;
    v39 = nil;
end;
local function v110(v111, v112) --[[ Line: 381 ]] --[[ Name: onOpen ]]
    -- upvalues: v36 (copy), v37 (ref), v39 (ref), v35 (ref), v110 (copy), l_QuestSelectedFrame_0 (copy), v16 (copy), v19 (copy), v11 (copy), v106 (copy), l_RewardsFrame_0 (copy), l_Default_0 (copy), l_DiaryFrame_0 (copy), v17 (copy), v4 (copy), l_Default_1 (copy), l_ScrollingFrame_0 (copy), l_Divider_0 (copy), l_CrypticChapterTemplate_0 (copy), l_ChapterTemplate_0 (copy), l_CrypticTaskTemplate_0 (copy), l_TaskHintTemplate_0 (copy), l_TaskTemplate_0 (copy), v9 (copy), v14 (copy), l_ScrollingFrame_1 (copy), v48 (copy)
    v36:DoCleaning();
    v37 = nil;
    v39 = nil;
    if not v35 then
        v35 = true;
        onFirstOpened();
    end;
    if not v111 then
        return;
    else
        v39 = v112;
        v37 = v111;
        v37:UpdateVariation(v39);
        v36:GiveTask(v37.ChapterChangedSignal:Connect(function() --[[ Line: 397 ]]
            -- upvalues: v110 (ref), v111 (copy), v112 (copy)
            v110(v111, v112);
        end));
        v36:GiveTask(v37.CompletedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 401 ]]
            -- upvalues: v110 (ref), v111 (copy), v112 (copy)
            v110(v111, v112);
        end));
        v36:GiveTask(v37.CompletionsValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 405 ]]
            -- upvalues: v110 (ref), v111 (copy), v112 (copy)
            v110(v111, v112);
        end));
        v36:GiveTask(v37.VariationChangedSignal:Connect(function() --[[ Line: 409 ]]
            -- upvalues: v110 (ref), v111 (copy), v112 (copy)
            v110(v111, v112);
        end));
        l_QuestSelectedFrame_0.Title.Text = v16.GetDisplayName(v37.QuestData.Name, v37.QuestData);
        if v19.Player.UserId == 20447902 then
            local v113 = v39 or v37.Variation and v37.Variation.Seed or nil;
            local l_Title_0 = l_QuestSelectedFrame_0.Title;
            l_Title_0.Text = l_Title_0.Text .. (v113 and string.format(" (%s)", v113) or "");
        end;
        v11.ApplyQuestFont(v37.QuestData, l_QuestSelectedFrame_0.Title);
        if v37.QuestData.TitleGradient then
            local v115 = v37.QuestData.TitleGradient:Clone();
            v115.Parent = l_QuestSelectedFrame_0.Title;
            v36:GiveTask(v115);
        end;
        local l_v37_DisplayRewards_1 = v37:GetDisplayRewards();
        v106(l_v37_DisplayRewards_1);
        l_v37_DisplayRewards_1 = function() --[[ Line: 431 ]] --[[ Name: updateCompletedLabels ]]
            -- upvalues: v37 (ref), l_RewardsFrame_0 (ref), l_Default_0 (ref)
            local l_Value_0 = v37.CompletedValue.Value;
            for _, v119 in l_RewardsFrame_0:GetChildren() do
                if v119 ~= l_Default_0 and v119:FindFirstChild("CompletedLabel") then
                    v119.CompletedLabel.Visible = l_Value_0;
                end;
            end;
        end;
        l_v37_DisplayRewards_1();
        v36:GiveTask(v37.CompletedValue:GetPropertyChangedSignal("Value"):Connect(l_v37_DisplayRewards_1));
        local function v120() --[[ Line: 446 ]] --[[ Name: updatePinButton ]]
            -- upvalues: l_DiaryFrame_0 (ref), v37 (ref), v17 (ref)
            l_DiaryFrame_0.PinButton.Image = v37.PinnedValue.Value and v17.PinImages.Unpin or v17.PinImages.Pin;
            l_DiaryFrame_0.PinButton.Visible = not v37.CompletedValue.Value;
        end;
        v36:GiveTask(v37.PinnedValue:GetPropertyChangedSignal("Value"):Connect(v120));
        v36:GiveTask(v37.CompletedValue:GetPropertyChangedSignal("Value"):Connect(v120));
        l_DiaryFrame_0.PinButton.Image = v37.PinnedValue.Value and v17.PinImages.Unpin or v17.PinImages.Pin;
        l_DiaryFrame_0.PinButton.Visible = not v37.CompletedValue.Value;
        v36:GiveTask(v4.new(l_DiaryFrame_0.PinButton));
        v4:RegisterClick(l_DiaryFrame_0.PinButton, function() --[[ Line: 456 ]]
            -- upvalues: v37 (ref), v19 (ref)
            if v37.PinnedValue.Value then
                v19.QuestsWrapper:UnpinQuest(v37.QuestValue);
                return;
            else
                v19.QuestsWrapper:PinQuest(v37.QuestValue);
                return;
            end;
        end);
        local function v134(v121, v122, v123, v124) --[[ Line: 465 ]] --[[ Name: addDiaryEntry ]]
            -- upvalues: v37 (ref), l_Default_1 (ref), v36 (ref), l_ScrollingFrame_0 (ref), l_Divider_0 (ref)
            if typeof(v121) == "function" then
                v121 = v121(v37);
            end;
            local v125 = nil;
            local v126 = {};
            for v127 in string.gmatch(v121, "[^\r\n]+") do
                table.insert(v126, v127);
            end;
            for v128, v129 in ipairs(v126) do
                local v130 = l_Default_1:Clone();
                v36:GiveTask(v130);
                v130.DescriptionLabel.Text = v129;
                local l_ImageContainer_0 = v130.ImageContainer;
                local v132 = false;
                if v128 == 1 then
                    v132 = v122.Image;
                end;
                l_ImageContainer_0.Visible = v132;
                v130.ImageContainer.ImageLabel.Image = v130.ImageContainer.Visible and v122.Image or "";
                v130.ImageContainer.ImageLabel.BackgroundColor3 = v122.BackgroundColor or Color3.fromRGB(0, 0, 0);
                v130.ImageContainer.ImageLabel.BackgroundTransparency = v122.BackgroundColor and 0 or 1;
                v130.LayoutOrder = v123 + v128;
                v130.Visible = true;
                v130.Parent = l_ScrollingFrame_0;
                if v128 == 1 then
                    v125 = v130;
                end;
            end;
            if v124 then
                local v133 = l_Divider_0:Clone();
                v36:GiveTask(v133);
                v133.LayoutOrder = v123 + #v126 + 1;
                v133.Visible = true;
                v133.Parent = l_ScrollingFrame_0;
            end;
            return v125;
        end;
        local v135 = nil;
        local v136 = nil;
        local v137 = false;
        for v138, v139 in ipairs(v37.QuestData.Chapters) do
            local l_v137_0 = v137;
            local v141 = l_v137_0 and l_CrypticChapterTemplate_0:Clone() or l_ChapterTemplate_0:Clone();
            v36:GiveTask(v141);
            v141.LayoutOrder = v138 * 100;
            if not l_v137_0 then
                local v142 = typeof(v139.Title) == "function" and v139:Title(v37) or v139.Title;
                v141.Title.Text = "<b>" .. v142 .. "</b>";
                v135 = v141;
            end;
            local v143 = true;
            for v144, v145 in ipairs(v139.Tasks) do
                local l_v37_ChapterTaskValue_0 = v37:GetChapterTaskValue(v138, v144);
                local v147 = l_v137_0 and l_CrypticTaskTemplate_0:Clone() or v145.Hint and l_TaskHintTemplate_0:Clone() or l_TaskTemplate_0:Clone();
                v36:GiveTask(v147);
                v147.LayoutOrder = v141.LayoutOrder + v144;
                local v148 = typeof(v145.Title) == "function" and v145:Title(v37) or v145.Title;
                if not l_v137_0 then
                    v147.DescriptionLabel.Text = v148;
                end;
                local function v155() --[[ Line: 536 ]] --[[ Name: update ]]
                    -- upvalues: v145 (copy), l_v37_ChapterTaskValue_0 (copy), v37 (ref), v138 (copy), v144 (copy), v147 (copy)
                    local v149 = v145.Task.Amount or 1;
                    local l_Value_1 = l_v37_ChapterTaskValue_0.Progress.Value;
                    if v145.Task.Type == "SubtaskList" then
                        v149 = v145.Task.RequiredSubtasksComplete or #v145.Subtasks;
                        l_Value_1 = 0;
                        for v151, _ in ipairs(v145.Subtasks) do
                            if v37:GetChapterSubTaskValue(v138, v144, v151).Value then
                                l_Value_1 = l_Value_1 + 1;
                            end;
                        end;
                    end;
                    local v153 = l_v37_ChapterTaskValue_0.Value and v149 or math.min(l_Value_1, v149);
                    v147.ProgressLabel.BarLabel.MoverLabel.Size = UDim2.fromScale(1 / v149 * v153, 0.8);
                    v147.ProgressLabel.Text = string.format("%s/%s", v153, v149);
                    local l_CompletedOverlay_0 = v147:FindFirstChild("CompletedOverlay");
                    if l_CompletedOverlay_0 then
                        l_CompletedOverlay_0.Visible = l_v37_ChapterTaskValue_0.Value;
                    end;
                end;
                v36:GiveTask(l_v37_ChapterTaskValue_0:GetPropertyChangedSignal("Value"):Connect(v155));
                v36:GiveTask(l_v37_ChapterTaskValue_0.Progress:GetPropertyChangedSignal("Value"):Connect(v155));
                if v145.Task.Type == "SubtaskList" then
                    for v156, _ in ipairs(v145.Subtasks) do
                        local l_v37_ChapterSubTaskValue_0 = v37:GetChapterSubTaskValue(v138, v144, v156);
                        v36:GiveTask(l_v37_ChapterSubTaskValue_0:GetPropertyChangedSignal("Value"):Connect(v155));
                    end;
                end;
                v155();
                if not l_v37_ChapterTaskValue_0.Value then
                    v143 = false;
                    v137 = true;
                end;
                if v145.Hint and v147:FindFirstChild("HelpButton") then
                    local v159 = v4.new(v147.HelpButton);
                    v36:GiveTask(v159);
                    v4:RegisterClick(v147.HelpButton, function() --[[ Line: 582 ]]
                        -- upvalues: v37 (ref), v138 (copy), v144 (copy), v9 (ref)
                        if v37:PlayTaskHint(v138, v144).OpenHUD then
                            v9.OpenHUD();
                        end;
                    end);
                    local v160 = v145.Hint(v19, v37.QuestData, v145, true);
                    local l_v160_0 = v160 --[[ copy: 26 -> 31 ]];
                    v14.AddToolTip(v159, {
                        Type = "Description", 
                        Get = function() --[[ Line: 591 ]] --[[ Name: Get ]]
                            -- upvalues: l_v160_0 (copy)
                            return l_v160_0.Notification or "Click to reveal a hint!";
                        end
                    });
                end;
                if v145.Task.HideTaskFrameWhenCantInteract then
                    local v162 = l_CrypticTaskTemplate_0:Clone();
                    v36:GiveTask(v162);
                    v162.LayoutOrder = v147.LayoutOrder;
                    v162.Parent = l_ScrollingFrame_1;
                    local function v164() --[[ Line: 602 ]] --[[ Name: updateVisible ]]
                        -- upvalues: v145 (copy), l_v37_ChapterTaskValue_0 (copy), v37 (ref), v138 (copy), v144 (copy), v147 (copy), v162 (copy)
                        local v163 = true;
                        if v145.Task.HideTaskFrameWhenCantInteract then
                            v163 = l_v37_ChapterTaskValue_0.Value or v37:CanDoTask(v138, v144, nil, true);
                        end;
                        v147.Visible = v163;
                        v162.Visible = not v163;
                    end;
                    v36:GiveTask(v37.QuestChanged:Connect(v164));
                    local v165 = true;
                    if v145.Task.HideTaskFrameWhenCantInteract then
                        v165 = l_v37_ChapterTaskValue_0.Value or v37:CanDoTask(v138, v144, nil, true);
                    end;
                    v147.Visible = v165;
                    v162.Visible = not v165;
                else
                    v147.Visible = true;
                end;
                v147.Parent = l_ScrollingFrame_1;
            end;
            if v143 then
                v141.Title.Text = "<s>" .. v141.Title.Text .. "</s>";
            elseif v138 == v37:GetCurrentQuestChapter() then
                v141.BG.ImageColor3 = Color3.fromRGB(68, 255, 183);
                v141.Title.TextColor3 = Color3.fromRGB(40, 104, 55);
            end;
            v141.Visible = true;
            v141.Parent = l_ScrollingFrame_1;
            if not l_v137_0 then
                v136 = v134(v139.JournalEntry, {
                    Image = v139.JournalImage, 
                    BackgroundColor = v139.JournalImageBackgroundColor
                }, v138 * 10, v143 or v37.CompletedValue.Value);
            end;
        end;
        if v37.CompletedValue.Value then
            v136 = v134(v37.QuestData.EndJournalEntry, {
                Image = v37.QuestData.EndJournalImage, 
                BackgroundColor = v37.QuestData.EndJournalImageBackgroundColor
            }, 9999, false);
        end;
        if v135 then
            task.spawn(v48, l_ScrollingFrame_1, v135);
        end;
        if v136 then
            task.spawn(v48, l_ScrollingFrame_0, v136);
        end;
        return;
    end;
end;
v12.AddTab(l_QuestSelectedFrame_0, {
    ParentFrame = l_Quests_0
});
v12.AddStateCallback(l_QuestSelectedFrame_0, "OnOpen", v110);
v12.AddStateCallback(l_QuestSelectedFrame_0, "OnClose", v109);
return v0;