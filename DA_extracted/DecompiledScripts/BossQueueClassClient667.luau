local v0 = {};
v0.__index = v0;
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("BossService");
local v5 = l_Sonar_0("Maid");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("DragonButtonClass");
local v8 = l_Sonar_0("FriendsService");
local v9 = l_Sonar_0("GuiUtils");
local v10 = l_Sonar_0("MyDragonsGui");
local v11 = l_Sonar_0("NotificationsClient");
local v12 = l_Sonar_0("PlayerUtils");
local v13 = l_Sonar_0("PlayerWrapper");
local v14 = l_Sonar_0("RemoteUtils");
local v15 = l_Sonar_0("Signal");
local v16 = l_Sonar_0("Constants");
local l_MaxFightQueue_0 = v4.MaxFightQueue;
local v18 = {
    NoOne = "Solo", 
    Everyone = "Public", 
    Party = "Party Only", 
    Friends = "Friends Only"
};
local v19 = {
    Queue = "rbxassetid://7279694350", 
    Current = "rbxassetid://7499020667", 
    Create = "rbxassetid://7052674683"
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v21 = v13.GetClient();
local l_CurrentParty_0 = v21.SettingsFolder:WaitForChild("CurrentParty");
local l_QueueFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("BossGui"):WaitForChild("QueueFrame");
local l_ActiveFrame_0 = l_QueueFrame_0:WaitForChild("ActiveFrame");
local l_CreateFrame_0 = l_QueueFrame_0:WaitForChild("CreateFrame");
local l_CurrentFrame_0 = l_QueueFrame_0:WaitForChild("CurrentFrame");
local l_Start_0 = l_CurrentFrame_0:WaitForChild("ButtonsFrame"):WaitForChild("Start");
local l_ActivePromptLabel_0 = l_ActiveFrame_0:WaitForChild("ActivePromptLabel");
local l_CreatePromptLabel_0 = l_ActiveFrame_0:WaitForChild("CreatePromptLabel");
local l_CreateButton_0 = l_ActiveFrame_0:WaitForChild("CreateFrame"):WaitForChild("CreateButton");
local v31 = v14.GetRemoteFunction("CreateBossQueueRemote");
local v32 = v14.GetRemoteFunction("JoinBossQueueRemote");
local v33 = v14.GetRemoteFunction("StartBossQueueRemote");
local v34 = v14.GetRemoteFunction("LeaveBossQueueRemote");
local v35 = v14.GetRemoteFunction("SetBossDragonRemote");
local v36 = {};
local v37 = nil;
local v38 = v5.new();
local v39 = "NoOne";
local v40 = false;
local l_CanCreate_0 = l_ReplicatedStorage_0:WaitForChild("Boss"):WaitForChild("CanCreate");
local _ = function(v42) --[[ Line: 82 ]] --[[ Name: isPlayerInQueue ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if v42.Destroyed then
        return;
    elseif v42.Owner == l_LocalPlayer_0 then
        return v42;
    else
        for v43, _ in pairs(v42.AllPlayers) do
            if v43.Value == l_LocalPlayer_0 then
                return v42;
            end;
        end;
        return;
    end;
end;
local _ = function() --[[ Line: 99 ]] --[[ Name: isPlayerInQueues ]]
    -- upvalues: v36 (copy), l_LocalPlayer_0 (copy)
    local v46 = false;
    for v47, _ in pairs(v36) do
        local v49;
        if v47.Destroyed then
            v49 = nil;
        elseif v47.Owner == l_LocalPlayer_0 then
            v49 = v47;
        else
            for v50, _ in pairs(v47.AllPlayers) do
                if v50.Value == l_LocalPlayer_0 then
                    v49 = v47;
                    v46 = true;
                end;
                if v46 then
                    break;
                end;
            end;
            if not v46 then
                v49 = nil;
            end;
        end;
        v46 = false;
        if v49 then
            return v47;
        end;
    end;
    return false;
end;
local function v62() --[[ Line: 110 ]] --[[ Name: setFocusFrame ]]
    -- upvalues: v36 (copy), l_LocalPlayer_0 (copy), l_ActiveFrame_0 (copy), l_CurrentFrame_0 (copy), l_QueueFrame_0 (copy), v19 (copy), l_CreateFrame_0 (copy), v37 (ref)
    local v53 = false;
    local v54 = false;
    local v55;
    for v56, _ in pairs(v36) do
        local v58;
        if v56.Destroyed then
            v58 = nil;
        elseif v56.Owner == l_LocalPlayer_0 then
            v58 = v56;
        else
            for v59, _ in pairs(v56.AllPlayers) do
                if v59.Value == l_LocalPlayer_0 then
                    v58 = v56;
                    v53 = true;
                end;
                if v53 then
                    break;
                end;
            end;
            if not v53 then
                v58 = nil;
            end;
        end;
        v53 = false;
        if v58 then
            v55 = v56;
            v54 = true;
        end;
        if v54 then
            break;
        end;
    end;
    if not v54 then
        v55 = false;
    end;
    v54 = false;
    if v55 then
        l_ActiveFrame_0.Visible = false;
        l_CurrentFrame_0.Visible = true;
        l_QueueFrame_0.Image = v19.Current;
    else
        l_ActiveFrame_0.Visible = true;
        l_CurrentFrame_0.Visible = false;
        l_CreateFrame_0.Visible = false;
        l_QueueFrame_0.Image = v19.Queue;
    end;
    local v61 = v37 ~= v55;
    if v37 and v61 then
        v37:_unfocus();
    end;
    v37 = v55;
    if v55 and v61 then
        l_CreateFrame_0.Visible = false;
        v55:_focus();
    end;
end;
local function v66(v63) --[[ Line: 139 ]] --[[ Name: setJoinSettingButtons ]]
    -- upvalues: l_CreateFrame_0 (copy), v16 (copy), v39 (ref)
    for _, v65 in pairs(l_CreateFrame_0.ButtonsFrame:GetChildren()) do
        if v65:IsA("ImageButton") then
            v65:SetAttribute(v16.TabSelectedAttribute, v65 == v63);
        end;
    end;
    v39 = v63.Name;
end;
local function v67() --[[ Line: 151 ]] --[[ Name: setCreateButton ]]
    -- upvalues: v4 (copy), l_CreateButton_0 (copy), v16 (copy)
    if v4.CanCreateQueue() == true then
        l_CreateButton_0.Image = "rbxassetid://15169825226";
        l_CreateButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_CreateButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_CreateButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_CreateButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_CreateButton_0:SetAttribute(v16.TabSelectedAttribute, false);
        return;
    else
        l_CreateButton_0.Image = v16.GreyButtonImage;
        l_CreateButton_0.ImageColor3 = v16.GreyButtonColor;
        l_CreateButton_0.UpperLabel.Image = v16.GreyButtonUpperImage;
        l_CreateButton_0.UpperLabel.ImageColor3 = v16.GreyButtonUpperColor;
        l_CreateButton_0.UpperLabel.TextLabel.TextColor3 = v16.GreyButtonColor;
        l_CreateButton_0:SetAttribute(v16.TabSelectedAttribute, true);
        return;
    end;
end;
local function _() --[[ Line: 171 ]] --[[ Name: openCreateFrame ]]
    -- upvalues: l_CreateFrame_0 (copy), l_QueueFrame_0 (copy), v19 (copy), l_ActiveFrame_0 (copy), l_CurrentFrame_0 (copy), v66 (copy)
    l_CreateFrame_0.Visible = true;
    l_QueueFrame_0.Image = v19.Create;
    l_ActiveFrame_0.Visible = false;
    l_CurrentFrame_0.Visible = false;
    v66(l_CreateFrame_0.ButtonsFrame.Everyone);
end;
local function v69() --[[ Line: 184 ]] --[[ Name: setStartButton ]]
    -- upvalues: v37 (ref), v4 (copy), l_Start_0 (copy), v16 (copy)
    if v37 and v4.CanStartBoss(v37.QueueFolder) == true then
        l_Start_0.Image = "rbxassetid://15169825226";
        l_Start_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_Start_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_Start_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_Start_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_Start_0:SetAttribute(v16.TabSelectedAttribute, false);
        return;
    else
        l_Start_0.Image = v16.GreyButtonImage;
        l_Start_0.ImageColor3 = v16.GreyButtonColor;
        l_Start_0.UpperLabel.Image = v16.GreyButtonUpperImage;
        l_Start_0.UpperLabel.ImageColor3 = v16.GreyButtonUpperColor;
        l_Start_0.UpperLabel.TextLabel.TextColor3 = v16.GreyButtonColor;
        l_Start_0:SetAttribute(v16.TabSelectedAttribute, true);
        return;
    end;
end;
local function v70() --[[ Line: 204 ]] --[[ Name: setPromptLabel ]]
    -- upvalues: v36 (copy), v4 (copy), l_CreatePromptLabel_0 (copy), l_ActivePromptLabel_0 (copy)
    if not next(v36) and v4.CanCreateQueue() ~= true then
        l_CreatePromptLabel_0.Visible = true;
        l_ActivePromptLabel_0.Visible = false;
        return;
    else
        l_ActivePromptLabel_0.Visible = not next(v36);
        l_CreatePromptLabel_0.Visible = false;
        return;
    end;
end;
local v75 = {
    Start = function() --[[ Line: 215 ]] --[[ Name: Start ]]
        -- upvalues: v4 (copy), v37 (ref), v11 (copy), v33 (copy)
        local v71 = v4.CanStartBoss(v37.QueueFolder);
        if v71 ~= true then
            v11.Notify({
                Message = v4.GetIssueFromReason(v71), 
                Type = "BossFightStart" .. v71[1], 
                Preset = "Red"
            });
            return;
        else
            local v72 = v33:InvokeServer();
            if v72 ~= true then
                warn("Boss Start Issue", v72);
            end;
            return;
        end;
    end, 
    SwapDragon = function() --[[ Line: 231 ]] --[[ Name: SwapDragon ]]
        -- upvalues: v10 (copy), v4 (copy), l_QueueFrame_0 (copy)
        v10.SetSelectFrame("BossFight");
        v10.SetIssueCheck(function(v73, _) --[[ Line: 234 ]]
            -- upvalues: v4 (ref)
            return v4.CanSelectDragon(v73) ~= true;
        end);
        v10.OpenWithReturnFrame(l_QueueFrame_0);
    end, 
    Leave = function() --[[ Line: 240 ]] --[[ Name: Leave ]]
        -- upvalues: v34 (copy), v37 (ref)
        v34:InvokeServer(v37.QueueId);
    end
};
v0.new = function(v76) --[[ Line: 245 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v5 (copy), l_Players_0 (copy), l_LocalPlayer_0 (copy), l_ActiveFrame_0 (copy), v15 (copy), v18 (copy), v9 (copy), v6 (copy), v4 (copy), v11 (copy), v32 (copy), v21 (copy), l_CurrentParty_0 (copy), v8 (copy), v12 (copy), v36 (copy), v62 (copy), l_CreatePromptLabel_0 (copy), l_ActivePromptLabel_0 (copy)
    local v77 = false;
    local v78 = setmetatable({}, v0);
    v78.Maid = v5.new();
    v78.QueueId = v76.Name;
    v78.QueueFolder = v76;
    v78.AllPlayers = {};
    v78.PlayersFolder = v76:WaitForChild("Players");
    v78.JoinSettingValue = v76:WaitForChild("Join");
    v78.Owner = l_Players_0:WaitForChild(v76.Name);
    v78.IsLocalPlayer = v78.Owner == l_LocalPlayer_0;
    v78.ActiveQueueFrame = l_ActiveFrame_0.QueuesFrame.Default:Clone();
    l_ActiveFrame_0.QueuesFrame.Default.Visible = false;
    v78.Maid:GiveTask(v78.ActiveQueueFrame);
    v78.DragonChangedSignal = v15.new();
    v78.Maid:GiveTask(v78.DragonChangedSignal);
    v78.TotalLabel = v78.ActiveQueueFrame.TotalLabel;
    v78.TotalChangedSignal = v15.new();
    v78.Maid:GiveTask(v78.TotalChangedSignal);
    v78.Maid:GiveTask(v78.TotalChangedSignal:Connect(function() --[[ Line: 270 ]]
        -- upvalues: v78 (copy)
        v78:_setTotalPlayersLabel();
    end));
    v78.TotalChangedSignal:Fire();
    v78.ActiveQueueFrame.SettingLabel.Text = v18[v78.JoinSettingValue.Value];
    v78.Maid:GiveTask(v9.CreateDropShadowLabel(v78.ActiveQueueFrame.SettingLabel));
    v78.JoinButton = v78.ActiveQueueFrame.JoinButton;
    if v78.IsLocalPlayer then
        v78.JoinButton.Visible = false;
    else
        v78.Maid:GiveTask(v6.new(v78.JoinButton));
        v6:RegisterClick(v78.JoinButton, function() --[[ Line: 286 ]]
            -- upvalues: v4 (ref), l_LocalPlayer_0 (ref), v76 (copy), v11 (ref), v32 (ref), v21 (ref)
            local v79 = v4.CanJoinQueue(l_LocalPlayer_0, v76);
            if v79 ~= true then
                v11.Notify({
                    Type = "BossFight" .. v79[1], 
                    Message = v4.GetIssueFromReason(v79), 
                    Preset = "Red"
                });
                return;
            else
                v32:InvokeServer(v76.Name, v21.CurrentDragon and v21.CurrentDragon.DragonValue.Name);
                return;
            end;
        end);
        v78.OwnerPartyValue = v78.Owner:WaitForChild("Settings"):WaitForChild("CurrentParty");
        v78.Maid:GiveTask(l_CurrentParty_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 305 ]]
            -- upvalues: v78 (copy)
            v78:_setJoinButton();
        end));
        v78.Maid:GiveTask(v78.OwnerPartyValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 308 ]]
            -- upvalues: v78 (copy)
            v78:_setJoinButton();
        end));
        v78.Maid:GiveTask(v8.OnFriended:Connect(function(v80) --[[ Line: 311 ]]
            -- upvalues: v78 (copy)
            if v80 ~= v78.Owner then
                return;
            else
                v78:_setJoinButton();
                return;
            end;
        end));
        v78.Maid:GiveTask(v8.OnUnfriended:Connect(function(v81) --[[ Line: 317 ]]
            -- upvalues: v78 (copy)
            if v81 ~= v78.Owner then
                return;
            else
                v78:_setJoinButton();
                return;
            end;
        end));
        v78.Maid:GiveTask(v78.TotalChangedSignal:Connect(function() --[[ Line: 323 ]]
            -- upvalues: v78 (copy)
            v78:_setJoinButton();
        end));
        v78:_setJoinButton();
    end;
    v78.ActiveQueueFrame.OwnerLabel.Text = v12.GetPlayerName(v78.Owner) .. "'s Queue";
    v78.Maid:GiveTask(v9.CreateDropShadowLabel(v78.ActiveQueueFrame.OwnerLabel));
    v78.ActiveQueueFrame.PlayerContainerLabel.PlayerLabel.Image = v12.GetUserThumbnail(v78.Owner.UserId, Enum.ThumbnailType.HeadShot);
    v78.ActiveQueueFrame.Name = v76.Name;
    v78.ActiveQueueFrame.Visible = true;
    v78.ActiveQueueFrame.Parent = l_ActiveFrame_0.QueuesFrame;
    v78.Maid:GiveTask(v78.PlayersFolder.ChildAdded:Connect(function(v82) --[[ Line: 342 ]]
        -- upvalues: v78 (copy)
        v78:_playerAdded(v82);
    end));
    v78.Maid:GiveTask(v78.PlayersFolder.ChildRemoved:Connect(function(v83) --[[ Line: 345 ]]
        -- upvalues: v78 (copy)
        v78:_playerRemoved(v83);
    end));
    for _, v85 in pairs(v78.PlayersFolder:GetChildren()) do
        v78:_playerAdded(v85);
    end;
    print("Boss - Queue created for", v76);
    v36[v78] = true;
    local v86;
    if v78.Destroyed then
        v86 = nil;
    elseif v78.Owner == l_LocalPlayer_0 then
        v86 = v78;
    else
        for v87, _ in pairs(v78.AllPlayers) do
            if v87.Value == l_LocalPlayer_0 then
                v86 = v78;
                v77 = true;
            end;
            if v77 then
                break;
            end;
        end;
        if not v77 then
            v86 = nil;
        end;
    end;
    v77 = false;
    if v86 then
        v62();
    end;
    if not next(v36) and v4.CanCreateQueue() ~= true then
        l_CreatePromptLabel_0.Visible = true;
        l_ActivePromptLabel_0.Visible = false;
        return v78;
    else
        l_ActivePromptLabel_0.Visible = not next(v36);
        l_CreatePromptLabel_0.Visible = false;
        return v78;
    end;
