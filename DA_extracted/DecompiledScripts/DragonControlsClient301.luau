local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("InputTypeDetector");
local _ = l_Sonar_0("Signal");
local v11 = l_Sonar_0("Button");
local v12 = l_Sonar_0("DragonService");
local v13 = l_Sonar_0("DragonClassClient");
local v14 = l_Sonar_0("Maid");
local v15 = l_Sonar_0("GuiManager");
local _ = l_Sonar_0("DragonMovementClass");
local v17 = l_Sonar_0("GuiUtils");
local v18 = l_Sonar_0("FormatNumber");
local v19 = l_Sonar_0("LevelUtils");
local _ = l_Sonar_0("WorldService");
local v21 = l_Sonar_0("NotificationsClient");
local v22 = l_Sonar_0("TutorialService");
local v23 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("FishingClient");
local v25 = l_Sonar_0("spr");
local v26 = l_Sonar_0("GetAutoTargetFromPosition");
local v27 = l_Sonar_0("DragonBondingClient");
local v28 = l_Sonar_0("SpecialAttackUtils");
local v29 = require(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("InputImageLibrary");
local v30 = l_Sonar_0("Constants");
local l_MaxLevel_0 = v19.MaxLevel;
local l_FlyControlUseSpace_0 = game.Players.LocalPlayer:WaitForChild("Data"):WaitForChild("Settings"):WaitForChild("FlyControlUseSpace");
local v33 = {
    Keyboard = {
        Bite = Enum.KeyCode.F, 
        SpecialAttack = Enum.KeyCode.F, 
        Fire = Enum.UserInputType.MouseButton1, 
        Fly = l_FlyControlUseSpace_0.Value and Enum.KeyCode.Space or Enum.KeyCode.Q, 
        Dismount = l_FlyControlUseSpace_0.Value and Enum.KeyCode.Q or Enum.KeyCode.Space, 
        Sprint = Enum.KeyCode.LeftShift, 
        Roar = Enum.KeyCode.R, 
        Flair = Enum.KeyCode.T, 
        WalkSpeed = Enum.KeyCode.C
    }, 
    Gamepad = {
        Bite = Enum.KeyCode.ButtonL2, 
        SpecialAttack = Enum.KeyCode.ButtonL2, 
        Fire = Enum.KeyCode.ButtonR2, 
        Fly = Enum.KeyCode.ButtonY, 
        Dismount = Enum.KeyCode.ButtonA, 
        Sprint = Enum.KeyCode.ButtonB, 
        WalkSpeed = Enum.KeyCode.ButtonL3, 
        Roar = Enum.KeyCode.ButtonR1, 
        Flair = Enum.KeyCode.ButtonL1
    }
};
local v34 = {};
local v35 = {
    Fly = {
        [false] = "rbxassetid://13552838491", 
        [true] = "rbxassetid://13552838351", 
        Jump = "rbxassetid://13672847967"
    }, 
    WalkSpeed = {
        [false] = "rbxassetid://13617767544", 
        [true] = "rbxassetid://13617767415"
    }
};
local v39 = {
    Dash = function(_) --[[ Line: 85 ]] --[[ Name: Dash ]]
        -- upvalues: v30 (copy)
        if v30.CameraMode then
            return false;
        else
            return true;
        end;
    end, 
    SpecialAttack = function(v37) --[[ Line: 91 ]] --[[ Name: SpecialAttack ]]
        if v37.SpecialAttack then
            return true;
        else
            return false;
        end;
    end, 
    Bite = function(v38) --[[ Line: 97 ]] --[[ Name: Bite ]]
        if v38.SpecialAttack then
            return false;
        else
            return true;
        end;
    end
};
local l_DefaultGamepadCamera_0 = v30.DefaultGamepadCamera;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local v43 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerScripts_0 = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local l_BaseCamera_0 = require(l_PlayerScripts_0:WaitForChild("PlayerModule"):WaitForChild("CameraModule"):WaitForChild("BaseCamera"));
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_BottomFrame_0 = l_PlayerGui_0:WaitForChild("HUDGui"):WaitForChild("BottomFrame");
local l_CurrentDragonFrame_0 = l_BottomFrame_0:WaitForChild("CurrentDragonFrame");
local l_Other_0 = l_CurrentDragonFrame_0:WaitForChild("DragonControlsFrame"):WaitForChild("Other");
local l_MobileControlsFrame_0 = l_BottomFrame_0:WaitForChild("MobileControlsFrame");
local l_TouchGui_0 = l_PlayerGui_0:FindFirstChild("TouchGui");
local v52 = l_TouchGui_0 and l_TouchGui_0:FindFirstChild("TouchControlFrame");
local v53 = v52 and v52:FindFirstChild("JumpButton");
local v54 = v53 and v53.Size;
local l_StatusBars_0 = l_CurrentDragonFrame_0:WaitForChild("StatusBars");
local l_DragonHealthLabel_0 = l_StatusBars_0:WaitForChild("DragonHealthLabel");
local l_DragonExperienceLabel_0 = l_StatusBars_0:WaitForChild("ExperienceBarFrame"):WaitForChild("Frame"):WaitForChild("DragonExperienceLabel");
local l_DragonHungerLabel_0 = l_StatusBars_0:WaitForChild("StatusesFrame"):WaitForChild("Content"):WaitForChild("DragonHungerLabel");
local l_DragonBreathLabel_0 = l_BottomFrame_0:WaitForChild("CurrentDragonFrame"):WaitForChild("StatusBars"):WaitForChild("DragonBreathLabel");
local l_DragonBondLabel_0 = l_StatusBars_0:WaitForChild("StatusesFrameRight"):WaitForChild("Content"):WaitForChild("DragonBondLabel");
local l_Size_0 = l_BottomFrame_0.CurrentDragonFrame.StatusBars.Size;
local v62 = false;
local v63 = {};
local v64 = {};
local v65 = v14.new();
local l_FirstPersonChangedSignal_0 = v30.FirstPersonChangedSignal;
local v67 = {};
local v68 = v14.new();
local l_Attachment_0 = Instance.new("Attachment");
l_Attachment_0.Name = "DragonAutoTargetGuiAttachment";
l_Attachment_0.Parent = workspace.Terrain;
local l_BillboardGui_0 = Instance.new("BillboardGui");
l_BillboardGui_0.Name = "DragonAutoTargetGui";
l_BillboardGui_0.Enabled = true;
l_BillboardGui_0.Adornee = l_Attachment_0;
l_BillboardGui_0.AlwaysOnTop = true;
l_BillboardGui_0.SizeOffset = Vector2.new(0, -0.35);
l_BillboardGui_0.Parent = l_LocalPlayer_0.PlayerGui;
local l_ImageLabel_0 = Instance.new("ImageLabel");
l_ImageLabel_0.Image = "rbxassetid://7122284269";
l_ImageLabel_0.Size = UDim2.fromScale(1, 1);
l_ImageLabel_0.ZIndex = -100;
l_ImageLabel_0.BackgroundTransparency = 1;
l_ImageLabel_0.ImageTransparency = 1;
l_ImageLabel_0.Parent = l_BillboardGui_0;
local v72 = 0;
local v73 = false;
local v74 = nil;
local function v76(v75) --[[ Line: 187 ]] --[[ Name: setFocusedDragon ]]
    -- upvalues: v43 (copy), v30 (copy), v12 (copy), v13 (copy), l_LocalPlayer_0 (copy)
    if v43.CurrentDragon and v43.CurrentDragon.IsLocalPlayer then
        v30.FocusedDragon = v43.CurrentDragon;
    elseif v75 then
        v30.FocusedDragon = v75;
    else
        if v30.FocusedDragon and (not v30.FocusedDragon.DragonId or not v12.IsDragonEquipped(v43, v30.FocusedDragon.DragonId)) then
            v30.FocusedDragon = nil;
        end;
        v30.FocusedDragon = v13.GetDragonsFromPlayer(l_LocalPlayer_0)[1];
    end;
    v30.FocusedDragonSignal:Fire();
end;
local function v80(v77) --[[ Line: 224 ]] --[[ Name: setCurrentDragon ]]
    -- upvalues: v13 (copy), v43 (copy), l_LocalPlayer_0 (copy), v30 (copy), v76 (copy)
    local v78 = v77 and v77:FindFirstAncestorWhichIsA("Model");
    local v79 = v78 and v13.getDragonFromIndex(v78.PrimaryPart);
    if v79 then
        v43.CurrentDragon = v79;
        v43.RidingAnotherDragon = not (v79.Player == l_LocalPlayer_0);
        if v79 and v79.IsLocalPlayer then
            v79:_setRidingCameraDistance();
        end;
    else
        if v43.CurrentDragon and v43.CurrentDragon.MoverClass and v43.CurrentDragon.MoverClass.SetBoost and not v43.RidingAnotherDragon then
            v43.CurrentDragon.MoverClass:SetBoost(nil);
            v43.CurrentDragon:_setAttack(false, "Fire");
        end;
        v43.CurrentDragon = nil;
        v43.RidingAnotherDragon = false;
    end;
    v30.CurrentDragonChangedSignal:Fire();
    v76();
end;
local function v81() --[[ Line: 251 ]] --[[ Name: setMouseTargetFilter ]]
    -- upvalues: v30 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), v0 (copy)
    if v30.BondingMode then
        return;
    elseif v30.BossFight then
        l_l_LocalPlayer_0_Mouse_0.TargetFilter = v30.BossEntityFolder;
        return;
    else
        l_l_LocalPlayer_0_Mouse_0.TargetFilter = v0.GetMountedEntity() and workspace.Environment or nil;
        return;
    end;
end;
local function _(v82, v83) --[[ Line: 264 ]] --[[ Name: setInputButton ]]
    if v83 then
        v82.ControlLabel.Image = v83.Image;
        v82.ControlLabel.ShadowLabel.Image = v83.Image;
        v82.ControlLabel.ImageRectOffset = v83.ImageRectOffset;
        v82.ControlLabel.ShadowLabel.ImageRectOffset = v83.ImageRectOffset;
        v82.ControlLabel.ImageRectSize = v83.ImageRectSize;
        v82.ControlLabel.ShadowLabel.ImageRectSize = v83.ImageRectSize;
        return;
    else
        return;
    end;
end;
local function _(v85, v86) --[[ Line: 283 ]] --[[ Name: setMobileButtonVisibility ]]
    -- upvalues: v63 (copy), v54 (copy)
    if not v63[v85] then
        return;
    else
        v63[v85].Visible = v86;
        if v85 == "CoreGuiJump" then
            v63[v85].Size = v86 and v54 or UDim2.new(0, 0, 0, 0);
        end;
        return;
    end;
end;
local function _() --[[ Line: 295 ]] --[[ Name: getControls ]]
    -- upvalues: v33 (copy), v9 (copy)
    return v33[v9.GetInputTypeName()], v9.GetInputTypeName();
