local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ExperienceNotificationService_0 = game:GetService("ExperienceNotificationService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("PlayerUtils");
local v7 = l_Sonar_0("FastDefer");
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("CharacterClass");
local v10 = l_Sonar_0("ContentRenderer");
local v11 = l_Sonar_0("CoreCall");
local v12 = l_Sonar_0("GuiManager");
local v13 = l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("InputTypeDetector");
local v15 = l_Sonar_0("Maid");
local v16 = l_Sonar_0("PreloadUtils");
local v17 = l_Sonar_0("RemoteUtils");
local v18 = l_Sonar_0("TimeFormat");
local v19 = l_Sonar_0("TimeUtils");
local v20 = l_Sonar_0("TransitionClient");
local v21 = l_Sonar_0("TutorialClient");
local v22 = l_Sonar_0("UpdateLogValidation");
local v23 = l_Sonar_0("VirtualizedList");
local v24 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_ContainerFrame_0 = v13.GetPlayerGui("UpdateLogGui").UpdateLogGui.ContainerFrame;
local l_NavigationButtons_0 = l_ContainerFrame_0.NavigationButtons;
local l_ScrollingFrame_0 = l_ContainerFrame_0.UpdateLog.ScrollingFrame;
local l_Container_0 = l_ContainerFrame_0.ScrollingFrame.Container;
local v30 = {
    DividerTemplate = l_Container_0.DividerTemplate, 
    ImageTemplate = l_Container_0.ImageTemplate, 
    TextTemplate = l_Container_0.TextTemplate, 
    TitleTemplate = l_Container_0.TitleTemplate
};
local v31 = {};
local v32 = nil;
local v33 = false;
local v34 = nil;
local v35 = v15.new();
local v36 = v15.new();
local v37 = nil;
local v38 = nil;
local v39 = {};
local v40 = {};
local v41 = v15.new();
local v42 = 0;
local v43 = false;
local l_DefaultEntry_0 = l_ScrollingFrame_0.DefaultEntry;
l_DefaultEntry_0.Parent = nil;
local function v46(v45) --[[ Line: 115 ]] --[[ Name: advanceFromLoading ]]
    -- upvalues: v11 (copy), v9 (copy), v14 (copy), v21 (copy), v24 (copy), v20 (copy)
    v11("SetCore", "ResetButtonCallback", v9.GetResetEvent());
    v11("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, true);
    v11("SetCoreGuiEnabled", Enum.CoreGuiType.EmotesMenu, not v14.IsMobileInputType());
    if v21.StartFromIntro(v45) then
        return;
    else
        v24.HadIntro = true;
        v24.IntroSignal:Fire();
        if v20.Transitioning then
            v20:End();
        end;
        return;
    end;
end;
local function _(v47, v48) --[[ Line: 134 ]] --[[ Name: setCameraSubject ]]
    if v48.Sit then
        local l_CameraPart_0 = v47:FindFirstChild("CameraPart");
        if l_CameraPart_0 and l_CameraPart_0:IsA("BasePart") then
            v47.CameraSubject = l_CameraPart_0;
        end;
        return;
    else
        v47.CameraSubject = v48;
        return;
    end;
end;
local function v54(v51, v52) --[[ Line: 148 ]] --[[ Name: setSelected ]]
    local l_Background_0 = v51:FindFirstChild("Background");
    if l_Background_0 and l_Background_0:IsA("Frame") then
        l_Background_0.BackgroundColor3 = v52 and Color3.fromRGB(43, 94, 88) or Color3.fromRGB(109, 94, 149);
    end;
end;
local function v62(v55) --[[ Line: 156 ]] --[[ Name: createLogDataArray ]]
    local v56 = {};
    for _, v58 in v55 do
        local v59 = true;
        if v58.ReleaseTime then
            v59 = v58.ReleaseTime <= workspace:GetServerTimeNow();
        end;
        if v59 then
            table.insert(v56, v58);
        end;
    end;
    table.sort(v56, function(v60, v61) --[[ Line: 171 ]]
        return (v60.Index or 0) > (v61.Index or 0);
    end);
    return v56;
end;
local function v65(v63) --[[ Line: 179 ]] --[[ Name: generateLegacyContent ]]
    -- upvalues: v18 (copy)
    local v64 = {};
    table.insert(v64, {
        Type = "Title", 
        Text = v63.ShortTitle or v63.Title or "", 
        Date = v18.GetFormattedTime("m/d/Y", v63.ReleaseTime), 
        Icon = v63.Icon
    });
    table.insert(v64, {
        Type = "Divider"
    });
    table.insert(v64, {
        Type = "Text", 
        Title = "", 
        Description = v63.Description or ""
    });
    return v64;
end;
local function _(v66) --[[ Line: 209 ]] --[[ Name: preloadThumbnail ]]
    -- upvalues: v36 (ref), v16 (copy)
    if not v66 or v66 == "" then
        return;
    else
        v36:GiveTask(task.spawn(function() --[[ Line: 214 ]]
            -- upvalues: v16 (ref), v66 (copy)
            v16.PreloadImageIdAsync(v66);
        end));
        return;
    end;
end;
local function v72(v68) --[[ Line: 220 ]] --[[ Name: extractContentImages ]]
    -- upvalues: v22 (copy)
    local v69 = {};
    if v22.HasEnhancedContent(v68) and v68.Content then
        for _, v71 in v68.Content do
            if v71.Type == "Image" then
                if v71.Image and v71.Image ~= "" then
                    table.insert(v69, v71.Image);
                end;
            elseif v71.Type == "Title" and v71.Icon and v71.Icon ~= "" then
                table.insert(v69, v71.Icon);
            end;
        end;
        return v69;
    else
        if v68.Icon and v68.Icon ~= "" then
            table.insert(v69, v68.Icon);
        end;
        return v69;
    end;
end;
local function _(v73) --[[ Line: 250 ]] --[[ Name: preloadContentImages ]]
    -- upvalues: v41 (ref), v16 (copy)
    if #v73 == 0 then
        return;
    else
        v41:GiveTask(task.spawn(function() --[[ Line: 255 ]]
            -- upvalues: v16 (ref), v73 (copy)
            v16.PreloadImageIdsAsync(v73);
        end));
        return;
    end;
end;
local function _(v75, v76) --[[ Line: 261 ]] --[[ Name: setupHoverPreloading ]]
    -- upvalues: v15 (copy), v40 (copy), l_RunService_0 (copy), v43 (ref), v42 (ref), l_LocalPlayer_0 (copy), v72 (copy), v41 (ref), v16 (copy)
    if not v76.Index then
        return;
    else
        local v77 = v15.new();
        v40[v75] = v77;
        local v78 = 0;
        local v79 = false;
        v77:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 275 ]]
            -- upvalues: v78 (ref), v43 (ref), v42 (ref), v79 (ref), l_LocalPlayer_0 (ref), v75 (copy), v72 (ref), v76 (copy), v41 (ref), v16 (ref)
            local v80 = tick();
            if v80 - v78 < 0.05 then
                return;
            else
                v78 = v80;
                if v43 or v80 - v42 < 0.1 then
                    v79 = false;
                    return;
                else
                    local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
                    local l_AbsolutePosition_0 = v75.AbsolutePosition;
                    local l_AbsoluteSize_0 = v75.AbsoluteSize;
                    local l_X_0 = l_l_LocalPlayer_0_Mouse_0.X;
                    local l_Y_0 = l_l_LocalPlayer_0_Mouse_0.Y;
                    local v86 = false;
                    if l_AbsolutePosition_0.X <= l_X_0 then
                        v86 = false;
                        if l_X_0 <= l_AbsolutePosition_0.X + l_AbsoluteSize_0.X then
                            v86 = false;
                            if l_AbsolutePosition_0.Y <= l_Y_0 then
                                v86 = l_Y_0 <= l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y;
                            end;
                        end;
                    end;
                    if v86 and not v79 then
                        v79 = true;
                        local v87 = v72(v76);
                        if #v87 > 0 then
                            if #v87 == 0 then
                                return;
                            else
                                v41:GiveTask(task.spawn(function() --[[ Line: 255 ]]
                                    -- upvalues: v16 (ref), v87 (copy)
                                    v16.PreloadImageIdsAsync(v87);
                                end));
                                return;
                            end;
                        end;
                    elseif not v86 then
                        v79 = false;
                    end;
                    return;
                end;
            end;
        end));
        return;
    end;