end;
v0.Destroy = function(v89) --[[ Line: 366 ]] --[[ Name: Destroy ]]
    -- upvalues: v37 (ref), v62 (copy), v36 (copy), v4 (copy), l_CreatePromptLabel_0 (copy), l_ActivePromptLabel_0 (copy)
    v89.Destroyed = true;
    for _, v91 in pairs(v89.AllPlayers) do
        v91.Maid:DoCleaning();
    end;
    if v37 == v89 then
        v62();
    end;
    v36[v89] = nil;
    if not next(v36) and v4.CanCreateQueue() ~= true then
        l_CreatePromptLabel_0.Visible = true;
        l_ActivePromptLabel_0.Visible = false;
    else
        l_ActivePromptLabel_0.Visible = not next(v36);
        l_CreatePromptLabel_0.Visible = false;
    end;
    v89.Maid:Destroy();
    setmetatable(v89, nil);
end;
v0._playerAdded = function(v92, v93) --[[ Line: 385 ]] --[[ Name: _playerAdded ]]
    -- upvalues: v5 (copy), l_LocalPlayer_0 (copy), v62 (copy)
    v92.AllPlayers[v93] = {};
    local v94 = v5.new();
    v92.AllPlayers[v93].Maid = v94;
    local l_Dragon_0 = v93:WaitForChild("Dragon");
    v92.AllPlayers[v93].DragonValue = l_Dragon_0;
    v94:GiveTask(l_Dragon_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 394 ]] --[[ Name: setDragon ]]
        -- upvalues: v92 (copy)
        v92.DragonChangedSignal:Fire();
    end));
    v92.DragonChangedSignal:Fire();
    local function v96() --[[ Line: 401 ]] --[[ Name: setPlayer ]]
        -- upvalues: v93 (copy), l_LocalPlayer_0 (ref), v62 (ref)
        if not v93.Value then
            return;
        elseif v93.Value ~= l_LocalPlayer_0 then
            return;
        else
            v62();
            return;
        end;
    end;
    v94:GiveTask(v93:GetPropertyChangedSignal("Value"):Connect(v96));
    if v93.Value and v93.Value == l_LocalPlayer_0 then
        v62();
    end;
    v92.TotalChangedSignal:Fire();
