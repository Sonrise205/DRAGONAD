local v0 = {};
local v1 = {};
v1.__index = v1;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("DisplayUtils");
local v9 = l_Sonar_0("EntityVisibilityUtils");
local v10 = l_Sonar_0("GuiManager");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("InteractMenu");
local v13 = l_Sonar_0("Maid");
local _ = l_Sonar_0("RemoteUtils");
local v15 = l_Sonar_0("WorldspaceGuiUtils");
local v16 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v18 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("CutsceneDialogueGui"):WaitForChild("ContainerFrame");
local l_DialogueLabel_0 = l_ContainerFrame_0:WaitForChild("DialogueLabel");
local l_TypeFrame_0 = l_ContainerFrame_0:WaitForChild("BottomFrame"):WaitForChild("TypeFrame");
local l_Terrain_0 = workspace.Terrain;
local v23 = nil;
local v24 = v13.new();
local v25 = nil;
local function _(v26) --[[ Line: 52 ]] --[[ Name: canContinue ]]
    if not v26._canContinue or not v26:_canContinue() then
        return false;
    else
        return true;
    end;
end;
local function _(v28) --[[ Line: 61 ]] --[[ Name: getCameraPoints ]]
    -- upvalues: l_Terrain_0 (copy)
    if v28.PointName then
        return l_Terrain_0[v28.PointName .. "Point"], l_Terrain_0[v28.PointName .. "LookAt"];
    elseif v28.PointInstance then
        return v28.PointInstance.Point, v28.PointInstance.LookAt;
    elseif v28.CameraName then
        return l_Terrain_0:WaitForChild(v28.CameraName), l_Terrain_0:WaitForChild(v28.CameraName), true;
    else
        return;
    end;