end;
local function v97() --[[ Line: 300 ]] --[[ Name: setDeviceControls ]]
    -- upvalues: v33 (copy), v9 (copy), v64 (copy), v34 (copy), l_Other_0 (copy), v63 (copy), l_BottomFrame_0 (copy), l_Size_0 (copy)
    local v89 = v33[v9.GetInputTypeName()];
    local v90 = v9.GetInputTypeName();
    if not v89 then
        for _, _ in pairs(v64) do

        end;
    else
        for v93, _ in pairs(v89) do
            local v95 = v64[v93];
            local v96 = v34[v90][v93];
            if v96 then
                v95.ControlLabel.Image = v96.Image;
                v95.ControlLabel.ShadowLabel.Image = v96.Image;
                v95.ControlLabel.ImageRectOffset = v96.ImageRectOffset;
                v95.ControlLabel.ShadowLabel.ImageRectOffset = v96.ImageRectOffset;
                v95.ControlLabel.ImageRectSize = v96.ImageRectSize;
                v95.ControlLabel.ShadowLabel.ImageRectSize = v96.ImageRectSize;
            end;
        end;
    end;
    l_Other_0.Visible = not v9.IsMobileInputType();
    if v63.ControlFrame then
        v63.ControlFrame.Visible = not l_Other_0.Visible;
    end;
    l_BottomFrame_0.CurrentDragonFrame.StatusBars.Size = v9.IsMobileInputType() and UDim2.fromScale(l_Size_0.X.Scale * 0.85, l_Size_0.Y.Scale) or l_Size_0;
end;
local function _(v98, v99) --[[ Line: 324 ]] --[[ Name: setControlButtonImage ]]
    -- upvalues: v64 (copy), v35 (copy), v63 (copy)
    v64[v98].HoverUpLabel.Image = v35[v98][v99] or v35[v98][false];
    if v63[v98] then
        v63[v98].HoverUpLabel.Image = v35[v98][v99] or v35[v98][false];
    end;
end;
local function v106(v101) --[[ Line: 334 ]] --[[ Name: setDragonHealthLabel ]]
    -- upvalues: v43 (copy), l_DragonHealthLabel_0 (copy), v18 (copy), l_TweenService_0 (copy)
    if not v43.CurrentDragon then
        return;
    else
        local l_Value_0 = v43.CurrentDragon.HealthValue.Value;
        local l_Value_1 = v43.CurrentDragon.MaxHealthValue.Value;
        l_DragonHealthLabel_0.AmountLabel.Text = v18.splice(l_Value_0) .. " / " .. v18.splice(l_Value_1) .. " HP";
        local v104 = math.clamp(l_Value_0 / l_Value_1, 0, 1);
        local v105 = UDim2.new(v104, 0, l_DragonHealthLabel_0.MoverLabel.Size.Y.Scale, 0);
        if not v101 then
            l_TweenService_0:Create(l_DragonHealthLabel_0.MoverLabel, TweenInfo.new(0.1), {
                Size = v105
            }):Play();
            return;
        else
            l_DragonHealthLabel_0.MoverLabel.Size = v105;
            return;
        end;
    end;
end;
local function v113(v107) --[[ Line: 356 ]] --[[ Name: setDragonExperienceLabel ]]
    -- upvalues: v43 (copy), v19 (copy), l_DragonExperienceLabel_0 (copy), l_MaxLevel_0 (copy), l_TweenService_0 (copy)
    if not v43.CurrentDragon then
        return;
    else
        local l_Value_2 = v43.CurrentDragon.LevelValue.Value;
        local l_Value_3 = v43.CurrentDragon.ExperienceValue.Value;
        local v110 = v19.GetExperienceTarget(v43.CurrentDragon.LevelValue.Value, v43.CurrentDragon.SpeciesData);
        l_DragonExperienceLabel_0.LevelLabel.Text = l_MaxLevel_0 <= l_Value_2 and "MAX" or l_Value_2;
        l_DragonExperienceLabel_0.AmountLabel.Text = l_Value_3 .. " / " .. v110;
        l_DragonExperienceLabel_0.AmountLabel.Visible = l_Value_2 < l_MaxLevel_0;
        local v111 = l_MaxLevel_0 <= l_Value_2 and 1 or math.clamp(l_Value_3 / v110, 0, 1);
        local v112 = UDim2.new(v111, 0, l_DragonExperienceLabel_0.MoverLabel.Size.Y.Scale, 0);
        if not v107 then
            l_TweenService_0:Create(l_DragonExperienceLabel_0.MoverLabel, TweenInfo.new(0.1), {
                Size = v112
            }):Play();
            return;
        else
            l_DragonExperienceLabel_0.MoverLabel.Size = v112;
            return;
        end;
    end;
end;
local v114 = nil;
local function v130(v115, v116) --[[ Line: 383 ]] --[[ Name: setDragonHungerLabel ]]
    -- upvalues: v43 (copy), l_DragonHungerLabel_0 (copy), v30 (copy), v114 (ref), l_TweenService_0 (copy)
    if not v43.CurrentDragon then
        return;
    else
        local l_Value_4 = v43.CurrentDragon.HungerValue.Value;
        local v118 = math.clamp(l_Value_4 / 100, 0, 1);
        local v119 = UDim2.new(0.5, 0, 1 - v118 + 1, 0);
        local v120 = UDim2.new(0.5, 0, v118, 0);
        local l_Circle_0 = l_DragonHungerLabel_0:WaitForChild("Circle");
        local l_Clipping_0 = l_Circle_0:WaitForChild("Button"):WaitForChild("Clipping");
        local l_Fill_0 = l_Clipping_0:WaitForChild("Fill");
        local l_IconLabel_0 = l_Circle_0:WaitForChild("IconLabel");
        local l_WarningFlashLabel_0 = l_Circle_0:WaitForChild("WarningFlashLabel");
        l_DragonHungerLabel_0:WaitForChild("HoverOverLabel").Text = string.format("%s/%s", l_Value_4, 100);
        l_DragonHungerLabel_0:WaitForChild("StatusLabel").Visible = v43.CurrentDragon.HungryValue.Value;
        l_IconLabel_0.Image = v43.CurrentDragon.HungryValue.Value and v30.Hunger.HungryIcon or v30.Hunger.NotHungryIcon;
        l_IconLabel_0:WaitForChild("HoverUpLabel").Image = l_IconLabel_0.Image;
        l_DragonHungerLabel_0:WaitForChild("HoverOverLabel").Position = v43.CurrentDragon.HungryValue.Value and UDim2.new(0.5, 0, -0.3, 0) or UDim2.new(0.5, 0, -0.01, 0);
        if v116 or v115 then
            local l_Button_0 = l_Circle_0:WaitForChild("Button");
            local v127 = tick();
            v114 = v127;
            if v43.CurrentDragon.HungryValue.Value then
                l_Circle_0.BackgroundColor3 = Color3.fromRGB(222, 62, 70);
                l_Button_0.BackgroundColor3 = Color3.fromRGB(92, 17, 13);
                task.spawn(function() --[[ Line: 416 ]]
                    -- upvalues: v127 (copy), v114 (ref), l_TweenService_0 (ref), l_IconLabel_0 (copy), l_WarningFlashLabel_0 (copy)
                    while v127 == v114 do
                        local v128 = l_TweenService_0:Create(l_IconLabel_0.UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Scale = 0.9
                        });
                        l_TweenService_0:Create(l_WarningFlashLabel_0, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.75
                        }):Play();
                        v128:Play();
                        v128.Completed:Wait();
                        if v127 == v114 then
                            local v129 = l_TweenService_0:Create(l_IconLabel_0.UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Scale = 1
                            });
                            l_TweenService_0:Create(l_WarningFlashLabel_0, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundTransparency = 1
                            }):Play();
                            v129:Play();
                            v129.Completed:Wait();
                        end;
                    end;
                end);
            else
                l_Circle_0.BackgroundColor3 = Color3.fromRGB(64, 51, 101);
                l_Button_0.BackgroundColor3 = Color3.fromRGB(24, 6, 62);
                l_TweenService_0:Create(l_IconLabel_0.UIScale, TweenInfo.new(0.1), {
                    Scale = 1
                }):Play();
                l_TweenService_0:Create(l_WarningFlashLabel_0, TweenInfo.new(0.1), {
                    BackgroundTransparency = 1
                }):Play();
            end;
        end;
        if v116 then
            return;
        elseif not v115 then
            l_TweenService_0:Create(l_Clipping_0, TweenInfo.new(0.05), {
                Position = v119
            }):Play();
            l_TweenService_0:Create(l_Fill_0, TweenInfo.new(0.05), {
                Position = v120
            }):Play();
            return;
        else
            l_Clipping_0.Position = v119;
            l_Fill_0.Position = v120;
            return;
        end;
    end;
