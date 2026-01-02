local v0 = {};
local l_AvatarEditorService_0 = game:GetService("AvatarEditorService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("Button3D");
local v8 = l_Sonar_0("DisplayUtils");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("GuiManager");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("InteractZoneClass");
local v13 = l_Sonar_0("Maid");
local v14 = l_Sonar_0("SpinningLabelGui");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("ToolTipClient");
local v17 = l_Sonar_0("WorldService");
local v18 = l_Sonar_0("DragonService");
local v19 = l_Sonar_0("Constants");
local l_PreviewRotationSpeed_0 = v19.UGCShop.PreviewRotationSpeed;
local v21 = v9.GetItemFromName(v19.UGCShop.StampsReward);
local v22 = l_Sonar_0("PlayerWrapper").GetClient();
local v23 = v11.GetPlayerGui();
local l_ContainerFrame_0 = v23:WaitForChild("UGCShopGui"):WaitForChild("ContainerFrame");
local l_SortingButtons_0 = l_ContainerFrame_0:WaitForChild("OverviewMenu"):WaitForChild("SortingButtons");
local l_SearchTextBox_0 = l_SortingButtons_0:WaitForChild("SearchBar").SearchTextBox;
local l_ScrollingFrame_0 = l_ContainerFrame_0:WaitForChild("OverviewMenu"):WaitForChild("ContentFrame"):WaitForChild("ScrollingFrame");
local l_Default_0 = l_ScrollingFrame_0:WaitForChild("Default");
local l_PreviewFrame_0 = l_ContainerFrame_0:WaitForChild("OverviewMenu"):WaitForChild("PreviewFrame");
local l_ViewportFrame_0 = l_PreviewFrame_0:WaitForChild("ViewportFrame");
local l_HideAccessoriesButton_0 = l_PreviewFrame_0:WaitForChild("HideAccessoriesButton");
local l_AppearanecFailedToLoadLabel_0 = l_PreviewFrame_0:WaitForChild("AppearanecFailedToLoadLabel");
local l_StampsProgressFrame_0 = l_ContainerFrame_0:WaitForChild("OverviewMenu"):WaitForChild("StampsProgressFrame");
local l_ClaimButton_0 = l_StampsProgressFrame_0:WaitForChild("ClaimButton");
local l_RaysLabel_0 = l_ClaimButton_0:WaitForChild("RaysLabel");
local l_HUDGui_0 = v23.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local v39 = v13.new();
local v40 = v13.new();
local v41 = {};
local v42 = "Head";
local v43 = v13.new();
local v44 = nil;
local v45 = false;
local l_zero_0 = Vector2.zero;
local l_zero_1 = Vector2.zero;
local l_zero_2 = Vector2.zero;
local v49 = false;
local v50 = false;
local v51 = nil;
local l_zero_3 = Vector2.zero;
local v53 = 0;
local v54 = nil;
local v55 = nil;
local v56 = nil;
local v88 = {
    Dragon = function(_) --[[ Line: 85 ]] --[[ Name: Dragon ]]
        -- upvalues: v41 (ref), v18 (copy), v8 (copy)
        local v58 = {};
        local v59 = {};
        for _, v61 in ipairs(v41) do
            local v62 = "ZZZ";
            if v61.Item.AffectedDragons and v61.Item.AffectedDragons[1] then
                local v63 = v18.GetSpeciesFromName(v61.Item.AffectedDragons[1]);
                if v63 then
                    v62 = v8.GetDisplayName(v61.Item.AffectedDragons[1], v63);
                end;
            end;
            if not v59[v62] then
                v59[v62] = {};
                table.insert(v58, v62);
            end;
            table.insert(v59[v62], v61);
        end;
        table.sort(v58, function(v64, v65) --[[ Line: 109 ]]
            return v64:lower() < v65:lower();
        end);
        for _, v67 in pairs(v59) do
            table.sort(v67, function(v68, v69) --[[ Line: 115 ]]
                return v68.Item.ItemDetails.Name:lower() < v69.Item.ItemDetails.Name:lower();
            end);
        end;
        for v70, v71 in ipairs(v58) do
            for v72, v73 in ipairs(v59[v71]) do
                v73.ItemFrame.LayoutOrder = v70 * 1000 + v72;
            end;
        end;
    end, 
    AccessoryType = function(v74) --[[ Line: 127 ]] --[[ Name: AccessoryType ]]
        -- upvalues: v41 (ref), v19 (copy)
        local v75 = {};
        for _, v77 in ipairs(v41) do
            local l_Category_0 = v77.Item.Category;
            if not v75[l_Category_0] then
                v75[l_Category_0] = {};
            end;
            table.insert(v75[l_Category_0], v77);
        end;
        for _, v80 in pairs(v75) do
            table.sort(v80, function(v81, v82) --[[ Line: 142 ]]
                return v81.Item.ItemDetails.Name:lower() < v82.Item.ItemDetails.Name:lower();
            end);
        end;
        for v83, v84 in pairs(v75) do
            local v85 = v19.UGCShop.AccessoryCategories[v83].LayoutOrder * 500;
            if v83 == v74 then
                v85 = -5000;
            end;
            for v86, v87 in ipairs(v84) do
                v87.ItemFrame.LayoutOrder = v85 + v86;
            end;
        end;
    end
};
local function v89() --[[ Line: 162 ]] --[[ Name: updateStampsDisplayFrame ]]
    -- upvalues: l_StampsProgressFrame_0 (copy), v22 (copy), v19 (copy)
    l_StampsProgressFrame_0.PointsLabel.AmountLabel.Text = v22.UGCStampsValue.Value .. "/" .. v19.UGCShop.StampsForReward;
    l_StampsProgressFrame_0.BarLabel.MoverLabel.Size = UDim2.fromScale(math.clamp(v22.UGCStampsValue.Value / v19.UGCShop.StampsForReward, 0, 1), 1);
end;
local function v93() --[[ Line: 171 ]] --[[ Name: createAvatarPreview ]]
    -- upvalues: v54 (ref), v23 (copy), v55 (ref), v56 (ref), l_AppearanecFailedToLoadLabel_0 (copy)
    if v54 then
        return;
    else
        v54 = v23:WaitForChild("UGCShopAvatarPreview", 9000000000);
        v55 = v54:WaitForChild("Humanoid");
        local l_Animator_0 = v55:WaitForChild("Animator");
        local l_Animation_0 = Instance.new("Animation");
        l_Animation_0.AnimationId = "http://www.roblox.com/asset/?id=507766388";
        l_Animation_0.Parent = l_Animator_0;
        v56 = l_Animator_0:LoadAnimation(l_Animation_0);
        v55.AttributeChanged:Connect(function(v92) --[[ Line: 183 ]]
            -- upvalues: l_AppearanecFailedToLoadLabel_0 (ref), v55 (ref)
            if v92 ~= "AppearanceApplied" then
                return;
            else
                l_AppearanecFailedToLoadLabel_0.Visible = not v55:GetAttribute("AppearanceApplied");
                return;
            end;
        end);
        return;
    end;
end;
local function v101(v94) --[[ Line: 192 ]] --[[ Name: positionAccessory ]]
    -- upvalues: v54 (ref)
    local v95 = nil;
    local v96 = nil;
    for _, v98 in ipairs(v94:GetChildren()) do
        if v98:IsA("BasePart") then
            v96 = v98:FindFirstChildOfClass("Attachment");
            if v96 then
                v95 = v98;
            end;
        end;
    end;
    if not v95 or not v96 then
        return;
    else
        local l_v54_FirstChild_0 = v54:FindFirstChild(v96.Name, true);
        if not l_v54_FirstChild_0 then
            return;
        else
            local l_RigidConstraint_0 = Instance.new("RigidConstraint");
            l_RigidConstraint_0.Parent = l_v54_FirstChild_0;
            l_RigidConstraint_0.Attachment0 = v96;
            l_RigidConstraint_0.Attachment1 = l_v54_FirstChild_0;
            return;
        end;
    end;
end;
local function v102() --[[ Line: 222 ]] --[[ Name: destroyPreviewedAccessory ]]
    -- upvalues: v44 (ref)
    if v44 then
        v44:Destroy();
        v44 = nil;
    end;
end;
local function _(v103) --[[ Line: 230 ]] --[[ Name: previewAccessory ]]
    -- upvalues: v44 (ref), v54 (ref), v101 (copy)
    if v44 then
        v44:Destroy();
        v44 = nil;
    end;
    v44 = v103:Clone();
    v44.Parent = v54;
    v101(v44);
end;
local function v106() --[[ Line: 238 ]] --[[ Name: updatePreviewCamera ]]
    -- upvalues: l_ViewportFrame_0 (copy), v54 (ref), l_zero_1 (ref), v53 (ref)
    local l_CurrentCamera_0 = l_ViewportFrame_0.CurrentCamera;
    if not l_CurrentCamera_0 then
        return;
    else
        l_CurrentCamera_0.CFrame = v54.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(l_zero_1.X), 0) * CFrame.Angles(math.rad(l_zero_1.Y), 0, 0) * CFrame.new(0, 0, v53 + -6.5) * CFrame.Angles(0, -3.141592653589793, 0);
        return;
    end;