end;
local function v95(v89, v90) --[[ Line: 318 ]] --[[ Name: preloadSurroundingThumbnails ]]
    -- upvalues: v36 (ref), v16 (copy)
    for v91 = -2, 2 do
        local v92 = v90 + v91;
        if v92 >= 1 and #v89 >= v92 then
            local v93 = v89[v92];
            if v93 and v93.Thumbnail then
                local l_Thumbnail_0 = v93.Thumbnail;
                if l_Thumbnail_0 and l_Thumbnail_0 ~= "" then
                    v36:GiveTask(task.spawn(function() --[[ Line: 214 ]]
                        -- upvalues: v16 (ref), l_Thumbnail_0 (copy)
                        v16.PreloadImageIdAsync(l_Thumbnail_0);
                    end));
                end;
            end;
        end;
    end;
end;
local function v105(v96) --[[ Line: 339 ]] --[[ Name: setMainDisplay ]]
    -- upvalues: v37 (ref), l_ScrollingFrame_0 (copy), v54 (copy), v34 (ref), v22 (copy), v65 (copy), v30 (copy), v10 (copy), l_Container_0 (copy)
    if v37 == v96.Index then
        for _, v98 in l_ScrollingFrame_0:GetChildren() do
            if v98:IsA("ImageButton") then
                v54(v98, v98.Name == tostring(v96.Index));
            end;
        end;
        return;
    else
        if v34 then
            v34:Destroy();
            v34 = nil;
        end;
        v37 = v96.Index;
        local v99 = nil;
        v99 = if v22.HasEnhancedContent(v96) and v96.Content then v96.Content else v65(v96);
        local v100 = {};
        for v101, v102 in {
            Title = "TitleTemplate", 
            Text = "TextTemplate", 
            Image = "ImageTemplate", 
            Divider = "DividerTemplate"
        } do
            v100[v101] = v30[v102];
        end;
        if v100.Title and v100.Text and v100.Image then
            v34 = v10.RenderContent(v99, l_Container_0, v100);
        else
            warn("Missing required content templates in LongFormContainer.");
            warn("Expected: TitleTemplate, TextTemplate, ImageTemplate");
            warn("Optional: DividerTemplate");
        end;
        for _, v104 in l_ScrollingFrame_0:GetChildren() do
            if v104:IsA("ImageButton") then
                v54(v104, v104.Name == tostring(v96.Index));
            end;
        end;
        return;
    end;
