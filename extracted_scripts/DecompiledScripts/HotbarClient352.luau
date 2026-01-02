local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("AnimationPlayer");
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("Button3D");
local v8 = l_Sonar_0("ColorUtils");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("DragonService");
local v11 = l_Sonar_0("FormatNumber");
local v12 = l_Sonar_0("GameUtils");
local v13 = l_Sonar_0("GuiManager");
local v14 = l_Sonar_0("InputTypeDetector");
local v15 = l_Sonar_0("InventoryGui");
local v16 = l_Sonar_0("Maid");
local v17 = l_Sonar_0("MathUtils");
local v18 = l_Sonar_0("PotionUtils");
local v19 = l_Sonar_0("RemoteUtils");
local v20 = l_Sonar_0("TutorialService");
local v21 = l_Sonar_0("ViewportUtils");
local v22 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("InputImageLibrary");
local v23 = l_Sonar_0("Constants");
local v24 = {
    ["1"] = {}, 
    ["2"] = {}, 
    ["3"] = {}, 
    ["4"] = {}
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v26 = l_Sonar_0("PlayerWrapper").GetClient();
local l_HotbarWrapper_0 = v26.HotbarWrapper;
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_BottomFrame_0 = l_PlayerGui_0:WaitForChild("HUDGui"):WaitForChild("BottomFrame");
local l_HotbarFrame_0 = l_BottomFrame_0:WaitForChild("HotbarContainerFrame"):WaitForChild("HotbarFrame");
local l_EmptyHotbarButton_0 = l_BottomFrame_0:WaitForChild("HotbarContainerFrame"):WaitForChild("EmptyHotbarButton");
local l_LargeEmptyHotbarButton_0 = l_HotbarFrame_0:WaitForChild("LargeEmptyHotbarButton");
local l_HotbarUsePotionGui_0 = l_PlayerGui_0:WaitForChild("HotbarUsePotionGui");
local v34 = {};
for v35, v36 in pairs(v24) do
    v34[v35] = {};
    for v37, v38 in pairs(v36) do
        v34[v35][v37] = v22:GetScaledImageLabel(v38, "Dark", v37);
        v34[v35][v37].Parent = script;
    end;
end;
local l_Template_0 = l_HotbarFrame_0:WaitForChild("Template");
l_Template_0.Parent = nil;
local v40 = {};
local v41 = {};
local v42 = nil;
local v43 = false;
local function v49() --[[ Line: 88 ]] --[[ Name: updateHotbarFramevisibility ]]
    -- upvalues: v23 (copy), v43 (ref), l_HotbarWrapper_0 (copy), v40 (copy), l_HotbarFrame_0 (copy), l_EmptyHotbarButton_0 (copy), v20 (copy), v26 (copy), l_LargeEmptyHotbarButton_0 (copy)
    local v44 = not (v23.BossFight and v23.HideHUDInBossFight) and not v43;
    local v45 = false;
    local l_l_HotbarWrapper_0_FirstOpenSlot_0 = l_HotbarWrapper_0:GetFirstOpenSlot();
    for _, v48 in pairs(v40) do
        if v48.Visible then
            v45 = true;
        end;
    end;
    l_HotbarFrame_0.Visible = v44;
    l_EmptyHotbarButton_0.Visible = v44 and not v45 and v20.HasCompletedPrimaryTutorial(v26);
    l_LargeEmptyHotbarButton_0.Visible = l_l_HotbarWrapper_0_FirstOpenSlot_0 and not l_EmptyHotbarButton_0.Visible and not l_HotbarWrapper_0.EquippingState and v20.HasCompletedPrimaryTutorial(v26);
end;
v0.OpenHotbarUsePotionGui = function(v50, v51) --[[ Line: 110 ]] --[[ Name: OpenHotbarUsePotionGui ]]
    -- upvalues: v16 (copy), l_HotbarUsePotionGui_0 (copy), v13 (copy), v26 (copy), v9 (copy), v10 (copy), v21 (copy), l_LocalPlayer_0 (copy), v7 (copy), v18 (copy), v8 (copy), v19 (copy)
    local v52 = nil;
    local v53 = nil;
    local v54 = false;
    local v55 = false;
    local v56 = false;
    local v57 = nil;
    local v58 = v16.new();
    local v59 = l_HotbarUsePotionGui_0:WaitForChild("ContainerFrame"):Clone();
    local l_PromptFrame_0 = v59:WaitForChild("PromptFrame");
    local l_MainFrame_0 = l_PromptFrame_0:WaitForChild("MainFrame");
    v13.AddFrame(v59, {
        TweenAnimation = true
    });
    if v26.CurrentDragon then
        l_PromptFrame_0.Position = UDim2.fromScale(0.5, 0.7);
    end;
    l_MainFrame_0.RequestLabel.Text = string.format("Use %s on %s?", v9.GetDisplayName(v50.Name, v50), v10.GetNameFromDragon(v51.DragonValue));
    l_MainFrame_0.TypeIcon.Image = "";
    v58:GiveTask(v21.CreateItemImage(l_MainFrame_0.TypeIcon, v50.Name, true));
    l_MainFrame_0.PlayerLabel.Image = "";
    v58:GiveTask(v21.CreateDragonViewport(l_MainFrame_0.PlayerLabel, {
        DragonValue = v51.DragonValue, 
        DragonOwner = l_LocalPlayer_0, 
        Accessories = true, 
        Cosmetics = true
    }));
    local function _(v62, v63) --[[ Line: 147 ]] --[[ Name: setResult ]]
        -- upvalues: v53 (ref), v52 (ref), v13 (ref), v59 (copy)
        v53 = v63;
        v52 = v62;
        v13.getFrameFromInstance(v59).OnClose = {};
    end;
    v13.AddStateCallback(v59, "OnClose", function() --[[ Line: 153 ]]
        -- upvalues: v56 (ref), v52 (ref), v53 (ref), v13 (ref), v59 (copy)
        if v56 then
            return;
        elseif v52 ~= nil then
            return;
        else
            v53 = nil;
            v52 = "Cancel";
            v13.getFrameFromInstance(v59).OnClose = {};
            return;
        end;
    end);
    local v65 = v7.new(l_MainFrame_0.ButtonsFrame.DeclineButton);
    v7:RegisterClick(l_MainFrame_0.ButtonsFrame.DeclineButton, function() --[[ Line: 164 ]]
        -- upvalues: v54 (ref), v53 (ref), v52 (ref), v13 (ref), v59 (copy)
        if v54 then
            return;
        else
            v54 = true;
            v53 = nil;
            v52 = "Cancel";
            v13.getFrameFromInstance(v59).OnClose = {};
            return;
        end;
    end);
    v58:GiveTask(v65);
    local v66 = false;
    local v67 = v18.GetPotionChanges(v50);
    for _, v69 in pairs({
        v51.DragonValue.Primary, 
        v51.DragonValue.Secondary, 
        v51.DragonValue.Tertiary
    }) do
        if v8.IsLegendaryColorSequence(v69.Value) then
            v66 = true;
            break;
        end;
    end;
    local function _(v70, v71) --[[ Line: 189 ]] --[[ Name: promptLegendaryOverwrite ]]
        -- upvalues: l_MainFrame_0 (copy), v10 (ref), v51 (copy), v57 (ref), v54 (ref)
        l_MainFrame_0.RequestLabel.Text = string.format(v71, v10.GetNameFromDragon(v51.DragonValue));
        v57 = v70;
        l_MainFrame_0.ButtonsFrame.Visible = true;
        l_MainFrame_0.PSTButtonsFrame.Visible = false;
        v54 = false;
    end;
    local v73 = v7.new(l_MainFrame_0.ButtonsFrame.AcceptButton);
    v7:RegisterClick(l_MainFrame_0.ButtonsFrame.AcceptButton, function() --[[ Line: 199 ]]
        -- upvalues: v54 (ref), v57 (ref), v19 (ref), v50 (copy), v7 (ref), l_MainFrame_0 (copy), v55 (ref), v53 (ref), v52 (ref), v13 (ref), v59 (copy), v58 (copy), v56 (ref), v51 (copy), v67 (copy), v8 (ref), v10 (ref), v66 (ref)
        if v54 then
            return;
        else
            v54 = true;
            if v57 then
                v57();
                return;
            else
                local v74 = v19.GetRemoteFunction("PotionToDragonRemote");
                if v50.ChooseSlot then
                    local v75 = v7.new(l_MainFrame_0.PSTButtonsFrame.CancelButton);
                    v7:RegisterClick(l_MainFrame_0.PSTButtonsFrame.CancelButton, function() --[[ Line: 214 ]]
                        -- upvalues: v55 (ref), v53 (ref), v52 (ref), v13 (ref), v59 (ref)
                        if v55 then
                            return;
                        else
                            v55 = true;
                            v53 = nil;
                            v52 = "Cancel";
                            v13.getFrameFromInstance(v59).OnClose = {};
                            return;
                        end;
                    end);
                    v58:GiveTask(v75);
                    for _, v77 in pairs(l_MainFrame_0.PSTButtonsFrame:GetChildren()) do
                        if v77.Name ~= "CancelButton" and v77:IsA("ImageButton") then
                            local v78 = v7.new(v77);
                            v7:RegisterClick(v77, function() --[[ Line: 231 ]]
                                -- upvalues: v55 (ref), v56 (ref), v59 (ref), v74 (copy), v51 (ref), v50 (ref), v77 (copy), v53 (ref), v52 (ref), v13 (ref), v67 (ref), v8 (ref), l_MainFrame_0 (ref), v10 (ref), v57 (ref), v54 (ref)
                                if v55 then
                                    return;
                                else
                                    v55 = true;
                                    local function v83() --[[ Line: 236 ]] --[[ Name: invoke ]]
                                        -- upvalues: v56 (ref), v59 (ref), v74 (ref), v51 (ref), v50 (ref), v77 (ref), v53 (ref), v52 (ref), v13 (ref)
                                        v56 = true;
                                        v59.Visible = false;
                                        local v79, v80, v81 = pcall(v74.InvokeServer, v74, v51.DragonValue.Name, v50.Name, tonumber(v77.Name), true);
                                        local v82 = v79 and v80 or false;
                                        v53 = v81;
                                        v52 = v82;
                                        v13.getFrameFromInstance(v59).OnClose = {};
                                    end;
                                    local v84 = {
                                        ["1"] = "Primary", 
                                        ["2"] = "Secondary", 
                                        ["3"] = "Tertiary"
                                    };
                                    if v67.Colors and v8.IsLegendaryColorSequence(v51.DragonValue[v84[v77.Name]].Value) then
                                        l_MainFrame_0.RequestLabel.Text = string.format("%s has a Legendary Color. Are you sure?", v10.GetNameFromDragon(v51.DragonValue));
                                        v57 = v83;
                                        l_MainFrame_0.ButtonsFrame.Visible = true;
                                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                                        v54 = false;
                                        return;
                                    else
                                        v56 = true;
                                        v59.Visible = false;
                                        local v85, v86, v87 = pcall(v74.InvokeServer, v74, v51.DragonValue.Name, v50.Name, tonumber(v77.Name), true);
                                        local v88 = v85 and v86 or false;
                                        v53 = v87;
                                        v52 = v88;
                                        v13.getFrameFromInstance(v59).OnClose = {};
                                        return;
                                    end;
                                end;
                            end);
                            v58:GiveTask(v78);
                        end;
                    end;
                    l_MainFrame_0.ButtonsFrame.Visible = false;
                    l_MainFrame_0.PSTButtonsFrame.Visible = true;
                    return;
                else
                    local function v93() --[[ Line: 269 ]] --[[ Name: invoke ]]
                        -- upvalues: v59 (ref), v74 (copy), v51 (ref), v50 (ref), v53 (ref), v52 (ref), v13 (ref)
                        v59.Visible = false;
                        local v89, v90, v91 = pcall(v74.InvokeServer, v74, v51.DragonValue.Name, v50.Name, false);
                        local v92 = v89 and v90 or false;
                        v53 = v91;
                        v52 = v92;
                        v13.getFrameFromInstance(v59).OnClose = {};
                    end;
                    if v50.PromptText then
                        local l_PromptText_0 = v50.PromptText;
                        l_MainFrame_0.RequestLabel.Text = string.format(l_PromptText_0, v10.GetNameFromDragon(v51.DragonValue));
                        v57 = v93;
                        l_MainFrame_0.ButtonsFrame.Visible = true;
                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                        v54 = false;
                        return;
                    elseif v67.Colors and v66 then
                        l_MainFrame_0.RequestLabel.Text = string.format("%s has a Legendary Color. Are you sure?", v10.GetNameFromDragon(v51.DragonValue));
                        v57 = v93;
                        l_MainFrame_0.ButtonsFrame.Visible = true;
                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                        v54 = false;
                        return;
                    elseif v67.Pupil and v51.DragonValue.Eye.Value == "Legendary" then
                        l_MainFrame_0.RequestLabel.Text = string.format("%s has Legendary Eyes. Are you sure?", v10.GetNameFromDragon(v51.DragonValue));
                        v57 = v93;
                        l_MainFrame_0.ButtonsFrame.Visible = true;
                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                        v54 = false;
                        return;
                    elseif v67.Level then
                        local v95 = "Are you sure you would like to use this potion on %s? It will set their level to " .. v50.Level .. ".";
                        l_MainFrame_0.RequestLabel.Text = string.format(v95, v10.GetNameFromDragon(v51.DragonValue));
                        v57 = v93;
                        l_MainFrame_0.ButtonsFrame.Visible = true;
                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                        v54 = false;
                        return;
                    elseif v67.Cosmetic and v51.DragonValue.Genetics.Cosmetic.Value ~= "" then
                        l_MainFrame_0.RequestLabel.Text = string.format("%s has a cosmetic trait. Are you sure?", v10.GetNameFromDragon(v51.DragonValue));
                        v57 = v93;
                        l_MainFrame_0.ButtonsFrame.Visible = true;
                        l_MainFrame_0.PSTButtonsFrame.Visible = false;
                        v54 = false;
                        return;
                    else
                        v59.Visible = false;
                        local v96, v97, v98 = pcall(v74.InvokeServer, v74, v51.DragonValue.Name, v50.Name, false);
                        local v99 = v96 and v97 or false;
                        v53 = v98;
                        v52 = v99;
                        v13.getFrameFromInstance(v59).OnClose = {};
                        return;
                    end;
                end;
            end;
        end;
    end);
    v58:GiveTask(v73);
    l_MainFrame_0.ButtonsFrame.Visible = true;
    l_MainFrame_0.PSTButtonsFrame.Visible = false;
    v59.Parent = l_HotbarUsePotionGui_0;
    v13.OpenFrame(v59);
    v58:GiveTask(v59);
    repeat
        task.wait();
    until v52 ~= nil;
    v58:Destroy();
    return v52, v53;
end;
local function _(v100) --[[ Line: 312 ]] --[[ Name: isSlotsToolEquipped ]]
    -- upvalues: l_HotbarWrapper_0 (copy), v26 (copy)
    local l_Value_0 = l_HotbarWrapper_0.ToolValues[v100].Value;
    return l_Value_0 and l_Value_0.Parent == v26.Character;
end;
local function v105(v103) --[[ Line: 318 ]] --[[ Name: unequipTool ]]
    -- upvalues: l_HotbarWrapper_0 (copy)
    local l_Value_1 = l_HotbarWrapper_0.ToolValues[v103].Value;
    if not l_Value_1 then
        return;
    else
        l_Value_1.Parent = l_HotbarWrapper_0.Backpack;
        return;
    end;
end;
local function v111(v106) --[[ Line: 327 ]] --[[ Name: equipTool ]]
    -- upvalues: l_HotbarWrapper_0 (copy), v26 (copy)
    local l_Value_2 = l_HotbarWrapper_0.ToolValues[v106].Value;
    if not l_Value_2 then
        return;
    else
        local l_Value_3 = l_HotbarWrapper_0.ToolValues[v106].Value;
        if l_Value_3 and l_Value_3.Parent == v26.Character then
            local l_Value_4 = l_HotbarWrapper_0.ToolValues[v106].Value;
            if not l_Value_4 then
                return;
            else
                l_Value_4.Parent = l_HotbarWrapper_0.Backpack;
                return;
            end;
        else
            local l_Tool_0 = v26.Character:FindFirstChildWhichIsA("Tool");
            if l_Tool_0 then
                l_Tool_0.Parent = l_HotbarWrapper_0.Backpack;
            end;
            l_Value_2.Parent = v26.Character;
            return;
        end;
    end;
end;
v0.UnequipTools = function() --[[ Line: 344 ]] --[[ Name: UnequipTools ]]
    -- upvalues: v40 (copy), l_HotbarWrapper_0 (copy)
    for v112 in v40 do
        local l_Value_5 = l_HotbarWrapper_0.ToolValues[v112].Value;
        if l_Value_5 then
            l_Value_5.Parent = l_HotbarWrapper_0.Backpack;
        end;
    end;
end;
v0.EquipTool = v111;
v0.UnequipTool = v105;
v0.SetVisible = function(v114) --[[ Line: 354 ]] --[[ Name: SetVisible ]]
    -- upvalues: v43 (ref), v49 (copy)
    v43 = not v114;
    v49();
end;
local function _() --[[ Line: 360 ]] --[[ Name: getDefaultSlotSize ]]
    -- upvalues: v14 (copy)
    return v14.IsMobileInputType() and UDim2.fromScale(1.25, 1.25) or UDim2.fromScale(1, 1);
end;
local function v123() --[[ Line: 366 ]] --[[ Name: updateSlotsEquippedStates ]]
    -- upvalues: v40 (copy), v41 (copy), l_HotbarWrapper_0 (copy), v26 (copy), v14 (copy), l_TweenService_0 (copy), v42 (ref), v5 (copy)
    local v116 = false;
    for v117, v118 in pairs(v40) do
        local v119 = v41[v117];
        local l_Value_6 = l_HotbarWrapper_0.ToolValues[v117].Value;
        local v121 = l_Value_6 and l_Value_6.Parent == v26.Character;
        l_Value_6 = (v14.IsMobileInputType() and UDim2.fromScale(1.25, 1.25) or UDim2.fromScale(1, 1)) + (v121 and UDim2.fromScale(0.15, 0.15) or UDim2.fromScale(0, 0));
        local v122 = v121 and Color3.fromRGB(12, 149, 99) or Color3.fromRGB(48, 31, 84);
        if v119 ~= v121 then
            l_TweenService_0:Create(v118, TweenInfo.new(0.1), {
                Size = l_Value_6
            }):Play();
        else
            v118.Size = l_Value_6;
        end;
        v118.Inlay.BackgroundColor3 = v122;
        v41[v117] = v121;
        if v121 then
            v116 = true;
        end;
    end;
    if v116 then
        if not v42 then
            v42 = v5.new(v26.Humanoid, "CharacterToolAnimator");
            v42:AddAnimation("HoldItem", 18641520769);
            v42:PlayTrack("HoldItem");
            return;
        end;
    elseif v42 then
        v42:Destroy();
        v42 = nil;
    end;
end;
local function _(v124) --[[ Line: 403 ]] --[[ Name: removeSlot ]]
    -- upvalues: v23 (copy), l_HotbarWrapper_0 (copy)
    if v23.BondingMode then
        return;
    else
        l_HotbarWrapper_0:UnequipSlot(v124);
        return;
    end;
end;
local function v151(v126) --[[ Line: 411 ]] --[[ Name: createHotbarButtonForSlot ]]
    -- upvalues: l_HotbarWrapper_0 (copy), l_Template_0 (copy), v40 (copy), v41 (copy), v49 (copy), v16 (copy), v14 (copy), v34 (copy), l_TweenService_0 (copy), v12 (copy), v21 (copy), v9 (copy), v26 (copy), v11 (copy), v6 (copy), v23 (copy), l_HotbarFrame_0 (copy), v123 (copy)
    local v127 = l_HotbarWrapper_0.ToolValues[v126];
    local v128 = l_Template_0:Clone();
    v128.Name = v126.Name;
    v40[v126] = v128;
    v41[v126] = false;
    v128:GetPropertyChangedSignal("Visible"):Connect(v49);
    local v129 = v16.new();
    local function v132() --[[ Line: 424 ]] --[[ Name: updateControlLabel ]]
        -- upvalues: v14 (ref), v34 (ref), v126 (copy), v128 (copy)
        local v130 = v14.GetInputTypeName();
        local v131 = v34[v126.Name][v130];
        v128.ControlLabel.ImageRectOffset = v131 and v131.ImageRectOffset or Vector2.zero;
        v128.ControlLabel.ShadowLabel.ImageRectOffset = v128.ControlLabel.ImageRectOffset;
        v128.ControlLabel.ImageRectSize = v131 and v131.ImageRectSize or Vector2.zero;
        v128.ControlLabel.ShadowLabel.ImageRectSize = v128.ControlLabel.ImageRectSize;
        v128.ControlLabel.Image = v131 and v131.Image or "";
        v128.ControlLabel.ShadowLabel.Image = v128.ControlLabel.Image;
    end;
    v14.InputTypeChanged:Connect(v132);
    v132();
    local function v138(v133) --[[ Line: 441 ]] --[[ Name: update ]]
        -- upvalues: v128 (copy), v127 (copy), l_HotbarWrapper_0 (ref), l_TweenService_0 (ref), v129 (copy), v12 (ref), v21 (ref), v9 (ref), v26 (ref), v11 (ref)
        v128.Visible = v127.Value or l_HotbarWrapper_0.EquippingState;
        v128.RemoveButton.Visible = v127.Value and not l_HotbarWrapper_0.EquippingState;
        v128.EmptyLabel.Visible = not v127.Value;
        v128.AmountLabel.Visible = false;
        v128.HoverOverLabel.Text = "";
        for _, v135 in ipairs({
            v128.Glow, 
            v128.Glow.GodRaysLabel
        }) do
            l_TweenService_0:Create(v135, TweenInfo.new(v133 and 0 or 1), {
                ImageTransparency = l_HotbarWrapper_0.EquippingState and 0 or 1
            }):Play();
        end;
        v129:DoCleaning();
        local v136 = v127.Value and v12.GetObjectFromName(v127.Value.Name);
        if not v136 then
            return;
        else
            v129:GiveTask(v21.CreateItemImage(v128.Inlay, v136.Name, true));
            v128.HoverOverLabel.Text = v9.GetDisplayName(v136.Name, v136);
            local v137 = v26:_getItemIntValue(v136.Name);
            if not v137 then
                return;
            else
                v129:GiveTask(v137:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 469 ]]
                    -- upvalues: v128 (ref), v11 (ref), v137 (copy)
                    v128.AmountLabel.Text = "x" .. v11.splice(v137.Value);
                end));
                v128.AmountLabel.Text = "x" .. v11.splice(v137.Value);
                v128.AmountLabel.Visible = true;
                return;
            end;
        end;
    end;
    v127:GetPropertyChangedSignal("Value"):Connect(v138);
    l_HotbarWrapper_0.EquippingStateSignal:Connect(function() --[[ Line: 477 ]]
        -- upvalues: v49 (ref), v138 (copy)
        v49();
        v138(false);
    end);
    v138(true);
    v6.new(v128);
    v6:RegisterClick(v128, function() --[[ Line: 484 ]]
        -- upvalues: l_HotbarWrapper_0 (ref), v16 (ref), v126 (copy), v127 (copy), v26 (ref)
        if l_HotbarWrapper_0.EquippingState then
            local v139 = v16.new();
            v126.Value = "";
            v127.Value = nil;
            l_HotbarWrapper_0.EquippingStateSelectedSignal:Fire(v126);
            v139:GiveTask(v127:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 494 ]]
                -- upvalues: v126 (ref), l_HotbarWrapper_0 (ref), v26 (ref), v139 (ref)
                local l_v126_0 = v126;
                local l_Value_7 = l_HotbarWrapper_0.ToolValues[l_v126_0].Value;
                if l_Value_7 then
                    local l_Value_8 = l_HotbarWrapper_0.ToolValues[l_v126_0].Value;
                    if l_Value_8 and l_Value_8.Parent == v26.Character then
                        local l_Value_9 = l_HotbarWrapper_0.ToolValues[l_v126_0].Value;
                        if l_Value_9 then
                            l_Value_9.Parent = l_HotbarWrapper_0.Backpack;
                        end;
                    else
                        local l_Tool_1 = v26.Character:FindFirstChildWhichIsA("Tool");
                        if l_Tool_1 then
                            l_Tool_1.Parent = l_HotbarWrapper_0.Backpack;
                        end;
                        l_Value_7.Parent = v26.Character;
                    end;
                end;
                v139:Destroy();
                v139 = nil;
            end));
            task.delay(5, function() --[[ Line: 499 ]]
                -- upvalues: v139 (ref)
                if not v139 then
                    return;
                else
                    v139:Destroy();
                    v139 = nil;
                    return;
                end;
            end);
            return;
        else
            local l_v126_1 = v126;
            local l_Value_10 = l_HotbarWrapper_0.ToolValues[l_v126_1].Value;
            if not l_Value_10 then
                return;
            else
                local l_Value_11 = l_HotbarWrapper_0.ToolValues[l_v126_1].Value;
                if l_Value_11 and l_Value_11.Parent == v26.Character then
                    local l_Value_12 = l_HotbarWrapper_0.ToolValues[l_v126_1].Value;
                    if not l_Value_12 then
                        return;
                    else
                        l_Value_12.Parent = l_HotbarWrapper_0.Backpack;
                        return;
                    end;
                else
                    local l_Tool_2 = v26.Character:FindFirstChildWhichIsA("Tool");
                    if l_Tool_2 then
                        l_Tool_2.Parent = l_HotbarWrapper_0.Backpack;
                    end;
                    l_Value_10.Parent = v26.Character;
                    return;
                end;
            end;
        end;
    end);
    v6.new(v128.RemoveButton);
    v6:RegisterClick(v128.RemoveButton, function() --[[ Line: 513 ]]
        -- upvalues: v126 (copy), v23 (ref), l_HotbarWrapper_0 (ref)
        local l_v126_2 = v126;
        if v23.BondingMode then
            return;
        else
            l_HotbarWrapper_0:UnequipSlot(l_v126_2);
            return;
        end;
    end);
    v128.Parent = l_HotbarFrame_0;
    v123();
