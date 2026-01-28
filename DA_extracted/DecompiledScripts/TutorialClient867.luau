local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Button");
local _ = l_Sonar_0("Button3D");
local v8 = l_Sonar_0("CutsceneDragonClient");
local v9 = l_Sonar_0("DragonClassClient");
local v10 = l_Sonar_0("DragonControlsClient");
local v11 = l_Sonar_0("GameUtils");
local v12 = l_Sonar_0("GuiManager");
local v13 = l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("InputTypeDetector");
local v15 = l_Sonar_0("InteractMenu");
local v16 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("ToolTipClient");
local v18 = l_Sonar_0("TransitionClient");
local v19 = l_Sonar_0("TutorialService");
local v20 = l_Sonar_0("spr");
local v21 = l_Sonar_0("FormatNumber");
local v22 = l_Sonar_0("Maid");
local v23 = l_Sonar_0("SkillsExperienceDisplay");
local v24 = l_Sonar_0("Constants");
local v25 = v16.GetRemoteEvent("EndTutorialRemote");
local v26 = {
    In = {
        TextLabel = {
            TextTransparency = 0, 
            TextStrokeTransparency = 0
        }, 
        ImageButton = {
            BackgroundTransparency = 1, 
            ImageTransparency = 0
        }, 
        ImageLabel = {
            BackgroundTransparency = 1, 
            ImageTransparency = 0
        }, 
        UIStroke = {
            Transparency = 0
        }
    }, 
    Out = {
        TextLabel = {
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }, 
        ImageButton = {
            BackgroundTransparency = 1, 
            ImageTransparency = 1
        }, 
        ImageLabel = {
            BackgroundTransparency = 1, 
            ImageTransparency = 1
        }, 
        UIStroke = {
            Transparency = 1
        }
    }
};
local v27 = {
    Primary = {
        Active = v19.IsTutorialWorld(), 
        Modules = {
            "GettingEggs", 
            "HatchingEggs", 
            "GrowingDragon", 
            "SkillsIntroduction", 
            "NextWorld"
        }
    }
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v29 = l_Sonar_0("PlayerWrapper").GetClient();
local v30 = v13.GetPlayerGui();
local l_TutorialGui_0 = v30:WaitForChild("TutorialGui");
local l_TalkFrame_0 = l_TutorialGui_0.TalkFrame;
local l_TalkButton_0 = l_TalkFrame_0.TalkButton;
local l_SpeechBubble_0 = l_TalkButton_0.SpeechBubble;
local _ = l_TalkButton_0.SkipButton;
local l_SpeechDisplayFrame_0 = l_TalkFrame_0.SpeechDisplayFrame;
local l_SpeechFrame_0 = l_SpeechDisplayFrame_0.SpeechFrame;
local l_SpeechBackgroundFrame_0 = l_SpeechDisplayFrame_0.SpeechBackgroundFrame;
local _ = l_SpeechBackgroundFrame_0.UIGradient;
local l_GesturesFrame_0 = l_TutorialGui_0.GesturesFrame;
local l_SpeechLabels_0 = l_TalkFrame_0.SpeechLabels;
l_SpeechLabels_0.Visible = false;
local l_TutorialProgressBar_0 = l_TutorialGui_0.TutorialProgressBar;
l_TutorialProgressBar_0.Visible = false;
local l_TaskTopFrame_0 = l_TutorialGui_0.TaskTopFrame;
l_TaskTopFrame_0.Visible = true;
local l_HUDGui_0 = v30.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_SideFrame_1 = l_HUDGui_0.MenuFrame.Mobile.SideFrame;
local v47 = {};
local v48 = nil;
local v49 = false;
local v50 = false;
local v51 = nil;
local v52 = false;
local v53 = false;
local v54 = nil;
local v55 = v22.new();
local v56 = v22.new();
local function v59() --[[ Line: 139 ]] --[[ Name: updateTutorialProgressBar ]]
    -- upvalues: v24 (copy), l_TutorialProgressBar_0 (copy)
    local v57 = v24.OnTutorialStep or 0;
    local v58 = v24.MaxTutorialStep or 0;
    l_TutorialProgressBar_0.ProgressBar.Fill.Size = UDim2.fromScale(v57 / v58, 1);
    l_TutorialProgressBar_0.Visible = false;
end;
local function _() --[[ Line: 148 ]] --[[ Name: updateSpeechBubble ]]
    -- upvalues: l_SpeechBubble_0 (copy), v53 (ref)
    l_SpeechBubble_0.Visible = v53;
end;
local function _(v61) --[[ Line: 153 ]] --[[ Name: setHasNewSpeech ]]
    -- upvalues: v53 (ref), l_SpeechBubble_0 (copy)
    v53 = v61;
    l_SpeechBubble_0.Visible = v53;
end;
local function _() --[[ Line: 159 ]] --[[ Name: getDefaultFramePosition ]]
    -- upvalues: v14 (copy)
    return v14.IsMobileInputType() and UDim2.new(0.025, 5, 0.4, 0) or UDim2.new(0.063, 5, 0.65, 0);
end;
local function v71() --[[ Line: 164 ]] --[[ Name: setInputControls ]]
    -- upvalues: v0 (copy), v51 (ref), v14 (copy), l_SpeechLabels_0 (copy), l_SpeechFrame_0 (copy)
    v0.SetTalkFramePosition(v51);
    local v64 = v14.GetInputType();
    for _, v66 in pairs({
        l_SpeechLabels_0, 
        l_SpeechFrame_0
    }) do
        for _, v68 in pairs(v66:GetDescendants()) do
            if v68.Name == "InputsFrame" then
                for _, v70 in pairs(v68:GetChildren()) do
                    v70.Visible = tonumber(v70.Name) == v64;
                end;
            end;
        end;
    end;
end;
local function v74(v72, v73) --[[ Line: 182 ]] --[[ Name: startPrimaryTutorial ]]
    -- upvalues: v30 (copy), v0 (copy), v24 (copy), v18 (copy)
    print("Tutorial - Starting at stage", v72);
    v30.HUDGui.Enabled = true;
    v0.StartSequence(v72, {
        AfterInit = function() --[[ Line: 188 ]] --[[ Name: AfterInit ]]
            -- upvalues: v24 (ref), v73 (copy), v18 (ref)
            v24.InTutorial = true;
            v24.TutorialChangedSignal:Fire();
            if v73 then
                v73();
            end;
            if v18.Transitioning then
                v18:End();
            end;
        end
    });
end;
local function v85(v75, v76, v77) --[[ Line: 204 ]] --[[ Name: tweenSpeechLabel ]]
    -- upvalues: v26 (copy), l_TweenService_0 (copy)
    local v78 = nil;
    local v79 = v76 and v26.In or v26.Out;
    local l_v75_Descendants_0 = v75:GetDescendants();
    for _, v82 in pairs(l_v75_Descendants_0) do
        if v79[v82.ClassName] then
            if v77 then
                for v83, v84 in pairs(v79[v82.ClassName]) do
                    v82[v83] = v84;
                end;
            else
                v78 = l_TweenService_0:Create(v82, TweenInfo.new(0.5), v79[v82.ClassName]);
                v78:Play();
            end;
        end;
    end;
    return v78;
end;
local function v94(v86, v87) --[[ Line: 227 ]] --[[ Name: setSpeechLabelVisible ]]
    -- upvalues: v26 (copy)
    local l_v86_Descendants_0 = v86:GetDescendants();
    local v89 = v87 and v26.In or v26.Out;
    for _, v91 in pairs(l_v86_Descendants_0) do
        if v89[v91.ClassName] then
            for v92, v93 in pairs(v89[v91.ClassName]) do
                v91[v92] = v93;
            end;
        end;
    end;
end;
v0.TweenInGesture = function(v95) --[[ Line: 241 ]] --[[ Name: TweenInGesture ]]
    -- upvalues: v14 (copy), l_GesturesFrame_0 (copy), v20 (copy), v56 (copy), l_RunService_0 (copy)
    if v14.IsGamepadInputType() then
        return;
    else
        local l_l_GesturesFrame_0_FirstChild_0 = l_GesturesFrame_0:FindFirstChild(v95);
        if not l_l_GesturesFrame_0_FirstChild_0 then
            return;
        else
            l_l_GesturesFrame_0_FirstChild_0 = l_l_GesturesFrame_0_FirstChild_0:Clone();
            l_l_GesturesFrame_0_FirstChild_0.Name = tick();
            l_l_GesturesFrame_0_FirstChild_0.Visible = true;
            l_l_GesturesFrame_0_FirstChild_0.UIScale.Scale = 0;
            for _, v98 in l_l_GesturesFrame_0_FirstChild_0.Directions:GetChildren() do
                v98.Visible = false;
            end;
            l_l_GesturesFrame_0_FirstChild_0.Parent = l_GesturesFrame_0;
            v20.target(l_l_GesturesFrame_0_FirstChild_0.UIScale, 1, 2, {
                Scale = 1
            });
            local v99 = false;
            if v95 == "CameraMovement" then
                local function v102() --[[ Line: 264 ]] --[[ Name: updateInputControls ]]
                    -- upvalues: l_l_GesturesFrame_0_FirstChild_0 (ref), v14 (ref)
                    for _, v101 in l_l_GesturesFrame_0_FirstChild_0.Controls:GetChildren() do
                        v101.Visible = v101.Name == v14.GetInputTypeName();
                        if v101:FindFirstChild("Flash") then
                            v101.Flash.ImageTransparency = 1;
                            v101.Flash.Visible = true;
                        end;
                    end;
                end;
                v56:GiveTask(v14.InputTypeChanged:Connect(v102));
                v102();
                v56:GiveTask(task.spawn(function() --[[ Line: 277 ]]
                    -- upvalues: l_l_GesturesFrame_0_FirstChild_0 (ref), v20 (ref), v56 (ref)
                    while l_l_GesturesFrame_0_FirstChild_0.Parent do
                        for _, v104 in l_l_GesturesFrame_0_FirstChild_0.Controls:GetChildren() do
                            if v104.Visible and v104:FindFirstChild("Flash") then
                                v20.target(v104.Flash, 1, 3, {
                                    ImageTransparency = 0
                                });
                                task.wait(0.45);
                                v20.target(v104.Flash, 1, 3, {
                                    ImageTransparency = 1
                                });
                                task.wait(0.45);
                            end;
                        end;
                        task.wait();
                    end;
                    v56:DoCleaning();
                end));
                v56:GiveTask(task.spawn(function() --[[ Line: 295 ]]
                    -- upvalues: l_l_GesturesFrame_0_FirstChild_0 (ref), v20 (ref), v56 (ref)
                    while l_l_GesturesFrame_0_FirstChild_0.Parent do
                        for _, v106 in pairs({
                            "Left", 
                            "Right", 
                            "Up", 
                            "Down"
                        }) do
                            local v107 = l_l_GesturesFrame_0_FirstChild_0.Directions:FindFirstChild(v106):Clone();
                            v107.Name = tick();
                            v107.Visible = true;
                            v107.ImageTransparency = 1;
                            v107.Position = UDim2.fromScale(0.5, 0.5);
                            v107.Parent = l_l_GesturesFrame_0_FirstChild_0.Directions;
                            task.spawn(function() --[[ Line: 305 ]]
                                -- upvalues: v106 (copy), v20 (ref), v107 (copy)
                                local v108 = v106 == "Right" and UDim2.new(1.25, 0, 0.5, 0) or v106 == "Left" and UDim2.new(-0.25, 0, 0.5, 0) or v106 == "Up" and UDim2.new(0.5, 0, -0.25, 0) or UDim2.new(0.5, 0, 1.25, 0);
                                v20.target(v107, 1, 2, {
                                    ImageTransparency = 0
                                });
                                v20.target(v107, 0.7, 1, {
                                    Position = v108
                                });
                                task.wait(0.8);
                                v20.target(v107, 1, 2, {
                                    ImageTransparency = 1
                                });
                                task.wait(2);
                                v107:Destroy();
                            end);
                            if v106 == "Right" then
                                task.wait(0.2);
                            end;
                        end;
                        task.wait(1);
                    end;
                    v56:DoCleaning();
                end));
                local l_CFrame_0 = workspace.CurrentCamera.CFrame;
                v56:GiveTask(workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function() --[[ Line: 329 ]]
                    -- upvalues: l_CFrame_0 (copy), v56 (ref)
                    local l_CFrame_1 = workspace.CurrentCamera.CFrame;
                    if math.deg((math.asin((l_CFrame_0.LookVector - l_CFrame_1.LookVector).Magnitude / 2))) > 7 then
                        v56:DoCleaning();
                    end;
                end));
            end;
            v56:GiveTask(function() --[[ Line: 341 ]]
                -- upvalues: v99 (ref), v20 (ref), l_l_GesturesFrame_0_FirstChild_0 (ref)
                v99 = true;
                task.spawn(function() --[[ Line: 343 ]]
                    -- upvalues: v20 (ref), l_l_GesturesFrame_0_FirstChild_0 (ref)
                    v20.target(l_l_GesturesFrame_0_FirstChild_0.UIScale, 1, 3, {
                        Scale = 0
                    });
                    task.wait(2);
                    l_l_GesturesFrame_0_FirstChild_0:Destroy();
                end);
            end);
            return function() --[[ Line: 350 ]]
                -- upvalues: l_RunService_0 (ref), v99 (ref)
                repeat
                    l_RunService_0.Heartbeat:Wait();
                until v99;
            end;
        end;
    end;