end;
local function _() --[[ Line: 253 ]] --[[ Name: createPreviewCamera ]]
    -- upvalues: l_ViewportFrame_0 (copy), v106 (copy), v43 (copy)
    local l_Camera_0 = Instance.new("Camera");
    l_Camera_0.Parent = l_ViewportFrame_0;
    l_ViewportFrame_0.CurrentCamera = l_Camera_0;
    v106();
    v43:GiveTask(l_Camera_0);
end;
local function v113(v109) --[[ Line: 264 ]] --[[ Name: setAvatarPreviewAccessoriesHidden ]]
    -- upvalues: v45 (ref), v54 (ref), v44 (ref)
    if v45 == v109 then
        print("noo");
        return;
    else
        v45 = v109;
        for _, v111 in ipairs(v54:GetChildren()) do
            if v111.ClassName == "Accessory" and (not v44 or v111 ~= v44) then
                local l_BasePart_0 = v111:FindFirstChildWhichIsA("BasePart");
                if l_BasePart_0 then
                    l_BasePart_0.Transparency = v45 and 1 or 0;
                end;
            end;
        end;
        return;
    end;
end;
local function v114() --[[ Line: 287 ]] --[[ Name: stopRotatingAvatarPreview ]]
    -- upvalues: v51 (ref)
    if v51 then
        v51:Disconnect();
        v51 = nil;
    end;