end;
local v131 = {};
local function v151(v132, v133) --[[ Line: 457 ]] --[[ Name: setDragonBondLabel ]]
    -- upvalues: v43 (copy), l_DragonBondLabel_0 (copy), v30 (copy), v131 (copy), l_TweenService_0 (copy)
    v133 = v133 or {};
    for v134, v135 in {
        CurrentDragon = v43.CurrentDragon, 
        DragonBondLabel = l_DragonBondLabel_0, 
        OnlyUpdateState = false
    } do
        if v133[v134] == nil then
            v133[v134] = v135;
        end;
    end;
    if not v133.CurrentDragon then
        return;
    else
        local l_DragonBondLabel_1 = v133.DragonBondLabel;
        local l_Value_5 = v133.CurrentDragon.BondLevel.Value;
        local v138 = math.clamp(l_Value_5 / 100, 0, 1);
        local v139 = UDim2.new(0.5, 0, 1 - v138 + 1, 0);
        local v140 = UDim2.new(0.5, 0, v138, 0);
        local l_Circle_1 = l_DragonBondLabel_1:WaitForChild("Circle");
        local l_l_Circle_1_FirstChild_0 = l_Circle_1:FindFirstChild("Clipping", true);
        local l_l_Circle_1_FirstChild_1 = l_Circle_1:FindFirstChild("Fill", true);
        local l_l_Circle_1_FirstChild_2 = l_Circle_1:FindFirstChild("WarningFlashLabel", true);
        local l_l_Circle_1_FirstChild_3 = l_Circle_1:FindFirstChild("IconLabel", true);
        local l_UIScale_0 = l_l_Circle_1_FirstChild_3.UIScale;
        l_DragonBondLabel_1.HoverOverLabel.Text = string.format("%s/%s", tostring((math.floor(l_Value_5))), 100);
        l_DragonBondLabel_1.StatusLabel.Visible = v133.CurrentDragon.LonelyValue.Value;
        l_l_Circle_1_FirstChild_3.Image = v133.CurrentDragon.LonelyValue.Value and v30.Bonding.LonelyIcon or v30.Bonding.NotLonelyIcon;
        l_l_Circle_1_FirstChild_3:FindFirstChildOfClass("ImageLabel").Image = l_l_Circle_1_FirstChild_3.Image;
        l_DragonBondLabel_1:WaitForChild("HoverOverLabel").Position = v133.CurrentDragon.LonelyValue.Value and UDim2.new(0.5, 0, -0.3, 0) or UDim2.new(0.5, 0, -0.01, 0);
        if v133.OnlyUpdateState or v132 then
            local v147 = tick();
            v131[l_DragonBondLabel_1] = v147;
            local l_l_Circle_1_FirstChild_4 = l_Circle_1:FindFirstChild("Button", true);
            if v133.CurrentDragon.LonelyValue.Value then
                l_Circle_1.BackgroundColor3 = Color3.fromRGB(222, 62, 70);
                l_l_Circle_1_FirstChild_4.BackgroundColor3 = Color3.fromRGB(92, 17, 13);
                task.spawn(function() --[[ Line: 504 ]]
                    -- upvalues: l_DragonBondLabel_1 (copy), v147 (copy), v131 (ref), l_TweenService_0 (ref), l_UIScale_0 (copy), l_l_Circle_1_FirstChild_2 (copy)
                    while l_DragonBondLabel_1 and l_DragonBondLabel_1.Parent and v147 == v131[l_DragonBondLabel_1] do
                        local v149 = l_TweenService_0:Create(l_UIScale_0, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Scale = 0.9
                        });
                        l_TweenService_0:Create(l_l_Circle_1_FirstChild_2, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            BackgroundTransparency = 0.75
                        }):Play();
                        v149:Play();
                        v149.Completed:Wait();
                        if v147 == v131[l_DragonBondLabel_1] then
                            local v150 = l_TweenService_0:Create(l_UIScale_0, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Scale = 1
                            });
                            l_TweenService_0:Create(l_l_Circle_1_FirstChild_2, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                BackgroundTransparency = 1
                            }):Play();
                            v150:Play();
                            v150.Completed:Wait();
                        end;
                    end;
                    v131[l_DragonBondLabel_1] = nil;
                end);
            else
                l_Circle_1.BackgroundColor3 = Color3.fromRGB(64, 51, 101);
                l_l_Circle_1_FirstChild_4.BackgroundColor3 = Color3.fromRGB(24, 6, 62);
                l_TweenService_0:Create(l_UIScale_0, TweenInfo.new(0.1), {
                    Scale = 1
                }):Play();
                l_TweenService_0:Create(l_l_Circle_1_FirstChild_2, TweenInfo.new(0.1), {
                    BackgroundTransparency = 1
                }):Play();
            end;
        end;
        if v133.OnlyUpdateState then
            return;
        elseif not v132 then
            l_TweenService_0:Create(l_l_Circle_1_FirstChild_0, TweenInfo.new(0.05), {
                Position = v139
            }):Play();
            l_TweenService_0:Create(l_l_Circle_1_FirstChild_1, TweenInfo.new(0.05), {
                Position = v140
            }):Play();
            return;
        else
            l_l_Circle_1_FirstChild_0.Position = v139;
            l_l_Circle_1_FirstChild_1.Position = v140;
            return;
        end;
    end;
end;
v30.SetDragonBondLabel = v151;
local function v156(v152) --[[ Line: 553 ]] --[[ Name: setDragonBreathLabel ]]
    -- upvalues: v43 (copy), l_DragonBreathLabel_0 (copy), l_TweenService_0 (copy)
    if not v43.CurrentDragon then
        return;
    else
        local v153 = math.clamp(v43.CurrentDragon.Breath.BreathFuelValue.Value / v43.CurrentDragon.Breath.BreathCapacity, 0, 1);
        local v154 = UDim2.new(v153, 0, l_DragonBreathLabel_0.MoverLabel.Size.Y.Scale, 0);
        if not v152 then
            local v155 = l_TweenService_0:Create(l_DragonBreathLabel_0.MoverLabel, TweenInfo.new(0.5), {
                Size = v154
            });
            if v153 == 1 then
                v155.Completed:Connect(function() --[[ Line: 567 ]]
                    -- upvalues: l_DragonBreathLabel_0 (ref)
                    l_DragonBreathLabel_0.Visible = false;
                end);
            else
                l_DragonBreathLabel_0.Visible = v153 < 1;
            end;
            v155:Play();
            return;
        else
            l_DragonBreathLabel_0.MoverLabel.Size = v154;
            l_DragonBreathLabel_0.Visible = v153 < 1;
            return;
        end;
    end;
end;
local function v171(v157, v158) --[[ Line: 580 ]] --[[ Name: animateStatus ]]
    -- upvalues: v30 (copy), v25 (copy), l_TweenService_0 (copy)
    v158 = math.floor(v158);
    if v158 == 0 then
        return;
    else
        local v159 = v157.DefaultAmountLabel:Clone();
        v159.Position = v158 > 0 and UDim2.new(0.5, 0, -0.5, 0) or UDim2.new(0.5, 0, 0.5, 0);
        v159.Visible = true;
        local v160 = v158 > 0 and "+" or "";
        v159.AmountLabel.Text = v160 .. v158;
        v159.AmountLabel.UIGradient.Color = v158 > 0 and v30.GreenGradient.Color or v30.RedGradient.Color;
        v159.Name = tick();
        v159.Parent = v157;
        local v161 = {};
        local v162 = {};
        for _, v164 in v159:GetDescendants() do
            if v164:IsA("ImageLabel") or v164:IsA("ImageButton") then
                v161[v164] = {
                    ImageTransparency = v164.ImageTransparency
                };
                v162[v164] = {
                    ImageTransparency = 1
                };
                v164.ImageTransparency = 1;
            elseif v164:IsA("TextLabel") then
                v161[v164] = {
                    TextTransparency = v164.TextTransparency
                };
                v162[v164] = {
                    TextTransparency = 1
                };
                v164.TextTransparency = 1;
            elseif v164:IsA("UIStroke") then
                v161[v164] = {
                    Transparency = v164.Transparency
                };
                v162[v164] = {
                    Transparency = 1
                };
                v164.Transparency = 1;
            end;
        end;
        for _, v166 in v159:GetDescendants() do
            if v161[v166] then
                v25.target(v166, 1, 4, v161[v166]);
            end;
        end;
        local v167 = v158 > 0 and TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In) or TweenInfo.new(0.75);
        l_TweenService_0:Create(v159, v167, {
            Position = v158 > 0 and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(0.5, 0, -0.5, 0)
        }):Play();
        task.wait(v158 > 0 and 0.1 or 0.35);
        if v158 > 0 then
            task.delay(0.3, function() --[[ Line: 629 ]]
                -- upvalues: l_TweenService_0 (ref), v157 (copy)
                local v168 = l_TweenService_0:Create(v157.UIScale, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
                    Scale = 1.05
                });
                v168.Completed:Connect(function() --[[ Line: 631 ]]
                    -- upvalues: l_TweenService_0 (ref), v157 (ref)
                    l_TweenService_0:Create(v157.UIScale, TweenInfo.new(0.1), {
                        Scale = 1
                    }):Play();
                end);
                v168:Play();
            end);
        end;
        task.wait(v158 > 0 and 0.1 or 0.35);
        for _, v170 in v159:GetDescendants() do
            if v162[v170] then
                v25.target(v170, 1, 2, v162[v170]);
            end;
        end;
        task.wait(1);
        v162 = nil;
        v161 = nil;
        v159:Destroy();
        return;
    end;
end;
local function v173() --[[ Line: 654 ]] --[[ Name: getMobileDismountState ]]
    -- upvalues: v30 (copy), v0 (copy)
    if v30.BossFight then
        return;
    elseif v30.Dueling then
        return;
    elseif v30.Minigame == "Deathmatch" or v30.Minigame == "Football" or v30.Minigame == "FlyingRace" or v30.Minigame == "GroundRace" or v30.Minigame == "FlyingDeathRace" or v30.Minigame == "GroundDeathRace" or v30.MinigameDragonLockRiding then
        return;
    else
        local v172 = v0.GetMountedEntity();
        if v172 and v172.Flying then
            return;
        elseif v172 and v172.Jumping then
            return;
        else
            return true;
        end;
    end;
end;
local function v174() --[[ Line: 690 ]] --[[ Name: setJumpPower ]]
    -- upvalues: v30 (copy)
    v30.UpdateJumpPowerSignal:Fire();
end;
local function v177() --[[ Line: 695 ]] --[[ Name: setFlairButton ]]
    -- upvalues: v67 (copy), v64 (copy), v63 (copy), v0 (copy)
    if v67.Flair then
        v64.Flair.Visible = false;
        if v63 and v63.Flair then
            v63.Flair.Visible = false;
        end;
        return;
    else
        local v175 = v0.GetMountedEntity();
        local v176 = v175 and v175.CurrentFlair;
        v64.Flair.Visible = v176 and v176:_isCompatible();
        v64.Flair.ControlLabel.Visible = true;
        if not v63 then
            return;
        elseif not v63.Flair then
            return;
        else
            v63.Flair.Visible = v64.Flair.Visible;
            return;
        end;
    end;
end;
local function v190() --[[ Line: 719 ]] --[[ Name: setSpecialAttackButton ]]
    -- upvalues: v0 (copy), v64 (copy), v63 (copy), v28 (copy)
    local v178 = v0.GetMountedEntity();
    if not v178 then
        return;
    elseif not v178.SpecialAttackValue then
        return;
    else
        for _, v180 in pairs({
            v64, 
            v63
        }) do
            local l_SpecialAttack_0 = v180.SpecialAttack;
            if l_SpecialAttack_0 then
                local l_UsesLabel_0 = l_SpecialAttack_0:FindFirstChild("UsesLabel");
                local l_EnhancementLabel_0 = l_SpecialAttack_0:FindFirstChild("EnhancementLabel");
                local l_HoverOverLabel_0 = l_SpecialAttack_0:FindFirstChild("HoverOverLabel");
                local v185 = v28.GetEffectiveEnhancementsValue(v178.DragonValue);
                local v186 = v28.GetEffectiveUsesLeftValue(v178.DragonValue);
                local v187 = v185 and v185.Value or 0;
                local v188 = v186 and v186.Value or 0;
                if v28.CanEnhanceSpecialAttack(v178.DragonValue) then
                    l_EnhancementLabel_0.TextLabel.Text = v28.IsAtMaxEnhancements(v178.DragonValue) and "MAX" or "x" .. v187;
                    l_UsesLabel_0.Visible = false;
                    l_EnhancementLabel_0.Visible = v187 > 0;
                else
                    l_UsesLabel_0.Text = v188;
                    l_UsesLabel_0.Visible = true;
                    l_EnhancementLabel_0.Visible = false;
                end;
                local v189 = v28.GetSpecialAttackFromDragon(v178.DragonValue);
                if not v189 then
                    return;
                else
                    if v187 == 0 then
                        l_SpecialAttack_0.HoverUpLabel.Image = v189.NormalImage;
                        l_SpecialAttack_0.HoverUpLabel.UpperLabel.Image = v189.NormalImage;
                    else
                        l_SpecialAttack_0.HoverUpLabel.Image = v189.EnhancedImage;
                        l_SpecialAttack_0.HoverUpLabel.UpperLabel.Image = v189.EnhancedImage;
                    end;
                    if l_HoverOverLabel_0 then
                        l_HoverOverLabel_0.Text = v189.Name;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