end;
v0.TweenOutGesture = function(_) --[[ Line: 357 ]] --[[ Name: TweenOutGesture ]]
    -- upvalues: v56 (copy)
end;
v0.TweenInTask = function(v112) --[[ Line: 365 ]] --[[ Name: TweenInTask ]]
    -- upvalues: v0 (copy), v54 (ref), l_TaskTopFrame_0 (copy), v20 (copy), v21 (copy), v55 (copy)
    v0.TweenOutTask(v112);
    v54 = v112;
    local v113 = l_TaskTopFrame_0:FindFirstChild(v112.Name) or l_TaskTopFrame_0.Default;
    local v114 = v113:Clone();
    v113.Visible = false;
    v114.Name = tick();
    v114.UIScale.Scale = 0;
    v114.BarLabel.MoverLabel.Size = UDim2.fromScale(0, 1);
    v54 = {
        Name = v112.Name, 
        Frame = v114, 
        Get = v112.Get or function() --[[ Line: 380 ]]
            return 0;
        end, 
        GetMax = v112.GetMax or function() --[[ Line: 383 ]]
            return 1;
        end, 
        Update = function() --[[ Line: 387 ]] --[[ Name: Update ]]
            -- upvalues: v54 (ref), v20 (ref), v114 (copy), v21 (ref)
            local v115 = v54.Completed and v54.GetMax() or v54.Get();
            local v116 = v54.GetMax();
            v20.target(v114.BarLabel.MoverLabel, 1, 3, {
                Size = UDim2.fromScale(v115 / v116, 1)
            });
            v114.BarLabel.AmountLabel.Text = v21.splice((math.round(v115))) .. "/" .. v21.splice((math.round(v116)));
        end
    };
    local v117 = v112.Changed or {};
    for _, v119 in v117 do
        v55:GiveTask(v119:Connect(v54.Update));
    end;
    v54.Update();
    v114.Position = UDim2.fromScale(0.5, -0.25);
    v114.Visible = true;
    v114.Parent = l_TaskTopFrame_0;
    v20.target(v114.UIScale, 0.6, 2, {
        Scale = 1
    });
    v20.target(v114, 1, 2, {
        Position = UDim2.fromScale(0.5, 0)
    });