end;
local _ = function() --[[ Line: 295 ]] --[[ Name: startRotatingAvatarPreview ]]
    -- upvalues: v51 (ref), l_UserInputService_0 (copy), l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (copy)
    if v51 then
        v51:Disconnect();
        v51 = nil;
    end;
    v51 = l_UserInputService_0.InputChanged:Connect(function(v115, _) --[[ Line: 298 ]]
        -- upvalues: l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (ref)
        if v115.UserInputType == Enum.UserInputType.Gamepad1 and v115.KeyCode == Enum.KeyCode.Thumbstick2 then
            l_zero_2 = v115.Position;
            return;
        else
            local l_X_0 = l_zero_0.X;
            local l_Y_0 = l_zero_0.Y;
            if not v49 then
                local v119 = v115.Position - l_zero_3;
                local v120 = Vector2.new(-v119.X, v119.Y) * l_PreviewRotationSpeed_0;
                l_X_0 = l_X_0 + v120.X;
                l_Y_0 = l_Y_0 + v120.Y;
                l_zero_3 = v115.Position;
            end;
            l_zero_0 = Vector2.new(l_X_0, (math.clamp(l_Y_0, -80, 80)));
            return;
        end;
    end);
end;
local _ = function(v122) --[[ Line: 321 ]] --[[ Name: setDragging ]]
    -- upvalues: v50 (ref), v51 (ref), l_UserInputService_0 (copy), l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (copy)
    v50 = v122;
    if v122 then
        if v51 then
            v51:Disconnect();
            v51 = nil;
        end;
        v51 = l_UserInputService_0.InputChanged:Connect(function(v123, _) --[[ Line: 298 ]]
            -- upvalues: l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (ref)
            if v123.UserInputType == Enum.UserInputType.Gamepad1 and v123.KeyCode == Enum.KeyCode.Thumbstick2 then
                l_zero_2 = v123.Position;
                return;
            else
                local l_X_1 = l_zero_0.X;
                local l_Y_1 = l_zero_0.Y;
                if not v49 then
                    local v127 = v123.Position - l_zero_3;
                    local v128 = Vector2.new(-v127.X, v127.Y) * l_PreviewRotationSpeed_0;
                    l_X_1 = l_X_1 + v128.X;
                    l_Y_1 = l_Y_1 + v128.Y;
                    l_zero_3 = v123.Position;
                end;
                l_zero_0 = Vector2.new(l_X_1, (math.clamp(l_Y_1, -80, 80)));
                return;
            end;
        end);
        return;
    else
        if v51 then
            v51:Disconnect();
            v51 = nil;
        end;
        return;
    end;
end;
local function _(v130) --[[ Line: 331 ]] --[[ Name: zoom ]]
    -- upvalues: v53 (ref)
    v53 = math.clamp(v53 + v130, -3, 3);