end;
v0._playerRemoved = function(v97, v98) --[[ Line: 418 ]] --[[ Name: _playerRemoved ]]
    -- upvalues: l_LocalPlayer_0 (copy), v62 (copy)
    if not v97.AllPlayers[v98] then
        return;
    else
        v97.AllPlayers[v98].Maid:Destroy();
        v97.AllPlayers[v98] = nil;
        v97.TotalChangedSignal:Fire();
        if v98.Value == l_LocalPlayer_0 then
            v62();
        end;
        return;
    end;
end;
v0._setJoinButton = function(v99) --[[ Line: 435 ]] --[[ Name: _setJoinButton ]]
    -- upvalues: v4 (copy), l_LocalPlayer_0 (copy), v16 (copy)
    if v4.CanJoinQueue(l_LocalPlayer_0, v99.QueueFolder) ~= true then
        v99.JoinButton.Image = v16.GreyButtonImage;
        v99.JoinButton.Image.ImageColor3 = v16.GreyButtonColor;
        v99.JoinButton.UpperLabel.Image = v16.GreyButtonUpperImage;
        v99.JoinButton.UpperLabel.ImageColor3 = v16.GreyButtonUpperColor;
        v99.JoinButton.UpperLabel.TextLabel.TextColor3 = v16.GreyButtonColor;
        v99.JoinButton:SetAttribute(v16.TabSelectedAttribute, true);
        return;
    else
        v99.JoinButton.Image = "rbxassetid://15169825226";
        v99.JoinButton.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v99.JoinButton.UpperLabel.Image = "rbxassetid://15169825226";
        v99.JoinButton.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v99.JoinButton.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v99.JoinButton:SetAttribute(v16.TabSelectedAttribute, false);
        return;
    end;