end;
local function v127(v106, v107) --[[ Line: 402 ]] --[[ Name: updateEntryContent ]]
    -- upvalues: v40 (copy), v36 (ref), v16 (copy), v18 (copy), v39 (copy), v8 (copy), v105 (copy), v15 (copy), l_RunService_0 (copy), v43 (ref), v42 (ref), l_LocalPlayer_0 (copy), v72 (copy), v41 (ref), v37 (ref), v54 (copy)
    v106.Name = tostring(v107.Index);
    local v108 = v40[v106];
    if v108 then
        v108:Destroy();
        v40[v106] = nil;
    end;
    local l_UpperLabel_0 = v106:FindFirstChild("UpperLabel");
    if l_UpperLabel_0 and l_UpperLabel_0:IsA("ImageButton") then
        local l_Thumbnail_1 = v107.Thumbnail;
        if l_Thumbnail_1 and l_Thumbnail_1 ~= "" then
            local l_l_Thumbnail_1_0 = l_Thumbnail_1 --[[ copy: 4 -> 11 ]];
            v36:GiveTask(task.spawn(function() --[[ Line: 214 ]]
                -- upvalues: v16 (ref), l_l_Thumbnail_1_0 (copy)
                v16.PreloadImageIdAsync(l_l_Thumbnail_1_0);
            end));
        end;
        l_UpperLabel_0.Image = v107.Thumbnail;
    end;
    local l_Title_0 = v106:FindFirstChild("Title");
    if l_Title_0 and l_Title_0:IsA("TextLabel") then
        l_Title_0.Text = string.format("%*\n%*", v18.GetFormattedTime("m/d", v107.ReleaseTime), v107.ShortTitle);
    end;
    if v106:IsA("ImageButton") then
        local v113 = v39[v106];
        if v113 then
            v113:Destroy();
            v39[v106] = nil;
        end;
        v39[v106] = v8.new(v106);
        v8:RegisterClick(v106, function() --[[ Line: 437 ]]
            -- upvalues: v105 (ref), v107 (copy)
            v105(v107);
        end);
        if v107.Index then
            local v114 = v15.new();
            v40[v106] = v114;
            local v115 = 0;
            local v116 = false;
            do
                local l_v115_0, l_v116_0 = v115, v116;
                v114:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 275 ]]
                    -- upvalues: l_v115_0 (ref), v43 (ref), v42 (ref), l_v116_0 (ref), l_LocalPlayer_0 (ref), v106 (copy), v72 (ref), v107 (copy), v41 (ref), v16 (ref)
                    local v119 = tick();
                    if v119 - l_v115_0 < 0.05 then
                        return;
                    else
                        l_v115_0 = v119;
                        if v43 or v119 - v42 < 0.1 then
                            l_v116_0 = false;
                            return;
                        else
                            local l_l_LocalPlayer_0_Mouse_1 = l_LocalPlayer_0:GetMouse();
                            local l_AbsolutePosition_1 = v106.AbsolutePosition;
                            local l_AbsoluteSize_1 = v106.AbsoluteSize;
                            local l_X_1 = l_l_LocalPlayer_0_Mouse_1.X;
                            local l_Y_1 = l_l_LocalPlayer_0_Mouse_1.Y;
                            local v125 = false;
                            if l_AbsolutePosition_1.X <= l_X_1 then
                                v125 = false;
                                if l_X_1 <= l_AbsolutePosition_1.X + l_AbsoluteSize_1.X then
                                    v125 = false;
                                    if l_AbsolutePosition_1.Y <= l_Y_1 then
                                        v125 = l_Y_1 <= l_AbsolutePosition_1.Y + l_AbsoluteSize_1.Y;
                                    end;
                                end;
                            end;
                            if v125 and not l_v116_0 then
                                l_v116_0 = true;
                                local v126 = v72(v107);
                                if #v126 > 0 then
                                    if #v126 == 0 then
                                        return;
                                    else
                                        v41:GiveTask(task.spawn(function() --[[ Line: 255 ]]
                                            -- upvalues: v16 (ref), v126 (copy)
                                            v16.PreloadImageIdsAsync(v126);
                                        end));
                                        return;
                                    end;
                                end;
                            elseif not v125 then
                                l_v116_0 = false;
                            end;
                            return;
                        end;
                    end;
                end));
            end;
        end;
    end;
    if v106:IsA("ImageButton") and v37 then
        v54(v106, v107.Index == v37);
    end;