end;
v0.TweenTaskCompleted = function(v120) --[[ Line: 412 ]] --[[ Name: TweenTaskCompleted ]]
    -- upvalues: v54 (ref), v20 (copy), l_TweenService_0 (copy)
    if not v54 then
        return;
    elseif v54.Name ~= v120.Name then
        return;
    else
        v54.Completed = true;
        v54.Update();
        task.wait(0.25);
        v54.Frame.BarLabel.AmountLabel.Text = "COMPLETE";
        v20.target(v54.Frame.Background, 1, 4, {
            BackgroundColor3 = Color3.fromRGB(122, 218, 66)
        });
        v20.target(v54.Frame.Background.UIStroke, 1, 4, {
            Color = Color3.fromRGB(0, 85, 68)
        });
        task.delay(0.05, function() --[[ Line: 431 ]]
            -- upvalues: l_TweenService_0 (ref), v54 (ref)
            local v121 = l_TweenService_0:Create(v54.Frame.Background.Flash, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                BackgroundTransparency = 0.1
            });
            v121.Completed:Connect(function() --[[ Line: 437 ]]
                -- upvalues: l_TweenService_0 (ref), v54 (ref)
                l_TweenService_0:Create(v54.Frame.Background.Flash, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    BackgroundTransparency = 1
                }):Play();
            end);
            v121:Play();
        end);
        local v122 = l_TweenService_0:Create(v54.Frame.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Scale = 1.1
        });
        v122.Completed:Connect(function() --[[ Line: 449 ]]
            -- upvalues: l_TweenService_0 (ref), v54 (ref)
            l_TweenService_0:Create(v54.Frame.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                Scale = 1
            }):Play();
        end);
        v122:Play();
        task.wait(0.025);
        return;
    end;