end;
local function v153() --[[ Line: 336 ]] --[[ Name: updateAvatarPreview ]]
    -- upvalues: v43 (copy), v102 (copy), l_ViewportFrame_0 (copy), v54 (ref), v56 (ref), l_zero_0 (ref), l_zero_1 (ref), v106 (copy), v114 (copy), v53 (ref), v49 (ref), l_zero_2 (ref), v50 (ref), v51 (ref), l_PreviewFrame_0 (copy), l_zero_3 (ref), l_UserInputService_0 (copy), l_PreviewRotationSpeed_0 (copy), l_HideAccessoriesButton_0 (copy), v45 (ref), v7 (copy), v113 (copy), l_RunService_0 (copy), v55 (ref), l_AppearanecFailedToLoadLabel_0 (copy), v22 (copy)
    v43:DoCleaning();
    v43:GiveTask(v102);
    local l_WorldModel_0 = Instance.new("WorldModel");
    l_WorldModel_0.Parent = l_ViewportFrame_0;
    v54.Parent = l_WorldModel_0;
    v43:GiveTask(function() --[[ Line: 345 ]]
        -- upvalues: v54 (ref), l_ViewportFrame_0 (ref), l_WorldModel_0 (copy)
        v54.Parent = l_ViewportFrame_0;
        l_WorldModel_0:Destroy();
    end);
    v56:Play();
    v43:GiveTask(function() --[[ Line: 351 ]]
        -- upvalues: v56 (ref)
        v56:Stop();
    end);
    l_zero_0 = Vector2.zero;
    l_zero_1 = Vector2.zero;
    local l_Camera_1 = Instance.new("Camera");
    l_Camera_1.Parent = l_ViewportFrame_0;
    l_ViewportFrame_0.CurrentCamera = l_Camera_1;
    v106();
    v43:GiveTask(l_Camera_1);
    v43:GiveTask(v114);
    v43:GiveTask(function() --[[ Line: 362 ]]
        -- upvalues: v53 (ref), v49 (ref), l_zero_2 (ref), v50 (ref), v51 (ref)
        v53 = 0;
        v49 = false;
        l_zero_2 = Vector2.zero;
        v50 = false;
        if v51 then
            v51:Disconnect();
            v51 = nil;
        end;
    end);
    v43:GiveTask(l_PreviewFrame_0.InputBegan:Connect(function(v134) --[[ Line: 369 ]]
        -- upvalues: v49 (ref), l_zero_3 (ref), v50 (ref), v51 (ref), l_UserInputService_0 (ref), l_zero_2 (ref), l_zero_0 (ref), l_PreviewRotationSpeed_0 (ref)
        if v49 then
            return;
        else
            if table.find({
                "MouseButton1", 
                "Touch"
            }, v134.UserInputType.Name) then
                l_zero_3 = v134.Position;
                v50 = true;
                if v51 then
                    v51:Disconnect();
                    v51 = nil;
                end;
                v51 = l_UserInputService_0.InputChanged:Connect(function(v135, _) --[[ Line: 298 ]]
                    -- upvalues: l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (ref)
                    if v135.UserInputType == Enum.UserInputType.Gamepad1 and v135.KeyCode == Enum.KeyCode.Thumbstick2 then
                        l_zero_2 = v135.Position;
                        return;
                    else
                        local l_X_2 = l_zero_0.X;
                        local l_Y_2 = l_zero_0.Y;
                        if not v49 then
                            local v139 = v135.Position - l_zero_3;
                            local v140 = Vector2.new(-v139.X, v139.Y) * l_PreviewRotationSpeed_0;
                            l_X_2 = l_X_2 + v140.X;
                            l_Y_2 = l_Y_2 + v140.Y;
                            l_zero_3 = v135.Position;
                        end;
                        l_zero_0 = Vector2.new(l_X_2, (math.clamp(l_Y_2, -80, 80)));
                        return;
                    end;
                end);
            end;
            return;
        end;
    end));
    v43:GiveTask(l_PreviewFrame_0.InputEnded:Connect(function(v141) --[[ Line: 378 ]]
        -- upvalues: v49 (ref), v50 (ref), v51 (ref)
        if v49 then
            return;
        elseif not table.find({
            "MouseButton1", 
            "Touch"
        }, v141.UserInputType.Name) then
            return;
        else
            v50 = false;
            if v51 then
                v51:Disconnect();
                v51 = nil;
            end;
            return;
        end;
    end));
    v43:GiveTask(l_PreviewFrame_0.InputChanged:Connect(function(v142) --[[ Line: 387 ]]
        -- upvalues: v53 (ref)
        if v142.UserInputType ~= Enum.UserInputType.MouseWheel then
            return;
        elseif v142.Position.Z > 0 then
            v53 = math.clamp(v53 + 1, -3, 3);
            return;
        else
            if v142.Position.Z < 0 then
                v53 = math.clamp(v53 + -1, -3, 3);
            end;
            return;
        end;
    end));
    v43:GiveTask(l_PreviewFrame_0.SelectionGained:Connect(function() --[[ Line: 397 ]]
        -- upvalues: v49 (ref), v50 (ref), v51 (ref), l_UserInputService_0 (ref), l_zero_2 (ref), l_zero_0 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (ref)
        v49 = true;
        v50 = true;
        if v51 then
            v51:Disconnect();
            v51 = nil;
        end;
        v51 = l_UserInputService_0.InputChanged:Connect(function(v143, _) --[[ Line: 298 ]]
            -- upvalues: l_zero_2 (ref), l_zero_0 (ref), v49 (ref), l_zero_3 (ref), l_PreviewRotationSpeed_0 (ref)
            if v143.UserInputType == Enum.UserInputType.Gamepad1 and v143.KeyCode == Enum.KeyCode.Thumbstick2 then
                l_zero_2 = v143.Position;
                return;
            else
                local l_X_3 = l_zero_0.X;
                local l_Y_3 = l_zero_0.Y;
                if not v49 then
                    local v147 = v143.Position - l_zero_3;
                    local v148 = Vector2.new(-v147.X, v147.Y) * l_PreviewRotationSpeed_0;
                    l_X_3 = l_X_3 + v148.X;
                    l_Y_3 = l_Y_3 + v148.Y;
                    l_zero_3 = v143.Position;
                end;
                l_zero_0 = Vector2.new(l_X_3, (math.clamp(l_Y_3, -80, 80)));
                return;
            end;
        end);
    end));
    v43:GiveTask(l_PreviewFrame_0.SelectionLost:Connect(function() --[[ Line: 401 ]]
        -- upvalues: v49 (ref), v50 (ref), v51 (ref)
        v49 = false;
        v50 = false;
        if v51 then
            v51:Disconnect();
            v51 = nil;
        end;
    end));
    l_Camera_1 = function() --[[ Line: 407 ]] --[[ Name: updateHideAccessoriesButton ]]
        -- upvalues: l_HideAccessoriesButton_0 (ref), v45 (ref), v7 (ref)
        l_HideAccessoriesButton_0.Image = v45 and "rbxassetid://15160590069" or "rbxassetid://15169825226";
        l_HideAccessoriesButton_0.ImageColor3 = v45 and Color3.fromRGB(86, 12, 6) or Color3.fromRGB(0, 93, 34);
        l_HideAccessoriesButton_0.UpperLabel.Image = v45 and "rbxassetid://15108957403" or "rbxassetid://15169825226";
        l_HideAccessoriesButton_0.UpperLabel.ImageColor3 = v45 and Color3.fromRGB(226, 54, 63) or Color3.fromRGB(136, 217, 42);
        l_HideAccessoriesButton_0.UpperLabel.EyeImageLabel.ImageColor3 = v45 and Color3.fromRGB(96, 16, 17) or Color3.fromRGB(4, 96, 70);
        l_HideAccessoriesButton_0.UpperLabel.EyeImageLabel.Image = v45 and "rbxassetid://14977076073" or "rbxassetid://14977091328";
        l_HideAccessoriesButton_0.UpperLabel.EyeImageLabel.Position = v45 and UDim2.fromScale(0.5, 0.35) or UDim2.fromScale(0.5, 0.6);
        v7.SetClickInfo(l_HideAccessoriesButton_0, {
            HoverColor = v45 and Color3.fromRGB(208, 50, 60) or Color3.fromRGB(127, 200, 38), 
            HoverReleaseColor = v45 and Color3.fromRGB(226, 54, 63) or Color3.fromRGB(136, 217, 42)
        });
    end;
    l_Camera_1();
    v43:GiveTask(v7.new(l_HideAccessoriesButton_0));
    v7:RegisterClick(l_HideAccessoriesButton_0, function() --[[ Line: 431 ]]
        -- upvalues: v113 (ref), v45 (ref), l_Camera_1 (copy)
        v113(not v45);
        l_Camera_1();
    end);
    v43:GiveTask(l_RunService_0.Heartbeat:Connect(function(v149) --[[ Line: 436 ]]
        -- upvalues: l_zero_2 (ref), l_zero_0 (ref), l_PreviewRotationSpeed_0 (ref), l_zero_1 (ref), v106 (ref)
        if l_zero_2 then
            local v150 = l_zero_0.X + -l_zero_2.X * l_PreviewRotationSpeed_0;
            local v151 = l_zero_0.Y + l_zero_2.Y * l_PreviewRotationSpeed_0;
            l_zero_0 = Vector2.new(v150, (math.clamp(v151, -80, 80)));
        end;
        l_zero_1 = l_zero_1:Lerp(l_zero_0, 2.5 * v149);
        v106();
    end));
    local l_v55_Attribute_0 = v55:GetAttribute("AppearanceApplied");
    l_AppearanecFailedToLoadLabel_0.Visible = not l_v55_Attribute_0;
    if not l_v55_Attribute_0 then
        v22.RemotesFolder:WaitForChild("RefreshAppearanceRemote"):FireServer(v55);
    end;
