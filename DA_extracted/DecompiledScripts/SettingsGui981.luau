local v0 = {};
local l_GuiService_0 = game:GetService("GuiService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Button");
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("GameVersionUtils");
local v10 = l_Sonar_0("GuiManager");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("InputTypeDetector");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("SliderClass");
local v15 = l_Sonar_0("Constants");
local v16 = l_Sonar_0("PlayerWrapper").GetClient();
local v17 = v11.GetPlayerGui();
local l_ContainerFrame_0 = v17.SettingsGui.ContainerFrame;
local l_HUDGui_0 = v17.HUDGui;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Other.CenterFrame;
local l_CenterFrame_1 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_PermissionsScrollingFrame_0 = l_ContainerFrame_0:WaitForChild("PermissionSettingsInlay"):WaitForChild("PermissionsScrollingFrame");
local l_TopFrame_0 = v17.TopbarGui.TopFrame;
local v24 = v13.GetRemoteEvent("SettingsRemote");
local l_Settings_0 = v16.PlayerData.Settings;
local function v30(v26, v27) --[[ Line: 47 ]] --[[ Name: setSettingButtons ]]
    -- upvalues: v15 (copy)
    for _, v29 in pairs(v26.ButtonsFrame:GetChildren()) do
        if v29:IsA("ImageButton") then
            v29:SetAttribute(v15.TabSelectedAttribute, v29 == v27);
        end;
    end;
end;
local function _() --[[ Line: 57 ]] --[[ Name: getIsHardSet ]]
    -- upvalues: v12 (copy), l_GuiService_0 (copy)
    return v12.IsMobileInputType() or l_GuiService_0:IsTenFootInterface();
end;
local function v36(v32, v33, v34) --[[ Line: 62 ]] --[[ Name: setSoundGroupVolume ]]
    -- upvalues: l_TweenService_0 (copy)
    local v35 = v32:GetAttribute("Mute") and 0 or v33.Value / 100;
    if v34 then
        l_TweenService_0:Create(v32, TweenInfo.new(1), {
            Volume = v35
        }):Play();
        return;
    else
        v32.Volume = v35;
        return;
    end;
end;
v8.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
v8:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 74 ]]
    -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
    v10.CloseMainFrame(l_ContainerFrame_0);
end);
v10.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = true, 
    OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
});
for _, v38 in pairs(l_ContainerFrame_0.VolumeFrame:GetChildren()) do
    if v38:IsA("Frame") then
        local l_Volume_0 = l_Settings_0:WaitForChild(v38.Name):WaitForChild("Volume");
        local v40 = l_SoundService_0:WaitForChild(v38.Name);
        v40:GetAttributeChangedSignal("Mute"):Connect(function() --[[ Line: 91 ]]
            -- upvalues: v36 (copy), v40 (copy), l_Volume_0 (copy)
            v36(v40, l_Volume_0, true);
        end);
        l_Volume_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 94 ]]
            -- upvalues: v36 (copy), v40 (copy), l_Volume_0 (copy)
            v36(v40, l_Volume_0, false);
        end);
        v36(v40, l_Volume_0, false);
        v14.new(v38.SliderBar, function(v41) --[[ Line: 99 ]]
            -- upvalues: v24 (copy), v38 (copy), v12 (copy), l_GuiService_0 (copy)
            v24:FireServer("Volume", {
                v38.Name, 
                v41
            }, v12.IsMobileInputType() or l_GuiService_0:IsTenFootInterface());
        end, 0, 100, true):Set(l_Volume_0.Value);
    end;
end;
for _, v43 in l_PermissionsScrollingFrame_0.SettingsFrame:GetChildren() do
    if v43:IsA("Frame") then
        local v44 = l_Settings_0[v43.Name];
        for _, v46 in v43.ButtonsFrame:GetChildren() do
            if v46:IsA("ImageButton") then
                v8.new(v46);
                v8:RegisterClick(v46, function() --[[ Line: 119 ]]
                    -- upvalues: v44 (copy), v46 (copy), v24 (copy), v43 (copy), v12 (copy), l_GuiService_0 (copy), v30 (copy)
                    if v44.Value == v46.Name then
                        return;
                    else
                        v24:FireServer(v43.Name, v46.Name, v12.IsMobileInputType() or l_GuiService_0:IsTenFootInterface());
                        v30(v43, v46);
                        return;
                    end;
                end);
            end;
        end;
        v44:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 129 ]]
            -- upvalues: v30 (copy), v43 (copy), v44 (copy)
            v30(v43, v43.ButtonsFrame:WaitForChild(v44.Value));
        end);
        v30(v43, v43.ButtonsFrame:WaitForChild(v44.Value));
    end;
end;
for _, v48 in pairs(l_ContainerFrame_0.OtherSettingsInlay.OtherFrame.SettingsFrame:GetChildren()) do
    if v48:IsA("Frame") then
        local v49 = l_Settings_0[v48.Name];
        local function _() --[[ Line: 141 ]] --[[ Name: getStateName ]]
            -- upvalues: v49 (copy)
            if v49.Value then
                return "Enable";
            else
                return "Disable";
            end;
        end;
        for _, v52 in v48.ButtonsFrame:GetChildren() do
            if v52:IsA("ImageButton") then
                v8.new(v52);
                v8:RegisterClick(v52, function() --[[ Line: 151 ]]
                    -- upvalues: v52 (copy), v49 (copy), v24 (copy), v48 (copy), v12 (copy), l_GuiService_0 (copy), v30 (copy)
                    local v53 = v52.Name == "Enable";
                    if v49.Value == v53 then
                        return;
                    else
                        v24:FireServer(v48.Name, v53, v12.IsMobileInputType() or l_GuiService_0:IsTenFootInterface());
                        v30(v48, v52);
                        return;
                    end;
                end);
            end;
        end;
        v49:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 162 ]]
            -- upvalues: v30 (copy), v48 (copy), v49 (copy)
            v30(v48, v48.ButtonsFrame:WaitForChild(v49.Value and "Enable" or "Disable"));
        end);
        v30(v48, v48.ButtonsFrame:WaitForChild(v49.Value and "Enable" or "Disable"));
    end;
end;
l_ContainerFrame_0.OtherSettingsInlay.OtherFrame.SettingsFrame.FlyControlUseSpace.ButtonsFrame.Disable.UpperLabel.TextLabel.Text = l_UserInputService_0:GetStringForKeyCode(Enum.KeyCode.Q);
l_ContainerFrame_0.VersionLabel.Text = v9:GetBuildWithServerType();
for _, v55 in pairs({
    l_CenterFrame_0, 
    l_CenterFrame_1, 
    l_TopFrame_0
}) do
    v7.new(v55:FindFirstChild("SettingsButton", true));
    v7:RegisterClick(v55:FindFirstChild("SettingsButton", true), function() --[[ Line: 176 ]]
        -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
        if v10.IsFrameOpen(l_ContainerFrame_0) then
            return;
        else
            v10.OpenMainFrame(l_ContainerFrame_0);
            return;
        end;
    end);
end;
return v0;