end;
v0.TweenOutTask = function(_) --[[ Line: 458 ]] --[[ Name: TweenOutTask ]]
    -- upvalues: v54 (ref), v0 (copy), v20 (copy), v55 (copy)
    if not v54 then
        return;
    else
        v0.TweenTaskCompleted(v54);
        task.wait(0.5);
        local l_Frame_0 = v54.Frame;
        v20.target(l_Frame_0, 1, 2.5, {
            Position = UDim2.fromScale(0.5, -0.4)
        });
        for _, v126 in pairs(l_Frame_0:GetDescendants()) do
            if v126.Name ~= "Flash" then
                if v126:IsA("ImageLabel") or v126:IsA("ImageButton") then
                    v20.target(v126, 1, 2.5, {
                        ImageTransparency = 1, 
                        BackgroundTransparency = 1
                    });
                elseif v126:IsA("TextLabel") then
                    v20.target(v126, 1, 2.5, {
                        TextTransparency = 1, 
                        TextStrokeTransparency = 1
                    });
                elseif v126:IsA("UIStroke") then
                    v20.target(v126, 1, 2.5, {
                        Transparency = 1
                    });
                elseif v126:IsA("Frame") then
                    v20.target(v126, 1, 2.5, {
                        BackgroundTransparency = 1
                    });
                end;
            end;
        end;
        task.delay(2, function() --[[ Line: 483 ]]
            -- upvalues: l_Frame_0 (copy)
            l_Frame_0:Destroy();
        end);
        task.wait(0.25);
        v54 = nil;
        v55:DoCleaning();
        return;
    end;
end;
v0.TweenInDialogue = function() --[[ Line: 495 ]] --[[ Name: TweenInDialogue ]]
    -- upvalues: l_SpeechFrame_0 (copy), l_TalkButton_0 (copy), l_SpeechBubble_0 (copy), l_SpeechBackgroundFrame_0 (copy), l_TalkFrame_0 (copy), l_TweenService_0 (copy)
    l_SpeechFrame_0.Visible = false;
    l_TalkButton_0.UIScale.Scale = 0;
    l_TalkButton_0.ImageTransparency = 0;
    l_SpeechBubble_0.ImageTransparency = 0;
    l_TalkButton_0.Visible = true;
    l_SpeechBackgroundFrame_0.Transparency = 1;
    l_TalkFrame_0.Visible = true;
    l_TweenService_0:Create(l_TalkButton_0.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Bounce), {
        Scale = 1
    }):Play();
    wait(0.25);
    l_TweenService_0:Create(l_SpeechBackgroundFrame_0, TweenInfo.new(0.5), {
        Transparency = 0
    }):Play();
    wait(0.25);