end;
local function v156() --[[ Line: 454 ]] --[[ Name: sortButtons ]]
    -- upvalues: v88 (copy), v42 (ref), v41 (ref)
    if v88[v42] then
        v88[v42](v42);
    else
        v88.AccessoryType(v42);
    end;
    for _, v155 in ipairs(v41) do
        if v155.Item.New then
            v155.ItemFrame.LayoutOrder = -99999;
        end;
    end;
end;
local function v160(v157) --[[ Line: 469 ]] --[[ Name: setSelectedSort ]]
    -- upvalues: v42 (ref), v156 (copy), l_SortingButtons_0 (copy), v19 (copy)
    v42 = v157;
    v156();
    for _, v159 in pairs(l_SortingButtons_0:GetChildren()) do
        if v159:IsA("ImageButton") then
            v159:SetAttribute(v19.TabSelectedAttribute, v159.Name == v42);
        end;
    end;
end;
local function v164() --[[ Line: 482 ]] --[[ Name: updateSearchFromTextBox ]]
    -- upvalues: l_SearchTextBox_0 (copy), v41 (ref)
    local v161 = l_SearchTextBox_0.Text:lower();
    for _, v163 in ipairs(v41) do
        v163.ItemFrame.Visible = string.find(v163.Item.Accessory.Name:lower(), v161) or string.find(v163.Item.Category:lower(), v161);
    end;
