local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GuiManager");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("TabManager");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("Button");
local v8 = l_Sonar_0("FormatString");
local v9 = l_Sonar_0("GuidebookService");
local v10 = l_Sonar_0("ContentRenderer");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("DisplayUtils");
local v13 = l_Sonar_0("Constants");
local v14 = v9.GetGuidebook();
local v15 = v11.GetPlayerGui("HUDGui", "TopbarGui", "GuidebookGui");
local l_GuidebookGui_0 = v15.GuidebookGui;
local l_ContainerFrame_0 = l_GuidebookGui_0:WaitForChild("ContainerFrame");
local l_HUDGui_0 = v15.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_TopFrame_0 = v15.TopbarGui.TopFrame;
local l_SearchTextBox_0 = l_ContainerFrame_0.TabFrames.Index.SearchBar.SearchTextBox;
local v23 = nil;
local v24 = nil;
local v25 = nil;
local v26 = nil;
local v27 = v6.new();
local v28 = v6.new();
local v29 = v6.new();
local v30 = {};
local v31 = {};
local v32 = {};
local l_Container_0 = l_ContainerFrame_0.TabFrames.Tutorials.DescriptionContainer.ScrollingFrame.Container;
v11.manageCanvasSize(l_Container_0.Parent.UIListLayout, l_Container_0.Parent);
local v34 = {
    DividerTemplate = l_Container_0.DividerTemplate, 
    ImageTemplate = l_Container_0.ImageTemplate, 
    TextTemplate = l_Container_0.TextTemplate, 
    TitleTemplate = l_Container_0.TitleTemplate
};
local function _(v35) --[[ Line: 65 ]] --[[ Name: setSearchVisibility ]]
    -- upvalues: l_SearchTextBox_0 (copy)
    if #l_SearchTextBox_0.Text <= 0 or string.find(v35.Header.TitleLabel.Text:lower(), l_SearchTextBox_0.Text:lower()) then
        v35.Visible = true;
        return;
    else
        v35.Visible = false;
        return;
    end;
end;
local function v40() --[[ Line: 73 ]] --[[ Name: searchInput ]]
    -- upvalues: v31 (ref), l_SearchTextBox_0 (copy), l_ContainerFrame_0 (copy)
    local v37 = false;
    for _, v39 in pairs(v31) do
        if #l_SearchTextBox_0.Text <= 0 or string.find(v39.Header.TitleLabel.Text:lower(), l_SearchTextBox_0.Text:lower()) then
            v39.Visible = true;
        else
            v39.Visible = false;
        end;
        if v39.Visible then
            v37 = true;
        end;
    end;
    l_ContainerFrame_0.TabFrames.Index.DescriptionContainer.NotFound.Visible = not v37;
end;
local function v48(v41) --[[ Line: 85 ]] --[[ Name: selectTutorial ]]
    -- upvalues: v24 (ref), v27 (copy), v30 (ref), v14 (copy), v34 (copy), l_Container_0 (copy), v10 (copy)
    v24 = v41;
    v27:DoCleaning();
    for v42, v43 in pairs(v30) do
        v43.HollowFrame.ImageColor3 = v41 == v42 and Color3.fromRGB(48, 255, 72) or Color3.fromRGB(255, 255, 255);
    end;
    local v44 = v14.Tutorials[v41];
    if v44 then
        local v45 = {};
        for v46, v47 in {
            Title = "TitleTemplate", 
            Text = "TextTemplate", 
            Image = "ImageTemplate", 
            Divider = "DividerTemplate"
        } do
            v45[v46] = v34[v47];
        end;
        l_Container_0.Parent.CanvasPosition = Vector2.new(0, 0);
        v27:GiveTask(v10.RenderContent(v44.Content, l_Container_0, v45, {
            UpperCaseTitle = true
        }));
        return;
    else
        return;
    end;
end;
local function _(v49, v50) --[[ Line: 134 ]] --[[ Name: selectIndexEntry ]]
    -- upvalues: v25 (ref), v31 (ref)
    local v51 = not v50 and v25 == v49;
    if v25 and v31[v25] then
        v31[v25].ExpandedFrame.Visible = false;
    end;
    if v51 then
        v25 = nil;
        return;
    else
        v25 = v49;
        if v25 and v31[v49] then
            v31[v49].ExpandedFrame.Visible = true;
        end;
        return;
    end;