end;
v0.TweenOutDialogue = function() --[[ Line: 517 ]] --[[ Name: TweenOutDialogue ]]
    -- upvalues: v48 (ref), v0 (copy), l_TweenService_0 (copy), l_SpeechBackgroundFrame_0 (copy), l_TalkButton_0 (copy), l_SpeechBubble_0 (copy), v50 (ref)
    if v48 and v48.Parent then
        v0.TweenOutText(v48).Completed:Wait();
        wait(0.2);
    end;
    l_TweenService_0:Create(l_SpeechBackgroundFrame_0, TweenInfo.new(0.35), {
        Transparency = 1
    }):Play();
    wait(0.2);
    local v127 = l_TweenService_0:Create(l_TalkButton_0, TweenInfo.new(0.35), {
        ImageTransparency = 1
    });
    l_TweenService_0:Create(l_SpeechBubble_0, TweenInfo.new(0.35), {
        ImageTransparency = 1
    }):Play();
    v127:Play();
    v127.Completed:Wait();
    l_TalkButton_0.Visible = false;
    v50 = false;
end;
local function v131() --[[ Line: 537 ]] --[[ Name: shakeTalkButton ]]
    -- upvalues: v52 (ref), l_TweenService_0 (copy), l_TalkButton_0 (copy)
    if v52 then
        return;
    else
        v52 = true;
        local v128 = l_TweenService_0:Create(l_TalkButton_0, TweenInfo.new(0.15), {
            Rotation = 10
        });
        v128:Play();
        v128.Completed:Wait();
        local v129 = l_TweenService_0:Create(l_TalkButton_0, TweenInfo.new(0.15), {
            Rotation = -10
        });
        v129:Play();
        v129.Completed:Wait();
        local v130 = l_TweenService_0:Create(l_TalkButton_0, TweenInfo.new(0.15), {
            Rotation = 0
        });
        v130:Play();
        v130.Completed:Wait();
        v52 = false;
        return;
    end;
end;
v0.TweenInText = function(v132, v133) --[[ Line: 557 ]] --[[ Name: TweenInText ]]
    -- upvalues: v29 (copy), l_TalkFrame_0 (copy), l_SpeechDisplayFrame_0 (copy), v49 (ref), v50 (ref), v48 (ref), v0 (copy), v131 (copy), v53 (ref), l_SpeechBubble_0 (copy), l_SpeechFrame_0 (copy), l_SpeechLabels_0 (copy), v94 (copy), l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), v85 (copy)
    if v29._pressedTutorialSkip then
        return;
    else
        l_TalkFrame_0.Visible = true;
        l_SpeechDisplayFrame_0.Visible = true;
        v49 = true;
        v50 = true;
        if v48 and v48.Parent then
            v0.TweenOutText(v48);
            wait(0.1);
        else
            v0.TweenInDialogue();
        end;
        if l_SpeechDisplayFrame_0.Visible then
            task.spawn(v131);
        else
            v53 = true;
            l_SpeechBubble_0.Visible = v53;
        end;
        l_SpeechFrame_0.Visible = true;
        local v134 = l_SpeechLabels_0[v132][v133]:Clone();
        v134.Name = tick();
        v134.Visible = true;
        v134.Position = UDim2.new(v134.Position.X.Scale, 0, 0.55, 0);
        v94(v134, false);
        v134.Parent = l_SpeechFrame_0;
        v48 = v134;
        l_ReplicatedStorage_0.Assets.Audio.Interface.PopupSound:Play();
        l_TweenService_0:Create(v134, TweenInfo.new(0.35), {
            Position = UDim2.new(v134.Position.X.Scale, 0, 0.5, 0)
        }):Play();
        wait(0.2);
        v85(v134, true).Completed:Wait();
        v49 = false;
        return;
    end;
end;
v0.TweenOutText = function(v135) --[[ Line: 610 ]] --[[ Name: TweenOutText ]]
    -- upvalues: l_TweenService_0 (copy), v85 (copy), v48 (ref)
    l_TweenService_0:Create(v135, TweenInfo.new(0.5), {
        Position = UDim2.new(v135.Position.X.Scale, 0, 0.55, 0)
    }):Play();
    wait(0.2);
    local v136 = v85(v135, false);
    if v136 then
        v136.Completed:Connect(function() --[[ Line: 622 ]]
            -- upvalues: v135 (copy), v48 (ref)
            v135:Destroy();
            if v135 == v48 then
                v48 = nil;
            end;
        end);
    end;
    return v136;
end;
v0.IsTweeningIn = function() --[[ Line: 635 ]] --[[ Name: IsTweeningIn ]]
    -- upvalues: v49 (ref)
    return v49;
end;
v0.IsOpen = function() --[[ Line: 640 ]] --[[ Name: IsOpen ]]
    -- upvalues: v50 (ref)
    return v50;
end;
v0.YieldForTweenCompleted = function() --[[ Line: 645 ]] --[[ Name: YieldForTweenCompleted ]]
    -- upvalues: l_RunService_0 (copy), v0 (copy), v29 (copy)
    repeat
        l_RunService_0.Heartbeat:Wait();
    until not v0.IsTweeningIn() or v29._pressedTutorialSkip;