end;
local function v180(v165) --[[ Line: 491 ]] --[[ Name: createButtonForItem ]]
    -- upvalues: v13 (copy), l_Default_0 (copy), l_ScrollingFrame_0 (copy), v22 (copy), v19 (copy), v7 (copy), l_SortingButtons_0 (copy), v6 (copy), v44 (ref), v54 (ref), v101 (copy), v18 (copy), v16 (copy), v39 (copy), v41 (ref)
    local v166 = v13.new();
    local v167 = l_Default_0:Clone();
    v167.Parent = l_ScrollingFrame_0;
    v167.NameLabel.Text = v165.ItemDetails.Name;
    v167.NameLabel.TextLabel.Text = v167.NameLabel.Text;
    v167.HoverUpLabel.Image = "rbxthumb://type=Asset&id=" .. v165.ItemDetails.Id .. "&w=150&h=150";
    v167.NewLabel.Visible = v165.New;
    local l_PremiumPricing_0 = v165.ItemDetails.PremiumPricing;
    local function v170() --[[ Line: 504 ]] --[[ Name: updatePriceLabel ]]
        -- upvalues: v167 (copy), v22 (ref), v165 (copy), v19 (ref), v7 (ref), l_PremiumPricing_0 (copy)
        if not v167.Parent then
            return;
        elseif v22.PurchasedUGCItems:FindFirstChild(v165.ItemId) then
            local v169 = v22.UGCStatModifiers:FindFirstChild(v165.ItemDetails.Name, true) ~= nil;
            v167.PurchaseButton.Image = v169 and "rbxassetid://15160590069" or "rbxassetid://15169825226";
            v167.PurchaseButton.ImageColor3 = v169 and Color3.fromRGB(118, 33, 0) or Color3.fromRGB(0, 93, 34);
            v167.PurchaseButton.UpperLabel.Image = v169 and "rbxassetid://15108957403" or "rbxassetid://15169825226";
            v167.PurchaseButton.UpperLabel.ImageColor3 = v169 and Color3.fromRGB(255, 190, 33) or Color3.fromRGB(136, 217, 42);
            v167.PurchaseButton.UpperLabel.EquipLabel.Text = v169 and "EQUIPPED" or "EQUIP";
            v167.PurchaseButton.UpperLabel.EquipLabel.TextColor3 = v169 and Color3.fromRGB(150, 54, 0) or Color3.fromRGB(4, 96, 70);
            task.defer(function() --[[ Line: 524 ]]
                -- upvalues: v167 (ref), v19 (ref), v169 (copy)
                v167.PurchaseButton:SetAttribute(v19.TabSelectedAttribute, v169);
            end);
            v167.PremiumIcon.Visible = false;
            v167.PurchaseButton.UpperLabel.PriceLabel.Visible = false;
            v167.PurchaseButton.UpperLabel.EquipLabel.Visible = true;
            v7.SetClickInfo(v167.PurchaseButton, {
                HoverColor = v169 and Color3.fromRGB(255, 190, 33) or Color3.fromRGB(136, 217, 42), 
                HoverReleaseColor = v169 and Color3.fromRGB(255, 190, 33) or Color3.fromRGB(136, 217, 42)
            });
            return;
        else
            v167.PurchaseButton.Image = "rbxassetid://15169825226";
            v167.PurchaseButton.ImageColor3 = Color3.fromRGB(0, 93, 34);
            v167.PurchaseButton.UpperLabel.Image = "rbxassetid://15169825226";
            v167.PurchaseButton.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            v167.PurchaseButton.UpperLabel.EquipLabel.Text = "";
            v167.PurchaseButton.UpperLabel.EquipLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
            v167.PurchaseButton:SetAttribute(v19.TabSelectedAttribute, false);
            v167.PremiumIcon.Visible = l_PremiumPricing_0;
            v167.PurchaseButton.UpperLabel.PriceLabel.Visible = true;
            v167.PurchaseButton.UpperLabel.EquipLabel.Visible = false;
            if l_PremiumPricing_0 then
                v167.PurchaseButton.UpperLabel.PriceLabel.Text = v22.OwnsPremium and l_PremiumPricing_0.PremiumPriceInRobux or v165.ItemDetails.Price;
            else
                v167.PurchaseButton.UpperLabel.PriceLabel.Text = v165.ItemDetails.Price or "N/A";
            end;
            v7.SetClickInfo(v167.PurchaseButton, {
                HoverColor = Color3.fromRGB(136, 217, 42), 
                HoverReleaseColor = Color3.fromRGB(136, 217, 42)
            });
            return;
        end;
    end;
    v166:GiveTask(v22.PurchasedUGCItems.ChildAdded:Connect(v170));
    v166:GiveTask(v22.PurchasedUGCItems.ChildRemoved:Connect(v170));
    v166:GiveTask(v22.UGCStatModifiers.ChildAdded:Connect(function() --[[ Line: 564 ]]
        -- upvalues: v170 (copy)
        task.defer(v170);
    end));
    v166:GiveTask(v22.UGCStatModifiers.ChildRemoved:Connect(function() --[[ Line: 567 ]]
        -- upvalues: v170 (copy)
        task.defer(v170);
    end));
    if l_PremiumPricing_0 then
        v167.PremiumIcon.TextLabel.Text = "-" .. l_PremiumPricing_0.PremiumDiscountPercentage .. "%";
        v166:GiveTask(v22.MembershipChangedSignal:Connect(v170));
        v170();
    else
        v170();
    end;
    local l_Category_1 = v165.Category;
    v167.TypeLabel.Text = l_Category_1;
    v167.TypeLabel.TextColor3 = v19.UGCShop.AccessoryCategories[l_Category_1].Color or l_SortingButtons_0[l_Category_1].UpperLabel.ImageColor3;
    v166:GiveTask(v167);
    local v172 = v6.new(v167);
    v6:RegisterClick(v167, function() --[[ Line: 587 ]]
        -- upvalues: v44 (ref), v165 (copy), v54 (ref), v101 (ref)
        if v44 and v44.Name == v165.Accessory.Name then
            if v44 then
                v44:Destroy();
                v44 = nil;
                return;
            end;
        else
            local l_Accessory_0 = v165.Accessory;
            if v44 then
                v44:Destroy();
                v44 = nil;
            end;
            v44 = l_Accessory_0:Clone();
            v44.Parent = v54;
            v101(v44);
        end;
    end);
    local v174 = {};
    if v165.AffectedDragons then
        for _, v176 in ipairs(v165.AffectedDragons) do
            local v177 = v18.GetSpeciesFromName(v176);
            if v177 then
                table.insert(v174, v177);
            end;
        end;
    end;
    if #v174 > 0 and v165.Modifiers then
        v16.AddToolTip(v172, {
            Type = "UGCItemModifiers", 
            Get = function() --[[ Line: 610 ]] --[[ Name: Get ]]
                -- upvalues: v174 (copy), v165 (copy)
                return v174, v165.Modifiers;
            end
        });
    end;
    v166:GiveTask(v172);
    v166:GiveTask(v7.new(v167.PurchaseButton, {
        NoHoverColor = true
    }));
    v7:RegisterClick(v167.PurchaseButton, function() --[[ Line: 619 ]]
        -- upvalues: v22 (ref), v165 (copy)
        local l_FirstChild_0 = v22.PurchasedUGCItems:FindFirstChild(v165.ItemId);
        local v179 = v22.UGCStatModifiers:FindFirstChild(v165.ItemDetails.Name, true) ~= nil;
        if l_FirstChild_0 then
            if v179 then
                return;
            else
                v22.RemotesFolder:WaitForChild("EquipUGCItemRemote"):FireServer(v165.ItemId);
                return;
            end;
        else
            v22.RemotesFolder:WaitForChild("RequestPurchaseUGCRemote"):FireServer(v165.ItemId);
            return;
        end;
    end);
    v39:GiveTask(v166);
    table.insert(v41, {
        ItemFrame = v167, 
        Item = v165
    });