end;
v0._setTotalPlayersLabel = function(v100) --[[ Line: 454 ]] --[[ Name: _setTotalPlayersLabel ]]
    v100.TotalLabel.Text = v100:_getTotalPlayers();
end;
v0._getTotalPlayers = function(v101) --[[ Line: 459 ]] --[[ Name: _getTotalPlayers ]]
    -- upvalues: l_MaxFightQueue_0 (copy)
    return #v101.PlayersFolder:GetChildren() .. "/" .. l_MaxFightQueue_0;
end;
v0._areAllDragonsSelected = function(v102) --[[ Line: 464 ]] --[[ Name: _areAllDragonsSelected ]]
    for _, v104 in pairs(v102.AllPlayers) do
        if not v104.DragonValue or not v104.DragonValue.Value then
            return false;
        end;
    end;
    return true;
end;
v0._focus = function(v105) --[[ Line: 475 ]] --[[ Name: _focus ]]
    -- upvalues: v38 (copy), l_Start_0 (copy), l_LocalPlayer_0 (copy), l_CurrentFrame_0 (copy), v12 (copy), v9 (copy), v69 (copy)
    v38:DoCleaning();
    l_Start_0.Visible = v105.Owner == l_LocalPlayer_0;
    l_CurrentFrame_0.ButtonsFrame.Leave.UpperLabel.TextLabel.Text = v105.Owner == l_LocalPlayer_0 and "Disband" or "Leave";
    local function v106() --[[ Line: 482 ]] --[[ Name: setTotalLabel ]]
        -- upvalues: l_CurrentFrame_0 (ref), v105 (copy)
        l_CurrentFrame_0.TotalLabel.Text = v105:_getTotalPlayers();
    end;
    v38:GiveTask(v105.TotalChangedSignal:Connect(v106));
    l_CurrentFrame_0.TotalLabel.Text = v105:_getTotalPlayers();
    l_CurrentFrame_0.OwnerLabel.Text = v12.GetPlayerName(v105.Owner) .. "'s Queue";
    v38:GiveTask(v9.CreateDropShadowLabel(l_CurrentFrame_0.OwnerLabel));
    l_CurrentFrame_0.PlayerContainerLabel.PlayerLabel.Image = v12.GetUserThumbnail(v105.Owner.UserId, Enum.ThumbnailType.HeadShot);
    local function v107() --[[ Line: 497 ]] --[[ Name: setPromptLabel ]]
        -- upvalues: v105 (copy), l_CurrentFrame_0 (ref), v69 (ref)
        if not v105:_areAllDragonsSelected() then
            l_CurrentFrame_0.PromptLabel.Text = "Waiting for players to select dragons!";
            v69();
            return;
        else
            l_CurrentFrame_0.PromptLabel.Text = "Ready to start!";
            v69();
            return;
        end;
    end;
    v38:GiveTask(v105.DragonChangedSignal:Connect(v107));
    if not v105:_areAllDragonsSelected() then
        l_CurrentFrame_0.PromptLabel.Text = "Waiting for players to select dragons!";
        v69();
    else
        l_CurrentFrame_0.PromptLabel.Text = "Ready to start!";
        v69();
    end;
    v105.FocusPlayers = {};
    v38:GiveTask(v105.PlayersFolder.ChildAdded:Connect(function(v108) --[[ Line: 510 ]]
        -- upvalues: v105 (copy)
        v105:_focusPlayerAdded(v108);
    end));
    v38:GiveTask(v105.PlayersFolder.ChildRemoved:Connect(function(v109) --[[ Line: 513 ]]
        -- upvalues: v105 (copy)
        v105:_focusPlayerRemoved(v109);
    end));
    for _, v111 in pairs(v105.PlayersFolder:GetChildren()) do
        v105:_focusPlayerAdded(v111);
    end;