local function v268() --[[ Line: 773 ]] --[[ Name: setCurrentDragonFrame ]]
    -- upvalues: v65 (copy), v0 (copy), l_CurrentDragonFrame_0 (copy), l_MobileControlsFrame_0 (copy), v63 (copy), v64 (copy), l_DragonBreathLabel_0 (copy), v17 (copy), l_RunService_0 (copy), v23 (copy), v35 (copy), v173 (copy), v30 (copy), v39 (copy), v28 (copy), v190 (copy), l_DragonHealthLabel_0 (copy), v106 (copy), l_DragonExperienceLabel_0 (copy), v113 (copy), l_DragonHungerLabel_0 (copy), v171 (copy), v130 (copy), l_DragonBondLabel_0 (copy), v151 (copy), v156 (copy), v177 (copy), l_TweenService_0 (copy), v54 (copy), v43 (copy)
    v65:DoCleaning();
    local v191 = v0.GetMountedEntity();
    if v191 then
        if v191.IsLocalPlayer then
            l_CurrentDragonFrame_0.Visible = true;
            l_MobileControlsFrame_0.Visible = true;
            if v63.CoreGuiJump then
                v63.CoreGuiJump.Visible = false;
                v63.CoreGuiJump.Size = UDim2.new(0, 0, 0, 0);
            end;
            for _, v193 in pairs({
                v64, 
                v63
            }) do
                for v194, v195 in pairs(v193) do
                    local v196 = v194 == "Fire" and "Breath" or v194 == "Sprint" and "Dash" or v194;
                    local l_CooldownLabel_0 = v195:FindFirstChild("CooldownLabel");
                    if l_CooldownLabel_0 then
                        local v198 = false;
                        if v196 == "Breath" then
                            v198 = l_DragonBreathLabel_0.CooldownLabel;
                        end;
                        local l_CooldownFrame_0 = v195.CooldownFrame;
                        v17.CreateDropShadowLabel(l_CooldownLabel_0);
                        if v196 == "Dash" then
                            local function _(v200) --[[ Line: 801 ]] --[[ Name: getTimeLeft ]]
                                -- upvalues: v191 (copy)
                                local v201 = v191.DataFolder:GetAttribute(v200) or 0;
                                return v201 - workspace:GetServerTimeNow(), v201;
                            end;
                            local function _() --[[ Line: 805 ]] --[[ Name: getDashesUsed ]]
                                -- upvalues: v191 (copy)
                                return v191.DataFolder:GetAttribute("DashesUsedIndex") or 0;
                            end;
                            local v204 = 0;
                            do
                                local l_v204_0 = v204;
                                local function v214(v206) --[[ Line: 810 ]] --[[ Name: setCooldown ]]
                                    -- upvalues: v191 (copy), l_v204_0 (ref), l_CooldownFrame_0 (copy), l_CooldownLabel_0 (copy)
                                    local v207 = v191.DataFolder:GetAttribute("NextDashCooldown") or 0;
                                    local v208 = v207 - workspace:GetServerTimeNow();
                                    local l_v207_0 = v207;
                                    if v208 > 0 then
                                        if v206 == "NextDashCooldown" then
                                            l_v204_0 = workspace:GetServerTimeNow();
                                        end;
                                        v207 = math.clamp((l_v207_0 - workspace:GetServerTimeNow()) / (l_v207_0 - l_v204_0), 0, 1);
                                        v208 = math.max(0, v208);
                                        l_CooldownFrame_0.Position = UDim2.new(0.5, 0, 1 - v207, 0);
                                        l_CooldownFrame_0.BackgroundLabel.Position = UDim2.new(0.5, 0, -(1 - v207), 0);
                                        if v207 > 0 then
                                            l_CooldownLabel_0.Text = ("%.1f"):format((tostring(v208)));
                                            return;
                                        end;
                                    else
                                        v207 = v191.DataFolder:GetAttribute("DashesUsedIndex") or 0;
                                        if v207 > 0 then
                                            if v206 == "NextDashReset" then
                                                l_v204_0 = workspace:GetServerTimeNow();
                                            end;
                                            local v210 = v191.DataFolder:GetAttribute("NextDashReset") or 0;
                                            local v211 = v210 - workspace:GetServerTimeNow();
                                            local l_v210_0 = v210;
                                            v210 = math.clamp((l_v210_0 - workspace:GetServerTimeNow()) / (l_v210_0 - l_v204_0), 0, 1);
                                            v211 = math.max(0, v211);
                                            if v210 > 0 then
                                                l_CooldownLabel_0.Text = ("%.1f"):format((tostring(v211)));
                                            end;
                                            l_CooldownLabel_0.Visible = v210 > 0;
                                            if l_CooldownLabel_0.Visible then
                                                local v213 = math.clamp(v207 / 3, 0, 1);
                                                l_CooldownFrame_0.Position = UDim2.new(0.5, 0, 1 - v213, 0);
                                                l_CooldownFrame_0.BackgroundLabel.Position = UDim2.new(0.5, 0, -(1 - v213), 0);
                                                l_CooldownFrame_0.Visible = true;
                                                return;
                                            else
                                                l_CooldownFrame_0.Visible = false;
                                                return;
                                            end;
                                        else
                                            l_CooldownLabel_0.Visible = false;
                                            l_CooldownFrame_0.Visible = false;
                                        end;
                                    end;
                                end;
                                v65:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 862 ]]
                                    -- upvalues: v214 (copy)
                                    v214();
                                end));
                                v65:GiveTask(v191.DataFolder:GetAttributeChangedSignal("NextDashReset"):Connect(function() --[[ Line: 866 ]]
                                    -- upvalues: v214 (copy)
                                    v214("NextDashReset");
                                end));
                                v65:GiveTask(v191.DataFolder:GetAttributeChangedSignal("NextDashCooldown"):Connect(function() --[[ Line: 871 ]]
                                    -- upvalues: v214 (copy)
                                    v214("NextDashCooldown");
                                end));
                                v65:GiveTask(v191.DataFolder:GetAttributeChangedSignal("DashesUsedIndex"):Connect(function() --[[ Line: 876 ]]
                                    -- upvalues: v214 (copy)
                                    v214();
                                end));
                                v214();
                            end;
                        elseif v196 == "Breath" then
                            local function _() --[[ Line: 882 ]] --[[ Name: getTimeLeft ]]
                                -- upvalues: v191 (copy), v196 (copy)
                                local v215 = v191.DataFolder:GetAttribute("Next" .. v196) or 0;
                                return v215 - workspace:GetServerTimeNow(), v215;
                            end;
                            local v217 = 0;
                            do
                                local l_v217_0 = v217;
                                local function v229(v219) --[[ Line: 888 ]] --[[ Name: setCooldown ]]
                                    -- upvalues: l_v217_0 (ref), v191 (copy), v196 (copy), l_CooldownLabel_0 (copy), v23 (ref), l_CooldownFrame_0 (copy), v198 (copy)
                                    if v219 then
                                        l_v217_0 = workspace:GetServerTimeNow();
                                    end;
                                    local v220 = math.clamp(v191.Breath.BreathFuelValue.Value / v191.Breath.BreathCapacity, 0, 1);
                                    local v221 = v191.DataFolder:GetAttribute("Next" .. v196) or 0;
                                    local v222 = v221 - workspace:GetServerTimeNow();
                                    local l_v221_0 = v221;
                                    v221 = math.clamp((l_v221_0 - workspace:GetServerTimeNow()) / (l_v221_0 - l_v217_0), 0, 1);
                                    v222 = math.max(0, v222);
                                    local v224 = l_v221_0 > 0;
                                    if v221 > 0 and v224 then
                                        l_CooldownLabel_0.Text = v222 < 5 and ("%.1f"):format((tostring(v222))) or v23.round(v222);
                                    end;
                                    if v220 <= 0 then
                                        l_CooldownFrame_0.Position = UDim2.new(0.5, 0, 1 - v221, 0);
                                        l_CooldownFrame_0.BackgroundLabel.Position = UDim2.new(0.5, 0, -(1 - v221), 0);
                                        local l_l_CooldownLabel_0_0 = l_CooldownLabel_0;
                                        local v226 = false;
                                        if v221 > 0 then
                                            v226 = v224;
                                        end;
                                        l_l_CooldownLabel_0_0.Visible = v226;
                                        l_CooldownFrame_0.Visible = l_CooldownLabel_0.Visible;
                                    else
                                        l_CooldownFrame_0.Position = UDim2.new(0.5, 0, v220, 0);
                                        l_CooldownFrame_0.BackgroundLabel.Position = UDim2.new(0.5, 0, -v220, 0);
                                        local l_l_CooldownLabel_0_1 = l_CooldownLabel_0;
                                        local v228 = false;
                                        if v221 > 0 then
                                            v228 = v224;
                                        end;
                                        l_l_CooldownLabel_0_1.Visible = v228;
                                        l_CooldownFrame_0.Visible = v220 < 1;
                                    end;
                                    if v198 then
                                        v198.Text = l_CooldownLabel_0.Text .. "s";
                                        v198.Visible = l_CooldownLabel_0.Visible;
                                    end;
                                end;
                                v65:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 928 ]]
                                    -- upvalues: v229 (copy)
                                    v229();
                                end));
                                v65:GiveTask(v191.DataFolder:GetAttributeChangedSignal("NextBreath"):Connect(function() --[[ Line: 932 ]]
                                    -- upvalues: v229 (copy)
                                    v229(true);
                                end));
                                v229();
                            end;
                        else
                            local function _() --[[ Line: 938 ]] --[[ Name: getTimeLeft ]]
                                -- upvalues: v191 (copy), v196 (copy)
                                local v230 = v191.DataFolder:GetAttribute("Next" .. v196) or 0;
                                return v230 - workspace:GetServerTimeNow(), v230;
                            end;
                            local v232 = 0;
                            do
                                local l_v232_0 = v232;
                                local function v238(v234) --[[ Line: 944 ]] --[[ Name: setCooldown ]]
                                    -- upvalues: l_v232_0 (ref), v191 (copy), v196 (copy), l_CooldownFrame_0 (copy), l_CooldownLabel_0 (copy), v23 (ref)
                                    if v234 then
                                        l_v232_0 = workspace:GetServerTimeNow();
                                    end;
                                    local v235 = v191.DataFolder:GetAttribute("Next" .. v196) or 0;
                                    local v236 = v235 - workspace:GetServerTimeNow();
                                    local l_v235_0 = v235;
                                    v235 = math.clamp((l_v235_0 - workspace:GetServerTimeNow()) / (l_v235_0 - l_v232_0), 0, 1);
                                    v236 = math.max(0, v236);
                                    l_CooldownFrame_0.Position = UDim2.new(0.5, 0, 1 - v235, 0);
                                    l_CooldownFrame_0.BackgroundLabel.Position = UDim2.new(0.5, 0, -(1 - v235), 0);
                                    if v235 > 0 then
                                        l_CooldownLabel_0.Text = v236 < 5 and ("%.1f"):format((tostring(v236))) or v23.round(v236);
                                    end;
                                    l_CooldownLabel_0.Visible = v235 > 0;
                                    l_CooldownFrame_0.Visible = l_CooldownLabel_0.Visible;
                                end;
                                v65:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 965 ]]
                                    -- upvalues: v238 (copy)
                                    v238();
                                end));
                                v65:GiveTask(v191.DataFolder:GetAttributeChangedSignal("Next" .. v196):Connect(function() --[[ Line: 969 ]]
                                    -- upvalues: v238 (copy)
                                    v238(true);
                                end));
                                v238();
                            end;
                        end;
                    end;
                end;
            end;
            if v191.FlyingChangedSignal then
                v65:GiveTask(v191.FlyingChangedSignal:Connect(function() --[[ Line: 980 ]]
                    -- upvalues: v191 (copy), v64 (ref), v35 (ref), v63 (ref), v173 (ref), v30 (ref)
                    local v239 = not v191.CanFly and "Jump" or v191.Flying;
                    v64.Fly.HoverUpLabel.Image = v35.Fly[v239] or v35.Fly[false];
                    if v63.Fly then
                        v63.Fly.HoverUpLabel.Image = v35.Fly[v239] or v35.Fly[false];
                    end;
                    v239 = v173();
                    if v63.Dismount then
                        v63.Dismount.Visible = v239;
                    end;
                    v30.UpdateJumpPowerSignal:Fire();
                end));
            end;
            local v240 = not v191.CanFly and "Jump" or v191.Flying;
            v64.Fly.HoverUpLabel.Image = v35.Fly[v240] or v35.Fly[false];
            if v63.Fly then
                v63.Fly.HoverUpLabel.Image = v35.Fly[v240] or v35.Fly[false];
            end;
            v240 = v173();
            if v63.Dismount then
                v63.Dismount.Visible = v240;
            end;
            v30.UpdateJumpPowerSignal:Fire();
            v240 = function() --[[ Line: 991 ]] --[[ Name: setSpecialAttackButtonVisibility ]]
                -- upvalues: v39 (ref), v191 (copy), v64 (ref), v63 (ref)
                if v39.SpecialAttack(v191) then
                    v64.SpecialAttack.Visible = true;
                    v64.Bite.Visible = false;
                    if v63.SpecialAttack then
                        v63.SpecialAttack.Visible = true;
                    end;
                    if not v63.Bite then
                        return;
                    else
                        v63.Bite.Visible = false;
                        return;
                    end;
                else
                    v64.SpecialAttack.Visible = false;
                    v64.Bite.Visible = true;
                    if v63.SpecialAttack then
                        v63.SpecialAttack.Visible = false;
                    end;
                    if not v63.Bite then
                        return;
                    else
                        v63.Bite.Visible = true;
                        return;
                    end;
                end;
            end;
            local v241 = v28.GetEffectiveSpecialAttackValueObject(v191.DragonValue);
            local v242 = v28.GetEffectiveUsesLeftValue(v191.DragonValue);
            local v243 = v28.GetEffectiveEnhancementsValue(v191.DragonValue);
            if v241 then
                v65:GiveTask(v241:GetPropertyChangedSignal("Value"):Connect(v190));
            end;
            if v242 then
                v65:GiveTask(v242:GetPropertyChangedSignal("Value"):Connect(v190));
            end;
            if v243 then
                v65:GiveTask(v243:GetPropertyChangedSignal("Value"):Connect(v190));
            end;
            v65:GiveTask(v191.SpecialAttackChangedSignal:Connect(function() --[[ Line: 1021 ]]
                -- upvalues: v190 (ref), v240 (copy)
                v190();
                v240();
            end));
            v190();
            v240();
            if v191.WalkSpeedChangedSignal then
                v65:GiveTask(v191.WalkSpeedChangedSignal:Connect(function() --[[ Line: 1031 ]]
                    -- upvalues: v191 (copy), v64 (ref), v35 (ref), v63 (ref)
                    local l_Walking_0 = v191.Walking;
                    v64.WalkSpeed.HoverUpLabel.Image = v35.WalkSpeed[l_Walking_0] or v35.WalkSpeed[false];
                    if v63.WalkSpeed then
                        v63.WalkSpeed.HoverUpLabel.Image = v35.WalkSpeed[l_Walking_0] or v35.WalkSpeed[false];
                    end;
                end));
            end;
            local l_Walking_1 = v191.Walking;
            v64.WalkSpeed.HoverUpLabel.Image = v35.WalkSpeed[l_Walking_1] or v35.WalkSpeed[false];
            if v63.WalkSpeed then
                v63.WalkSpeed.HoverUpLabel.Image = v35.WalkSpeed[l_Walking_1] or v35.WalkSpeed[false];
            end;
            if v191.HealthValue then
                l_DragonHealthLabel_0.Visible = true;
                v65:GiveTask(v191.MaxHealthValue:GetPropertyChangedSignal("Value"):Connect(v106));
                v65:GiveTask(v191.HealthValue:GetPropertyChangedSignal("Value"):Connect(v106));
                v106(true);
            else
                l_DragonHealthLabel_0.Visible = false;
            end;
            if v191.LevelValue then
                l_DragonExperienceLabel_0.Visible = true;
                v65:GiveTask(v191.LevelValue:GetPropertyChangedSignal("Value"):Connect(v113));
                v65:GiveTask(v191.ExperienceValue:GetPropertyChangedSignal("Value"):Connect(v113));
                v113(true);
            else
                l_DragonExperienceLabel_0.Visible = false;
            end;
            if v191.HungerValue then
                l_DragonHungerLabel_0.Visible = true;
                l_Walking_1 = v191.HungerValue.Value;
                do
                    local l_l_Walking_1_0 = l_Walking_1;
                    local function _() --[[ Line: 1072 ]] --[[ Name: updateStatDifference ]]
                        -- upvalues: v191 (copy), l_l_Walking_1_0 (ref), v171 (ref), l_DragonHungerLabel_0 (ref)
                        local l_Value_6 = v191.HungerValue.Value;
                        local v248 = l_Value_6 - l_l_Walking_1_0;
                        l_l_Walking_1_0 = l_Value_6;
                        task.spawn(v171, l_DragonHungerLabel_0, v248);
                    end;
                    v65:GiveTask(v191.HungryValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1080 ]]
                        -- upvalues: v130 (ref), v191 (copy), l_l_Walking_1_0 (ref), v171 (ref), l_DragonHungerLabel_0 (ref)
                        v130(nil, true);
                        local l_Value_7 = v191.HungerValue.Value;
                        local v251 = l_Value_7 - l_l_Walking_1_0;
                        l_l_Walking_1_0 = l_Value_7;
                        task.spawn(v171, l_DragonHungerLabel_0, v251);
                    end));
                    v65:GiveTask(v191.HungerValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1086 ]]
                        -- upvalues: v130 (ref), v191 (copy), l_l_Walking_1_0 (ref), v171 (ref), l_DragonHungerLabel_0 (ref)
                        v130();
                        local l_Value_8 = v191.HungerValue.Value;
                        local v253 = l_Value_8 - l_l_Walking_1_0;
                        l_l_Walking_1_0 = l_Value_8;
                        task.spawn(v171, l_DragonHungerLabel_0, v253);
                    end));
                    v130(true);
                end;
            else
                l_DragonHungerLabel_0.Visible = false;
            end;
            if v191.BondLevel then
                l_DragonBondLabel_0.Visible = true;
                l_Walking_1 = v191.BondLevel.Value;
                do
                    local l_l_Walking_1_1 = l_Walking_1;
                    local function _() --[[ Line: 1101 ]] --[[ Name: updateStatDifference ]]
                        -- upvalues: v191 (copy), l_l_Walking_1_1 (ref), v171 (ref), l_DragonBondLabel_0 (ref)
                        local l_Value_9 = v191.BondLevel.Value;
                        local v256 = l_Value_9 - l_l_Walking_1_1;
                        l_l_Walking_1_1 = l_Value_9;
                        task.spawn(v171, l_DragonBondLabel_0, v256);
                    end;
                    v65:GiveTask(v191.LonelyValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1109 ]]
                        -- upvalues: v151 (ref), v191 (copy), l_l_Walking_1_1 (ref), v171 (ref), l_DragonBondLabel_0 (ref)
                        v151(false, {
                            OnlyUpdateState = true
                        });
                        local l_Value_10 = v191.BondLevel.Value;
                        local v259 = l_Value_10 - l_l_Walking_1_1;
                        l_l_Walking_1_1 = l_Value_10;
                        task.spawn(v171, l_DragonBondLabel_0, v259);
                    end));
                    v65:GiveTask(v191.BondLevel:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1117 ]]
                        -- upvalues: v151 (ref), v191 (copy), l_l_Walking_1_1 (ref), v171 (ref), l_DragonBondLabel_0 (ref)
                        v151(false);
                        local l_Value_11 = v191.BondLevel.Value;
                        local v261 = l_Value_11 - l_l_Walking_1_1;
                        l_l_Walking_1_1 = l_Value_11;
                        task.spawn(v171, l_DragonBondLabel_0, v261);
                    end));
                    v151(true);
                end;
            else
                l_DragonBondLabel_0.Visible = false;
            end;
            if v191.Breath then
                v65:GiveTask(v191.Breath.BreathFuelValue:GetPropertyChangedSignal("Value"):Connect(v156));
                v156(true);
            else
                l_DragonBreathLabel_0.Visible = false;
            end;
            v65:GiveTask(v30.FlairChangedSignal:Connect(v177));
            v177();
            for _, v263 in pairs({
                v64, 
                v63
            }) do
                for _, v265 in pairs(v263) do
                    local l_HoverOverLabel_1 = v265:FindFirstChild("HoverOverLabel");
                    do
                        local l_l_HoverOverLabel_1_0 = l_HoverOverLabel_1;
                        if l_l_HoverOverLabel_1_0 and not v265:FindFirstChild("ControlDisplay") then
                            l_l_HoverOverLabel_1_0 = l_l_HoverOverLabel_1_0:Clone();
                            l_l_HoverOverLabel_1_0.Name = "ControlDisplay";
                            l_l_HoverOverLabel_1_0.TextTransparency = 1;
                            l_l_HoverOverLabel_1_0.UIStroke.Transparency = 1;
                            l_l_HoverOverLabel_1_0.Visible = true;
                            l_l_HoverOverLabel_1_0.Parent = v265;
                            l_TweenService_0:Create(l_l_HoverOverLabel_1_0, TweenInfo.new(0.5), {
                                TextTransparency = 0
                            }):Play();
                            l_TweenService_0:Create(l_l_HoverOverLabel_1_0.UIStroke, TweenInfo.new(0.5), {
                                Transparency = 0
                            }):Play();
                            task.delay(0.5, function() --[[ Line: 1164 ]]
                                -- upvalues: l_TweenService_0 (ref), l_l_HoverOverLabel_1_0 (ref)
                                task.wait(1);
                                l_TweenService_0:Create(l_l_HoverOverLabel_1_0, TweenInfo.new(0.1), {
                                    TextTransparency = 1
                                }):Play();
                                l_TweenService_0:Create(l_l_HoverOverLabel_1_0.UIStroke, TweenInfo.new(0.1), {
                                    Transparency = 1
                                }):Play();
                                task.wait(0.5);
                                l_l_HoverOverLabel_1_0:Destroy();
                            end);
                        end;
                    end;
                end;
            end;
            return;
        else
            l_MobileControlsFrame_0.Visible = false;
            if not v63.CoreGuiJump then
                return;
            else
                v63.CoreGuiJump.Visible = true;
                v63.CoreGuiJump.Size = v54 or UDim2.new(0, 0, 0, 0);
                return;
            end;
        end;
    else
        l_CurrentDragonFrame_0.Visible = false;
        l_MobileControlsFrame_0.Visible = false;
        if v63.CoreGuiJump then
            v63.CoreGuiJump.Visible = true;
            v63.CoreGuiJump.Size = v54 or UDim2.new(0, 0, 0, 0);
        end;
        if v43.Humanoid then
            v43.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        end;
        return;
    end;