end;
v1.new = function(v30) --[[ Line: 74 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v13 (copy), v23 (ref)
    local v31 = setmetatable(v30, v1);
    v31.Maid = v13.new();
    v31.LastSkip = tick();
    v31.Tick = tick();
    v23 = v31.Tick;
    task.spawn(v1.Start, v31);
    return v31;
end;
v1.Destroy = function(v32) --[[ Line: 88 ]] --[[ Name: Destroy ]]
    v32.Maid:Destroy();
    setmetatable(v32, nil);
end;
v1.Start = function(v33) --[[ Line: 94 ]] --[[ Name: Start ]]
    -- upvalues: l_CurrentCamera_0 (copy), v16 (copy), v15 (copy), v12 (copy), v10 (copy), l_ContainerFrame_0 (copy), l_TypeFrame_0 (copy), l_Terrain_0 (copy), v9 (copy), v24 (copy), l_LocalPlayer_0 (copy), v18 (copy), l_RunService_0 (copy)
    v33.OriginalCameraCFrame = l_CurrentCamera_0.CFrame;
    v16.CutsceneDialogue = true;
    v16.InCutscene = true;
    v15.SetWorldspaceGuiVisibiliy(false);
    v12:Disable();
    v10.OpenMainFrame(l_ContainerFrame_0, {
        Exclusion = l_ContainerFrame_0, 
        Blur = false, 
        DisableControls = true
    });
    for _, v35 in pairs(l_TypeFrame_0:GetChildren()) do
        v35.Visible = v35.Name == v33.Type;
    end;
    for _, v37 in pairs(v33.Sequence) do
        if v33._canContinue and v33:_canContinue() and true or false then
            local v38, v39, v40;
            if v37.PointName then
                v38 = l_Terrain_0[v37.PointName .. "Point"];
                v39 = l_Terrain_0[v37.PointName .. "LookAt"];
                v40 = nil;
            elseif v37.PointInstance then
                v38 = v37.PointInstance.Point;
                v39 = v37.PointInstance.LookAt;
                v40 = nil;
            elseif v37.CameraName then
                v38 = l_Terrain_0:WaitForChild(v37.CameraName);
                v39 = l_Terrain_0:WaitForChild(v37.CameraName);
                v40 = true;
            else
                v38 = nil;
                v39 = nil;
                v40 = nil;
            end;
            if v38 and v39 or v40 then
                v33.CameraWasSet = true;
                v9.SetVisibility(false, {
                    Position = v39.WorldPosition, 
                    Range = 200
                });
                local l_Part_0 = Instance.new("Part");
                l_Part_0.Anchored = true;
                l_Part_0.Transparency = 1;
                l_Part_0.CanCollide = false;
                l_Part_0.Position = v39.WorldPosition;
                l_Part_0.Parent = v39;
                v24:GiveTask(l_Part_0);
                if workspace.StreamingEnabled then

                end;
                l_LocalPlayer_0.ReplicationFocus = l_Part_0;
                l_CurrentCamera_0.CameraType = Enum.CameraType.Scriptable;
                l_CurrentCamera_0.CFrame = v40 and v38.WorldCFrame or CFrame.new(v38.WorldPosition, v39.WorldPosition);
                l_CurrentCamera_0.FieldOfView = v40 and v38:GetAttribute("FieldOfView") or v37.FieldOfView or 40;
            else
                l_LocalPlayer_0.ReplicationFocus = v18.Character.Head;
                if v33.CameraWasSet then
                    v9.SetVisibility(true);
                    v18:ResetCameraToPlayer(v33.OriginalCameraCFrame);
                    v33.CameraWasSet = false;
                end;
            end;
            for _, v43 in ipairs(v37.Dialogue) do
                if v43.Text then
                    if v33._canContinue and v33:_canContinue() and true or false then
                        if v43.CanSkip ~= nil then
                            v33.CanSkip = v43.CanSkip;
                        else
                            v33.CanSkip = true;
                        end;
                        if v43.Before then
                            v43.Before();
                        end;
                        v33:_typeText(v43.Text);
                        if v43.After then
                            v43.After();
                        end;
                        if v43.Wait then
                            v33.NextDialogue = tick() + v43.Wait;
                            v33.WaitingForDialogue = true;
                            repeat
                                l_RunService_0.Heartbeat:Wait();
                            until tick() >= v33.NextDialogue;
                        end;
                    else
                        break;
                    end;
                end;
            end;
        else
            break;
        end;
    end;
    if v33._canContinue and v33:_canContinue() and true or false then
        v33:End();
    end;
end;
v1.End = function(v44) --[[ Line: 200 ]] --[[ Name: End ]]
    -- upvalues: v16 (copy), l_LocalPlayer_0 (copy), v18 (copy), v9 (copy), v15 (copy), v12 (copy), v10 (copy), l_ContainerFrame_0 (copy), v0 (copy)
    v16.CutsceneDialogue = false;
    l_LocalPlayer_0.ReplicationFocus = v18.Character.Head;
    v18:ResetCameraToPlayer(v44.OriginalCameraCFrame, not v44.CameraWasSet);
    v9.SetVisibility(true);
    v15.SetWorldspaceGuiVisibiliy(true);
    v12:Enable();
    if v10.MainFrameOpen == l_ContainerFrame_0 then
        v10.OpenHUD({
            SubFramesFromHUD = false
        });
    end;
    if v44.OnEnd then
        v44.OnEnd();
    end;
    v0.StopSequence();
end;
v1._typeText = function(v45, v46) --[[ Line: 224 ]] --[[ Name: _typeText ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_DialogueLabel_0 (copy), v8 (copy)
    l_ReplicatedStorage_0.Assets.Audio.Dialogue.DialogueSound:Play();
    v45.WaitingForDialogue = false;
    v45.PlayingDialogue = true;
    l_DialogueLabel_0.MaxVisibleGraphemes = 0;
    l_DialogueLabel_0.Text = v46;
    v45.DialogueLength = string.len((v8.RemoveRichText(v46)));
    repeat
        local l_l_DialogueLabel_0_0 = l_DialogueLabel_0;
        l_l_DialogueLabel_0_0.MaxVisibleGraphemes = l_l_DialogueLabel_0_0.MaxVisibleGraphemes + 1;
        wait(0.03);
    until (not v45._canContinue or not v45:_canContinue() or not true) and not false or l_DialogueLabel_0.MaxVisibleGraphemes >= v45.DialogueLength;
    v45.PlayingDialogue = false;
    l_ReplicatedStorage_0.Assets.Audio.Dialogue.DialogueSound:Stop();
end;
v1._canContinue = function(v48) --[[ Line: 250 ]] --[[ Name: _canContinue ]]
    -- upvalues: v23 (ref)
    return v48.Tick == v23;
end;
v1._canSkipDialogue = function(v49) --[[ Line: 255 ]] --[[ Name: _canSkipDialogue ]]
    if not v49.CanSkip then
        return;
    elseif not v49.DialogueLength then
        return;
    elseif not v49.PlayingDialogue and not v49.WaitingForDialogue then
        return;
    elseif tick() - v49.LastSkip < 0.25 then
        return;
    else
        return true;
    end;
end;
v1._skipDialogue = function(v50) --[[ Line: 276 ]] --[[ Name: _skipDialogue ]]
    -- upvalues: l_DialogueLabel_0 (copy)
    v50.LastSkip = tick();
    if v50.PlayingDialogue then
        l_DialogueLabel_0.MaxVisibleGraphemes = v50.DialogueLength;
        return;
    else
        if v50.WaitingForDialogue then
            v50.NextDialogue = tick() - 1;
        end;
        return;
    end;
end;
l_UserInputService_0.InputBegan:Connect(function(v51, v52) --[[ Line: 289 ]]
    -- upvalues: v25 (ref), v16 (copy)
    if v52 then
        return;
    elseif not v25 then
        return;
    elseif not v16.CutsceneDialogue then
        return;
    elseif not table.find({
        "MouseButton1", 
        "Touch", 
        "Gamepad1"
    }, v51.UserInputType.Name) then
        return;
    elseif not v25:_canSkipDialogue() then
        return;
    else
        v25:_skipDialogue();
        return;
    end;
end);
v11.CreateGraphemesLabel(l_DialogueLabel_0);
v10.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = false, 
    KeepPosition = true, 
    OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
    ClosePosition = UDim2.new(0.5, 0, 0.5, 0)
});
v10.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 322 ]]
    -- upvalues: v16 (copy), v0 (copy)
    if not v16.CutsceneDialogue then
        return;
    else
        v0.StopSequence(true);
        return;
    end;
end);
v0.CreateSequence = function(...) --[[ Line: 330 ]]
    -- upvalues: v25 (ref), v1 (copy), v24 (copy)
    v25 = v1.new(...);
    v24:GiveTask(v25);
    return v25;
end;
v0.StopSequence = function(v53) --[[ Line: 338 ]]
    -- upvalues: v25 (ref), v24 (copy), v23 (ref)
    if v25 and v53 then
        pcall(v25.End, v25);
    end;
    v24:DoCleaning();
    v25 = nil;
    v23 = nil;
end;
v0.GetCurrentSequence = function() --[[ Line: 348 ]]
    -- upvalues: v25 (ref)
    return v25;
end;
v0.YieldForSequenceEnd = function(_) --[[ Line: 352 ]]
    -- upvalues: v25 (ref), l_RunService_0 (copy), v23 (ref)
    if not v25 then
        return;
    else
        repeat
            l_RunService_0.Heartbeat:Wait();
        until not v25 or not v23;
        return;
    end;
end;
return v0;