end;
local function v66(v53) --[[ Line: 151 ]] --[[ Name: selectIndexCategory ]]
    -- upvalues: v26 (ref), v28 (copy), v31 (ref), v32 (ref), v14 (copy), l_ContainerFrame_0 (copy), v12 (copy), v8 (copy), v7 (copy), v25 (ref), l_SearchTextBox_0 (copy)
    v26 = v53;
    v28:DoCleaning();
    v28:GiveTask(function() --[[ Line: 154 ]]
        -- upvalues: v31 (ref)
        v31 = {};
    end);
    for v54, v55 in pairs(v32) do
        v55.HollowFrame.ImageColor3 = v53 == v54 and Color3.fromRGB(48, 255, 72) or Color3.fromRGB(255, 255, 255);
    end;
    local v56 = v14.Index[v53];
    if v56 then
        local v57 = false;
        for v58, v59 in v56.Entries do
            local v60 = l_ContainerFrame_0.TabFrames.Index.DescriptionContainer.ScrollingFrame.Default:Clone();
            v60.Name = v58;
            v60.Header.TitleLabel.Text = v59.Title or v12.GetDisplayName(v58, v59) or v8.separateWordsInString(v58);
            v60.ExpandedFrame.TextLabel.Text = v59.Description or "NO DESCRIPTION FOUND FOR ENTRY";
            v60.Header.ClipFrame.ImageLabel.Image = v59.Image or v60.Header.ClipFrame.ImageLabel.Image;
            if v53 == "IndexElements" then
                local l_UICorner_0 = Instance.new("UICorner");
                l_UICorner_0.CornerRadius = UDim.new(1, 0);
                l_UICorner_0.Parent = v60.Header.ClipFrame.ImageLabel;
                v28:GiveTask(l_UICorner_0);
            end;
            local function v62() --[[ Line: 187 ]] --[[ Name: setExpanded ]]
                -- upvalues: v60 (copy)
                if v60.ExpandedFrame.Visible then
                    v60.Header.Arrow.Rotation = 180;
                    v60.Header.Arrow.ImageColor3 = Color3.fromRGB(108, 81, 76);
                    v60.Header.BG.Image = "rbxassetid://15166912144";
                    v60.Header.BG.ImageColor3 = Color3.fromRGB(255, 211, 35);
                    v60.Header.TitleLabel.TextColor3 = Color3.fromRGB(101, 45, 1);
                    v60.Header.TitleLabel.UIStroke.Transparency = 1;
                    return;
                else
                    v60.Header.Arrow.Rotation = 0;
                    v60.Header.Arrow.ImageColor3 = Color3.fromRGB(255, 255, 255);
                    v60.Header.BG.Image = "rbxassetid://6950608962";
                    v60.Header.BG.ImageColor3 = Color3.fromRGB(255, 255, 255);
                    v60.Header.TitleLabel.TextColor3 = Color3.fromRGB(194, 184, 222);
                    v60.Header.TitleLabel.UIStroke.Transparency = 0;
                    return;
                end;
            end;
            v28:GiveTask(v60.ExpandedFrame:GetPropertyChangedSignal("Visible"):Connect(v62));
            v62();
            if v59.Description then
                v28:GiveTask(v7.new(v60));
                v7:RegisterClick(v60, function() --[[ Line: 211 ]]
                    -- upvalues: v53 (copy), v58 (copy), v25 (ref), v31 (ref)
                    local v63 = v53 .. "-" .. v58;
                    local v64 = v25 == v63;
                    if v25 and v31[v25] then
                        v31[v25].ExpandedFrame.Visible = false;
                    end;
                    if v64 then
                        v25 = nil;
                        return;
                    else
                        v25 = v63;
                        if v25 and v31[v63] then
                            v31[v63].ExpandedFrame.Visible = true;
                        end;
                        return;
                    end;
                end);
            else
                v60.Header.Arrow.Visible = false;
            end;
            if #l_SearchTextBox_0.Text <= 0 or string.find(v60.Header.TitleLabel.Text:lower(), l_SearchTextBox_0.Text:lower()) then
                v60.Visible = true;
            else
                v60.Visible = false;
            end;
            v60.LayoutOrder = v59.LayoutOrder or 1000;
            v60.Parent = l_ContainerFrame_0.TabFrames.Index.DescriptionContainer.ScrollingFrame;
            v28:GiveTask(v60);
            v31[v53 .. "-" .. v58] = v60;
            if v60.Visible then
                v57 = true;
            end;
        end;
        local l_v25_0 = v25;
        if v25 and v31[v25] then
            v31[v25].ExpandedFrame.Visible = false;
        end;
        v25 = l_v25_0;
        if v25 and v31[l_v25_0] then
            v31[l_v25_0].ExpandedFrame.Visible = true;
        end;
        l_ContainerFrame_0.TabFrames.Index.DescriptionContainer.NotFound.Visible = not v57;
        return;
    else
        return;
    end;
