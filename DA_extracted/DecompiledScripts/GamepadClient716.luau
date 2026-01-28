local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_GamepadService_0 = game:GetService("GamepadService");
local l_GuiService_0 = game:GetService("GuiService");
local l_HapticService_0 = game:GetService("HapticService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v9 = l_Sonar_0("GuiManager");
local v10 = l_Sonar_0("GuiSignals");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("InputTypeDetector");
local v13 = l_Sonar_0("RequestsClient");
local v14 = l_Sonar_0("CoreCall");
local v15 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("InputImageLibrary");
local v16 = l_Sonar_0("Constants");
local l_WorkspaceGuiClasses_0 = v16.WorkspaceGuiClasses;
local v18 = {
    GamepadControlLabelA = Enum.KeyCode.ButtonA, 
    GamepadControlLabelB = Enum.KeyCode.ButtonB, 
    GamepadControlLabelY = Enum.KeyCode.ButtonY, 
    GamepadControlLabelX = Enum.KeyCode.ButtonX
};
local _ = game:GetService("Players").LocalPlayer;
local v20 = v11.GetPlayerGui();
local l_SideFrame_0 = v20.HUDGui.MenuFrame.Other.SideFrame;
local l_WorkspaceGui_0 = v20.WorkspaceGui;
local v23 = false;
local v24 = {};
local v25 = false;
local v26 = false;
local v27 = {};
v0.SetSelectionObject = function(v28) --[[ Line: 54 ]] --[[ Name: SetSelectionObject ]]
    -- upvalues: v23 (ref), l_GamepadService_0 (copy)
    if not v23 then
        return;
    else
        l_GamepadService_0:EnableGamepadCursor(v28 or nil);
        return;
    end;
end;
local function _() --[[ Line: 63 ]] --[[ Name: resetSelectionObject ]]
    -- upvalues: l_GamepadService_0 (copy)
    if l_GamepadService_0.GamepadCursorEnabled then
        l_GamepadService_0:DisableGamepadCursor();
        return true;
    else
        return;
    end;
end;
local function _(v30) --[[ Line: 75 ]] --[[ Name: getSelectableButton ]]
    return v30 and v30:FindFirstChild("UpperLabel");
end;
local function _(v32) --[[ Line: 81 ]] --[[ Name: SetChatState ]]
    -- upvalues: v14 (copy)
    v14("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, v32);
end;
local function v34() --[[ Line: 88 ]] --[[ Name: ConsoleChatCheck ]]
    -- upvalues: v16 (copy), v14 (copy), v12 (copy), v26 (ref)
    if not v16.HadIntro then
        v14("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, false);
        return;
    elseif v12.IsGamepadInputType() then
        if v26 == true then
            v14("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, false);
            return;
        else
            v14("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, true);
            return;
        end;
    else
        v14("SetCoreGuiEnabled", Enum.CoreGuiType.Chat, true);
        return;
    end;
end;
v0.FrameOpened = function(v35, v36) --[[ Line: 108 ]] --[[ Name: FrameOpened ]]
    -- upvalues: v0 (copy)
    local v37 = v36 and v36.OnOpenSelect;
    if not v37 then
        local l_CloseButton_0 = v35:FindFirstChild("CloseButton");
        v37 = l_CloseButton_0 and l_CloseButton_0:FindFirstChild("UpperLabel");
    end;
    if v37 then
        v0.SetSelectionObject(v37);
    end;
end;
v16.HadIntroSignal:Connect(function() --[[ Line: 121 ]]
    -- upvalues: l_GuiService_0 (copy), v34 (copy)
    task.defer(function() --[[ Line: 122 ]]
        -- upvalues: l_GuiService_0 (ref)
        l_GuiService_0.SelectedObject = nil;
    end);
    v34();
end);
local function v42() --[[ Line: 129 ]] --[[ Name: selectRequestIfAble ]]
    -- upvalues: v13 (copy), v0 (copy)
    local v39 = v13.GetOpenRequest();
    local v40 = v39 and v39.RequestFrame;
    local v41 = v40 and v40:FindFirstChild("DeclineButton");
    if v41 then
        v0.SetSelectionObject(v41:FindFirstChild("UpperLabel") or v41);
        return true;
    else
        return false;
    end;
end;
local function v46() --[[ Line: 143 ]] --[[ Name: CloseMainFrames ]]
    -- upvalues: v9 (copy)
    local v43 = false;
    for v44 in pairs(v9.GetFramesByType("Main")) do
        if v9.IsFrameOpen(v44) then
            local v45 = v9.GetGamepadData(v44);
            if not v45 or not v45.PreventBClose then
                v9.CloseFrame(v44);
                v43 = true;
            end;
        end;
    end;
    return v43;
end;
local _ = function() --[[ Line: 160 ]] --[[ Name: bindButtonB ]]
    -- upvalues: v25 (ref), l_ContextActionService_0 (copy), v46 (copy), l_GamepadService_0 (copy), v9 (copy)
    if v25 then
        return;
    else
        l_ContextActionService_0:BindActionAtPriority("GamepadButtonBClose", function(_, v48, _) --[[ Line: 164 ]]
            -- upvalues: v46 (ref), l_GamepadService_0 (ref), v9 (ref)
            if v48 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            else
                local v50 = v46();
                if l_GamepadService_0.GamepadCursorEnabled then
                    l_GamepadService_0:DisableGamepadCursor();
                end;
                if v50 then
                    v9.OpenHUD();
                    return Enum.ContextActionResult.Sink;
                else
                    return Enum.ContextActionResult.Pass;
                end;
            end;
        end, false, 1, Enum.KeyCode.ButtonB);
        v25 = true;
        return;
    end;
end;
local function _() --[[ Line: 183 ]] --[[ Name: unbindButtonB ]]
    -- upvalues: v25 (ref), l_ContextActionService_0 (copy)
    if not v25 then
        return;
    else
        l_ContextActionService_0:UnbindAction("GamepadButtonBClose");
        v25 = false;
        return;
    end;
end;
v0.FrameClosed = function(v53) --[[ Line: 215 ]] --[[ Name: FrameClosed ]]
    -- upvalues: v0 (copy), l_GamepadService_0 (copy)
    if v53 and v53.OnCloseSelect then
        v0.SetSelectionObject(v53.OnCloseSelect);
        return;
    elseif l_GamepadService_0.GamepadCursorEnabled then
        l_GamepadService_0:DisableGamepadCursor();
        return;
    else
        return;
    end;
end;
local function _(v54) --[[ Line: 224 ]] --[[ Name: setSelectionObjectFromInput ]]
    -- upvalues: v9 (copy), l_GamepadService_0 (copy), v0 (copy), l_SideFrame_0 (copy)
    if v54.KeyCode == Enum.KeyCode.DPadRight then
        if v9.MainFrameOpen then
            return;
        elseif l_GamepadService_0.GamepadCursorEnabled then
            return;
        else
            v0.SetSelectionObject(l_SideFrame_0:FindFirstChild("MyDragonsButton", true));
        end;
    end;
end;
local function v57(v56) --[[ Line: 282 ]] --[[ Name: surfaceButtonAdded ]]
    if not v56:IsA("GuiObject") then
        return;
    else
        v56.Selectable = false;
        return;
    end;
end;
local function v61(v58) --[[ Line: 290 ]] --[[ Name: workspaceGuiAdded ]]
    -- upvalues: l_WorkspaceGuiClasses_0 (copy), v57 (copy)
    if not l_WorkspaceGuiClasses_0[v58.ClassName] then
        return;
    else
        v58.DescendantAdded:Connect(v57);
        for _, v60 in pairs(v58:GetDescendants()) do
            if v60:IsA("GuiObject") then
                v60.Selectable = false;
            end;
        end;
        return;
    end;
end;
v0.StartVibration = function(v62, v63) --[[ Line: 302 ]] --[[ Name: StartVibration ]]
    -- upvalues: v23 (ref), l_HapticService_0 (copy), v24 (copy)
    if not v23 then
        return;
    elseif l_HapticService_0:IsVibrationSupported(Enum.UserInputType.Gamepad1) then
        local v64 = l_HapticService_0:IsMotorSupported(Enum.UserInputType.Gamepad1, v62) and v62 or l_HapticService_0:IsMotorSupported(Enum.UserInputType.Gamepad1, Enum.VibrationMotor.Small) and Enum.VibrationMotor.Small;
        if not v64 then
            return;
        else
            v63 = v63 or 0.15;
            l_HapticService_0:SetMotor(Enum.UserInputType.Gamepad1, v64, v63);
            v24[v64] = v63;
            return v64;
        end;
    else
        return;
    end;
end;
v0.SetVibration = function(v65, v66) --[[ Line: 324 ]] --[[ Name: SetVibration ]]
    -- upvalues: v23 (ref), v24 (copy), l_HapticService_0 (copy)
    if not v23 then
        return;
    else
        local v67 = v24[v65];
        if not v67 or v67 == v66 then
            return;
        else
            v24[v65] = v66;
            l_HapticService_0:SetMotor(Enum.UserInputType.Gamepad1, v65, v66);
            return;
        end;
    end;
end;
v0.StopVibration = function(v68) --[[ Line: 337 ]] --[[ Name: StopVibration ]]
    -- upvalues: v24 (copy), l_HapticService_0 (copy)
    if not v24[v68] then
        return;
    else
        v24[v68] = nil;
        l_HapticService_0:SetMotor(Enum.UserInputType.Gamepad1, v68, 0);
        return;
    end;
end;
local function _(v69, v70) --[[ Line: 347 ]] --[[ Name: gamepadControlLabelAdded ]]
    -- upvalues: v23 (ref), v27 (copy)
    v69.Image = v70.Image;
    v69.ShadowLabel.Image = v70.Image;
    v69.ImageRectOffset = v70.ImageRectOffset;
    v69.ShadowLabel.ImageRectOffset = v70.ImageRectOffset;
    v69.ImageRectSize = v70.ImageRectSize;
    v69.ShadowLabel.ImageRectSize = v70.ImageRectSize;
    v69.Visible = v23;
    table.insert(v27, v69);
end;
local _ = function() --[[ Line: 361 ]] --[[ Name: setGamepadLabelsVisible ]]
    -- upvalues: v27 (copy), v23 (ref)
    for _, v73 in ipairs(v27) do
        v73.Visible = v23;
    end;
end;
local function v83() --[[ Line: 368 ]] --[[ Name: inputChanged ]]
    -- upvalues: v23 (ref), v12 (copy), v25 (ref), l_ContextActionService_0 (copy), v46 (copy), l_GamepadService_0 (copy), v9 (copy), l_GuiService_0 (copy), v24 (copy), v0 (copy), v27 (copy)
    local l_v23_0 = v23;
    if v12.IsGamepadInputType() then
        v23 = true;
        if not v25 then
            l_ContextActionService_0:BindActionAtPriority("GamepadButtonBClose", function(_, v77, _) --[[ Line: 164 ]]
                -- upvalues: v46 (ref), l_GamepadService_0 (ref), v9 (ref)
                if v77 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                else
                    local v79 = v46();
                    if l_GamepadService_0.GamepadCursorEnabled then
                        l_GamepadService_0:DisableGamepadCursor();
                    end;
                    if v79 then
                        v9.OpenHUD();
                        return Enum.ContextActionResult.Sink;
                    else
                        return Enum.ContextActionResult.Pass;
                    end;
                end;
            end, false, 1, Enum.KeyCode.ButtonB);
            v25 = true;
        end;
    else
        v23 = false;
        if v25 then
            l_ContextActionService_0:UnbindAction("GamepadButtonBClose");
            v25 = false;
        end;
        l_GuiService_0.SelectedObject = nil;
        for v80 in pairs(v24) do
            v0.StopVibration(v80);
        end;
    end;
    if l_v23_0 ~= v23 then
        for _, v82 in ipairs(v27) do
            v82.Visible = v23;
        end;
    end;
end;
v12.InputTypeChanged:Connect(v83);
l_WorkspaceGui_0.ChildAdded:Connect(v61);
for _, v85 in pairs(l_WorkspaceGui_0:GetChildren()) do
    v61(v85);
end;
v13.RequestOpenedSignal:Connect(v42);
v13.RequestClosedSignal:Connect(function() --[[ Line: 398 ]]
    -- upvalues: l_GuiService_0 (copy)
    l_GuiService_0.SelectedObject = nil;
end);
for v86, v87 in pairs(v18) do
    local l_v15_ScaledImageLabel_0 = v15:GetScaledImageLabel(v87, "Dark", "Gamepad");
    l_CollectionService_0:GetInstanceAddedSignal(v86):Connect(function(v89) --[[ Line: 404 ]]
        -- upvalues: l_v15_ScaledImageLabel_0 (copy), v23 (ref), v27 (copy)
        local l_l_v15_ScaledImageLabel_0_0 = l_v15_ScaledImageLabel_0;
        v89.Image = l_l_v15_ScaledImageLabel_0_0.Image;
        v89.ShadowLabel.Image = l_l_v15_ScaledImageLabel_0_0.Image;
        v89.ImageRectOffset = l_l_v15_ScaledImageLabel_0_0.ImageRectOffset;
        v89.ShadowLabel.ImageRectOffset = l_l_v15_ScaledImageLabel_0_0.ImageRectOffset;
        v89.ImageRectSize = l_l_v15_ScaledImageLabel_0_0.ImageRectSize;
        v89.ShadowLabel.ImageRectSize = l_l_v15_ScaledImageLabel_0_0.ImageRectSize;
        v89.Visible = v23;
        table.insert(v27, v89);
    end);
    for _, v92 in ipairs(l_CollectionService_0:GetTagged(v86)) do
        v92.Image = l_v15_ScaledImageLabel_0.Image;
        v92.ShadowLabel.Image = l_v15_ScaledImageLabel_0.Image;
        v92.ImageRectOffset = l_v15_ScaledImageLabel_0.ImageRectOffset;
        v92.ShadowLabel.ImageRectOffset = l_v15_ScaledImageLabel_0.ImageRectOffset;
        v92.ImageRectSize = l_v15_ScaledImageLabel_0.ImageRectSize;
        v92.ShadowLabel.ImageRectSize = l_v15_ScaledImageLabel_0.ImageRectSize;
        v92.Visible = v23;
        table.insert(v27, v92);
    end;
end;
v83();
l_UserInputService_0.InputBegan:Connect(function(v93) --[[ Line: 418 ]]
    -- upvalues: v23 (ref), v9 (copy), l_GamepadService_0 (copy), v0 (copy), l_SideFrame_0 (copy)
    if not v23 then
        return;
    else
        if v93.KeyCode == Enum.KeyCode.DPadRight then
            if v9.MainFrameOpen then
                return;
            elseif l_GamepadService_0.GamepadCursorEnabled then
                return;
            else
                v0.SetSelectionObject(l_SideFrame_0:FindFirstChild("MyDragonsButton", true));
            end;
        end;
        return;
    end;
end);
v12.InputTypeChanged:Connect(v34);
v34();
v10.HudClosed:Connect(function() --[[ Line: 428 ]]
    -- upvalues: v26 (ref), v34 (copy)
    v26 = true;
    v34();
end);
v10.HudOpened:Connect(function() --[[ Line: 433 ]]
    -- upvalues: v26 (ref), v34 (copy)
    v26 = false;
    v34();
end);
v10.FrameOpened:Connect(v0.FrameOpened);
v10.FrameClosed:Connect(function(_, v95) --[[ Line: 440 ]]
    -- upvalues: v0 (copy)
    v0.FrameClosed(v95);
end);
return v0;