end;
v0._focusPlayerAdded = function(v112, v113) --[[ Line: 522 ]] --[[ Name: _focusPlayerAdded ]]
    -- upvalues: v5 (copy), l_CurrentFrame_0 (copy), v7 (copy), v38 (copy), v9 (copy), v12 (copy)
    v112.FocusPlayers[v113] = {};
    local v114 = v5.new();
    local v115 = v5.new();
    v112.FocusPlayers[v113].Maid = v114;
    v112.FocusPlayers[v113].ViewportMaid = v115;
    local v116 = l_CurrentFrame_0.PlayersFrame.Default:Clone();
    v114:GiveTask(v116);
    local l_Dragon_1 = v113:WaitForChild("Dragon");
    v112.FocusPlayers[v113].DragonValue = l_Dragon_1;
    local function v118() --[[ Line: 537 ]] --[[ Name: setDragon ]]
        -- upvalues: v115 (copy), l_Dragon_1 (copy), v113 (copy), v7 (ref), v116 (copy)
        v115:DoCleaning();
        if l_Dragon_1.Value and v113.Value then
            v115:GiveTask(v7.new({
                Dragon = l_Dragon_1.Value, 
                Owner = v113.Value, 
                ContainerFrame = v116.Parent, 
                GuiObject = v116.DragonLabel, 
                DontClone = true
            }));
        end;
    end;
    v114:GiveTask(l_Dragon_1:GetPropertyChangedSignal("Value"):Connect(v118));
    v118();
    v38:GiveTask(v9.CreateDropShadowLabel(v116.NameLabel));
    local function v119() --[[ Line: 557 ]] --[[ Name: setPlayer ]]
        -- upvalues: v113 (copy), v116 (copy), v12 (ref)
        if not v113.Value then
            return;
        else
            v116.NameLabel.Text = v12.GetPlayerName(v113.Value);
            v116.PlayerContainerLabel.PlayerLabel.Image = v12.GetUserThumbnail(v113.Value.UserId, Enum.ThumbnailType.HeadShot);
            return;
        end;
    end;
    v114:GiveTask(v113:GetPropertyChangedSignal("Value"):Connect(v119));
    if v113.Value then
        v116.NameLabel.Text = v12.GetPlayerName(v113.Value);
        v116.PlayerContainerLabel.PlayerLabel.Image = v12.GetUserThumbnail(v113.Value.UserId, Enum.ThumbnailType.HeadShot);
    end;
    v116.Name = v113.Name;
    v116.Visible = true;
    v116.Parent = l_CurrentFrame_0.PlayersFrame;