end;
local v85 = {
    Tutorials = function(v67) --[[ Line: 241 ]] --[[ Name: Tutorials ]]
        -- upvalues: v5 (copy), v14 (copy), v29 (copy), v7 (copy), v48 (copy), v30 (ref), v24 (ref)
        local v68 = v5.getTabFromInstance(v67);
        if not v68.ContentsLoaded then
            v68.ContentsLoaded = true;
            local l_Default_0 = v67.ListContainer.ScrollingFrame.Default;
            l_Default_0.Visible = false;
            for _, v71 in v67.DescriptionContainer.ScrollingFrame:GetChildren() do
                if v71.Name:find("Default") then
                    v71.Visible = false;
                end;
            end;
            for v72, v73 in pairs(v14.Tutorials) do
                local v74 = l_Default_0:Clone();
                v74.Name = v72;
                v74.TextLabel.Text = v73.Title or v72;
                v74.ImageLabel.Image = v73.Image or v74.ImageLabel.Image;
                v29:GiveTask(v7.new(v74));
                v7:RegisterClick(v74, function() --[[ Line: 264 ]]
                    -- upvalues: v48 (ref), v72 (copy)
                    v48(v72);
                end);
                v74.Visible = true;
                v74.LayoutOrder = v73.LayoutOrder or table.find(v14.TutorialsLayoutOrder, v72) or 1000;
                v74.Parent = l_Default_0.Parent;
                v29:GiveTask(v74);
                v30[v72] = v74;
                if v74.LayoutOrder == 1 then
                    v48(v72);
                end;
            end;
        end;
        if v24 then
            v48(v24);
        end;
    end, 
    Index = function(v75) --[[ Line: 287 ]] --[[ Name: Index ]]
        -- upvalues: v5 (copy), v14 (copy), v29 (copy), v7 (copy), v66 (copy), v32 (ref), v26 (ref)
        local v76 = v5.getTabFromInstance(v75);
        if not v76.ContentsLoaded then
            v76.ContentsLoaded = true;
            local l_Default_1 = v75.ListContainer.ScrollingFrame.Default;
            l_Default_1.Visible = false;
            for _, v79 in v75.ListContainer.ScrollingFrame:GetChildren() do
                if v79.Name:find("Default") then
                    v79.Visible = false;
                end;
            end;
            v75.DescriptionContainer.ScrollingFrame.Default.Visible = false;
            for _, v81 in v75.DescriptionContainer.ScrollingFrame:GetChildren() do
                if v81.Name:find("Default") then
                    v81.Visible = false;
                end;
            end;
            for v82, v83 in v14.Index do
                local v84 = l_Default_1:Clone();
                v84.Name = v82;
                v84.TextLabel.Text = v83.Title or v82;
                v84.ImageLabel.Image = v83.Image or v84.ImageLabel.Image;
                v84.Visible = true;
                v84.LayoutOrder = v83.LayoutOrder or table.find(v14.IndexLayoutOrder, v82) or 1000;
                v84.Visible = next(v83.Entries) and true or false;
                v84.Parent = l_Default_1.Parent;
                v29:GiveTask(v84);
                v29:GiveTask(v7.new(v84));
                v7:RegisterClick(v84, function() --[[ Line: 328 ]]
                    -- upvalues: v66 (ref), v82 (copy)
                    v66(v82);
                end);
                v32[v82] = v84;
                if v82 == "IndexDragonStats" then
                    v66(v82);
                end;
            end;
            if v26 then
                v66(v26);
            end;
        end;
    end
};
local function v89() --[[ Line: 346 ]] --[[ Name: cleanUp ]]
    -- upvalues: v30 (ref), v32 (ref), v29 (copy), v28 (copy), v27 (copy), v25 (ref), v31 (ref), l_ContainerFrame_0 (copy), v5 (copy)
    v30 = {};
    v32 = {};
    v29:DoCleaning();
    v28:DoCleaning();
    v27:DoCleaning();
    local v86 = v25 == nil;
    if v25 and v31[v25] then
        v31[v25].ExpandedFrame.Visible = false;
    end;
    if v86 then
        v25 = nil;
    else
        v25 = nil;
        if v25 and v31[nil] then
            v31[nil].ExpandedFrame.Visible = true;
        end;
    end;
    for _, v88 in pairs(l_ContainerFrame_0.TabFrames:GetChildren()) do
        v5.CleanContents(v88);
    end;
