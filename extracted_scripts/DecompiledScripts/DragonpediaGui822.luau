local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v5 = require(script.LoreStoneButtonClass);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Button");
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonpediaButtonClass");
local v11 = l_Sonar_0("GuiManager");
local v12 = l_Sonar_0("GuiUtils");
local v13 = l_Sonar_0("ItemReplicationUtils");
local v14 = l_Sonar_0("LevelUtils");
local v15 = l_Sonar_0("Log");
local v16 = l_Sonar_0("LoreStoneQuestHandler");
local v17 = l_Sonar_0("Maid");
local v18 = l_Sonar_0("StorageUtils");
local v19 = l_Sonar_0("TabManager");
local v20 = l_Sonar_0("TimeUtils");
local v21 = l_Sonar_0("ToolTipClient");
local v22 = l_Sonar_0("DragonService");
local v23 = l_Sonar_0(v18.Get("Dragons"));
local v24 = l_Sonar_0(v18.Get("Worlds"));
local v25 = l_Sonar_0("Constants");
local v26 = {
    "Health", 
    "Attack", 
    "Speed", 
    "BreedTime"
};
local v27 = l_Sonar_0("PlayerWrapper").GetClient();
local v28 = l_Sonar_0(v18.Get("LoreStones"));
local v29 = v12.GetPlayerGui("DragonpediaGui", "HUDGui");
local l_DragonpediaGui_0 = v29.DragonpediaGui;
local l_ContainerFrame_0 = l_DragonpediaGui_0.ContainerFrame;
local l_DragonsFrame_0 = l_ContainerFrame_0.DragonsFrame;
local l_LoreStonesFrame_0 = l_ContainerFrame_0.LoreStonesFrame;
local l_TabButtons_0 = l_ContainerFrame_0.TabButtons;
local l_Frame_0 = l_LoreStonesFrame_0.Frame;
local l_ScrollingFrame_0 = l_Frame_0.List.ScrollingFrame;
local v37 = v12.GetTemplate(l_ScrollingFrame_0.Default);
local l_SelectedPanel_0 = l_Frame_0.SelectedPanel;
local l_HintButton_0 = l_SelectedPanel_0.HintButton;
local v40 = v12.GetTemplate(l_ScrollingFrame_0.DefaultWorld);
local l_SearchTextBox_0 = l_DragonsFrame_0.SearchBar.SearchTextBox;
local l_SortingButtons_0 = l_SearchTextBox_0.SortingButtons;
local l_ScrollingFrame_1 = l_DragonsFrame_0.List.ScrollingFrame;
local v44 = v12.GetTemplate(l_ScrollingFrame_1.ButtonTemplate);
local l_SelectedPanel_1 = l_DragonsFrame_0.SelectedPanel;
local l_HUDGui_0 = v29.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_MaxLevelSimulator_0 = l_DragonpediaGui_0.MaxLevelSimulator;
local l_AmountDiscoveredLabel_0 = l_DragonsFrame_0.CompletionFrame.AmountDiscoveredLabel;
local l_InspectButton_0 = l_SelectedPanel_1.InspectButton;
local l_ViewFrame_0 = l_ContainerFrame_0.ViewFrame;
local l_CancelButton_0 = l_ViewFrame_0.InnerFrame.CancelButton;
local l_ViewportFrame_0 = l_ViewFrame_0.InnerFrame.ViewportFrame;
local l_ZoomInButton_0 = l_ViewFrame_0.InnerFrame.ZoomInButton;
local l_ZoomOutButton_0 = l_ViewFrame_0.InnerFrame.ZoomOutButton;
local l_Pedestal_0 = l_ViewportFrame_0.Pedestal;
local l_FaceHeadButton_0 = l_ViewFrame_0.InnerFrame.FaceHeadButton;
local l_AnimationButtons_0 = l_ViewFrame_0.InnerFrame.AnimationButtons;
local l_DragInputButton_0 = l_ViewFrame_0.InnerFrame.DragInputButton;
local v61 = v17.new();
local v62 = nil;
local v63 = nil;
local v64 = {};
local v65 = "Species";
local v66 = v17.new();
local v67 = {};
local v68 = v17.new();
local v69 = v17.new();
local v70 = {};
local v71 = nil;
local v72 = nil;
local l_zero_0 = Vector2.zero;
local v74 = false;
local v75 = false;
local v76 = 0;
local v77 = nil;
local l_zero_1 = Vector2.zero;
local l_zero_2 = Vector2.zero;
local function v83(v80) --[[ Line: 119 ]] --[[ Name: GetAsciiValueOfString ]]
    local v81 = 0;
    for v82 = 1, string.len(v80) do
        v81 = v81 + string.byte((string.sub(v80, v82, v82)));
    end;
    return v81;
end;
local function v87(v84) --[[ Line: 129 ]] --[[ Name: GetNumbersAtEndOfString ]]
    local v85 = string.len(v84);
    local v86 = 0;
    while v86 ~= v85 and string.sub(v84, v85 - v86, v85 - v86) ~= " " and tonumber((string.sub(v84, v85 - v86, v85))) do
        v86 = v86 + 1;
    end;
    return tonumber((string.sub(v84, v85 - v86, v85))), (string.sub(v84, 1, v85 - v86));
end;
local function _(v88, v89) --[[ Line: 154 ]] --[[ Name: compareAlphabeticallyWithNumberSupport ]]
    -- upvalues: v87 (copy), v83 (copy)
    local v90, v91 = v87(v88);
    local v92, v93 = v87(v89);
    if v90 and v92 and v91 == v93 then
        local v94 = v83(v91);
        return v94 + v90 < v94 + v92;
    else
        return v88 < v89;
    end;