end;
local function _(v128) --[[ Line: 451 ]] --[[ Name: buildVirtualizedListConfig ]]
    -- upvalues: l_ScrollingFrame_0 (copy), v127 (copy)
    return {
        ScrollingFrame = l_ScrollingFrame_0, 
        TemplateFrame = v128, 
        UpdateContent = v127, 
        FixedItemHeight = v128.AbsoluteSize.Y > 0 and v128.AbsoluteSize.Y or 80, 
        ItemSpacing = 0, 
        BufferItems = 2, 
        UpdateThrottle = 0.016666666666666666
    };
end;
local function v136(v130, v131, v132) --[[ Line: 464 ]] --[[ Name: setupVirtualizedListWithData ]]
    -- upvalues: v36 (ref), v15 (copy), v41 (ref), v16 (copy), v95 (copy)
    if not v130 then
        warn("Failed to create VirtualizedList");
        return;
    else
        v130:SetData(v131);
        v132:GiveTask(v130);
        v36 = v15.new();
        v41 = v15.new();
        v132:GiveTask(v36);
        v132:GiveTask(v41);
        task.spawn(function() --[[ Line: 483 ]]
            -- upvalues: v131 (copy), v36 (ref), v16 (ref), v95 (ref)
            for v133, v134 in v131 do
                if v133 <= 5 then
                    local l_Thumbnail_2 = v134.Thumbnail;
                    if l_Thumbnail_2 and l_Thumbnail_2 ~= "" then
                        v36:GiveTask(task.spawn(function() --[[ Line: 214 ]]
                            -- upvalues: v16 (ref), l_Thumbnail_2 (copy)
                            v16.PreloadImageIdAsync(l_Thumbnail_2);
                        end));
                    end;
                end;
                if v133 == 1 then
                    v95(v131, v133);
                end;
            end;
        end);
        return;
    end;