end;
v0.SetReturnFrame = function(v90) --[[ Line: 361 ]] --[[ Name: SetReturnFrame ]]
    -- upvalues: v23 (ref)
    v23 = v90;
end;
v0.Open = function(_, v92, v93, v94) --[[ Line: 365 ]] --[[ Name: Open ]]
    -- upvalues: v3 (copy), l_ContainerFrame_0 (copy), v48 (copy), v23 (ref)
    v3.OpenMainFrame(l_ContainerFrame_0, {
        DisableControls = true, 
        CallbackArgs = {
            v92, 
            v93
        }
    });
    if v92 == "Tutorials" and v93 then
        v48(v93);
    end;
    v23 = v94;
end;
v0.Init = function(_) --[[ Line: 378 ]] --[[ Name: Init ]]
    -- upvalues: l_ContainerFrame_0 (copy), v5 (copy), l_GuidebookGui_0 (copy), v85 (copy), v4 (copy), v13 (copy), l_CenterFrame_0 (copy), l_CenterFrame_1 (copy), l_TopFrame_0 (copy), v7 (copy), v3 (copy), v0 (copy), l_SearchTextBox_0 (copy), v40 (copy), v23 (ref), v89 (copy)
    for _, v97 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
        if v97:IsA("ImageButton") then
            local v98 = l_ContainerFrame_0.TabFrames[v97.Name];
            v5.AddTab(v98, {
                ParentFrame = l_GuidebookGui_0, 
                Button = v97
            });
            v5.AddStateCallback(v98, "OnOpen", function() --[[ Line: 389 ]]
                -- upvalues: v85 (ref), v98 (copy)
                local v99 = v85[v98.Name];
                if v99 then
                    v99(v98);
                end;
            end);
            v4.new(v97);
            v4:RegisterClick(v97, function() --[[ Line: 397 ]]
                -- upvalues: v97 (copy), v13 (ref), v5 (ref), v98 (copy)
                if v97:GetAttribute(v13.SelectedAttribute) == true then
                    return;
                else
                    v5.OpenTab(v98);
                    return;
                end;
            end);
        end;
    end;
    for _, v101 in {
        l_CenterFrame_0, 
        l_CenterFrame_1, 
        l_TopFrame_0
    } do
        v7.new(v101:FindFirstChild("GuidebookButton", true));
        v7:RegisterClick(v101:FindFirstChild("GuidebookButton", true), function() --[[ Line: 408 ]]
            -- upvalues: v3 (ref), l_ContainerFrame_0 (ref), v0 (ref)
            if v3.IsFrameOpen(l_ContainerFrame_0) then
                return;
            else
                v0:Open();
                return;
            end;
        end);
    end;
    l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v40);
    v4.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v4:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 420 ]]
        -- upvalues: v23 (ref), v3 (ref), l_ContainerFrame_0 (ref)
        if v23 then
            v23();
            v23 = nil;
            return;
        else
            v3.CloseMainFrame(l_ContainerFrame_0);
            return;
        end;
    end);
    v3.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v3.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v102, _) --[[ Line: 433 ]]
        -- upvalues: v3 (ref), l_ContainerFrame_0 (ref), v5 (ref), l_GuidebookGui_0 (ref)
        local v104 = v3.getFrameFromInstance(l_ContainerFrame_0);
        if not v104.Opened then
            v104.Opened = true;
        end;
        if not v104.ContentsLoaded then
            v104.ContentsLoaded = true;
        end;
        local v105 = v5.getOpenedTab(l_GuidebookGui_0);
        local v106 = v102 or v105 and v105.Name or "Tutorials";
        v5.OpenTab(l_ContainerFrame_0.TabFrames[v106]);
    end);
    v3.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v89);
end;
v0:Init();
return v0;