end;
local function v183() --[[ Line: 638 ]] --[[ Name: createShopItems ]]
    -- upvalues: l_Sonar_0 (copy), v15 (copy), v180 (copy), v156 (copy)
    for _, v182 in ipairs(l_Sonar_0(v15.Get("UGCItems")).Items) do
        if v182.ItemDetails then
            v180(v182);
        end;
    end;
    v156();
end;
local function _() --[[ Line: 649 ]] --[[ Name: cleanShopItems ]]
    -- upvalues: v41 (ref), v39 (copy)
    v41 = {};
    v39:DoCleaning();
end;
local function v185() --[[ Line: 655 ]] --[[ Name: updateRaysLabel ]]
    -- upvalues: v40 (copy), l_RaysLabel_0 (copy), v22 (copy), v19 (copy), v14 (copy)
    v40:DoCleaning();
    l_RaysLabel_0.Visible = v22.UGCStampsValue.Value >= v19.UGCShop.StampsForReward;
    if l_RaysLabel_0.Visible then
        v14.AddElement(l_RaysLabel_0, {
            RotationSpeed = v19.UGCShop.ClaimRaysRotationSpeed
        });
        v40:GiveTask(function() --[[ Line: 662 ]]
            -- upvalues: v14 (ref), l_RaysLabel_0 (ref)
            v14.RemoveElement(l_RaysLabel_0);
        end);
    end;
end;
v0.Open = function() --[[ Line: 669 ]] --[[ Name: Open ]]
    -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
    v10.OpenMainFrame(l_ContainerFrame_0);
end;
for _, v187 in pairs(l_SortingButtons_0:GetChildren()) do
    if v187.ClassName == "ImageButton" then
        local l_ImageColor3_0 = v187.UpperLabel.ImageColor3;
        local v189 = Color3.new(l_ImageColor3_0.R * 0.8, l_ImageColor3_0.G * 0.8, l_ImageColor3_0.B * 0.8);
        v7.new(v187, {
            HoverColor = v189
        });
        v7:RegisterClick(v187, function() --[[ Line: 682 ]]
            -- upvalues: v42 (ref), v187 (copy), v160 (copy)
            if v42 == v187.Name then
                return;
            else
                v160(v187.Name);
                return;
            end;
        end);
    end;