end;
v0._focusPlayerRemoved = function(v120, v121) --[[ Line: 575 ]] --[[ Name: _focusPlayerRemoved ]]
    if not v120.FocusPlayers[v121] then
        return;
    else
        v120.FocusPlayers[v121].Maid:Destroy();
        v120.FocusPlayers[v121].ViewportMaid:Destroy();
        v120.FocusPlayers[v121] = nil;
        return;
    end;
end;
v0._unfocus = function(v122) --[[ Line: 586 ]] --[[ Name: _unfocus ]]
    -- upvalues: v38 (copy)
    v38:DoCleaning();
    for _, v124 in pairs(v122.FocusPlayers) do
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 590 ]]
            -- upvalues: v124 (copy)
            v124.Maid:DoCleaning();
            v124.ViewportMaid:DoCleaning();
        end);
        if not l_status_0 then
            warn(l_result_0);
        end;
    end;
    v122.FocusPlayers = {};
end;
v0.GuiOpened = function() --[[ Line: 602 ]] --[[ Name: GuiOpened ]]
    -- upvalues: v62 (copy)
    v62();
end;
v0.SelectDragon = function(v127) --[[ Line: 607 ]] --[[ Name: SelectDragon ]]
    -- upvalues: v35 (copy)
    local v128 = v35:InvokeServer(v127.Name);
    warn("Boss Dragon Select Issue", v128);
    return v35:InvokeServer(v127.Name) == true;
