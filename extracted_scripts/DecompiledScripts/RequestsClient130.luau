local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Button3D");
local _ = l_Sonar_0("EventUtils");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("PlayerUtils");
local v11 = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0("Signal");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("TutorialService");
local v15 = l_Sonar_0("NotificationsClient");
local v16 = l_Sonar_0("PlayerWrapper");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v18 = v16.GetClient();
local l_RequestTimeout_0 = l_Sonar_0("Constants").RequestTimeout;
local v25 = {
    CoHatch = {
        Image = "rbxassetid://7122257281", 
        BannerText = "Co-Hatch Request", 
        PromptText = "would like to co-hatch"
    }, 
    Duel = {
        Image = "rbxassetid://7921565194", 
        BannerText = "Duel Request", 
        PromptText = "would like to duel.", 
        AcceptCheck = function(v20) --[[ Line: 43 ]] --[[ Name: AcceptCheck ]]
            -- upvalues: l_Sonar_0 (copy), v18 (copy), v16 (copy), v15 (copy)
            local v21 = l_Sonar_0("DuelingService");
            local v22 = v21.CanDuelPlayer(v18, v16.getWrapperFromPlayer(v20), true);
            if v22 ~= true then
                v15.Notify({
                    Message = v21.GetIssueFromReason(v22), 
                    Type = "DuelInviteResult", 
                    Preset = "Red"
                });
                return;
            else
                return true;
            end;
        end
    }, 
    HatchPartyCrossServerInvite = {
        Image = "rbxassetid://15093010523", 
        BannerText = "Hatch Party", 
        PromptText = "invited you to their hatch party. This will teleport you to Origins."
    }, 
    HatchPartyInvite = {
        Image = "rbxassetid://15093010523", 
        BannerText = "Hatch Party Request", 
        PromptText = "invited you to their hatch party.", 
        AcceptCheck = function(v23) --[[ Line: 67 ]] --[[ Name: AcceptCheck ]]
            -- upvalues: l_Sonar_0 (copy)
            local v24 = l_Sonar_0("PlotBaseClass").getPlotFromPlayer(v23);
            if not v24 then
                return;
            else
                task.spawn(function() --[[ Line: 73 ]]
                    -- upvalues: v24 (copy)
                    v24:_doTeleport("Plot");
                end);
                return true;
            end;
        end
    }, 
    Party = {
        Image = "rbxassetid://7122241423", 
        BannerText = "Party Request", 
        PromptText = "invited you to their party."
    }, 
    Trade = {
        Image = "rbxassetid://7122284051", 
        BannerText = "Trade Request", 
        PromptText = "would like to trade."
    }, 
    Error = {
        Image = "", 
        BannerText = "ERROR", 
        PromptText = "ERROR"
    }
};
local l_RequestsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("RequestsFrame");
v0.RequestOpenedSignal = v12.new();
v0.RequestClosedSignal = v12.new();
local v27 = {};
local v28 = v11.GetRemoteEvent("RemoveRequestsRemote");
local v33 = {
    RequesterInAction = function(v29) --[[ Line: 109 ]] --[[ Name: RequesterInAction ]]
        -- upvalues: v0 (copy)
        v0.RemoveSpecificRequest(v29[1], v29[2]);
    end, 
    InSingleAction = function(v30) --[[ Line: 114 ]] --[[ Name: InSingleAction ]]
        -- upvalues: v0 (copy)
        for _, v32 in pairs(v30) do
            v0.RemoveSpecificRequest(nil, v32);
        end;
    end
};
v0._requestEnded = function(_, v35) --[[ Line: 123 ]] --[[ Name: _requestEnded ]]
    -- upvalues: v0 (copy), v27 (copy), v13 (copy)
    local v36 = v0.RemoveRequest(v35);
    print("Requests - Removed request");
    if v36 == 1 then
        if not v27[1] then
            return;
        else
            wait(0.25);
            if v27[1].Tick + v27[1].TimeOut - v13.Get() < 4 then
                v27[1].RequestFrame:Destroy();
                return;
            else
                v27[1].RequestFrame.Visible = true;
            end;
        end;
    end;
