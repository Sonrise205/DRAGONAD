local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("Maid");
local v5 = l_Sonar_0("BossQueueClassClient");
local _ = l_Sonar_0("BossRewardSignClass");
local v7 = l_Sonar_0("BossService");
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("GameUtils");
local v10 = l_Sonar_0("GuiManager");
local v11 = l_Sonar_0("InteractZoneClass");
local v12 = l_Sonar_0("MyDragonsGui");
local v13 = l_Sonar_0("NotificationsClient");
local v14 = l_Sonar_0("TimeUtils");
local v15 = l_Sonar_0("TutorialService");
local v16 = l_Sonar_0("MinimapTracker");
local v17 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v19 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
local l_QueueFrame_0 = l_PlayerGui_0:WaitForChild("BossGui"):WaitForChild("QueueFrame");
local l_Selected_0 = l_PlayerGui_0:WaitForChild("MyDragonsGui"):WaitForChild("ContainerFrame"):WaitForChild("Content"):WaitForChild("SelectFrames"):WaitForChild("Selected");
local l_SelectButton_0 = l_Selected_0:WaitForChild("Content"):WaitForChild("InteractionButtons"):WaitForChild("BossFight"):WaitForChild("SelectButton");
local l_Boss_0 = l_ReplicatedStorage_0:WaitForChild("Boss");
local l_Queue_0 = l_Boss_0:WaitForChild("Queue");
local l_CanCreate_0 = l_Boss_0:WaitForChild("CanCreate");
local l_NextBossFightValue_0 = v19.NextBossFightValue;
local v28 = {};
local v29 = nil;
local v30 = v9.GetWorkspaceInteraction("Boss");
local l_CountdownGui_0 = v30:WaitForChild("StartZone"):WaitForChild("CountdownGui");
local l_TimeLabel_0 = l_CountdownGui_0:WaitForChild("Frame"):WaitForChild("TimeLabel");
local function v34() --[[ Line: 61 ]] --[[ Name: manageMinimapIcon ]]
    -- upvalues: v30 (copy), v16 (copy)
    local l_v30_Attribute_0 = v30:GetAttribute("Position");
    if not l_v30_Attribute_0 then
        v30:GetAttributeChangedSignal("Position"):Wait();
        l_v30_Attribute_0 = v30:GetAttribute("Position");
    end;
    v16:AddBlip(l_v30_Attribute_0, "WorldBoss");
end;
local function v36(v35) --[[ Line: 72 ]] --[[ Name: createPartyQueue ]]
    -- upvalues: v28 (copy), v5 (copy)
    if v28[v35] then
        return;
    else
        v28[v35] = v5.new(v35);
        return;
    end;
end;
local function v38(v37) --[[ Line: 81 ]] --[[ Name: removePartyQueue ]]
    -- upvalues: v28 (copy)
    if not v28[v37] then
        return;
    else
        v28[v37]:Destroy();
        v28[v37] = nil;
        return;
    end;
end;
local function v39() --[[ Line: 90 ]] --[[ Name: setBossPortalCountdown ]]
    -- upvalues: v14 (copy), l_NextBossFightValue_0 (copy), l_TimeLabel_0 (copy), l_CanCreate_0 (copy)
    if v14.Get() < l_NextBossFightValue_0.Value then
        l_TimeLabel_0.Text = "Opens in " .. v14.FormatString(l_NextBossFightValue_0.Value - v14.Get());
        return;
    elseif not l_CanCreate_0.Value then
        l_TimeLabel_0.Text = "All Boss fights are in progress!";
        return;
    else
        l_TimeLabel_0.Text = "Portal is open!";
        return;
    end;
end;
local function _() --[[ Line: 101 ]] --[[ Name: closeBossPortal ]]
    -- upvalues: v10 (copy), l_QueueFrame_0 (copy), v13 (copy)
    if v10.MainFrameOpen ~= l_QueueFrame_0 then
        return;
    else
        v10.CloseMainFrame(l_QueueFrame_0);
        v13.Notify({
            Type = "BossPortalClose", 
            Message = "The Boss Portal has closed!", 
            Preset = "Red"
        });
        return;
    end;
end;
local function v42(v41) --[[ Line: 116 ]] --[[ Name: setSelectButton ]]
    -- upvalues: v7 (copy), l_SelectButton_0 (copy), v17 (copy)
    if not v41 then
        return;
    elseif v7.CanSelectDragon(v41) ~= true then
        l_SelectButton_0.Image = v17.GreyButtonImage;
        l_SelectButton_0.ImageColor3 = v17.GreyButtonColor;
        l_SelectButton_0.UpperLabel.Image = v17.GreyButtonUpperImage;
        l_SelectButton_0.UpperLabel.ImageColor3 = v17.GreyButtonUpperColor;
        l_SelectButton_0.UpperLabel.TextLabel.TextColor3 = v17.GreyButtonColor;
        l_SelectButton_0:SetAttribute(v17.SelectedAttribute, true);
        return;
    else
        l_SelectButton_0.Image = "rbxassetid://15169825226";
        l_SelectButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_SelectButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_SelectButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_SelectButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_SelectButton_0:SetAttribute(v17.SelectedAttribute, false);
        return;
    end;