end;
v22.RemotesFolder:WaitForChild("PromptSaveAvatarRemote").OnClientEvent:Connect(function() --[[ Line: 690 ]]
    -- upvalues: v22 (copy), v55 (ref), l_AvatarEditorService_0 (copy)
    local v190 = v22.Humanoid and v22.Humanoid:FindFirstChildOfClass("HumanoidDescription");
    if not v190 then
        return;
    elseif not v55 then
        return;
    else
        l_AvatarEditorService_0:PromptSaveAvatar(v190, v22.Humanoid.RigType);
        v22.RemotesFolder:WaitForChild("CopyHumanoidDescriptionToHumanoidRemote"):FireServer(v55);
        return;
    end;
end);
l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v164);
l_ClaimButton_0.RewardIconLabel.Image = v21.Image;
l_ClaimButton_0.Title.Text = "+" .. v19.UGCShop.RewardAmount;
l_ClaimButton_0.Title.UpperLabel.Text = l_ClaimButton_0.Title.Text;
task.spawn(v160, "Head");
l_Default_0.Parent = nil;
l_ContainerFrame_0.Position = UDim2.fromScale(0.5, -1.5);
v11.manageCanvasSize(l_ScrollingFrame_0.UIGridLayout, l_ScrollingFrame_0, nil);
v7.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v7:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 717 ]]
    -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
    v10.CloseMainFrame(l_ContainerFrame_0);
end);
local v191 = v6.new(l_ClaimButton_0);
v6:RegisterClick(l_ClaimButton_0, function() --[[ Line: 722 ]]
    -- upvalues: v22 (copy)
    v22.RemotesFolder:WaitForChild("ClaimUGCShopRewardRemote"):FireServer();
end);
v16.AddToolTip(v191, {
    Type = "String", 
    Get = function() --[[ Line: 728 ]] --[[ Name: Get ]]
        -- upvalues: v19 (copy)
        return "Turn in " .. v19.UGCShop.StampsForReward .. " UGC Stamps to claim!";
    end
});
v10.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.535, 0)
});
v10.AddStateCallback(l_ContainerFrame_0, "OnOpen", function() --[[ Line: 737 ]]
    -- upvalues: v93 (copy), v153 (copy), v183 (copy), v43 (copy), v22 (copy), v89 (copy), l_StampsProgressFrame_0 (copy), v19 (copy), v185 (copy), v39 (copy)
    v93();
    v153();
    v183();
    v43:GiveTask(v22.UGCStampsValue:GetPropertyChangedSignal("Value"):Connect(v89));
    l_StampsProgressFrame_0.PointsLabel.AmountLabel.Text = v22.UGCStampsValue.Value .. "/" .. v19.UGCShop.StampsForReward;
    l_StampsProgressFrame_0.BarLabel.MoverLabel.Size = UDim2.fromScale(math.clamp(v22.UGCStampsValue.Value / v19.UGCShop.StampsForReward, 0, 1), 1);
    v185();
    v39:GiveTask(v22.UGCStampsValue:GetPropertyChangedSignal("Value"):Connect(v185));
end);
v10.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 750 ]]
    -- upvalues: v41 (ref), v39 (copy), l_SearchTextBox_0 (copy), v43 (copy), v40 (copy)
    v41 = {};
    v39:DoCleaning();
    l_SearchTextBox_0.Text = "";
    v43:DoCleaning();
    v40:DoCleaning();
end);
task.spawn(function() --[[ Line: 757 ]]
    -- upvalues: l_CenterFrame_0 (copy), l_CenterFrame_1 (copy), l_Sonar_0 (copy), v15 (copy), v6 (copy), v10 (copy), l_ContainerFrame_0 (copy), v0 (copy)
    for _, v193 in pairs({
        l_CenterFrame_0, 
        l_CenterFrame_1
    }) do
        local l_v193_FirstChild_0 = v193:FindFirstChild("UGCShopButton", true);
        local v195 = false;
        for _, v197 in l_Sonar_0(v15.Get("UGCItems")).Items do
            if v197.New then
                v195 = true;
                break;
            end;
        end;
        l_v193_FirstChild_0.NewLabel.Visible = v195;
        v6.new(l_v193_FirstChild_0);
        v6:RegisterClick(l_v193_FirstChild_0, function() --[[ Line: 774 ]]
            -- upvalues: v10 (ref), l_ContainerFrame_0 (ref), v0 (ref)
            if v10.IsFrameOpen(l_ContainerFrame_0) then
                return;
            else
                v0.Open();
                return;
            end;
        end);
    end;
end);
if v17.GetWorldName() == "Undercity" then
    task.spawn(function() --[[ Line: 784 ]]
        -- upvalues: v12 (copy), v9 (copy), v0 (copy), v10 (copy), l_ContainerFrame_0 (copy)
        local v198 = v12.new(v9.GetWorkspaceInteraction("UGCShop"):WaitForChild("ShopPart"));
        v198.OnEntered:Connect(function() --[[ Line: 786 ]]
            -- upvalues: v0 (ref)
            v0.Open();
        end);
        v198.OnLeave:Connect(function() --[[ Line: 789 ]]
            -- upvalues: v10 (ref), l_ContainerFrame_0 (ref)
            v10.CloseMainFrame(l_ContainerFrame_0);
        end);
    end);
end;
return v0;