end;
local v190 = {
    Species = {
        Set = function() --[[ Line: 168 ]] --[[ Name: Set ]]
            -- upvalues: v64 (copy), v87 (copy), v83 (copy)
            local v96 = {};
            for _, v98 in ipairs(v64) do
                v96[#v96 + 1] = v98;
            end;
            table.sort(v96, function(v99, v100) --[[ Line: 173 ]]
                -- upvalues: v87 (ref), v83 (ref)
                local v101 = v99.Button.Name:lower();
                local v102 = v100.Button.Name:lower();
                local v103, v104 = v87(v101);
                local v105, v106 = v87(v102);
                if v103 and v105 and v104 == v106 then
                    local v107 = v83(v104);
                    return v107 + v103 < v107 + v105;
                else
                    return v101 < v102;
                end;
            end);
            for v108, v109 in pairs(v96) do
                if not v109.ForcedLayoutOrder then
                    v109.Button.LayoutOrder = v108;
                end;
            end;
        end
    }, 
    Origins = {
        Set = function() --[[ Line: 185 ]] --[[ Name: Set ]]
            -- upvalues: v64 (copy), v87 (copy), v83 (copy), v24 (copy)
            local v110 = {};
            local v111 = {};
            local v112 = {};
            local v113 = {};
            table.sort(v64, function(v114, v115) --[[ Line: 191 ]]
                -- upvalues: v87 (ref), v83 (ref)
                local v116 = v114.Button.Name:lower();
                local v117 = v115.Button.Name:lower();
                local v118, v119 = v87(v116);
                local v120, v121 = v87(v117);
                if v118 and v120 and v119 == v121 then
                    local v122 = v83(v119);
                    return v122 + v118 < v122 + v120;
                else
                    return v116 < v117;
                end;
            end);
            for _, v124 in ipairs(v64) do
                if not v111[v124.Dragon.Source] then
                    v111[v124.Dragon.Source] = {};
                    v112[v124.Dragon.Source] = 0;
                    table.insert(v110, v124.Dragon.Source);
                end;
                v111[v124.Dragon.Source][#v111[v124.Dragon.Source] + 1] = v124;
                local l_Source_0 = v124.Dragon.Source;
                v112[l_Source_0] = v112[l_Source_0] + 1;
            end;
            table.sort(v110, function(v126, v127) --[[ Line: 209 ]]
                -- upvalues: v24 (ref), v87 (ref), v83 (ref)
                local v128 = v24[v126];
                local v129 = v24[v127];
                if v128 and v129 then
                    return v128.Index < v129.Index;
                elseif v128 and not v129 then
                    return true;
                elseif not v128 and v129 then
                    return false;
                else
                    local v130 = v126:lower();
                    local v131 = v127:lower();
                    local v132, v133 = v87(v130);
                    local v134, v135 = v87(v131);
                    if v132 and v134 and v133 == v135 then
                        local v136 = v83(v133);
                        return v136 + v132 < v136 + v134;
                    else
                        return v130 < v131;
                    end;
                end;
            end);
            local v137 = nil;
            for _, v139 in ipairs(v110) do
                if v137 then
                    v113[v139] = v113[v137] + v112[v137];
                else
                    v113[v139] = 0;
                end;
                v137 = v139;
            end;
            for _, v141 in ipairs(v110) do
                for v142, v143 in pairs(v111[v141]) do
                    if not v143.ForcedLayoutOrder then
                        v143.Button.LayoutOrder = v113[v141] + v142;
                    end;
                end;
            end;
        end
    }, 
    Unlocked = {
        Set = function() --[[ Line: 250 ]] --[[ Name: Set ]]
            -- upvalues: v64 (copy), v87 (copy), v83 (copy)
            local v144 = {};
            local v145 = {};
            local v146 = 0;
            for _, v148 in ipairs(v64) do
                if v148:_isDiscovered() then
                    v144[#v144 + 1] = v148;
                    v146 = v146 + 1;
                else
                    v145[#v145 + 1] = v148;
                end;
            end;
            table.sort(v144, function(v149, v150) --[[ Line: 264 ]]
                -- upvalues: v87 (ref), v83 (ref)
                local v151 = v149.Button.Name:lower();
                local v152 = v150.Button.Name:lower();
                local v153, v154 = v87(v151);
                local v155, v156 = v87(v152);
                if v153 and v155 and v154 == v156 then
                    local v157 = v83(v154);
                    return v157 + v153 < v157 + v155;
                else
                    return v151 < v152;
                end;
            end);
            table.sort(v145, function(v158, v159) --[[ Line: 268 ]]
                -- upvalues: v87 (ref), v83 (ref)
                local v160 = v158.Button.Name:lower();
                local v161 = v159.Button.Name:lower();
                local v162, v163 = v87(v160);
                local v164, v165 = v87(v161);
                if v162 and v164 and v163 == v165 then
                    local v166 = v83(v163);
                    return v166 + v162 < v166 + v164;
                else
                    return v160 < v161;
                end;
            end);
            for v167, v168 in pairs(v144) do
                if not v168.ForcedLayoutOrder then
                    v168.Button.LayoutOrder = v167;
                end;
            end;
            for v169, v170 in pairs(v145) do
                if not v170.ForcedLayoutOrder then
                    v170.Button.LayoutOrder = v146 + v169;
                end;
            end;
        end
    }, 
    BreedTime = {
        Set = function() --[[ Line: 288 ]] --[[ Name: Set ]]
            -- upvalues: v64 (copy), v87 (copy), v83 (copy)
            local v171 = {};
            for _, v173 in ipairs(v64) do
                local v174 = v173.Dragon.CantBreed and 2678400 or v173.Dragon.BreedTime or 0;
                if not v171[v174] then
                    v171[v174] = {};
                end;
                table.insert(v171[v174], v173);
            end;
            for _, v176 in pairs(v171) do
                table.sort(v176, function(v177, v178) --[[ Line: 304 ]]
                    -- upvalues: v87 (ref), v83 (ref)
                    local v179 = v177.Button.Name:lower();
                    local v180 = v178.Button.Name:lower();
                    local v181, v182 = v87(v179);
                    local v183, v184 = v87(v180);
                    if v181 and v183 and v182 == v184 then
                        local v185 = v83(v182);
                        return v185 + v181 < v185 + v183;
                    else
                        return v179 < v180;
                    end;
                end);
            end;
            for v186, v187 in pairs(v171) do
                for v188, v189 in pairs(v187) do
                    if not v189.ForcedLayoutOrder then
                        v189.Button.LayoutOrder = v186 * 100 + v188;
                    end;
                end;
            end;
        end
    }
};
local v191 = {};
local function v195() --[[ Line: 325 ]] --[[ Name: SetupTabSystem ]]
    -- upvalues: l_TabButtons_0 (copy), v191 (copy), l_ContainerFrame_0 (copy), v19 (copy), v8 (copy)
    for _, v193 in l_TabButtons_0:GetChildren() do
        if v193:IsA("ImageButton") and v193.Visible and v191[v193.Name] then
            local l_l_ContainerFrame_0_FirstChild_0 = l_ContainerFrame_0:FindFirstChild(v193.Name .. "Frame");
            if not l_l_ContainerFrame_0_FirstChild_0 then
                warn((("TabFrame not found for %*"):format(v193.Name)));
            else
                v19.AddTab(l_l_ContainerFrame_0_FirstChild_0, {
                    ParentFrame = l_ContainerFrame_0, 
                    Button = v193
                });
                v19.AddStateCallback(l_l_ContainerFrame_0_FirstChild_0, "OnOpen", function() --[[ Line: 346 ]]
                    -- upvalues: v191 (ref), v193 (copy)
                    v191[v193.Name]();
                end);
                v8.new(v193);
                v8:RegisterClick(v193, function() --[[ Line: 351 ]]
                    -- upvalues: v19 (ref), l_l_ContainerFrame_0_FirstChild_0 (copy)
                    v19.OpenTab(l_l_ContainerFrame_0_FirstChild_0);
                end);
            end;
        end;
    end;
end;
local function _() --[[ Line: 358 ]] --[[ Name: stopRotatingAvatarPreview ]]
    -- upvalues: v77 (ref)
    if v77 then
        v77:Disconnect();
        v77 = nil;
    end;
end;
local function _() --[[ Line: 366 ]] --[[ Name: startRotatingAvatarPreview ]]
    -- upvalues: v77 (ref), l_UserInputService_0 (copy), l_zero_2 (ref), v74 (ref), l_zero_1 (ref)
    if v77 then
        v77:Disconnect();
        v77 = nil;
    end;
    v77 = l_UserInputService_0.InputChanged:Connect(function(v197) --[[ Line: 368 ]]
        -- upvalues: l_zero_2 (ref), v74 (ref), l_zero_1 (ref)
        if v197.UserInputType == Enum.UserInputType.Gamepad1 and v197.KeyCode == Enum.KeyCode.Thumbstick2 then
            return;
        else
            local l_X_0 = l_zero_2.X;
            local l_Y_0 = l_zero_2.Y;
            if v74 then
                return;
            else
                local v200 = v197.Position - l_zero_1;
                local v201 = Vector2.new(-v200.X, v200.Y) * 1;
                l_X_0 = l_X_0 + v201.X;
                l_Y_0 = l_Y_0 + v201.Y;
                l_zero_1 = v197.Position;
                l_zero_2 = Vector2.new(l_X_0, (math.clamp(l_Y_0, -80, 80)));
                return;
            end;
        end;
    end);
end;
local function _(v203) --[[ Line: 391 ]] --[[ Name: setDragging ]]
    -- upvalues: v75 (ref), v77 (ref), l_UserInputService_0 (copy), l_zero_2 (ref), v74 (ref), l_zero_1 (ref), v76 (ref)
    v75 = v203;
    if v203 then
        if v77 then
            v77:Disconnect();
            v77 = nil;
        end;
        v77 = l_UserInputService_0.InputChanged:Connect(function(v204) --[[ Line: 368 ]]
            -- upvalues: l_zero_2 (ref), v74 (ref), l_zero_1 (ref)
            if v204.UserInputType == Enum.UserInputType.Gamepad1 and v204.KeyCode == Enum.KeyCode.Thumbstick2 then
                return;
            else
                local l_X_1 = l_zero_2.X;
                local l_Y_1 = l_zero_2.Y;
                if v74 then
                    return;
                else
                    local v207 = v204.Position - l_zero_1;
                    local v208 = Vector2.new(-v207.X, v207.Y) * 1;
                    l_X_1 = l_X_1 + v208.X;
                    l_Y_1 = l_Y_1 + v208.Y;
                    l_zero_1 = v204.Position;
                    l_zero_2 = Vector2.new(l_X_1, (math.clamp(l_Y_1, -80, 80)));
                    return;
                end;
            end;
        end);
        return;
    else
        v76 = tick();
        if v77 then
            v77:Disconnect();
            v77 = nil;
        end;
        return;
    end;
end;
local function v254() --[[ Line: 402 ]] --[[ Name: createViewModel ]]
    -- upvalues: l_ViewportFrame_0 (copy), l_Pedestal_0 (copy), v66 (copy), v62 (ref), l_zero_2 (ref), v25 (copy), v22 (copy), l_FaceHeadButton_0 (copy), v8 (copy), v13 (copy), l_RunService_0 (copy), l_zero_0 (ref), v75 (ref), v76 (ref), l_AnimationButtons_0 (copy), l_ZoomInButton_0 (copy), l_ZoomOutButton_0 (copy), l_TweenService_0 (copy), v74 (ref), v77 (ref), l_DragInputButton_0 (copy), l_zero_1 (ref), l_UserInputService_0 (copy), v17 (copy)
    local l_WorldModel_0 = Instance.new("WorldModel");
    l_WorldModel_0.Parent = l_ViewportFrame_0;
    l_Pedestal_0.Parent = l_WorldModel_0;
    v66:GiveTask(function() --[[ Line: 406 ]]
        -- upvalues: l_Pedestal_0 (ref), l_WorldModel_0 (copy)
        l_Pedestal_0.Parent = nil;
        l_WorldModel_0:Destroy();
    end);
    local l_Dragon_0 = v62.Dragon;
    l_zero_2 = Vector2.new(Random.new():NextNumber(0, 360), 0);
    local l_ViewStartFoV_0 = v25.Dragonpedia.ViewStartFoV;
    local l_FaceHeadDefault_0 = v25.Dragonpedia.FaceHeadDefault;
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = l_FaceHeadDefault_0 and 1 or 0;
    v66:GiveTask(l_NumberValue_0);
    local v215 = v22.ShouldSpeciesUseLegacyModel(l_Dragon_0) and "Legacy" or "Advanced";
    local function v216() --[[ Line: 423 ]] --[[ Name: updateFacingHeadButton ]]
        -- upvalues: l_FaceHeadButton_0 (ref), l_FaceHeadDefault_0 (ref), v8 (ref)
        l_FaceHeadButton_0.Image = l_FaceHeadDefault_0 and "rbxassetid://15169825226" or "rbxassetid://15160590069";
        l_FaceHeadButton_0.ImageColor3 = l_FaceHeadDefault_0 and Color3.fromRGB(0, 93, 34) or Color3.fromRGB(150, 54, 0);
        l_FaceHeadButton_0.UpperLabel.Image = l_FaceHeadDefault_0 and "rbxassetid://15169825226" or "rbxassetid://15108957403";
        l_FaceHeadButton_0.UpperLabel.ImageColor3 = l_FaceHeadDefault_0 and Color3.fromRGB(136, 217, 42) or Color3.fromRGB(255, 190, 33);
        l_FaceHeadButton_0.UpperLabel.HeadImageLabel.ImageColor3 = l_FaceHeadDefault_0 and Color3.fromRGB(4, 96, 70) or Color3.fromRGB(150, 54, 0);
        v8.SetClickInfo(l_FaceHeadButton_0, {
            HoverColor = l_FaceHeadDefault_0 and Color3.fromRGB(136, 217, 42) or Color3.fromRGB(255, 190, 33), 
            HoverReleaseColor = l_FaceHeadDefault_0 and Color3.fromRGB(136, 217, 42) or Color3.fromRGB(255, 190, 33)
        });
    end;
    v216();
    local v217 = v13.Get(l_Dragon_0, {
        "Models", 
        v215, 
        "Ages", 
        "Elder", 
        "Model"
    }):Clone();
    local v218 = v217.PrimaryPart.Size.Y / 2;
    v217:SetPrimaryPartCFrame(CFrame.new(0, -2000 + v218, 0));
    v217.Parent = l_WorldModel_0;
    v66:GiveTask(v217);
    local l_RealSizeMultiplier_0 = l_Dragon_0.Models[v215].Ages.Elder.RealSizeMultiplier;
    local l_Camera_0 = Instance.new("Camera");
    l_Camera_0.FieldOfView = l_ViewStartFoV_0;
    l_Camera_0.Parent = l_ViewportFrame_0;
    v66:GiveTask(l_Camera_0);
    v66:GiveTask(l_RunService_0.Heartbeat:Connect(function(v221) --[[ Line: 452 ]]
        -- upvalues: l_zero_0 (ref), v75 (ref), v76 (ref), l_zero_2 (ref), v25 (ref), v218 (copy), l_RealSizeMultiplier_0 (copy), v217 (copy), l_NumberValue_0 (copy), l_Camera_0 (copy)
        local v222 = l_zero_0.Magnitude > 0.075;
        if not v75 and not v222 and tick() - v76 > 3 then
            l_zero_2 = l_zero_2 + Vector2.new(v221 * v25.Dragonpedia.ViewRotationSpeed, 0);
            l_zero_0 = Vector2.zero;
        else
            local v223 = l_zero_2.X + -l_zero_0.X * 1;
            local v224 = l_zero_2.Y + l_zero_0.Y * 1;
            l_zero_2 = Vector2.new(v223, (math.clamp(v224, -80, 80)));
        end;
        local v225 = CFrame.new(0, -2000 + v218, 0) * CFrame.Angles(0, math.rad(l_zero_2.X), 0) * CFrame.new(0, 0, 25 * l_RealSizeMultiplier_0);
        local v226 = v217:FindFirstChild("HeadBone", true) or v217:FindFirstChild("Headbone", true);
        local l_Head_0 = v217:FindFirstChild("Head");
        local v228 = v226 and v226.WorldPosition or l_Head_0 and l_Head_0.Position or v217.PrimaryPart.Position;
        local v229 = (v217.PrimaryPart.Position + Vector3.new(0, 3 * l_RealSizeMultiplier_0, 0)):Lerp(v228, l_NumberValue_0 and l_NumberValue_0.Value or 0);
        l_Camera_0.CFrame = CFrame.lookAt(v225.Position, v229);
    end));
    l_ViewportFrame_0.CurrentCamera = l_Camera_0;
    local l_Animator_0 = Instance.new("Animator");
    l_Animator_0.Parent = v217:WaitForChild("AnimationController");
    v66:GiveTask(l_Animator_0);
    local v231 = v22.GetAnimationsForDragon(l_Dragon_0.Name, "Elder", v215);
    local v232 = {};
    local v233 = nil;
    local function v235(v234) --[[ Line: 494 ]] --[[ Name: setAnimationState ]]
        -- upvalues: v233 (ref), v232 (copy), l_AnimationButtons_0 (ref), v25 (ref), l_Pedestal_0 (ref), l_WorldModel_0 (copy)
        if v233 and v234 == v233 then
            return;
        else
            if v233 then
                v232[v233]:Stop();
                l_AnimationButtons_0[v233]:SetAttribute(v25.SelectedAttribute, nil);
                v233 = nil;
            end;
            if not v232[v234] then
                v234 = "Idle";
            end;
            v233 = v234;
            v232[v233]:Play();
            l_AnimationButtons_0[v234]:SetAttribute(v25.SelectedAttribute, true);
            l_Pedestal_0.Parent = not table.find({
                "FlyIdle", 
                "FlyForward", 
                "Glide", 
                "Dive"
            }, v233) and l_WorldModel_0 or nil;
            return;
        end;
    end;
    v66:GiveTask(function() --[[ Line: 517 ]]
        -- upvalues: v233 (ref), l_AnimationButtons_0 (ref), v25 (ref)
        if not v233 then
            return;
        else
            l_AnimationButtons_0[v233]:SetAttribute(v25.SelectedAttribute, nil);
            return;
        end;
    end);
    for _, v237 in ipairs(l_AnimationButtons_0:GetChildren()) do
        if v237.ClassName == "ImageButton" then
            if v231[v237.Name] then
                local l_Animation_0 = Instance.new("Animation");
                l_Animation_0.AnimationId = v231[v237.Name];
                l_Animation_0.Parent = l_Animator_0;
                v66:GiveTask(l_Animation_0);
                v232[v237.Name] = l_Animator_0:LoadAnimation(l_Animation_0);
                v66:GiveTask(v8.new(v237));
                v8:RegisterClick(v237, function() --[[ Line: 537 ]]
                    -- upvalues: v235 (copy), v237 (copy)
                    v235(v237.Name);
                end);
                v237.Visible = true;
            else
                v237.Visible = false;
            end;
        end;
    end;
    v235("Idle");
    local function v241() --[[ Line: 550 ]] --[[ Name: updateButtons ]]
        -- upvalues: l_ViewStartFoV_0 (ref), v25 (ref), l_ZoomInButton_0 (ref), l_ZoomOutButton_0 (ref)
        local v239 = l_ViewStartFoV_0 == v25.Dragonpedia.ViewMinFoV;
        local v240 = l_ViewStartFoV_0 == v25.Dragonpedia.ViewMaxFoV;
        if v239 then
            l_ZoomInButton_0.Image = v25.GreyButtonSquareImage;
            l_ZoomInButton_0.ImageColor3 = v25.GreyButtonColor;
            l_ZoomInButton_0.UpperLabel.Image = v25.GreyButtonSquareUpperImage;
            l_ZoomInButton_0.UpperLabel.ImageColor3 = v25.GreyButtonUpperColor;
            l_ZoomInButton_0.UpperLabel.Icon.TextColor3 = v25.GreyButtonColor;
        else
            l_ZoomInButton_0.Image = "rbxassetid://15169825226";
            l_ZoomInButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
            l_ZoomInButton_0.UpperLabel.Image = "rbxassetid://15169825226";
            l_ZoomInButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            l_ZoomInButton_0.UpperLabel.Icon.TextColor3 = Color3.fromRGB(4, 96, 70);
        end;
        if v240 then
            l_ZoomOutButton_0.Image = v25.GreyButtonSquareImage;
            l_ZoomOutButton_0.ImageColor3 = v25.GreyButtonColor;
            l_ZoomOutButton_0.UpperLabel.Image = v25.GreyButtonSquareUpperImage;
            l_ZoomOutButton_0.UpperLabel.ImageColor3 = v25.GreyButtonUpperColor;
            l_ZoomOutButton_0.UpperLabel.Icon.TextColor3 = v25.GreyButtonColor;
        else
            l_ZoomOutButton_0.Image = "rbxassetid://15169825226";
            l_ZoomOutButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
            l_ZoomOutButton_0.UpperLabel.Image = "rbxassetid://15169825226";
            l_ZoomOutButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            l_ZoomOutButton_0.UpperLabel.Icon.TextColor3 = Color3.fromRGB(4, 96, 70);
        end;
        l_ZoomInButton_0:SetAttribute(v25.SelectedAttribute, v239);
        l_ZoomOutButton_0:SetAttribute(v25.SelectedAttribute, v240);
    end;
    v241();
    local function v243(v242) --[[ Line: 587 ]] --[[ Name: zoom ]]
        -- upvalues: l_ViewStartFoV_0 (ref), v25 (ref), v241 (copy), l_TweenService_0 (ref), l_Camera_0 (copy)
        l_ViewStartFoV_0 = l_ViewStartFoV_0 + v242;
        if l_ViewStartFoV_0 < v25.Dragonpedia.ViewMinFoV then
            l_ViewStartFoV_0 = v25.Dragonpedia.ViewMinFoV;
        elseif l_ViewStartFoV_0 > v25.Dragonpedia.ViewMaxFoV then
            l_ViewStartFoV_0 = v25.Dragonpedia.ViewMaxFoV;
        end;
        v241();
        l_TweenService_0:Create(l_Camera_0, TweenInfo.new(v25.Dragonpedia.FoVTweenSpeed), {
            FieldOfView = l_ViewStartFoV_0
        }):Play();
    end;
    v66:GiveTask(v8.new(l_ZoomInButton_0));
    v8:RegisterClick(l_ZoomInButton_0, function() --[[ Line: 600 ]]
        -- upvalues: v243 (copy), v25 (ref)
        v243(-v25.Dragonpedia.FoVChangePerClick);
    end);
    v66:GiveTask(v8.new(l_ZoomOutButton_0));
    v8:RegisterClick(l_ZoomOutButton_0, function() --[[ Line: 605 ]]
        -- upvalues: v243 (copy), v25 (ref)
        v243(v25.Dragonpedia.FoVChangePerClick);
    end);
    v66:GiveTask(v8.new(l_FaceHeadButton_0));
    v8:RegisterClick(l_FaceHeadButton_0, function() --[[ Line: 610 ]]
        -- upvalues: l_FaceHeadDefault_0 (ref), v216 (copy), l_TweenService_0 (ref), l_NumberValue_0 (copy)
        l_FaceHeadDefault_0 = not l_FaceHeadDefault_0;
        v216();
        l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.1), {
            Value = l_FaceHeadDefault_0 and 1 or 0
        }):Play();
    end);
    v66:GiveTask(function() --[[ Line: 617 ]]
        -- upvalues: v74 (ref), l_zero_0 (ref), v75 (ref), v76 (ref), v77 (ref)
        v74 = false;
        l_zero_0 = Vector2.zero;
        v75 = false;
        v76 = tick();
        if v77 then
            v77:Disconnect();
            v77 = nil;
        end;
    end);
    v66:GiveTask(l_DragInputButton_0.InputBegan:Connect(function(v244) --[[ Line: 622 ]]
        -- upvalues: v74 (ref), l_zero_1 (ref), v75 (ref), v77 (ref), l_UserInputService_0 (ref), l_zero_2 (ref)
        if v74 then
            return;
        elseif not table.find({
            "MouseButton1", 
            "Touch"
        }, v244.UserInputType.Name) then
            return;
        else
            l_zero_1 = v244.Position;
            v75 = true;
            if v77 then
                v77:Disconnect();
                v77 = nil;
            end;
            v77 = l_UserInputService_0.InputChanged:Connect(function(v245) --[[ Line: 368 ]]
                -- upvalues: l_zero_2 (ref), v74 (ref), l_zero_1 (ref)
                if v245.UserInputType == Enum.UserInputType.Gamepad1 and v245.KeyCode == Enum.KeyCode.Thumbstick2 then
                    return;
                else
                    local l_X_2 = l_zero_2.X;
                    local l_Y_2 = l_zero_2.Y;
                    if v74 then
                        return;
                    else
                        local v248 = v245.Position - l_zero_1;
                        local v249 = Vector2.new(-v248.X, v248.Y) * 1;
                        l_X_2 = l_X_2 + v249.X;
                        l_Y_2 = l_Y_2 + v249.Y;
                        l_zero_1 = v245.Position;
                        l_zero_2 = Vector2.new(l_X_2, (math.clamp(l_Y_2, -80, 80)));
                        return;
                    end;
                end;
            end);
            return;
        end;
    end));
    v66:GiveTask(l_DragInputButton_0.InputEnded:Connect(function(v250) --[[ Line: 632 ]]
        -- upvalues: v74 (ref), v75 (ref), v76 (ref), v77 (ref)
        if v74 then
            return;
        elseif not table.find({
            "MouseButton1", 
            "Touch"
        }, v250.UserInputType.Name) then
            return;
        else
            v75 = false;
            v76 = tick();
            if v77 then
                v77:Disconnect();
                v77 = nil;
            end;
            return;
        end;
    end));
    v66:GiveTask(l_DragInputButton_0.InputChanged:Connect(function(v251) --[[ Line: 641 ]]
        -- upvalues: v243 (copy), v25 (ref)
        if v251.UserInputType == Enum.UserInputType.MouseWheel then
            if v251.Position.Z > 0 then
                v243(-v25.Dragonpedia.FoVChangePerClick);
                return;
            elseif v251.Position.Z < 0 then
                v243(v25.Dragonpedia.FoVChangePerClick);
            end;
        end;
    end));
    local v252 = v17.new();
    v66:GiveTask(v252);
    v66:GiveTask(l_DragInputButton_0.SelectionGained:Connect(function() --[[ Line: 654 ]]
        -- upvalues: v74 (ref), v252 (copy), l_UserInputService_0 (ref), l_zero_0 (ref), v76 (ref)
        v74 = true;
        v252:DoCleaning();
        v252:GiveTask(l_UserInputService_0.InputChanged:Connect(function(v253) --[[ Line: 657 ]]
            -- upvalues: l_zero_0 (ref), v76 (ref)
            if v253.UserInputType == Enum.UserInputType.Gamepad1 and v253.KeyCode == Enum.KeyCode.Thumbstick2 then
                l_zero_0 = v253.Position;
                if l_zero_0.Magnitude < 0.075 then
                    v76 = tick();
                end;
            end;
        end));
    end));
    v66:GiveTask(l_DragInputButton_0.SelectionLost:Connect(function() --[[ Line: 667 ]]
        -- upvalues: v74 (ref), l_zero_0 (ref), v252 (copy)
        v74 = false;
        l_zero_0 = Vector2.zero;
        v252:DoCleaning();
    end));
end;
local function v257() --[[ Line: 675 ]] --[[ Name: destroyStatButtons ]]
    -- upvalues: v67 (ref)
    for _, v256 in ipairs(v67) do
        v256:Destroy();
    end;
    v67 = {};
end;
local function v262() --[[ Line: 683 ]] --[[ Name: createStatButtons ]]
    -- upvalues: v257 (copy), v26 (copy), l_SelectedPanel_1 (copy), v7 (copy), v21 (copy), l_MaxLevelSimulator_0 (copy), v62 (ref), v67 (ref)
    v257();
    for _, v259 in pairs(v26) do
        local l_FirstChild_0 = l_SelectedPanel_1.Stats:FindFirstChild(v259);
        if l_FirstChild_0 then
            local v261 = v7.new(l_FirstChild_0);
            v21.AddToolTip(v261, {
                Type = "DragonStat", 
                SubType = v259 .. "Stat", 
                Get = function() --[[ Line: 697 ]] --[[ Name: Get ]]
                    -- upvalues: l_MaxLevelSimulator_0 (ref), v62 (ref)
                    return l_MaxLevelSimulator_0, v62.Dragon;
                end
            });
            table.insert(v67, v261);
        end;
    end;
end;
local function _() --[[ Line: 706 ]] --[[ Name: viewDragon ]]
    -- upvalues: v257 (copy), v254 (copy), v9 (copy), v62 (ref), l_ViewFrame_0 (copy)
    v257();
    v254();
    local v263 = v9.GetDisplayName(v62.Dragon.Name, v62.Dragon);
    l_ViewFrame_0.InnerFrame.HeaderLabel.NameLabel.Text = v263;
    l_ViewFrame_0.InnerFrame.HeaderLabel.NameLabel.UpperLabel.Text = v263;
    l_ViewFrame_0.Visible = true;
end;
local function _() --[[ Line: 719 ]] --[[ Name: stopViewDragon ]]
    -- upvalues: v262 (copy), l_ViewFrame_0 (copy), v66 (copy)
    v262();
    l_ViewFrame_0.Visible = false;
    v66:DoCleaning();
end;
local function _() --[[ Line: 726 ]] --[[ Name: resetInputTextBox ]]
    -- upvalues: l_SearchTextBox_0 (copy)
    l_SearchTextBox_0.Text = "";
end;
local function v270(v267) --[[ Line: 731 ]] --[[ Name: setSelectedSort ]]
    -- upvalues: v65 (ref), v190 (copy), l_SearchTextBox_0 (copy), v25 (copy)
    v65 = v267;
    v190[v65].Set();
    for _, v269 in pairs(l_SearchTextBox_0.SortingButtons:GetChildren()) do
        if v269:IsA("ImageButton") then
            v269:SetAttribute(v25.TabSelectedAttribute, v269.Name == v65);
        end;
    end;
end;
local function v274() --[[ Line: 746 ]] --[[ Name: updateSearchFilter ]]
    -- upvalues: l_SearchTextBox_0 (copy), v64 (copy)
    local v271 = l_SearchTextBox_0.Text:lower();
    for _, v273 in v64 do
        v273.Button.Visible = v273:_getVisibility() and (string.find(v273.Button.Name:lower(), v271) or string.find(v273.Button.OriginsLabel.Text:lower(), v271));
    end;
end;
local function v276() --[[ Line: 755 ]] --[[ Name: updateSelectedPanel ]]
    -- upvalues: v62 (ref), l_SelectedPanel_1 (copy), v9 (copy), v22 (copy), v14 (copy), l_MaxLevelSimulator_0 (copy), v27 (copy), v20 (copy)
    if not v62 then
        return;
    else
        l_SelectedPanel_1.DragonNameLabel.Text = v9.GetDisplayName(v62.Dragon.Name, v62.Dragon);
        l_SelectedPanel_1.DragonNameLabel.UpperLabel.Text = l_SelectedPanel_1.DragonNameLabel.Text;
        l_SelectedPanel_1.DragonNameLabel.UpperLabel.TextColor3 = v62.Dragon.Rarity.TextColor;
        l_SelectedPanel_1.DragonNameLabel.UpperLabel.TextStrokeColor3 = v62.Dragon.Rarity.TextStrokeColor;
        l_SelectedPanel_1.OriginLabel.Text = v62.Dragon.SourceDisplay or v62.Dragon.Source;
        l_SelectedPanel_1.OriginLabel.UpperLabel.Text = l_SelectedPanel_1.OriginLabel.Text;
        local v275 = v22.ShouldSpeciesUseLegacyModel(v62.Dragon) and v62.Dragon.LegacyImage or v62.Dragon.Image;
        l_SelectedPanel_1.DragonLabel.DragonImageLabel.Image = "rbxthumb://type=Asset&id=" .. v275 .. "&w=150&h=150";
        l_SelectedPanel_1.DescriptionScrollingFrame.CanvasPosition = Vector2.zero;
        l_SelectedPanel_1.DescriptionScrollingFrame.DescriptionLabel.Text = v62.Dragon.Description;
        l_SelectedPanel_1.Stats.Attack.Label.Text = v14.FormatStatValue("BreathDamage", v14.GetStat(l_MaxLevelSimulator_0, v62.Dragon, "BreathDamage"));
        l_SelectedPanel_1.Stats.Health.Label.Text = v14.FormatStatValue("Health", v14.GetStat(l_MaxLevelSimulator_0, v62.Dragon, "Health"));
        if v14.GetStatFromName("FlySpeed").CanShow(v62.Dragon) then
            l_SelectedPanel_1.Stats.Speed.Label.Text = v14.FormatStatValue("FlySpeed", v14.GetStat(l_MaxLevelSimulator_0, v62.Dragon, "FlySpeed"));
        else
            l_SelectedPanel_1.Stats.Speed.Label.Text = v14.FormatStatValue("WalkSpeed", v14.GetStat(l_MaxLevelSimulator_0, v62.Dragon, "WalkSpeed"));
        end;
        if v62.Dragon.BreedingUnlockable then
            if v22.HasUnlockedBreedingForSpecies(v27, v62.Dragon.Name) then
                l_SelectedPanel_1.Stats.Breed.Label.Text = "Unlocked";
                return;
            else
                l_SelectedPanel_1.Stats.Breed.Label.Text = "Unlockable";
                return;
            end;
        elseif v62.Dragon.CantBreed then
            l_SelectedPanel_1.Stats.Breed.Label.Text = "Can't Breed";
            return;
        else
            l_SelectedPanel_1.Stats.Breed.Label.Text = v20.FormatDay(v14.GetStat(l_MaxLevelSimulator_0, v62.Dragon, "BreedTime"));
            return;
        end;
    end;
end;
local function v283() --[[ Line: 815 ]] --[[ Name: updateAmountDiscoveredLabel ]]
    -- upvalues: v27 (copy), v22 (copy), l_AmountDiscoveredLabel_0 (copy)
    if not v27.PlayerData:FindFirstChild("Dragonpedia") then
        return;
    else
        local v277 = 0;
        for _, v279 in ipairs(v27.PlayerData.Dragonpedia:GetChildren()) do
            local v280 = v22.GetSpeciesFromName(v279.Name);
            if v280 and not v280.DoesNotCountForTitles then
                v277 = v277 + 1;
            end;
        end;
        for _, v282 in ipairs(v27.PlayerData.AuctionAcquiredDragonSpecies:GetChildren()) do
            if not v27.PlayerData.Dragonpedia:FindFirstChild(v282.Name) then
                v277 = v277 + 1;
            end;
        end;
        l_AmountDiscoveredLabel_0.Text = v277 .. "/" .. v22.TotalDragonpediaEntries .. " Discovered";
        return;
    end;
end;
local function v284() --[[ Line: 843 ]] --[[ Name: updateDescriptionScrollingFrame ]]
    -- upvalues: l_SelectedPanel_1 (copy)
    l_SelectedPanel_1.DescriptionScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, l_SelectedPanel_1.DescriptionScrollingFrame.DescriptionLabel.TextBounds.Y);
end;
local function v292() --[[ Line: 849 ]] --[[ Name: setupDragonsTab ]]
    -- upvalues: v64 (copy), v23 (copy), v10 (copy), v27 (copy), v62 (ref), v63 (ref), v276 (copy), v44 (copy), l_ScrollingFrame_1 (copy), v61 (copy), l_SelectedPanel_1 (copy), v284 (copy), v270 (copy), v65 (ref), v274 (copy), v8 (copy), l_InspectButton_0 (copy), v257 (copy), v254 (copy), v9 (copy), l_ViewFrame_0 (copy), l_CancelButton_0 (copy), v262 (copy), v66 (copy), l_SearchTextBox_0 (copy), v283 (copy)
    if #v64 > 0 then
        return;
    else
        for v285, v286 in pairs(v23) do
            if v286.DisplayInDragonpedia and v286.DisplayInDragonpedia == v285 then
                local v288 = v10.new({
                    Dragon = v286, 
                    PlayerWrapper = v27, 
                    OnSelectCallback = function(v287) --[[ Line: 864 ]] --[[ Name: OnSelectCallback ]]
                        -- upvalues: v62 (ref), v63 (ref), v276 (ref)
                        if v62 then
                            if v62 == v287 then
                                warn("I'm already selected");
                                return;
                            else
                                v62:Deselect();
                                v62 = nil;
                            end;
                        end;
                        v287:Select();
                        v62 = v287;
                        v63 = v287.Dragon.Name;
                        v276();
                    end
                }, v44);
                table.insert(v64, v288);
                if v63 and v63 == v286.Name then
                    v288:Select();
                end;
                v288.Button.Parent = l_ScrollingFrame_1;
                v61:GiveTask(v288);
            end;
        end;
        v61:GiveTask(function() --[[ Line: 893 ]]
            -- upvalues: v62 (ref), v64 (ref)
            v62 = nil;
            table.clear(v64);
        end);
        v61:GiveTask(l_SelectedPanel_1.DescriptionScrollingFrame.DescriptionLabel:GetPropertyChangedSignal("TextBounds"):Connect(v284));
        v270(v65);
        v274();
        if not v62 then
            table.sort(v64, function(v289, v290) --[[ Line: 909 ]]
                return v289.Button.LayoutOrder < v290.Button.LayoutOrder;
            end);
            v64[1]:Select();
        end;
        v61:GiveTask(v8.new(l_InspectButton_0));
        v8:RegisterClick(l_InspectButton_0, function() --[[ Line: 917 ]]
            -- upvalues: v257 (ref), v254 (ref), v9 (ref), v62 (ref), l_ViewFrame_0 (ref)
            v257();
            v254();
            local v291 = v9.GetDisplayName(v62.Dragon.Name, v62.Dragon);
            l_ViewFrame_0.InnerFrame.HeaderLabel.NameLabel.Text = v291;
            l_ViewFrame_0.InnerFrame.HeaderLabel.NameLabel.UpperLabel.Text = v291;
            l_ViewFrame_0.Visible = true;
        end);
        v61:GiveTask(v8.new(l_CancelButton_0));
        v8:RegisterClick(l_CancelButton_0, function() --[[ Line: 922 ]]
            -- upvalues: v262 (ref), l_ViewFrame_0 (ref), v66 (ref)
            v262();
            l_ViewFrame_0.Visible = false;
            v66:DoCleaning();
        end);
        v61:GiveTask(l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v274));
        v61:GiveTask(v27.PlayerData.Dragonpedia.ChildAdded:Connect(v283));
        v61:GiveTask(v27.PlayerData.Dragonpedia.ChildRemoved:Connect(v283));
        v61:GiveTask(v27.PlayerData.AuctionAcquiredDragonSpecies.ChildAdded:Connect(v283));
        v61:GiveTask(v27.PlayerData.AuctionAcquiredDragonSpecies.ChildRemoved:Connect(v283));
        v283();
        v262();
        v61:GiveTask(v257);
        return;
    end;