end;
local function v272() --[[ Line: 1193 ]] --[[ Name: setInFirstPerson ]]
    -- upvalues: l_CurrentCamera_0 (copy), v43 (copy), v62 (ref), v30 (copy), l_FirstPersonChangedSignal_0 (copy)
    if not l_CurrentCamera_0.CameraSubject then
        return;
    else
        local v269 = l_CurrentCamera_0.CameraSubject:IsA("Humanoid") and v43.Head or l_CurrentCamera_0.CameraSubject;
        local v270 = (l_CurrentCamera_0.CFrame.Position - v269.Position).Magnitude < 2;
        local v271 = v270 ~= v62;
        v62 = v270;
        if v271 then
            v30.InFirstPerson = v270;
            l_FirstPersonChangedSignal_0:Fire();
        end;
        return;
    end;
end;
local function _() --[[ Line: 1211 ]] --[[ Name: getCameraConstraints ]]
    -- upvalues: v0 (copy), l_DefaultGamepadCamera_0 (copy)
    local v273 = v0.GetMountedEntity();
    if v273 and v273.CameraConstraints then
        return v273.CameraConstraints;
    else
        return l_DefaultGamepadCamera_0;
    end;
end;
local v284 = {
    Bite = function(v275) --[[ Line: 1221 ]] --[[ Name: Bite ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v275, "_setAttack") then
            return;
        else
            v275:_setAttack(true, "Bite");
            return;
        end;
    end, 
    SpecialAttack = function(v276) --[[ Line: 1227 ]] --[[ Name: SpecialAttack ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v276, "_setAttack") then
            return;
        else
            v276:_setAttack(true, "SpecialAttack");
            return;
        end;
    end, 
    Fire = function(v277) --[[ Line: 1233 ]] --[[ Name: Fire ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v277, "_setAttack") then
            return;
        elseif not v277.WantsBreath then
            v277:_setAttack(true, "Fire");
            return;
        else
            v277:_setAttack(false, "Fire");
            return;
        end;
    end, 
    Fly = function(v278) --[[ Line: 1243 ]] --[[ Name: Fly ]]
        -- upvalues: v30 (copy), v0 (copy), v21 (copy)
        if v30.Teleporting then
            return;
        elseif not v0.CanEntityDoAction(v278, "_setFlying") then
            return;
        elseif v30.DisableFlying and v278.CanFly then
            v21.Notify({
                Type = "DragonFlying", 
                Preset = "Red", 
                Message = "You can't do that right now!"
            });
            return;
        elseif v278.CanFly then
            v278:_setFlying(not v278.Flying);
            return;
        else
            v278:_jump();
            return;
        end;
    end, 
    Sprint = function(v279) --[[ Line: 1267 ]] --[[ Name: Sprint ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v279, "_dash") then
            return;
        else
            v279:_dash();
            return;
        end;
    end, 
    Dismount = function(v280) --[[ Line: 1273 ]] --[[ Name: Dismount ]]
        -- upvalues: v173 (copy)
        if not v173() then
            return;
        else
            v280:_removeFromSeat();
            return;
        end;
    end, 
    Roar = function(v281) --[[ Line: 1279 ]] --[[ Name: Roar ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v281, "_roar") then
            return;
        else
            v281:_roar();
            return;
        end;
    end, 
    Flair = function(v282) --[[ Line: 1285 ]] --[[ Name: Flair ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v282, "_flair") then
            return;
        else
            v282:_flair();
            return;
        end;
    end, 
    WalkSpeed = function(v283) --[[ Line: 1291 ]] --[[ Name: WalkSpeed ]]
        -- upvalues: v0 (copy)
        if not v0.CanEntityDoAction(v283, "_walkSpeed") then
            return;
        else
            v283:_walkSpeed(not v283.Walking);
            return;
        end;
    end
};
v0.GetEntityToControl = function() --[[ Line: 1300 ]] --[[ Name: GetEntityToControl ]]
    -- upvalues: v0 (copy)
    local v285 = v0.GetMountedEntity();
    if not v285 then
        return;
    elseif not v285.IsLocalPlayer then
        return;
    else
        return v285;
    end;
end;
v0.GetMountedEntity = function() --[[ Line: 1313 ]] --[[ Name: GetMountedEntity ]]
    -- upvalues: v43 (copy)
    return v43.CurrentDragon;
end;
v0.CanEntityDoAction = function(v286, v287, v288) --[[ Line: 1318 ]] --[[ Name: CanEntityDoAction ]]
    -- upvalues: v30 (copy), v21 (copy), v67 (copy), v39 (copy)
    if v30.DisableInputs then
        if not v30.InCutscene then
            v21.Notify({
                Type = "DragonInputs", 
                Preset = "Red", 
                Message = "You can't do that right now!"
            });
        end;
        return;
    elseif v288 and v67[v288] then
        return;
    elseif v39[v288] and not v39[v288](v286) then
        return;
    elseif not v287 then
        return true;
    else
        return v286[v287];
    end;
end;
v0.SetBottomFrame = function(v289) --[[ Line: 1347 ]] --[[ Name: SetBottomFrame ]]
    -- upvalues: v15 (copy), l_BottomFrame_0 (copy)
    if v289 then
        v15.OpenFrame(l_BottomFrame_0);
        return;
    else
        v15.CloseFrame(l_BottomFrame_0);
        return;
    end;
end;
v0.SetControls = function(v290) --[[ Line: 1356 ]] --[[ Name: SetControls ]]
    -- upvalues: v67 (copy), v177 (copy), v64 (copy), v63 (copy)
    for v291, v292 in pairs(v290) do
        if v292 then
            v67[v291] = nil;
            if v291 == "Flair" then
                v177();
            else
                local v293 = v64[v291];
                v293.BlankLabel.Visible = false;
                v293.ControlLabel.Visible = true;
                local v294 = v63 and v63[v291];
                if v294 then
                    v294.BlankLabel.Visible = false;
                end;
            end;
        else
            v67[v291] = true;
            local v295 = v64[v291];
            v295.BlankLabel.Visible = true;
            v295.ControlLabel.Visible = false;
            local v296 = v63 and v63[v291];
            if v296 then
                v296.BlankLabel.Visible = true;
            end;
        end;
    end;
end;
v0.GetControlImage = function(v297) --[[ Line: 1391 ]] --[[ Name: GetControlImage ]]
    -- upvalues: v33 (copy), v9 (copy), v34 (copy)
    local v298 = v33[v9.GetInputTypeName()];
    local v299 = v9.GetInputTypeName();
    if not v298 then
        return;
    else
        return v34[v299][v297];
    end;
end;
v30.GetMountedEntity = v0.GetMountedEntity;
v30.SeatChangedSignal:Connect(v80);
v30.DragonEquippedSignal:Connect(function(_, v301, v302) --[[ Line: 1403 ]]
    -- upvalues: v76 (copy)
    v76(v301 and v302 or nil);
end);
v30.CurrentDragonChangedSignal:Connect(v268);
v268();
v30.UpdateTargetFilterSignal:Connect(v81);
v30.BossFightSignal:Connect(v81);
v30.CurrentDragonChangedSignal:Connect(v81);
if not v30.BondingMode then
    if v30.BossFight then
        l_l_LocalPlayer_0_Mouse_0.TargetFilter = v30.BossEntityFolder;
    else
        l_l_LocalPlayer_0_Mouse_0.TargetFilter = v0.GetMountedEntity() and workspace.Environment or nil;
    end;
end;
v30.CurrentDragonChangedSignal:Connect(v174);
v30.BossFightSignal:Connect(v174);
v30.DuelFightSignal:Connect(v174);
v30.MinigameSignal:Connect(v174);
v43.CharacterAddedSignal:Connect(v174);
v30.UpdateJumpPowerSignal:Fire();
v30.CurrentDragonChangedSignal:Connect(function() --[[ Line: 1421 ]]
    -- upvalues: v43 (copy), v131 (copy), l_DragonBondLabel_0 (copy)
    if v43.CurrentDragon then
        return;
    else
        v131[l_DragonBondLabel_0] = nil;
        return;
    end;
end);
v15.AddFrame(l_BottomFrame_0, {
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_BottomFrame_0.Position, 
    ClosePosition = UDim2.new(0, 0, 0.5, 0), 
    MobileOpenPosition = UDim2.fromOffset(0, -10), 
    CheckVisibility = function() --[[ Line: 1438 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v30 (copy)
        return not v30.HideAllHUD;
    end
});
l_BaseCamera_0.GamepadZoomPress = function(v303) --[[ Line: 1443 ]] --[[ Name: GamepadZoomPress ]]
    -- upvalues: v0 (copy), l_DefaultGamepadCamera_0 (copy)
    local l_v303_CameraToSubjectDistance_0 = v303:GetCameraToSubjectDistance();
    local v305 = v0.GetMountedEntity();
    local v306 = if v305 and v305.CameraConstraints then v305.CameraConstraints else l_DefaultGamepadCamera_0;
    if (v306[2] + v306[3]) / 2 < l_v303_CameraToSubjectDistance_0 then
        v303:SetCameraToSubjectDistance(v306[2]);
        return;
    elseif (v306[1] + v306[2]) / 2 < l_v303_CameraToSubjectDistance_0 then
        v303:SetCameraToSubjectDistance(v306[1]);
        return;
    else
        v303:SetCameraToSubjectDistance(v306[3]);
        return;
    end;
end;
local function v307() --[[ Line: 1457 ]] --[[ Name: updateFlyingControls ]]
    -- upvalues: v33 (copy), l_FlyControlUseSpace_0 (copy), v34 (copy), v29 (copy), v97 (copy), v30 (copy)
    v33.Keyboard.Fly = l_FlyControlUseSpace_0.Value and Enum.KeyCode.Space or Enum.KeyCode.Q;
    v33.Keyboard.Dismount = l_FlyControlUseSpace_0.Value and Enum.KeyCode.Q or Enum.KeyCode.Space;
    v34.Keyboard.Fly = v29:GetScaledImageLabel(v33.Keyboard.Fly, "Dark", "Keyboard");
    v34.Keyboard.Dismount = v29:GetScaledImageLabel(v33.Keyboard.Dismount, "Dark", "Keyboard");
    v97();
    v30.UpdateJumpPowerSignal:Fire();
end;
local function _(v308) --[[ Line: 1469 ]] --[[ Name: checkFlyingControlKeyboardInput ]]
    -- upvalues: v33 (copy)
    return v308 == v33.Keyboard.Fly;
end;
local function _(v310) --[[ Line: 1473 ]] --[[ Name: checkDismountControlKeyboardInput ]]
    -- upvalues: v33 (copy)
    return v310 == v33.Keyboard.Dismount;
end;
local function v322() --[[ Line: 1477 ]] --[[ Name: updateDragonTargetting ]]
    -- upvalues: v68 (copy), l_TweenService_0 (copy), l_ImageLabel_0 (copy), v43 (copy), l_RunService_0 (copy), l_LocalPlayer_0 (copy), v26 (copy), v30 (copy), v28 (copy), v74 (ref), v72 (ref), l_Attachment_0 (copy), v73 (ref)
    v68:DoCleaning();
    l_TweenService_0:Create(l_ImageLabel_0, TweenInfo.new(0.1), {
        ImageTransparency = 1
    }):Play();
    if not v43.CurrentDragon then
        return;
    else
        local l_CurrentDragon_0 = v43.CurrentDragon;
        v68:GiveTask(l_RunService_0.Heartbeat:Connect(function(v313) --[[ Line: 1487 ]]
            -- upvalues: l_LocalPlayer_0 (ref), v26 (ref), l_CurrentDragon_0 (copy), v30 (ref), v28 (ref), v74 (ref), v72 (ref), l_Attachment_0 (ref), v73 (ref), l_TweenService_0 (ref), l_ImageLabel_0 (ref), v43 (ref)
            local l_p_0 = l_LocalPlayer_0:GetMouse().Hit.p;
            local l_v26_0 = v26;
            local l_l_p_0_0 = l_p_0;
            local v317 = {
                MustBeNearPosition = l_CurrentDragon_0.PrimaryPart.Position, 
                Distance = l_CurrentDragon_0.Breath.MaxBreathDistance, 
                Boss = true, 
                Mobs = true, 
                Destructible = true, 
                Crop = true
            };
            local v318 = true;
            if v30.Minigame ~= "FlyingDeathRace" then
                v318 = v30.Minigame == "GroundDeathRace";
            end;
            v317.Players = v318;
            l_v26_0 = l_v26_0(l_l_p_0_0, v317);
            l_l_p_0_0 = nil;
            v317 = v28.GetSpecialAttackFromDragon(l_CurrentDragon_0.DragonValue);
            if v317 then
                l_l_p_0_0 = v28.GetSpecialAttackAutoTarget(l_CurrentDragon_0, l_p_0);
                if l_l_p_0_0 and l_l_p_0_0.PrimaryPart then
                    v318 = 0;
                    if v317.Name == "Snowball" then
                        v318 = v30.Minigame == "Snowdown" and 400 or 100;
                    elseif v317.Name == "Fireball" then
                        v318 = 100;
                    end;
                    if v318 > 0 and v318 * 2 < (l_l_p_0_0.PrimaryPart.Position - l_CurrentDragon_0.PrimaryPart.Position).Magnitude then
                        l_l_p_0_0 = nil;
                    end;
                end;
                l_CurrentDragon_0.SpecialAttackAutoTarget = l_l_p_0_0;
            else
                l_CurrentDragon_0.SpecialAttackAutoTarget = nil;
            end;
            if not v74 then
                v74 = l_p_0;
            end;
            v318 = v74;
            if l_v26_0 then
                v318 = if l_v26_0._getTargetPosition then l_v26_0:_getTargetPosition() else l_v26_0.PrimaryPart.Position;
                v74 = v318;
                v72 = tick();
            elseif l_l_p_0_0 then
                v318 = if l_l_p_0_0._getTargetPosition then l_l_p_0_0:_getTargetPosition() else l_l_p_0_0.PrimaryPart.Position;
                v74 = v318;
                v72 = tick();
            elseif tick() - v72 > 0.25 then
                v74 = l_p_0;
                v318 = v74;
            end;
            local v319 = math.max(15 * v313, 0.1);
            l_Attachment_0.WorldPosition = l_Attachment_0.WorldPosition:Lerp(v318, v319);
            local l_v73_0 = v73;
            local v321 = true;
            if l_v26_0 == nil then
                v321 = l_l_p_0_0 ~= nil;
            end;
            v73 = v321;
            if l_v73_0 ~= v73 then
                l_TweenService_0:Create(l_ImageLabel_0, TweenInfo.new(0.1), {
                    ImageTransparency = v73 and 0 or 1
                }):Play();
            end;
            v43.CurrentDragon.Breath:_setNewTarget(l_v26_0);
        end));
        return;
    end;
end;
local function _() --[[ Line: 1571 ]] --[[ Name: updateDragonTargetBillboard ]]
    -- upvalues: v9 (copy), l_BillboardGui_0 (copy)
    local v323 = v9.IsMobileInputType() and 0.75 or 1;
    l_BillboardGui_0.Size = UDim2.fromOffset(32 * v323, 32 * v323);
end;
for v325, v326 in pairs(v33) do
    if not v34[v325] then
        v34[v325] = {};
    end;
    for v327, v328 in pairs(v326) do
        v34[v325][v327] = v29:GetScaledImageLabel(v328, "Dark", v325);
    end;
end;
l_FlyControlUseSpace_0:GetPropertyChangedSignal("Value"):Connect(v307);
for _, v330 in pairs(l_Other_0:GetChildren()) do
    if v330:IsA("ImageButton") then
        v64[v330.Name] = v330;
        v330.HoverUpLabel:GetPropertyChangedSignal("Image"):Connect(function() --[[ Line: 1596 ]]
            -- upvalues: v330 (copy)
            v330.HoverUpLabel.UpperLabel.Image = v330.HoverUpLabel.Image;
        end);
        v11.new(v330);
        v11:RegisterClickDown(v330, function() --[[ Line: 1601 ]]
            -- upvalues: v0 (copy), v67 (copy), v330 (copy), v30 (copy), v22 (copy), v21 (copy), v284 (copy)
            local v331 = v0.GetEntityToControl();
            if not v331 then
                return;
            elseif v67[v330.Name] then
                if v30.InTutorial then
                    v22.NotifyCannotDoAction(v330.Name);
                    return;
                else
                    v21.Notify({
                        Preset = "Red", 
                        Message = "You cannot do that right now!", 
                        Type = "CannotDoAction"
                    });
                    return;
                end;
            else
                v284[v330.Name](v331);
                return;
            end;
        end);
    end;
end;
l_MobileControlsFrame_0.Position = UDim2.fromOffset(v17.GetDeviceScreenOffset("X") * 0.75, 10);
if l_TouchGui_0 and v53 then
    local v332 = v52:Clone();
    local l_JumpButton_0 = v332.JumpButton;
    l_JumpButton_0.ImageTransparency = 1;
    l_JumpButton_0.Active = false;
    v332.Visible = false;
    v332.Parent = l_MobileControlsFrame_0;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.Size = UDim2.fromScale(1, 1);
    l_Frame_0.AnchorPoint = Vector2.new(1, 1);
    l_Frame_0.Position = UDim2.fromScale(1, 1);
    local l_UIScale_1 = Instance.new("UIScale");
    l_UIScale_1.Scale = 1.25;
    l_UIScale_1.Parent = l_Frame_0;
    l_Frame_0.Parent = l_JumpButton_0;
    l_BottomFrame_0.CurrentDragonFrame.Size = UDim2.new(1, 0, 0.1, (math.clamp(v23.map(l_JumpButton_0.Size.X.Offset, 70, 120, 18, 0), 0, 18)));
    l_BottomFrame_0.HotbarContainerFrame.Size = l_BottomFrame_0.CurrentDragonFrame.Size;
    for _, v337 in pairs(v332:GetChildren()) do
        if v337 ~= l_JumpButton_0 then
            v337:Destroy();
        end;
    end;
    v63.ControlFrame = v332;
    v63.CoreGuiJump = v53;
    for _, v339 in pairs(l_MobileControlsFrame_0:WaitForChild("MobileHUDButtons"):GetChildren()) do
        v63[v339.Name] = v339;
        v339.Visible = true;
        v339.Parent = l_Frame_0;
    end;
    task.spawn(function() --[[ Line: 1672 ]]
        -- upvalues: v43 (copy), v173 (copy), v63 (copy)
        if not v43.Humanoid then
            v43.CharacterAddedSignal:Wait();
        end;
        v43.Humanoid.StateChanged:Connect(function(_, _) --[[ Line: 1676 ]]
            -- upvalues: v173 (ref), v63 (ref)
            local v342 = v173();
            if not v63.Dismount then
                return;
            else
                v63.Dismount.Visible = v342;
                return;
            end;
        end);
    end);
    v30.BossFightSignal:Connect(function() --[[ Line: 1680 ]]
        -- upvalues: v173 (copy), v63 (copy)
        local v343 = v173();
        if not v63.Dismount then
            return;
        else
            v63.Dismount.Visible = v343;
            return;
        end;
    end);
    v30.DuelFightSignal:Connect(function() --[[ Line: 1683 ]]
        -- upvalues: v173 (copy), v63 (copy)
        local v344 = v173();
        if not v63.Dismount then
            return;
        else
            v63.Dismount.Visible = v344;
            return;
        end;
    end);
    v30.MinigameSignal:Connect(function() --[[ Line: 1686 ]]
        -- upvalues: v173 (copy), v63 (copy)
        local v345 = v173();
        if not v63.Dismount then
            return;
        else
            v63.Dismount.Visible = v345;
            return;
        end;
    end);
    for _, v347 in pairs(v63) do
        if v347:IsA("ImageButton") and v347:FindFirstChild("HoverUpLabel") then
            v347.HoverUpLabel:GetPropertyChangedSignal("Image"):Connect(function() --[[ Line: 1699 ]]
                -- upvalues: v347 (copy)
                v347.HoverUpLabel.UpperLabel.Image = v347.HoverUpLabel.Image;
            end);
            v11.new(v347);
            v11:RegisterClickDown(v347, function() --[[ Line: 1704 ]]
                -- upvalues: v0 (copy), v67 (copy), v347 (copy), v30 (copy), v22 (copy), v21 (copy), v284 (copy)
                local v348 = v0.GetEntityToControl();
                if not v348 then
                    return;
                elseif v67[v347.Name] then
                    if v30.InTutorial then
                        v22.NotifyCannotDoAction(v347.Name);
                        return;
                    else
                        v21.Notify({
                            Preset = "Red", 
                            Message = "You cannot do that right now!", 
                            Type = "CannotDoAction"
                        });
                        return;
                    end;
                else
                    v284[v347.Name](v348);
                    return;
                end;
            end);
        end;
    end;
end;
v11.new(l_DragonHungerLabel_0:FindFirstChild("Button", true), {
    HoverUpLabel = l_DragonHungerLabel_0:FindFirstChild("IconLabel", true), 
    HoverOverLabel = l_DragonHungerLabel_0:FindFirstChild("HoverOverLabel", true)
});
v11:RegisterClickDown(l_DragonHungerLabel_0:FindFirstChild("Button", true), function() --[[ Line: 1734 ]]
    -- upvalues: v0 (copy), v43 (copy), v8 (copy), l_Sonar_0 (copy), l_LocalPlayer_0 (copy)
    local v349 = v0.GetMountedEntity();
    if v349.ToolInteractMenu and v349.ToolInteractMenu.InteractGui.Enabled then
        local l_EquippedTool_0 = v43.HotbarWrapper.EquippedTool;
        local v351 = v8.GetObjectFromName(l_EquippedTool_0.Name);
        if not v351 then
            return false;
        elseif v351.Category ~= "Food" then
            return;
        else
            v349.ToolInteractMenu.MainOption:_run();
            return;
        end;
    else
        l_Sonar_0("MyDragonsGui").SetInventorySelectedDragon(v349.DragonValue);
        l_Sonar_0("InventoryGui").SetActiveTabs({
            "Food", 
            "Potions"
        });
        l_Sonar_0("InventoryGui").SetSelectFrame("Feeding");
        l_Sonar_0("InventoryGui").SetIssueCheck(function(v352) --[[ Line: 1763 ]]
            -- upvalues: v349 (copy)
            if v352.ModelType then
                return not v349.SpeciesData.HasLegacyModel;
            else
                return;
            end;
        end);
        l_Sonar_0("InventoryGui").OpenWithReturnFrame(nil, "Food");
        l_Sonar_0("DragonOverlayGui").OpenWithDragon({
            ViewType = "Inventory", 
            Dragon = v349.DragonValue, 
            Owner = l_LocalPlayer_0, 
            Position = UDim2.new(0.15, 0, 0.75, 0)
        });
        return;
    end;
end);
v11.new(l_DragonBondLabel_0:FindFirstChild("Button", true), {
    HoverUpLabel = l_DragonBondLabel_0:FindFirstChild("IconLabel", true), 
    HoverOverLabel = l_DragonBondLabel_0:FindFirstChild("HoverOverLabel", true)
});
v11:RegisterClickDown(l_DragonBondLabel_0:FindFirstChild("Button", true), function() --[[ Line: 1784 ]]
    -- upvalues: v22 (copy), v43 (copy), v0 (copy), v30 (copy), v27 (copy)
    local v353 = v22.GetPrimaryStage(v43) == "SkillsIntroduction";
    local v354 = v0.GetMountedEntity();
    if v354.InteractMenu.InteractGui.Enabled then
        v354.InteractMenu:_closeMenu();
        return;
    else
        if not v30.BondingMode then
            if v353 then
                v27.BondWithDragon({
                    Dragon = v354.DragonValue, 
                    Mood = "Bored"
                });
                return;
            else
                v354.InteractMenu:_openMenu();
                v354.BondingInteractOption:_run();
            end;
        end;
        return;
    end;
end);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Flying", function(_, v356, v357) --[[ Line: 1807 ]]
    -- upvalues: v0 (copy), v33 (copy), v67 (copy), v30 (copy), v21 (copy)
    if v356 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v358 = v0.GetEntityToControl();
        if not v358 then
            return Enum.ContextActionResult.Pass;
        elseif v357.KeyCode == v33.Keyboard.Fly or v357.KeyCode == Enum.KeyCode.ButtonY then
            if v67.Fly then
                return Enum.ContextActionResult.Sink;
            elseif not v0.CanEntityDoAction(v358, "_setFlying", "Fly") then
                return Enum.ContextActionResult.Pass;
            elseif v30.DisableFlying and v358.CanFly then
                v21.Notify({
                    Type = "DragonFlying", 
                    Preset = "Red", 
                    Message = "You can't do that right now!"
                });
                return Enum.ContextActionResult.Pass;
            elseif v358.Flying and v358.MoverClass and v358.MoverClass:IsFiring() then
                return Enum.ContextActionResult.Pass;
            else
                if v358.CanFly then
                    v358:_setFlying(not v358.Flying);
                else
                    v358:_jump();
                end;
                return Enum.ContextActionResult.Sink;
            end;
        else
            return Enum.ContextActionResult.Pass;
        end;
    end;
end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Space, Enum.KeyCode.Q, Enum.KeyCode.ButtonY);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Dismount", function(_, v360, v361) --[[ Line: 1854 ]]
    -- upvalues: v0 (copy), v33 (copy), v173 (copy)
    if v360 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v362 = v0.GetEntityToControl();
        if not v362 then
            return Enum.ContextActionResult.Pass;
        elseif v361.KeyCode == v33.Keyboard.Dismount or v361.KeyCode == Enum.KeyCode.ButtonA then
            if not v0.CanEntityDoAction(v362, "_removeFromSeat", "Dismount") then
                return Enum.ContextActionResult.Pass;
            elseif not v173() then
                return Enum.ContextActionResult.Pass;
            elseif v362.Flying or v362.Jumping then
                return Enum.ContextActionResult.Pass;
            else
                v362:_removeFromSeat();
                return Enum.ContextActionResult.Sink;
            end;
        else
            return Enum.ContextActionResult.Pass;
        end;
    end;
end, false, 3, Enum.KeyCode.Q, Enum.KeyCode.Space, Enum.KeyCode.ButtonA);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Flair", function(_, v364, _) --[[ Line: 1886 ]]
    -- upvalues: v0 (copy)
    if v364 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v366 = v0.GetEntityToControl();
        if not v366 then
            return Enum.ContextActionResult.Pass;
        elseif not v0.CanEntityDoAction(v366, "_flair", "Flair") then
            return Enum.ContextActionResult.Pass;
        else
            v366:_flair();
            return;
        end;
    end;
end, false, 1, v33.Keyboard.Flair, v33.Gamepad.Flair);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Walk", function(_, v368, _) --[[ Line: 1903 ]]
    -- upvalues: v0 (copy)
    if v368 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v370 = v0.GetEntityToControl();
        if not v370 then
            return Enum.ContextActionResult.Pass;
        elseif not v0.CanEntityDoAction(v370, "_walkSpeed", "WalkSpeed") then
            return Enum.ContextActionResult.Pass;
        else
            v370:_walkSpeed(not v370.Walking);
            return;
        end;
    end;
end, false, 1, v33.Keyboard.WalkSpeed, v33.Gamepad.WalkSpeed);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Dash", function(_, v372, _) --[[ Line: 1921 ]]
    -- upvalues: v0 (copy)
    if v372 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v374 = v0.GetEntityToControl();
        if not v374 then
            return Enum.ContextActionResult.Pass;
        elseif not v0.CanEntityDoAction(v374, "_dash", "Dash") then
            return;
        else
            v374:_dash();
            return Enum.ContextActionResult.Sink;
        end;
    end;
end, false, 1, v33.Keyboard.Sprint, v33.Gamepad.Sprint);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Roar", function(_, v376, _) --[[ Line: 1940 ]]
    -- upvalues: v0 (copy)
    if v376 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    else
        local v378 = v0.GetEntityToControl();
        if not v378 then
            return Enum.ContextActionResult.Pass;
        elseif not v0.CanEntityDoAction(v378, "_roar", "Roar") then
            return Enum.ContextActionResult.Pass;
        else
            v378:_roar();
            return;
        end;
    end;
end, false, 1, v33.Keyboard.Roar, v33.Gamepad.Roar);
l_ContextActionService_0:BindActionAtPriority("DragonControls_Attack", function(_, v380, v381) --[[ Line: 1958 ]]
    -- upvalues: v0 (copy), v33 (copy)
    local v382 = v0.GetEntityToControl();
    if not v382 then
        return Enum.ContextActionResult.Pass;
    else
        if v380 == Enum.UserInputState.Begin then
            if (v381.KeyCode == v33.Keyboard.SpecialAttack or v381.KeyCode == v33.Gamepad.SpecialAttack) and v0.CanEntityDoAction(v382, "_setAttack", "SpecialAttack") then
                v382:_setAttack(true, "SpecialAttack");
            elseif v381.KeyCode == v33.Keyboard.Bite or v381.KeyCode == v33.Gamepad.Bite then
                if not v0.CanEntityDoAction(v382, "_setAttack", "Bite") then
                    return;
                else
                    v382:_setAttack(true, "Bite");
                end;
            end;
        elseif v380 == Enum.UserInputState.End and (v381.UserInputType == v33.Keyboard.Fire or v381.KeyCode == v33.Gamepad.Fire) and v0.CanEntityDoAction(v382, "_setAttack") then
            v382:_setAttack(false, "Fire");
            return Enum.ContextActionResult.Sink;
        end;
        return Enum.ContextActionResult.Pass;
    end;
end, false, 2, v33.Keyboard.Bite, v33.Gamepad.Bite);
l_UserInputService_0.InputBegan:Connect(function(v383, v384) --[[ Line: 1988 ]]
    -- upvalues: v0 (copy), v30 (copy), v33 (copy)
    if v384 then
        return;
    else
        local v385 = v0.GetEntityToControl();
        if not v385 then
            return;
        elseif v30.BuildingMode or v30.CustomiseMode or v30.BondingMode or v30.InCutscene then
            return;
        elseif v30.Teleporting then
            return;
        elseif v30.CameraMode then
            return;
        else
            if v383.UserInputType == v33.Keyboard.Fire or v383.KeyCode == v33.Gamepad.Fire then
                if not v0.CanEntityDoAction(v385, "_setAttack", "Fire") then
                    return;
                else
                    v385:_setAttack(true, "Fire");
                end;
            end;
            return;
        end;
    end;
end);
l_UserInputService_0.InputEnded:Connect(function(v386) --[[ Line: 2018 ]]
    -- upvalues: v0 (copy), v33 (copy)
    local v387 = v0.GetEntityToControl();
    if not v387 then
        return;
    else
        if v386.UserInputType == v33.Keyboard.Fire or v386.KeyCode == v33.Gamepad.Fire then
            if not v0.CanEntityDoAction(v387, "_setAttack") then
                return;
            else
                v387:_setAttack(false, "Fire");
            end;
        end;
        return;
    end;
end);
v9.InputTypeChanged:Connect(v97);
v97();
v0.ControlInputImages = v34;
v30.CurrentDragonChangedSignal:Connect(v322);
v9.InputTypeChanged:Connect(function() --[[ Line: 2039 ]]
    -- upvalues: v322 (copy), v9 (copy), l_BillboardGui_0 (copy)
    v322();
    local v388 = v9.IsMobileInputType() and 0.75 or 1;
    l_BillboardGui_0.Size = UDim2.fromOffset(32 * v388, 32 * v388);
end);
v322();
local v389 = v9.IsMobileInputType() and 0.75 or 1;
l_BillboardGui_0.Size = UDim2.fromOffset(32 * v389, 32 * v389);
v43.Maid:GiveTask(l_RunService_0.RenderStepped:Connect(v272));
return v0;