end;
v0.StartSequence = function(v137, ...) --[[ Line: 652 ]] --[[ Name: StartSequence ]]
    -- upvalues: v47 (copy)
    local v138 = v47[v137];
    if not v138 then
        return;
    elseif v138.StartCalled then
        return;
    else
        v138.StartCalled = true;
        if v138.Preload then
            v138.Preload();
        end;
        v138.Start(...);
        return;
    end;
end;
v0.HasCompletedContextual = function(v139) --[[ Line: 671 ]] --[[ Name: HasCompletedContextual ]]
    -- upvalues: v47 (copy)
    local v140 = v47[v139];
    if not v140 then
        return;
    else
        return v140.IsCompleted();
    end;
end;
v0.YieldForCurrentDragon = function(v141) --[[ Line: 681 ]] --[[ Name: YieldForCurrentDragon ]]
    -- upvalues: l_RunService_0 (copy), v29 (copy)
    repeat
        l_RunService_0.Heartbeat:Wait();
    until v29.CurrentDragon == v141 or v29._pressedTutorialSkip;
end;
v0.YieldForDragon = function(...) --[[ Line: 688 ]] --[[ Name: YieldForDragon ]]
    -- upvalues: l_RunService_0 (copy), v9 (copy), l_LocalPlayer_0 (copy), v29 (copy)
    local v142 = {
        ...
    };
    local v143 = nil;
    repeat
        l_RunService_0.Heartbeat:Wait();
        for _, v145 in pairs(v9.GetDragonsFromPlayer(l_LocalPlayer_0)) do
            if not v145.IsCutsceneDragon and v145.PrimaryPart then
                local v146 = false;
                for _, v148 in pairs(v142) do
                    if v148 == v145.DragonAge then
                        v146 = true;
                        break;
                    end;
                end;
                if v146 then
                    v143 = v145;
                end;
            end;
        end;
    until v143 or v29._pressedTutorialSkip;
    return v143;
end;
v0.SetTalkFramePosition = function(v149) --[[ Line: 722 ]] --[[ Name: SetTalkFramePosition ]]
    -- upvalues: v51 (ref), l_TalkFrame_0 (copy), v14 (copy)
    v51 = v149;
    l_TalkFrame_0.Position = v149 or v14.IsMobileInputType() and UDim2.new(0.025, 5, 0.4, 0) or UDim2.new(0.063, 5, 0.65, 0);
end;
v0.InitHUDandControls = function(v150) --[[ Line: 728 ]] --[[ Name: InitHUDandControls ]]
    -- upvalues: v0 (copy), v10 (copy), v12 (copy)
    v150 = v150 or {};
    v0.SetGuiElements({
        InteractZones = false, 
        SpinnerWheel = false, 
        Fishing = false, 
        Currency = false, 
        Requests = false, 
        ItemStream = v150.ItemStream ~= nil and (v150.ItemStream or false), 
        SideFrame = false, 
        TopBar = true, 
        SituationFrame = false, 
        PlayerList = false, 
        PlayerInteract = false, 
        OtherDragonInteract = false, 
        ClickGeneticsSideTabs = false, 
        FlyAction = false, 
        FeedAction = false, 
        UnequipAction = false, 
        CustomiseAction = false, 
        BondAction = false, 
        GrowAction = false, 
        HealAction = false, 
        PickUpAction = false, 
        Building = false, 
        PortalLocation = false, 
        OtherPortals = false, 
        PlotPortals = false, 
        UnequipZones = false, 
        SyncNotification = false, 
        GrowNotification = false, 
        SelectOtherDragons = false, 
        ReturnToPlotTeleport = false, 
        ReturnToWorldTeleport = false, 
        Incubators = false, 
        ExitPortal = false, 
        Nodes = false, 
        Mobs = false, 
        Moods = false, 
        Missions = false, 
        TimeTrial = false
    });
    v10.SetControls({
        Bite = false, 
        SpecialAttack = false, 
        Fire = false, 
        Flair = false, 
        Fly = v150.Fly ~= nil and (v150.Fly or false), 
        Roar = false, 
        Sprint = true
    });
    v12.OpenHUD();
end;
v0.StartFromIntro = function(v151) --[[ Line: 795 ]] --[[ Name: StartFromIntro ]]
    -- upvalues: l_LocalPlayer_0 (copy), v24 (copy), v0 (copy), v30 (copy), v12 (copy), l_UserInputService_0 (copy), v15 (copy), v19 (copy), v29 (copy), v74 (copy)
    if l_LocalPlayer_0:GetAttribute("ClientInitiated") ~= true then
        l_LocalPlayer_0:GetAttributeChangedSignal("ClientInitiated"):Wait();
    end;
    v24.HadIntro = true;
    if not v0.CanDoPrimaryTutorial() then
        v30.HUDGui.Enabled = true;
        v12.OpenHUD();
        l_UserInputService_0.ModalEnabled = false;
        v15:Enable();
        v24.HadIntroSignal:Fire();
        return;
    else
        local v152 = v19.GetPrimaryStage(v29);
        warn(v152);
        if v152 then
            task.spawn(v74, v152, v151);
            return true;
        else
            return;
        end;
    end;