end;
local function _(v293, v294) --[[ Line: 943 ]] --[[ Name: getRandomMessage ]]
    local v295 = 0;
    for v296 = 1, #v294 do
        v295 = v295 + string.byte(v294, v296);
    end;
    return v293[v295 % #v293 + 1];
end;
local function _() --[[ Line: 955 ]] --[[ Name: updateHintButtonState ]]
    -- upvalues: v72 (ref), v71 (ref), l_HintButton_0 (copy)
    if not v72 then
        return;
    elseif not v71 then
        l_HintButton_0.Visible = false;
        return;
    else
        local v298 = v71:_isUnlocked();
        l_HintButton_0.Visible = v71:_isAvailable() and not v298;
        return;
    end;
end;
local function v320() --[[ Line: 975 ]] --[[ Name: updateSelectedLorePanel ]]
    -- upvalues: v71 (ref), v72 (ref), l_HintButton_0 (copy), v69 (copy), l_SelectedPanel_0 (copy), v28 (copy)
    if not v71 then
        if not v72 then
            return;
        elseif not v71 then
            l_HintButton_0.Visible = false;
            return;
        else
            local v300 = v71:_isUnlocked();
            l_HintButton_0.Visible = v71:_isAvailable() and not v300;
            return;
        end;
    else
        local l_StoneData_0 = v71.StoneData;
        local v302 = v71:_isUnlocked();
        local v303 = v71:_isAvailable();
        v69:DoCleaning();
        local l_LeftBG_0 = l_SelectedPanel_0.LeftBG;
        local l_RightBG_0 = l_SelectedPanel_0.RightBG;
        local v306 = if not v303 then l_StoneData_0.Side else "Left";
        local v307 = nil;
        local v308 = nil;
        if v306 == "Right" then
            v307 = l_RightBG_0;
            v308 = l_LeftBG_0;
        else
            v307 = l_LeftBG_0;
            v308 = l_RightBG_0;
        end;
        for _, v310 in {
            l_LeftBG_0, 
            l_RightBG_0
        } do
            for _, v312 in v310:GetChildren() do
                if v312:IsA("GuiObject") then
                    if v310 == v308 then
                        local v313 = false;
                        if v312.Name == "ImageLabel" then
                            v313 = not (v303 and not v302);
                        end;
                        v312.Visible = v313;
                    else
                        v312.Visible = v312.Name ~= "ImageLabel";
                    end;
                end;
            end;
        end;
        if v302 then
            v307.TitleLabel.Text = l_StoneData_0.Name;
            v307.DescriptionLabel.Text = l_StoneData_0.LoreText;
            if l_StoneData_0.Image and l_StoneData_0.Image ~= "" and l_StoneData_0.Image ~= "rbxassetid://" then
                v308.ImageLabel.Image = l_StoneData_0.Image;
            end;
        elseif v303 then
            v307.TitleLabel.Text = "???";
            local l_DescriptionLabel_0 = v307.DescriptionLabel;
            local l_Available_0 = v28.UIMessages.Available;
            local l_Id_0 = l_StoneData_0.Id;
            local v317 = 0;
            for v318 = 1, #l_Id_0 do
                v317 = v317 + string.byte(l_Id_0, v318);
            end;
            l_DescriptionLabel_0.Text = l_Available_0[v317 % #l_Available_0 + 1];
        end;
        if not v72 then
            return;
        elseif not v71 then
            l_HintButton_0.Visible = false;
            return;
        else
            local v319 = v71:_isUnlocked();
            l_HintButton_0.Visible = v71:_isAvailable() and not v319;
            return;
        end;
    end;
end;
local function v321() --[[ Line: 1030 ]] --[[ Name: displayAllLore ]]
    -- upvalues: v68 (copy), v69 (copy), v70 (copy), v71 (ref), v16 (copy), v321 (copy), v72 (ref), l_HintButton_0 (copy), v28 (copy), v24 (copy), v40 (copy), l_ScrollingFrame_0 (copy), v5 (copy), v37 (copy), v320 (copy)
    v68:DoCleaning();
    v69:DoCleaning();
    table.clear(v70);
    v71 = nil;
    v68:GiveTask(v16.WeeklyTimer.SeedChanged:Connect(v321));
    if v72 then
        if not v71 then
            l_HintButton_0.Visible = false;
        else
            local v322 = v71:_isUnlocked();
            l_HintButton_0.Visible = v71:_isAvailable() and not v322;
        end;
    end;
    local v323 = v16.GetCurrentContentWeek();
    local v324 = v16.GetAvailableStones(v323);
    local v325 = {};
    for _, v327 in v324 do
        v325[v327] = true;
    end;
    local v328 = {};
    for _, v330 in v28.Stones do
        if v325[v330.Id] then
            local l_WorldName_0 = v330.WorldName;
            if not v328[l_WorldName_0] then
                v328[l_WorldName_0] = {};
            end;
            table.insert(v328[l_WorldName_0], v330);
        end;
    end;
    local v332 = {};
    for v333 in v328 do
        if v24[v333] then
            table.insert(v332, v333);
        else
            warn((("LoreStones: Unknown world name '%*' found in stone data"):format(v333)));
        end;
    end;
    table.sort(v332, function(v334, v335) --[[ Line: 1075 ]]
        -- upvalues: v24 (ref)
        return (v24[v334].Index or 999) < (v24[v335].Index or 999);
    end);
    for _, v337 in v332 do
        local v338 = v40:Clone();
        v338.Visible = true;
        v338.Name = v337 .. "Header";
        v338.TitleLabel.Text = v24[v337].DisplayName or v337;
        v338.ImageLabel.Image = v24[v337].WorldIcon;
        v338.Parent = l_ScrollingFrame_0;
        v68:GiveTask(v338);
        local v339 = v328[v337];
        table.sort(v339, function(v340, v341) --[[ Line: 1093 ]]
            return v340.Id < v341.Id;
        end);
        for _, v343 in v339 do
            local v345 = v5.new(v343, v37, function(v344) --[[ Line: 1098 ]]
                -- upvalues: v71 (ref), v320 (ref)
                if v71 then
                    if v71 == v344 then
                        return;
                    else
                        v71:Deselect();
                        v71 = nil;
                    end;
                end;
                v344:Select();
                v71 = v344;
                v320();
            end);
            v345.Button.Parent = l_ScrollingFrame_0;
            table.insert(v70, v345);
            v68:GiveTask(v345);
        end;
    end;
    if #v70 > 0 then
        v70[1]:Select();
    end;
    v68:GiveTask(function() --[[ Line: 1128 ]]
        -- upvalues: v70 (ref), v71 (ref), v69 (ref), v72 (ref), l_HintButton_0 (ref)
        table.clear(v70);
        v71 = nil;
        v69:DoCleaning();
        if not v72 then
            return;
        elseif not v71 then
            l_HintButton_0.Visible = false;
            return;
        else
            local v346 = v71:_isUnlocked();
            l_HintButton_0.Visible = v71:_isAvailable() and not v346;
            return;
        end;
    end);
end;
local function v350() --[[ Line: 1137 ]] --[[ Name: setupLoreStonesTab ]]
    -- upvalues: l_Frame_0 (copy), v68 (copy), v69 (copy), v321 (copy), v72 (ref), v7 (copy), l_HintButton_0 (copy), v61 (copy), v21 (copy), v71 (ref)
    if l_Frame_0 then
        l_Frame_0.Visible = true;
    end;
    v68:DoCleaning();
    v69:DoCleaning();
    v321();
    v72 = v7.new(l_HintButton_0);
    v61:GiveTask(v72);
    v21.AddToolTip(v72, {
        Type = "Description", 
        Get = function() --[[ Line: 1152 ]] --[[ Name: Get ]]
            -- upvalues: v71 (ref)
            local l_StoneData_1 = v71.StoneData;
            local v348 = v71:_isUnlocked();
            local v349 = v71:_isAvailable();
            return (not not v348 or v349) and l_StoneData_1.LocationHint or "Hints will be available when this stone is released";
        end
    });
    v61:GiveTask(function() --[[ Line: 1162 ]]
        -- upvalues: v68 (ref), v69 (ref)
        v68:DoCleaning();
        v69:DoCleaning();
    end);
end;
v191.Dragons = v292;
v191.LoreStones = v350;
v0.OpenToSpecificStone = function(v351) --[[ Line: 1173 ]] --[[ Name: OpenToSpecificStone ]]
    -- upvalues: v15 (copy), v28 (copy), v11 (copy), l_ContainerFrame_0 (copy)
    v15.Debug((("Opening to specific stone: %*"):format(v351)));
    if not v28.Stones[v351] then
        v15.Warn((("Stone data not found for ID: %*"):format(v351)));
        return;
    else
        v11.OpenMainFrame(l_ContainerFrame_0, {
            CallbackArgs = {
                "Lorestones", 
                v351
            }
        });
        return;
    end;
end;
v0.SonarStart = function() --[[ Line: 1189 ]] --[[ Name: SonarStart ]]
    -- upvalues: v27 (copy), v61 (copy), v190 (copy), l_SortingButtons_0 (copy), v8 (copy), v65 (ref), v270 (copy), l_Pedestal_0 (copy), l_ScrollingFrame_1 (copy), l_ScrollingFrame_0 (copy), l_ContainerFrame_0 (copy), v11 (copy), v262 (copy), l_ViewFrame_0 (copy), v66 (copy), v195 (copy), v19 (copy), l_DragonsFrame_0 (copy), l_LoreStonesFrame_0 (copy), v28 (copy), v70 (copy), v71 (ref), l_SearchTextBox_0 (copy), l_CenterFrame_0 (copy), l_CenterFrame_1 (copy), v7 (copy)
    v27.Maid:GiveTask(v61);
    for v352 in v190 do
        local l_l_SortingButtons_0_FirstChild_0 = l_SortingButtons_0:FindFirstChild(v352);
        assert(l_l_SortingButtons_0_FirstChild_0, "SortButton not found");
        v8.new(l_l_SortingButtons_0_FirstChild_0);
        v8:RegisterClick(l_l_SortingButtons_0_FirstChild_0, function() --[[ Line: 1198 ]]
            -- upvalues: v65 (ref), l_l_SortingButtons_0_FirstChild_0 (copy), v270 (ref)
            if v65 == l_l_SortingButtons_0_FirstChild_0.Name then
                return;
            else
                v270(l_l_SortingButtons_0_FirstChild_0.Name);
                return;
            end;
        end);
    end;
    l_Pedestal_0.Parent = nil;
    for _, v355 in l_ScrollingFrame_1:GetChildren() do
        if v355.ClassName == "ImageButton" then
            v355:Destroy();
        end;
    end;
    for _, v357 in l_ScrollingFrame_0:GetChildren() do
        if v357.ClassName == "ImageButton" then
            v357:Destroy();
        end;
    end;
    v8.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v8:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 1225 ]]
        -- upvalues: v11 (ref), l_ContainerFrame_0 (ref)
        v11.CloseMainFrame(l_ContainerFrame_0);
    end);
    v11.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        OpenPosition = UDim2.new(0.5, 0, 0.535, 0), 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v11.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v358, v359) --[[ Line: 1235 ]]
        -- upvalues: v262 (ref), l_ViewFrame_0 (ref), v66 (ref), v11 (ref), l_ContainerFrame_0 (ref), v195 (ref), v19 (ref), l_DragonsFrame_0 (ref), l_LoreStonesFrame_0 (ref), v28 (ref), v70 (ref), v71 (ref)
        v262();
        l_ViewFrame_0.Visible = false;
        v66:DoCleaning();
        v11.LoadContents(l_ContainerFrame_0, function() --[[ Line: 1238 ]]
            -- upvalues: v195 (ref)
            v195();
        end);
        if v358 ~= "Lorestones" or not v359 then
            v19.OpenTab(l_DragonsFrame_0);
            return;
        else
            v19.OpenTab(l_LoreStonesFrame_0);
            if not v28.Stones[v359] then
                return;
            else
                local function v362() --[[ Line: 1258 ]] --[[ Name: selectStone ]]
                    -- upvalues: v70 (ref), v359 (copy), v71 (ref)
                    for _, v361 in v70 do
                        if v361.StoneData and v361.StoneData.Id == v359 then
                            if v71 then
                                v71:Deselect();
                            end;
                            v361:Select();
                            return;
                        end;
                    end;
                end;
                if #v70 > 0 then
                    v362();
                    return;
                else
                    task.wait(0.1);
                    v362();
                    return;
                end;
            end;
        end;
    end);
    v11.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 1285 ]]
        -- upvalues: l_SearchTextBox_0 (ref), v262 (ref), l_ViewFrame_0 (ref), v66 (ref), v61 (ref), v19 (ref), l_ContainerFrame_0 (ref)
        l_SearchTextBox_0.Text = "";
        v262();
        l_ViewFrame_0.Visible = false;
        v66:DoCleaning();
        v61:DoCleaning();
        v19.CloseAllTabs(l_ContainerFrame_0);
    end);
    for _, v364 in {
        l_CenterFrame_0, 
        l_CenterFrame_1
    } do
        v7.new(v364:FindFirstChild("DragonpediaButton", true));
        v7:RegisterClick(v364:FindFirstChild("DragonpediaButton", true), function() --[[ Line: 1294 ]]
            -- upvalues: v11 (ref), l_ContainerFrame_0 (ref)
            if v11.IsFrameOpen(l_ContainerFrame_0) then
                return;
            else
                v11.OpenMainFrame(l_ContainerFrame_0);
                return;
            end;
        end);
    end;
    v270("Species");
end;
return v0;