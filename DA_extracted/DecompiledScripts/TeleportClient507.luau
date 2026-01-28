local v0 = {};
local l_TeleportService_0 = game:GetService("TeleportService");
local l_Lighting_0 = game:GetService("Lighting");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("Button3D");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiManager");
local v12 = l_Sonar_0("GuiUtils");
local v13 = l_Sonar_0("RemoteUtils");
local v14 = l_Sonar_0("SoundClient");
local v15 = l_Sonar_0("TeleportGuiHelpers");
local v16 = l_Sonar_0("TeleportService");
local v17 = l_Sonar_0("WorldService");
local v18 = l_Sonar_0("Constants");
local v19 = l_RunService_0:IsStudio();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v21 = l_Sonar_0("PlayerWrapper").GetClient();
local l_TeleportingGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("TeleportingGui");
local l_BlurEffect_0 = Instance.new("BlurEffect");
l_BlurEffect_0.Name = "TeleportBlur";
l_BlurEffect_0.Size = 0;
l_BlurEffect_0.Parent = l_Lighting_0;
local v25 = {
    [Enum.TeleportResult.Failure] = function() --[[ Line: 45 ]]
        -- upvalues: v19 (copy)
        if v19 then
            return "You cannot teleport in studio.";
        else
            return "The teleport has failed for an unknown reason! Sorry :(";
        end;
    end, 
    [Enum.TeleportResult.GameNotFound] = function() --[[ Line: 52 ]]
        return "The server you are teleporting to is no longer found!";
    end, 
    [Enum.TeleportResult.GameEnded] = function() --[[ Line: 55 ]]
        return "The server you are teleporting to has ended!";
    end, 
    [Enum.TeleportResult.GameFull] = function() --[[ Line: 58 ]]
        return "The server you are teleporting to is full!";
    end, 
    [Enum.TeleportResult.Unauthorized] = function() --[[ Line: 61 ]]
        return "The server you are teleporting to is a Private Server.\nYou do not have access!";
    end, 
    [Enum.TeleportResult.Flooded] = function() --[[ Line: 65 ]]
        return "Server is experiencing high traffic, you cannot be teleported!";
    end, 
    [Enum.TeleportResult.IsTeleporting] = function() --[[ Line: 68 ]]
        return "You are already teleporting!";
    end, 
    PlayerLeft = function(v24) --[[ Line: 71 ]] --[[ Name: PlayerLeft ]]
        return string.format("Teleport leader, %s has left the game during teleport!", v24);
    end
};
local function v27(v26) --[[ Line: 77 ]] --[[ Name: onTeleportFailed ]]
    -- upvalues: v16 (copy), l_TeleportingGui_0 (copy), v25 (copy), l_TweenService_0 (copy)
    if not v16.HasTeleportFailed(v26) then
        return;
    else
        l_TeleportingGui_0.FailedFrame.FailedLabel.Text = v25[v26]();
        l_TeleportingGui_0.FailedFrame.UIScale.Scale = 0;
        l_TeleportingGui_0.FailedFrame.Visible = true;
        l_TweenService_0:Create(l_TeleportingGui_0.FailedFrame.UIScale, TweenInfo.new(0.15, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        return;
    end;
end;
local function v28() --[[ Line: 97 ]] --[[ Name: teleportEnded ]]
    -- upvalues: l_TeleportingGui_0 (copy), v14 (copy), l_TweenService_0 (copy), l_BlurEffect_0 (copy), v11 (copy)
    l_TeleportingGui_0.FailedFrame.Visible = false;
    l_TeleportingGui_0.BlackFadeFrame.Visible = false;
    l_TeleportingGui_0.WorldNameLabel.Visible = false;
    l_TeleportingGui_0.PVPLabel.Visible = false;
    l_TeleportingGui_0.TestLabel.Visible = false;
    l_TeleportingGui_0.ActivitiesFrame.Visible = false;
    l_TeleportingGui_0.WhiteFadeFrame.BackgroundTransparency = 1;
    l_TeleportingGui_0.WhiteFadeFrame.Visible = true;
    v14.StartMusic();
    l_TweenService_0:Create(l_TeleportingGui_0.WhiteFadeFrame, TweenInfo.new(1), {
        BackgroundTransparency = 0
    }):Play();
    task.wait(0.35);
    l_TeleportingGui_0.WorldImageLabel.Visible = false;
    l_TeleportingGui_0.WhiteFadeFrame.Visible = false;
    l_TweenService_0:Create(l_BlurEffect_0, TweenInfo.new(0.75), {
        Size = 0
    }):Play();
    task.wait(0.15);
    v11.OpenHUD();
end;
local function _() --[[ Line: 126 ]] --[[ Name: setTeleportGui ]]
    -- upvalues: l_TeleportingGui_0 (copy), l_TeleportService_0 (copy)
    l_TeleportingGui_0.Name = "CurrentTeleportingGui";
    l_TeleportService_0:SetTeleportGui(l_TeleportingGui_0);
end;
local function _(v30) --[[ Line: 132 ]] --[[ Name: getWorldImage ]]
    if v30 and v30.TeleportImage then
        return v30.TeleportImage;
    else
        return "rbxassetid://7472028755";
    end;
end;
local function v37(v32) --[[ Line: 141 ]] --[[ Name: prepareTeleport ]]
    -- upvalues: l_TeleportingGui_0 (copy), v11 (copy), v18 (copy), v17 (copy), v9 (copy), v14 (copy), l_TweenService_0 (copy), l_BlurEffect_0 (copy), l_TeleportService_0 (copy), v15 (copy), v21 (copy)
    l_TeleportingGui_0.WorldImageLabel.Visible = false;
    l_TeleportingGui_0.BlackFadeFrame.BackgroundTransparency = 1;
    l_TeleportingGui_0.BlackFadeFrame.Visible = true;
    l_TeleportingGui_0.WorldNameLabel.Visible = false;
    v11.CloseHUD({
        DisableControls = true
    });
    v11.CloseAllFrames();
    if v32 == v18.TestOdysseyPlaceId then
        v32 = v18.LiveTestGamePlaceId;
    end;
    local v33 = v32 == v18.LiveTestGamePlaceId;
    local v34 = v32 == v18.GamePlaceId;
    local v35 = v33 or v18.IsLiveTestGame;
    if v33 or v34 then
        v32 = v17.GetWorldFromName("Lobby").GameId;
    end;
    local v36 = v17.GetWorldFromId(v32);
    l_TeleportingGui_0.WorldImageLabel.Image = if v36 and v36.TeleportImage then v36.TeleportImage else "rbxassetid://7472028755";
    l_TeleportingGui_0.WorldNameLabel.Text = v9.GetDisplayName(v36.Name, v36);
    l_TeleportingGui_0.WorldNameLabel.Visible = true;
    l_TeleportingGui_0.PVPLabel.Visible = v36.PVP and true or false;
    l_TeleportingGui_0.TestLabel.Visible = v35;
    l_TeleportingGui_0.WorldNameLabel.Position = l_TeleportingGui_0.TestLabel.Visible and UDim2.fromScale(0.202, 0.175) or UDim2.fromScale(0.202, 0.1);
    v14.StopMusic(5);
    l_TweenService_0:Create(l_BlurEffect_0, TweenInfo.new(0.65), {
        Size = 50
    }):Play();
    l_TweenService_0:Create(l_TeleportingGui_0.BlackFadeFrame, TweenInfo.new(1), {
        BackgroundTransparency = 0
    }):Play();
    task.wait(0.55);
    l_TeleportingGui_0.WorldImageLabel.Visible = true;
    l_TeleportingGui_0.Name = "CurrentTeleportingGui";
    l_TeleportService_0:SetTeleportGui(l_TeleportingGui_0);
    l_TeleportingGui_0.ActivitiesFrame.Position = UDim2.fromScale(0.5, 1.3);
    l_TeleportingGui_0.ActivitiesFrame.Content.GroupTransparency = 1;
    v15.setActivitiesFrame(v21, l_TeleportingGui_0.ActivitiesFrame.Content, v36);
    if v15.getVisibleActivities(l_TeleportingGui_0.ActivitiesFrame.Content) ~= 0 then
        l_TeleportingGui_0.ActivitiesFrame.Visible = true;
        l_TweenService_0:Create(l_TeleportingGui_0.ActivitiesFrame, TweenInfo.new(0.55), {
            Position = UDim2.fromScale(0.5, 1)
        }):Play();
        l_TweenService_0:Create(l_TeleportingGui_0.ActivitiesFrame.Content, TweenInfo.new(0.55), {
            GroupTransparency = 0
        }):Play();
    end;
end;
local function v42(v38, v39) --[[ Line: 202 ]] --[[ Name: getPartFromModelByName ]]
    local v40 = 0;
    local v41 = nil;
    repeat
        v41 = v38:FindFirstChild(v39, true);
        v40 = v40 + 1;
        if not v41 then
            task.wait();
        end;
    until v40 > 100 or v41;
    return v41;
end;
v0.YieldForTeleportDragons = function() --[[ Line: 216 ]] --[[ Name: YieldForTeleportDragons ]]
    -- upvalues: v18 (copy)
    if v18.EquippedDragonsFromTeleport then
        return;
    else
        repeat
            task.wait();
        until v18.EquippedDragonsFromTeleport;
        return;
    end;
end;
v13.GetRemoteEvent("PrepareTeleportRemote").OnClientEvent:Connect(v37);
v13.GetRemoteEvent("TeleportFailedRemote").OnClientEvent:Connect(v27);
v12.CreateDropShadowLabel(l_TeleportingGui_0.WorldNameLabel);
v8.new(l_TeleportingGui_0.FailedFrame.OkButton);
v8:RegisterClick(l_TeleportingGui_0.FailedFrame.OkButton, v28);
task.spawn(function() --[[ Line: 236 ]]
    -- upvalues: l_TeleportService_0 (copy), v10 (copy), v42 (copy), v0 (copy), v16 (copy)
    local l_l_TeleportService_0_LocalPlayerTeleportData_0 = l_TeleportService_0:GetLocalPlayerTeleportData();
    if l_l_TeleportService_0_LocalPlayerTeleportData_0 and l_l_TeleportService_0_LocalPlayerTeleportData_0.SetArrivalPosition then
        local v44 = v10.GetWorkspaceInteraction(l_l_TeleportService_0_LocalPlayerTeleportData_0.SetArrivalPosition, 20);
        if not v44 then
            return;
        else
            local v45 = v42(v44, "ArrivePart");
            if not v45 then
                return;
            else
                v0.YieldForTeleportDragons();
                v16:TeleportToPosition(v45.Position, {
                    DontFlyOnTeleport = l_l_TeleportService_0_LocalPlayerTeleportData_0.DontFlyOnTeleport, 
                    LookAt = l_l_TeleportService_0_LocalPlayerTeleportData_0.LookAt
                });
            end;
        end;
    end;
end);
return v0;