end;
local function v46(v43, _) --[[ Line: 139 ]] --[[ Name: selectDragon ]]
    -- upvalues: v12 (copy), l_Selected_0 (copy), v29 (ref), v7 (copy), v42 (copy)
    if not v12.IsFrameSelected(l_Selected_0) then
        return;
    else
        v29 = v43;
        local v45 = v7.CanSelectDragon(v43);
        if v45 == true then
            l_Selected_0.IssueLabel.Visible = false;
            v42(v43);
            return;
        else
            l_Selected_0.IssueLabel.ReasonLabel.Text = v7.GetIssueFromReason(v45);
            l_Selected_0.IssueLabel.Visible = true;
            v42(v43);
            return;
        end;
    end;
end;
local function v47() --[[ Line: 161 ]] --[[ Name: updateEnabledState ]]
    -- upvalues: l_CountdownGui_0 (copy)
    l_CountdownGui_0.Enabled = l_CountdownGui_0.Adornee ~= nil;
end;
l_CanCreate_0:GetPropertyChangedSignal("Value"):Connect(v39);
l_NextBossFightValue_0:GetPropertyChangedSignal("Value"):Connect(v39);
v14.AttachToTime(v39);
if v14.Get() < l_NextBossFightValue_0.Value then
    l_TimeLabel_0.Text = "Opens in " .. v14.FormatString(l_NextBossFightValue_0.Value - v14.Get());
elseif not l_CanCreate_0.Value then
    l_TimeLabel_0.Text = "All Boss fights are in progress!";
else
    l_TimeLabel_0.Text = "Portal is open!";
end;
v12.GetDragonSelectedSignal("BossFight"):Connect(v46);
l_CountdownGui_0:GetPropertyChangedSignal("Adornee"):Connect(v47);
l_CountdownGui_0.Enabled = l_CountdownGui_0.Adornee ~= nil;
task.spawn(v34);
v10.AddFrame(l_QueueFrame_0, {
    TweenAnimation = true, 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.5, 0)
});
v10.AddStateCallback(l_QueueFrame_0, "OnOpen", function() --[[ Line: 185 ]]
    -- upvalues: v10 (copy), l_QueueFrame_0 (copy), l_Queue_0 (copy), v36 (copy), v38 (copy), v5 (copy)
    local v48 = v10.getFrameFromInstance(l_QueueFrame_0);
    if not v48.Opened then
        v48.Opened = true;
        l_Queue_0.ChildAdded:Connect(v36);
        l_Queue_0.ChildRemoved:Connect(v38);
        for _, v50 in pairs(l_Queue_0:GetChildren()) do
            task.spawn(v36, v50);
        end;
    end;
    v5.GuiOpened();
end);
v8.new(l_SelectButton_0);
v8:RegisterClick(l_SelectButton_0, function() --[[ Line: 201 ]]
    -- upvalues: v7 (copy), v29 (ref), v13 (copy), v5 (copy), v10 (copy), l_QueueFrame_0 (copy)
    local v51 = v7.CanSelectDragon(v29);
    if v51 ~= true then
        v13.Notify({
            Type = "BossFightDragonSelect", 
            Message = v7.GetIssueFromReason(v51), 
            Preset = "Red"
        });
        return;
    else
        if v5.SelectDragon(v29) then
            v10.OpenMainFrame(l_QueueFrame_0, {
                DisableControls = true
            });
        end;
        return;
    end;
end);
v8.new(l_QueueFrame_0.CloseButton);
v8:RegisterClick(l_QueueFrame_0.CloseButton, function() --[[ Line: 220 ]]
    -- upvalues: v10 (copy), l_QueueFrame_0 (copy)
    v10.CloseMainFrame(l_QueueFrame_0);
end);
local v52 = v11.new(v30:WaitForChild("StartZone"));
v52.OnEntered:Connect(function() --[[ Line: 225 ]]
    -- upvalues: v15 (copy), v11 (copy), v14 (copy), l_NextBossFightValue_0 (copy), v13 (copy), v10 (copy), l_QueueFrame_0 (copy)
    if not v15.CanDoActionInTutorial("InteractZones") then
        return;
    elseif not v11.CanInteractWithZone(true) then
        return;
    elseif v14.Get() < l_NextBossFightValue_0.Value then
        v13.Notify({
            Message = "The Boss Portal opens in " .. v14.FormatString(l_NextBossFightValue_0.Value - v14.Get()) .. "!", 
            Preset = "Red", 
            Type = "BossPortalOpen"
        });
        return;
    else
        v10.OpenMainFrame(l_QueueFrame_0, {
            DisableControls = true
        });
        return;
    end;
end);
v52.OnLeave:Connect(function() --[[ Line: 249 ]]
    -- upvalues: v10 (copy), l_QueueFrame_0 (copy)
    v10.CloseMainFrame(l_QueueFrame_0);
end);
return v0;