end;
v0.AddRequestToQueue = function(v37) --[[ Line: 143 ]] --[[ Name: AddRequestToQueue ]]
    -- upvalues: v27 (copy), v0 (copy)
    table.insert(v27, v37);
    print("Requests - Received for", v37.Type, v37.Player, "Queue:" .. table.find(v27, v37));
    if #v27 ~= 1 then
        return;
    else
        v37.RequestFrame.Visible = true;
        v37.ShownSignal:Fire();
        v0.RequestOpenedSignal:Fire(v37);
        return;
    end;
end;
v0.RemoveRequest = function(v38) --[[ Line: 157 ]] --[[ Name: RemoveRequest ]]
    -- upvalues: v27 (copy)
    for v39, v40 in ipairs(v27) do
        if v40.RequestFrame == v38 then
            table.remove(v27, v39);
            return v39;
        end;
    end;
end;
v0.IsRequestAdded = function(v41) --[[ Line: 168 ]] --[[ Name: IsRequestAdded ]]
    -- upvalues: v27 (copy)
    for _, v43 in ipairs(v27) do
        if v43[1] == v41 then
            return true;
        end;
    end;
    return false;
end;
v0.RemoveSpecificRequest = function(v44, v45) --[[ Line: 178 ]] --[[ Name: RemoveSpecificRequest ]]
    -- upvalues: v27 (copy)
    for _, v47 in ipairs(v27) do
        if (not v45 or v47.Type == v45) and (not v44 or v47.Player == v44) then
            v47.RequestFrame:Destroy();
        end;
    end;
end;
v0.AddRequestCallback = function(v48) --[[ Line: 191 ]] --[[ Name: AddRequestCallback ]]
    -- upvalues: v0 (copy), l_RequestTimeout_0 (copy), v9 (copy), l_RequestsFrame_0 (copy), v10 (copy), v16 (copy), v5 (copy), v12 (copy), l_RunService_0 (copy), l_TweenService_0 (copy)
    return v0.GetRequestRemoteEvent(v48.Type).OnClientEvent:Connect(function(v49) --[[ Line: 192 ]]
        -- upvalues: l_RequestTimeout_0 (ref), v48 (copy), v9 (ref), l_RequestsFrame_0 (ref), v10 (ref), v16 (ref), v5 (ref), v0 (ref), v12 (ref), l_RunService_0 (ref), l_TweenService_0 (ref)
        v49.TimeOut = v49.TimeOut or l_RequestTimeout_0;
        v49.Type = v48.Type;
        if v48.OnRequested then
            local v50 = tick();
            v48.OnRequested(v49, v50);
            task.delay(v49.TimeOut, function() --[[ Line: 202 ]]
                -- upvalues: v48 (ref), v49 (copy), v50 (copy)
                if v48.CheckUnrequest and not v48.CheckUnrequest(v49, v50) then
                    return;
                else
                    v48.OnUnrequested(v49, true);
                    return;
                end;
            end);
            return;
        else
            local v51 = v9.new();
            local v52 = l_RequestsFrame_0.CenteredTemplate:Clone();
            local v53 = true;
            v52.Name = v48.Type .. (v49.PlayerName or v49.Player.Name);
            local v54 = v49.PlayerName or v49.Player and v10.GetPlayerName(v49.Player);
            local v55 = v49.UserId or v49.Player and v49.Player.UserId;
            v51:GiveTask(v16.getWrapperFromPlayer(v49.Player).PlayerNameClass:ConnectNameLabel(v52.Frame.NameLabel));
            v52.Frame.NameLabel.Text = v54;
            v52.Frame.PlayerLabel.Image = v55 and v10.GetUserThumbnail(v55, Enum.ThumbnailType.HeadShot) or "";
            v52.Frame.TypeIcon.Image = v48.Image;
            v52.Frame.RequestLabel.Text = v48.PromptText;
            v52.Header.UpperLabel.Text = v48.BannerText;
            local l_ButtonsFrame_0 = v52.Frame.ButtonsFrame;
            v51:GiveTask(v5.new(l_ButtonsFrame_0.AcceptButton));
            v5:RegisterClick(l_ButtonsFrame_0.AcceptButton, function() --[[ Line: 234 ]]
                -- upvalues: v48 (ref), v49 (copy), v52 (copy)
                if v48.AcceptCheck and not v48.AcceptCheck(v49.Player) then
                    v49.RequestRemote:FireServer("DeclineRequest");
                else
                    v49.RequestRemote:FireServer("AcceptRequest");
                end;
                v52:Destroy();
            end);
            v51:GiveTask(v5.new(l_ButtonsFrame_0.DeclineButton));
            v5:RegisterClick(l_ButtonsFrame_0.DeclineButton, function() --[[ Line: 244 ]]
                -- upvalues: v49 (copy), v52 (copy)
                v49.RequestRemote:FireServer("DeclineRequest");
                v52:Destroy();
            end);
            v51:GiveTask(v52:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 249 ]]
                -- upvalues: v52 (copy), v53 (ref), v0 (ref), v51 (copy)
                if v52.Parent then
                    return;
                else
                    v53 = false;
                    v0:_requestEnded(v52);
                    v0.RequestClosedSignal:Fire();
                    v51:Destroy();
                    return;
                end;
            end));
            local function _(v57) --[[ Line: 259 ]] --[[ Name: updateTimeOutLabel ]]
                -- upvalues: v52 (copy), v53 (ref), v49 (copy)
                if not v52 and v52.Parent then
                    return;
                elseif not v53 then
                    return;
                else
                    local v58 = tick() - v57;
                    v52.Frame.TimeOutLabel.Text = math.clamp(math.round(v49.TimeOut - v58), 0, v49.TimeOut);
                    return;
                end;
            end;
            v52.Position = UDim2.fromScale(0.5, 1.2);
            v49.ShownSignal = v12.new();
            v51:GiveTask(v49.ShownSignal);
            v51:GiveTask(v49.ShownSignal:Connect(function() --[[ Line: 274 ]]
                -- upvalues: v51 (copy), l_RunService_0 (ref), v52 (copy), v53 (ref), v49 (copy), l_TweenService_0 (ref)
                local v60 = tick();
                v51:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 276 ]]
                    -- upvalues: v60 (copy), v52 (ref), v53 (ref), v49 (ref)
                    local l_v60_0 = v60;
                    if not v52 and v52.Parent then
                        return;
                    elseif not v53 then
                        return;
                    else
                        local v62 = tick() - l_v60_0;
                        v52.Frame.TimeOutLabel.Text = math.clamp(math.round(v49.TimeOut - v62), 0, v49.TimeOut);
                        return;
                    end;
                end));
                if (v52 or not v52.Parent) and v53 then
                    local v63 = tick() - v60;
                    v52.Frame.TimeOutLabel.Text = math.clamp(math.round(v49.TimeOut - v63), 0, v49.TimeOut);
                end;
                l_TweenService_0:Create(v52, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.fromScale(0.5, 0.8)
                }):Play();
            end));
            v52.Visible = false;
            v52.Parent = l_RequestsFrame_0;
            v49.RequestFrame = v52;
            v0.AddRequestToQueue(v49);
            task.delay(v49.TimeOut, function() --[[ Line: 294 ]]
                -- upvalues: v52 (copy)
                if not v52.Parent then
                    return;
                else
                    v52:Destroy();
                    return;
                end;
            end);
            return;
        end;
    end);