end;
v0.CanDoPrimaryTutorial = function() --[[ Line: 824 ]] --[[ Name: CanDoPrimaryTutorial ]]
    -- upvalues: v19 (copy), v29 (copy)
    if v19.HasCompletedPrimaryTutorial(v29) then
        return;
    elseif not v19.IsTutorialWorld() then
        return;
    else
        return true;
    end;
end;
local function v158(v153) --[[ Line: 836 ]] --[[ Name: celebrateTutorialCompletion ]]
    -- upvalues: v11 (copy), l_Sonar_0 (copy), v14 (copy), l_SideFrame_1 (copy), l_SideFrame_0 (copy)
    local v154 = v11.GetItemModel(v11.GetItemFromCategory("TutorialCompleteEgg", "Eggs"));
    local v155 = l_Sonar_0("ScreenCelebrationGui").Create();
    v155:SetTitle("Tutorial Completion Egg!");
    v155:SetFooter("");
    v155:AddModel(v154:Clone(), CFrame.new(0, 0, -5));
    local l_FirstChild_0 = (v14.IsMobileInputType() and l_SideFrame_1 or l_SideFrame_0):FindFirstChild("InventoryButton", true);
    local v157 = nil;
    if l_FirstChild_0 then
        v157 = l_FirstChild_0.AbsolutePosition + l_FirstChild_0.AbsoluteSize / 2;
    end;
    task.delay(v153, function() --[[ Line: 854 ]]
        -- upvalues: v155 (copy), v157 (ref)
        v155:FadeOut({
            Position = v157 and UDim2.fromOffset(v157.X, v157.Y) or nil, 
            Time = 1
        });
    end);
end;
local function v167(v159) --[[ Line: 863 ]] --[[ Name: celebrateDragonHatched ]]
    -- upvalues: v24 (copy), l_Sonar_0 (copy), v8 (copy), v14 (copy), l_SideFrame_1 (copy), l_SideFrame_0 (copy)
    local l_CelebrateDragonHatch_0 = v24.CelebrateDragonHatch;
    local v161 = l_Sonar_0("ScreenCelebrationGui").Create();
    v161:SetTitle(l_CelebrateDragonHatch_0.Title or v159.Value, l_CelebrateDragonHatch_0.Subtitle);
    v161:SetFooter(l_CelebrateDragonHatch_0.Footer);
    v161:SetSpeed(l_CelebrateDragonHatch_0.Speed);
    local l_WorldModel_0 = Instance.new("WorldModel");
    l_WorldModel_0.Parent = v161.ViewportFrame;
    local v163 = CFrame.new(0, 0, l_CelebrateDragonHatch_0.DragonHatchOffset);
    v161:AddModel(v8.CreateCutsceneDragon(v159, v163).DragonModel, v163, function(v164) --[[ Line: 876 ]]
        -- upvalues: l_WorldModel_0 (copy)
        v164.Parent = l_WorldModel_0;
    end);
    local l_FirstChild_1 = (v14.IsMobileInputType() and l_SideFrame_1 or l_SideFrame_0):FindFirstChild("MyDragonsButton", true);
    local v166 = nil;
    if l_FirstChild_1 then
        v166 = l_FirstChild_1.AbsolutePosition + l_FirstChild_1.AbsoluteSize / 2;
    end;
    task.delay(l_CelebrateDragonHatch_0.Duration, function() --[[ Line: 890 ]]
        -- upvalues: v161 (copy), v166 (ref)
        v161:FadeOut({
            Position = v166 and UDim2.fromOffset(v166.X, v166.Y) or nil, 
            Time = 1
        });
    end);
end;
local v168 = nil;
v0.SetBoundary = function(v169, v170) --[[ Line: 900 ]] --[[ Name: SetBoundary ]]
    -- upvalues: v168 (ref)
    if not v168 then
        local l_v169_FirstChild_0 = v169:FindFirstChild(v170 or "Boundary");
        v168 = {
            Model = l_v169_FirstChild_0, 
            OriginalParent = l_v169_FirstChild_0.Parent
        };
    end;
    v168.Model.Parent = workspace.Interactions;
    return v168;
end;
v0.ClearBoundary = function() --[[ Line: 912 ]] --[[ Name: ClearBoundary ]]
    -- upvalues: v168 (ref)
    if not v168 then
        return;
    else
        v168.Model.Parent = v168.OriginalParent;
        v168 = nil;
        return;
    end;
end;
v0.SetTutorialPlot = function(v172) --[[ Line: 920 ]] --[[ Name: SetTutorialPlot ]]
    -- upvalues: l_Sonar_0 (copy), l_LocalPlayer_0 (copy), v29 (copy), v24 (copy), v0 (copy), l_ReplicatedStorage_0 (copy)
    local v173 = l_Sonar_0("PlotBaseClass").getPlotFromPlayerWithYield(l_LocalPlayer_0);
    repeat
        task.wait();
    until v173 and v173.BasePart;
    local l_Position_0 = (v173.BasePart.CFrame * CFrame.new(46.268, 31.876, -41.683)).Position;
    local v175 = CFrame.new(l_Position_0, v173.BasePart.Position + Vector3.new(30.319000244140625, 26.30299949645996, 0.2849999964237213, 0));
    v29:SetCamera(v175, 30);
    v24.FacePosition = v175;
    v24.PreventLocalDragonMovement = not v172;
    v0.SetBoundary(l_ReplicatedStorage_0.WorldStorage.Assets.Tutorial.GettingEggs, "PlotBoundary").Model:PivotTo(v173:_yieldForBackgroundModel():WaitForChild("Base").CFrame + Vector3.new(0, -10, 0, 0));