end;
local function _(v137, v138) --[[ Line: 498 ]] --[[ Name: createVirtualizedList ]]
    -- upvalues: l_ScrollingFrame_0 (copy), v127 (copy), v23 (copy), v136 (copy), v35 (ref)
    local v139 = {
        ScrollingFrame = l_ScrollingFrame_0, 
        TemplateFrame = v137, 
        UpdateContent = v127, 
        FixedItemHeight = v137.AbsoluteSize.Y > 0 and v137.AbsoluteSize.Y or 80, 
        ItemSpacing = 0, 
        BufferItems = 2, 
        UpdateThrottle = 0.016666666666666666
    };
    local v140 = v23.new(v139);
    if v140 then
        v136(v140, v138, v35);
    end;
    return v140;
end;
local function v148() --[[ Line: 512 ]] --[[ Name: setupLogConfig ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_Sonar_0 (copy), v22 (copy), v31 (copy), v19 (copy), v32 (ref)
    for _, v143 in l_ReplicatedStorage_0.Storage.UpdateLogs:GetChildren() do
        if tonumber(v143.Name) then
            local v144 = l_Sonar_0(v143);
            v144.Index = tonumber(v143.Name);
            local v145, v146 = v22.ValidateUpdateInfo(v144);
            if not v145 then
                warn((("UpdateLog validation failed for log %*: %*"):format(v143.Name, v146)));
            else
                if v144.Index then
                    v31[v144.Index] = v144;
                end;
                if v144.ReleaseTime <= v19.Get() then
                    local v147 = tonumber(v143.Name);
                    if v147 and (not v32 or v32 < v147) then
                        v32 = v147;
                    end;
                end;
            end;
        end;
    end;
end;
local function v149() --[[ Line: 544 ]] --[[ Name: onOpened ]]
    -- upvalues: v35 (ref), v38 (ref), v12 (copy), l_ContainerFrame_0 (copy), v148 (copy), v41 (ref), l_ScrollingFrame_0 (copy), v42 (ref), v43 (ref), v15 (copy), l_DefaultEntry_0 (copy), v62 (copy), v31 (copy), v127 (copy), v23 (copy), v136 (copy), v19 (copy), v149 (copy), v37 (ref), v105 (copy), v32 (ref)
    if v35 then
        v35:Destroy();
    end;
    v38 = nil;
    v12.LoadContents(l_ContainerFrame_0, v148);
    v41:GiveTask(l_ScrollingFrame_0:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 552 ]]
        -- upvalues: v42 (ref), v43 (ref)
        v42 = tick();
        v43 = true;
        task.delay(0.1, function() --[[ Line: 557 ]]
            -- upvalues: v43 (ref)
            v43 = false;
        end);
    end));
    if not v38 then
        v35 = v15.new();
        if l_DefaultEntry_0.Parent then
            l_DefaultEntry_0.Parent = nil;
        end;
        local v150 = v62(v31);
        local l_l_DefaultEntry_0_0 = l_DefaultEntry_0;
        local v152 = {
            ScrollingFrame = l_ScrollingFrame_0, 
            TemplateFrame = l_l_DefaultEntry_0_0, 
            UpdateContent = v127, 
            FixedItemHeight = l_l_DefaultEntry_0_0.AbsoluteSize.Y > 0 and l_l_DefaultEntry_0_0.AbsoluteSize.Y or 80, 
            ItemSpacing = 0, 
            BufferItems = 2, 
            UpdateThrottle = 0.016666666666666666
        };
        local v153 = v23.new(v152);
        if v153 then
            v136(v153, v150, v35);
        end;
        v38 = v153;
        if not v38 then
            warn("[UpdateLog DEBUG] Failed to recreate VirtualizedList");
        end;
        local v154 = nil;
        for _, v156 in v31 do
            if v156.ReleaseTime and not (v19.Get() >= v156.ReleaseTime) and (not v154 or v156.ReleaseTime < v154) then
                v154 = v156.ReleaseTime;
            end;
        end;
        if v154 then
            v35:GiveTask(task.delay(v154 - v19.Get(), v149));
        end;
    end;
    if v37 and v31[v37] then
        v105(v31[v37]);
        return;
    else
        if v32 and v31[v32] then
            v105(v31[v32]);
        end;
        return;
    end;