end;
local _ = function(_) --[[ Line: 522 ]] --[[ Name: updateDragonBreathLabel ]]

end;
local function v157(v154) --[[ Line: 530 ]] --[[ Name: updateHotbarPosition ]]
    -- upvalues: v14 (copy), v26 (copy), l_HotbarFrame_0 (copy), l_TweenService_0 (copy)
    local v155 = v14.IsMobileInputType() and UDim2.fromScale(0.5, 0.35) or UDim2.fromScale(0.5, -0.32);
    local v156 = v26.CurrentDragon and v155 or UDim2.fromScale(0.5, 0.85);
    l_HotbarFrame_0.UIListLayout.VerticalAlignment = v14.IsMobileInputType() and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Center;
    l_HotbarFrame_0.Size = v14.IsMobileInputType() and UDim2.fromScale(l_HotbarFrame_0.Size.X.Scale, 0.55) or UDim2.fromScale(l_HotbarFrame_0.Size.X.Scale, 0.7);
    l_TweenService_0:Create(l_HotbarFrame_0, TweenInfo.new(v154 and 0 or 0.075), {
        Position = v156
    }):Play();
end;
local function v163() --[[ Line: 540 ]] --[[ Name: updateCooldowns ]]
    -- upvalues: l_HotbarWrapper_0 (copy), v40 (copy), v17 (copy)
    if not l_HotbarWrapper_0.GetSlotCooldown then
        return;
    else
        for v158, v159 in pairs(v40) do
            if v159.Visible then
                local l_l_HotbarWrapper_0_SlotCooldown_0 = l_HotbarWrapper_0:GetSlotCooldown(v158);
                local v161 = l_l_HotbarWrapper_0_SlotCooldown_0 == 0 and "" or ("%.1f"):format((tostring(l_l_HotbarWrapper_0_SlotCooldown_0))) or v17.round(l_l_HotbarWrapper_0_SlotCooldown_0);
                v159.CooldownLabel.Text = v161;
                local v162 = 1 - 1 / l_HotbarWrapper_0.SlotCooldowns[v158].Cooldown * l_l_HotbarWrapper_0_SlotCooldown_0;
                v159.CooldownFrame.Position = UDim2.new(0.5, 0, v162, 0);
                v159.CooldownFrame.BackgroundLabel.Position = UDim2.new(0.5, 0, -v162, 0);
                v159.CooldownFrame.Visible = v162 ~= 1;
            end;
        end;
        return;
    end;