end;
l_CanCreate_0:GetPropertyChangedSignal("Value"):Connect(v70);
if not next(v36) and v4.CanCreateQueue() ~= true then
    l_CreatePromptLabel_0.Visible = true;
    l_ActivePromptLabel_0.Visible = false;
else
    l_ActivePromptLabel_0.Visible = not next(v36);
    l_CreatePromptLabel_0.Visible = false;
end;
l_CanCreate_0:GetPropertyChangedSignal("Value"):Connect(v67);
v67();
v9.manageScrollFrame(l_ActiveFrame_0.QueuesFrame.UIListLayout, l_ActiveFrame_0.QueuesFrame);
for _, v130 in pairs(l_CurrentFrame_0.ButtonsFrame:GetChildren()) do
    if v130:IsA("ImageButton") then
        v6.new(v130);
        v6:RegisterClick(v130, function() --[[ Line: 629 ]]
            -- upvalues: v75 (copy), v130 (copy)
            if not v75[v130.Name] then
                return;
            else
                v75[v130.Name]();
                return;
            end;
        end);
    end;
end;
v6.new(l_CreateButton_0);
v6:RegisterClick(l_CreateButton_0, function() --[[ Line: 638 ]]
    -- upvalues: v4 (copy), v11 (copy), l_CreateFrame_0 (copy), l_QueueFrame_0 (copy), v19 (copy), l_ActiveFrame_0 (copy), l_CurrentFrame_0 (copy), v66 (copy)
    local v131 = v4.CanCreateQueue();
    if v131 ~= true then
        v11.Notify({
            Message = v4.GetIssueFromReason({
                v131
            }), 
            Preset = "Red", 
            Type = "BossQueue" .. v131
        });
        return;
    else
        l_CreateFrame_0.Visible = true;
        l_QueueFrame_0.Image = v19.Create;
        l_ActiveFrame_0.Visible = false;
        l_CurrentFrame_0.Visible = false;
        v66(l_CreateFrame_0.ButtonsFrame.Everyone);
        return;
    end;
end);
v6.new(l_CreateFrame_0.CreateButton);
v6:RegisterClick(l_CreateFrame_0.CreateButton, function() --[[ Line: 653 ]]
    -- upvalues: v40 (ref), v31 (copy), v39 (ref)
    if v40 then
        return;
    else
        v40 = true;
        local l_status_1, l_result_1 = pcall(v31.InvokeServer, v31, v39);
        if not l_status_1 then
            warn(l_result_1);
        end;
        v40 = false;
        return;
    end;
end);
for _, v135 in pairs(l_CreateFrame_0.ButtonsFrame:GetChildren()) do
    if v135:IsA("ImageButton") then
        v6.new(v135);
        v6:RegisterClick(v135, function() --[[ Line: 673 ]]
            -- upvalues: v66 (copy), v135 (copy)
            v66(v135);
        end);
    end;
end;
return v0;