end;
v0.CreateUpdateLogGui = function(v157, v158, v159) --[[ Line: 610 ]] --[[ Name: CreateUpdateLogGui ]]
    -- upvalues: v33 (ref), v12 (copy), l_ContainerFrame_0 (copy), v24 (copy), v20 (copy), v17 (copy), v6 (copy), l_LocalPlayer_0 (copy), v46 (copy), v8 (copy), l_NavigationButtons_0 (copy), v149 (copy), v35 (ref), v34 (ref), v7 (copy), v36 (ref), v41 (ref), v38 (ref), v37 (ref), v39 (copy), v40 (copy), l_ExperienceNotificationService_0 (copy)
    if v33 then
        error("Update log already created");
    end;
    v33 = true;
    v12.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        OpenPosition = UDim2.new(0.5, 0, 0.535, 0), 
        ClosePosition = UDim2.new(0.5, 0, 2, 0)
    });
    local function v165() --[[ Line: 632 ]] --[[ Name: introStuff ]]
        -- upvalues: v24 (ref), v158 (copy), v159 (copy), v20 (ref), v17 (ref), v6 (ref), l_LocalPlayer_0 (ref), v157 (copy), v46 (ref)
        if v24.HadIntro then
            return;
        else
            v158:Disconnect();
            if not v159 then
                v20:Start(nil, -1);
            end;
            v17.GetRemoteEvent("SetLastPlayedUpdateRemote"):FireServer();
            local v160 = v6.GetCharacter(l_LocalPlayer_0);
            if not v160 then
                return;
            else
                local l_Head_0 = v160:WaitForChild("Head");
                local l_Humanoid_0 = v160:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_0 then
                    local l_v157_0 = v157;
                    if l_Humanoid_0.Sit then
                        local l_CameraPart_1 = l_v157_0:FindFirstChild("CameraPart");
                        if l_CameraPart_1 and l_CameraPart_1:IsA("BasePart") then
                            l_v157_0.CameraSubject = l_CameraPart_1;
                        end;
                    else
                        l_v157_0.CameraSubject = l_Humanoid_0;
                    end;
                end;
                v157.CameraType = Enum.CameraType.Custom;
                v157.CFrame = l_Head_0.CFrame;
                v46(function() --[[ Line: 660 ]]
                    -- upvalues: v24 (ref)
                    v24.HadIntro = true;
                    v24.IntroSignal:Fire();
                end);
                return;
            end;
        end;
    end;
    if v159 then
        v165();
    end;
    for _, v167 in {
        "CloseButton"
    } do
        v8.new(l_NavigationButtons_0:WaitForChild(v167));
        v8:RegisterClick(l_NavigationButtons_0:WaitForChild(v167), function() --[[ Line: 673 ]]
            -- upvalues: v12 (ref), l_ContainerFrame_0 (ref)
            v12.CloseMainFrame(l_ContainerFrame_0);
        end);
    end;
    v12.AddStateCallback(l_ContainerFrame_0, "OnOpen", v149);
    v12.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 680 ]]
        -- upvalues: v35 (ref), v34 (ref), v12 (ref), l_ContainerFrame_0 (ref), v7 (ref), v36 (ref), v41 (ref), v38 (ref), v37 (ref), v39 (ref), v40 (ref), v165 (copy)
        local function v168() --[[ Line: 681 ]] --[[ Name: cleanup ]]
            -- upvalues: v35 (ref), v34 (ref)
            v35:Destroy();
            if v34 then
                v34:Destroy();
                v34 = nil;
            end;
        end;
        local v169 = v12.GetFrameFromInstance(l_ContainerFrame_0);
        v7(function() --[[ Line: 691 ]]
            -- upvalues: v169 (copy), v168 (copy), v35 (ref), v34 (ref)
            if v169 and v169.CurrentTween then
                v169.CurrentTween.Completed:Once(v168);
                return;
            else
                v35:Destroy();
                if v34 then
                    v34:Destroy();
                    v34 = nil;
                end;
                return;
            end;
        end);
        v36:Destroy();
        v41:Destroy();
        v38 = nil;
        v37 = nil;
        for _, v171 in v39 do
            v171:Destroy();
        end;
        for _, v173 in v40 do
            v173:Destroy();
        end;
        table.clear(v39);
        table.clear(v40);
        v165();
    end);
    if not v159 then
        v12.OpenMainFrame(l_ContainerFrame_0);
    end;
    local function _() --[[ Line: 730 ]] --[[ Name: canPromptOptIn ]]
        -- upvalues: l_ExperienceNotificationService_0 (ref)
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 731 ]]
            -- upvalues: l_ExperienceNotificationService_0 (ref)
            return l_ExperienceNotificationService_0:CanPromptOptInAsync();
        end);
        return l_status_0 and l_result_0;
    end;
    task.spawn(function() --[[ Line: 738 ]]
        -- upvalues: l_ExperienceNotificationService_0 (ref), l_NavigationButtons_0 (ref), l_LocalPlayer_0 (ref), v17 (ref), v8 (ref)
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 731 ]]
            -- upvalues: l_ExperienceNotificationService_0 (ref)
            return l_ExperienceNotificationService_0:CanPromptOptInAsync();
        end);
        local v179 = l_status_1 and l_result_1;
        l_status_1 = l_NavigationButtons_0:WaitForChild("NotificationButton");
        l_result_1 = l_LocalPlayer_0:WaitForChild("Data"):WaitForChild("Notifier"):WaitForChild("PushNotifications");
        if v179 and not l_result_1.Value then
            v17.GetRemoteEvent("NotifierPushNotificationsReady"):FireServer();
        end;
        local function _(v180) --[[ Line: 748 ]] --[[ Name: showNotificationsButton ]]
            -- upvalues: l_status_1 (copy)
            l_status_1.Visible = v180;
        end;
        l_status_1.Visible = v179;
        v8.new(l_status_1);
        v8:RegisterClick(l_status_1, function() --[[ Line: 755 ]]
            -- upvalues: v179 (copy), l_ExperienceNotificationService_0 (ref), l_status_1 (copy)
            if v179 and pcall(function() --[[ Line: 757 ]]
                -- upvalues: l_ExperienceNotificationService_0 (ref)
                l_ExperienceNotificationService_0:PromptOptIn();
            end) then
                l_status_1.Visible = false;
            end;
        end);
    end);
    return l_ContainerFrame_0;
end;
return v0;