end;
local function v164() --[[ Line: 561 ]] --[[ Name: updateEmptyHotbarButtonPosition ]]
    -- upvalues: l_EmptyHotbarButton_0 (copy), l_HotbarFrame_0 (copy)
    l_EmptyHotbarButton_0.Position = l_HotbarFrame_0.Position;
end;
l_HotbarWrapper_0:ConnectToLoaded(function() --[[ Line: 566 ]]
    -- upvalues: v13 (copy), l_BottomFrame_0 (copy), l_HotbarWrapper_0 (copy), v23 (copy), v157 (copy), l_RunService_0 (copy), v163 (copy), v123 (copy), v14 (copy), l_HotbarFrame_0 (copy), v164 (copy), v0 (copy)
    v13.AddStateCallback(l_BottomFrame_0, "OnClose", function() --[[ Line: 567 ]]
        -- upvalues: l_HotbarWrapper_0 (ref)
        if not l_HotbarWrapper_0.EquippingState then
            return;
        else
            l_HotbarWrapper_0:SetEquippingState(false);
            return;
        end;
    end);
    v23.CurrentDragonChangedSignal:Connect(function() --[[ Line: 574 ]]
        -- upvalues: v157 (ref)
        v157(false);
    end);
    l_HotbarWrapper_0.HotbarChangedSignal:Connect(function() --[[ Line: 578 ]]

    end);
    l_RunService_0.Heartbeat:Connect(v163);
    l_HotbarWrapper_0.EquippedToolChangedSignal:Connect(v123);
    v14.InputTypeChanged:Connect(function() --[[ Line: 586 ]]
        -- upvalues: v123 (ref), v157 (ref)
        v123();
        v157(false);
    end);
    l_HotbarFrame_0:GetPropertyChangedSignal("Position"):Connect(v164);
    v23.BossFightSignal:Connect(function() --[[ Line: 593 ]]
        -- upvalues: v0 (ref)
        v0.UnequipTools();
    end);
end);
l_HotbarUsePotionGui_0:WaitForChild("ContainerFrame").Visible = false;
v157(true);
l_HotbarWrapper_0:ConnectToLoaded(function() --[[ Line: 602 ]]
    -- upvalues: v23 (copy), v49 (copy), v26 (copy), l_HotbarWrapper_0 (copy), v151 (copy)
    v23.BossFightSignal:Connect(v49);
    v26.PrimaryTutorialStageValue:GetPropertyChangedSignal("Value"):Connect(v49);
    for _, v166 in ipairs(l_HotbarWrapper_0.HotbarItems:GetChildren()) do
        task.spawn(v151, v166);
    end;
    v49();
end);
for _, v168 in ipairs({
    l_EmptyHotbarButton_0, 
    l_LargeEmptyHotbarButton_0
}) do
    v6.new(v168);
    v6:RegisterClick(v168, function() --[[ Line: 613 ]]
        -- upvalues: v15 (copy)
        v15.Open();
    end);
end;
l_EmptyHotbarButton_0.Position = l_HotbarFrame_0.Position;
return v0;