end;
v0.EndPrimaryTutorial = function() --[[ Line: 940 ]] --[[ Name: EndPrimaryTutorial ]]
    -- upvalues: v0 (copy), v10 (copy), v24 (copy)
    v0.SetGuiElements({
        InteractZones = true, 
        SpinnerWheel = true, 
        Fishing = true, 
        Currency = true, 
        Requests = true, 
        SideFrame = true, 
        SituationFrame = true, 
        PlayerList = true, 
        PlayerInteract = true, 
        OtherDragonInteract = true, 
        SelectOtherDragons = true, 
        ClickGeneticsSideTabs = true, 
        FlyAction = true, 
        FeedAction = true, 
        UnequipAction = true, 
        CustomiseAction = true, 
        BondAction = true, 
        GrowAction = true, 
        HealAction = true, 
        PickUpAction = true, 
        ReturnToPlotTeleport = true, 
        ReturnToWorldTeleport = true, 
        Incubators = true, 
        Building = true, 
        PortalLocation = true, 
        OtherPortals = true, 
        PlotPortals = true, 
        UnequipZones = true, 
        ExitPortal = true, 
        SyncNotification = true, 
        GrowNotification = true, 
        TimeTrial = true, 
        Nodes = true, 
        Mobs = true, 
        Missions = true, 
        Moods = true
    });
    v10.SetControls({
        Bite = true, 
        SpecialAttack = true, 
        Fire = true, 
        Flair = true, 
        Fly = true, 
        Roar = true, 
        Sprint = true
    });
    v24.InTutorial = false;
    v24.TutorialChangedSignal:Fire();
end;
v14.InputTypeChanged:Connect(v71);
v71();
v24.TutorialChangedSignal:Connect(v59);
v29.DragonsData.ChildAdded:Connect(function(v176) --[[ Line: 1011 ]]
    -- upvalues: v24 (copy), v167 (copy)
    if not v24.CelebrateDragonHatch then
        return;
    else
        v167(v176);
        return;
    end;
end);
v25.OnClientEvent:Connect(function() --[[ Line: 1019 ]]
    -- upvalues: v29 (copy), v54 (ref), v0 (copy), l_Sonar_0 (copy)
    v29._pressedTutorialSkip = true;
    if v54 then
        v0.TweenOutTask(v54);
    end;
    l_Sonar_0("BeamService").ClearBeams();
    v0.EndPrimaryTutorial();
    l_Sonar_0("TeleportService"):TeleportToPosition(Vector3.new(-97.97100067138672, 126.23300170898438, -54.763999938964844, 0), {
        LookAt = Vector3.new(-139.5449981689453, 131.25900268554688, -103.92400360107422, 0), 
        Transition = true
    });
end);
local v177 = v24.OnTutorialStep or 0;
local v178 = v24.MaxTutorialStep or 0;
l_TutorialProgressBar_0.ProgressBar.Fill.Size = UDim2.fromScale(v177 / v178, 1);
l_TutorialProgressBar_0.Visible = false;
for _, v180 in {
    "TweenOutDialogue", 
    "TweenInText", 
    "TweenOutText"
} do
    v19[v180] = v0[v180];
end;
v0.SetGuiElements = v13.SetGuiElements;
l_TalkFrame_0.Visible = false;
l_SpeechFrame_0.Visible = false;
l_TalkButton_0.UIScale.Scale = 0;
l_TalkButton_0.ImageTransparency = 0;
l_SpeechBackgroundFrame_0.Transparency = 1;
l_SpeechBubble_0.Visible = v53;
l_TalkButton_0.NextButton.Visible = false;
v23.LevelUpSignal:Connect(function(v181) --[[ Line: 1072 ]]
    -- upvalues: l_TaskTopFrame_0 (copy)
    l_TaskTopFrame_0.Visible = not v181;
end);
for _, v183 in v27 do
    if v183.Active then
        for _, v185 in v183.Modules do
            local v186 = l_Sonar_0(v185);
            v186.SetTutorialStageRemote = v16.GetRemoteFunction("SetTutorialStageRemote");
            v186.PostStageRemote = v16.GetRemoteEvent("PostTutorialStageRemote");
            v186.SetTutorialStep = function(v187) --[[ Line: 1085 ]]
                -- upvalues: v24 (copy)
                v24.OnTutorialStep = v187;
                v24.TutorialChangedSignal:Fire();
            end;
            v186.CelebrateTutorialCompletion = v158;
            v186.SetControls = v10.SetControls;
            for v188, v189 in pairs(v0) do
                v186[v188] = v189;
            end;
            v47[v185] = v186;
        end;
    end;
end;
return v0;