end;
v0.GetRequestRemoteEvent = function(v64) --[[ Line: 305 ]] --[[ Name: GetRequestRemoteEvent ]]
    -- upvalues: v18 (copy)
    return v18.RemotesFolder:WaitForChild(v64 .. "RequestRemote");
end;
v0.GetOpenRequest = function() --[[ Line: 310 ]] --[[ Name: GetOpenRequest ]]
    -- upvalues: v27 (copy)
    for _, v66 in ipairs(v27) do
        if v66.RequestFrame.Visible then
            return v66;
        end;
    end;
end;
v28.OnClientEvent:Connect(function(v67, ...) --[[ Line: 320 ]]
    -- upvalues: v33 (copy)
    if not v33[v67] then
        return;
    else
        v33[v67](...);
        return;
    end;
end);
for v68, v69 in pairs(v25) do
    v69.Type = v68;
    if v68 ~= "Error" then
        task.spawn(v0.AddRequestCallback, v69);
    end;
end;
v7.AddFrame(l_RequestsFrame_0, {
    HUD = true, 
    TweenAnimation = false, 
    KeepPosition = true, 
    CheckVisibility = function() --[[ Line: 341 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v14 (copy), v8 (copy)
        if not v14.GetTutorialState("Requests") then
            return;
        else
            return v8.CanShowHUDElement(true);
        end;
    end
});
return v0;