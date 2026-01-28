local v0 = {};
v0.__index = v0;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("GameUtils");
if not v6.GetWorkspaceInteraction("Nodes"):FindFirstChild("Fishing") then
    return {};
else
    local v7 = l_Sonar_0("BoostsService");
    local v8 = l_Sonar_0("Button");
    local v9 = l_Sonar_0("Dictionary");
    local v10 = l_Sonar_0("DisplayUtils");
    local v11 = l_Sonar_0("FishingService");
    local v12 = l_Sonar_0("GuiManager");
    local v13 = l_Sonar_0("GuiUtils");
    local v14 = l_Sonar_0("InputTypeDetector");
    local v15 = l_Sonar_0("InteractMenu");
    local v16 = l_Sonar_0("InteractZoneClass");
    local v17 = l_Sonar_0("Maid");
    local v18 = l_Sonar_0("PremiumShopGui");
    local v19 = l_Sonar_0("RemoteUtils");
    local v20 = l_Sonar_0("SettingsUtils");
    local v21 = l_Sonar_0("Signal");
    local v22 = l_Sonar_0("SpinningLabelGui");
    local v23 = l_Sonar_0("TimeUtils");
    local v24 = l_Sonar_0("ToolTipClient");
    local v25 = l_Sonar_0("TutorialService");
    local v26 = l_Sonar_0("ViewportUtils");
    local v27 = l_Sonar_0("WorldService");
    local v28 = l_Sonar_0("spr");
    local v29 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Nevermore"))("InputImageLibrary");
    local v30 = l_Sonar_0("Constants");
    local v31 = {
        Keyboard = {
            Fish = Enum.KeyCode.G, 
            Reel = Enum.UserInputType.MouseButton1
        }, 
        Gamepad = {
            Fish = Enum.KeyCode.ButtonL2, 
            Reel = Enum.KeyCode.ButtonB
        }, 
        Touch = {
            Reel = Enum.UserInputType.Touch
        }
    };
    local v32 = {};
    local l_Gravity_0 = workspace.Gravity;
    local l_Difficulties_0 = v11.Difficulties;
    local v35 = v27.GetCurrentWorld();
    local v36 = v35 and v35.WanderingFishTrader;
    local l_Fishing_0 = l_ReplicatedStorage_0.Assets.Audio.Fishing;
    local v38 = {
        ReelSuccess = l_Fishing_0.ReelSuccess, 
        GreatReelSuccess = l_Fishing_0.GreatReelSuccess, 
        ReelError = l_Fishing_0.ReelError, 
        ReelFinished = l_Fishing_0.ReelFinished
    };
    local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
    local v40 = l_Sonar_0("PlayerWrapper").GetClient();
    local v41 = v19.GetRemoteEvent("SettingsRemote");
    local v42 = v13.GetPlayerGui("FishingGui");
    local l_FishingGui_0 = v42.FishingGui;
    local l_TopFrame_0 = l_FishingGui_0.TopFrame;
    local l_RewardsLabel_0 = l_TopFrame_0.Container.RewardsLabel;
    local l_ContainerFrame_0 = l_FishingGui_0.ContainerFrame;
    local l_FishButton_0 = l_ContainerFrame_0.ButtonsFrame.FishButton;
    local l_ReelButton_0 = l_ContainerFrame_0.ButtonsFrame.ReelButton;
    local l_ReelingFrame_0 = l_ContainerFrame_0.ReelingFrame;
    local l_ResultFrame_0 = l_ReelingFrame_0.ResultFrame;
    local l_SpinRingFrame_0 = l_ReelingFrame_0.SpinRingFrame;
    local l_SpinLargeSegment_0 = l_SpinRingFrame_0.SpinLargeSegment;
    local l_SpinSmallSegment_0 = l_SpinRingFrame_0.SpinSmallSegment;
    local l_SpinReelLabel_0 = l_ReelingFrame_0.SpinReelLabel;
    local l_ClipFrame_0 = l_ReelingFrame_0.ProgressBarLabel.InnerFrame.ClipFrame;
    local l_MoverLabel_0 = l_ClipFrame_0.MoverLabel;
    local l_ControlLabel_0 = l_ReelingFrame_0:WaitForChild("ControlLabel");
    local l_FishingRod_0 = v40.PlayerData.FishingRod;
    local l_Fishing_1 = v6.GetWorkspaceInteraction("Nodes"):FindFirstChild("Fishing");
    local v60 = v17.new();
    local v61 = false;
    local v62 = false;
    local v63 = false;
    local v64 = false;
    local v65 = 0;
    local v66 = nil;
    local v67 = nil;
    local v68 = nil;
    v0.ReelSignal = v21.new();
    v0.SnaggedSignal = v21.new();
    v0.SuccessSignal = v21.new();
    v0.SuccessRegisteredSignal = v21.new();
    v0.InZone = false;
    v0.Random = Random.new();
    v0.FishAngles = {};
    v0.FishingRodClassClient = nil;
    local v69 = {
        [l_TopFrame_0.Container] = l_TopFrame_0.Container.Position, 
        [l_TopFrame_0.ExpandButton] = l_TopFrame_0.ExpandButton.Position, 
        [l_TopFrame_0.CloseButton] = l_TopFrame_0.CloseButton.Position
    };
    local v70 = {
        [l_TopFrame_0.Container] = true
    };
    if v36 then
        v9.Assign(v70, {
            [l_TopFrame_0.ExpandButton] = false, 
            [l_TopFrame_0.CloseButton] = true
        });
    end;
    local function _(v71, v72, v73) --[[ Line: 158 ]] --[[ Name: openFishingFrame ]]
        -- upvalues: v12 (copy)
        local v74 = v12.GetFrameFromInstance(v71);
        if not v74 then
            warn("FrameData not found for", v71:GetFullName());
            return;
        else
            v74.OpenPosition = v72;
            if v73 then
                v74.ClosePosition = v73;
            end;
            if v74.IsOpen then
                v12.OpenFrame(v71);
            end;
            return;
        end;
    end;
    v0.ShowFishingFrenzyBar = function(v76, v77) --[[ Line: 176 ]] --[[ Name: ShowFishingFrenzyBar ]]
        -- upvalues: v20 (copy), l_LocalPlayer_0 (copy), v70 (copy), v69 (copy), v12 (copy)
        local v78 = v20.GetSetting(l_LocalPlayer_0, "ShowFishingFrenzyBar");
        if not v77 and not v78 and v76 == true then
            return;
        else
            for v79, v80 in v70 do
                local v81 = v69[v79];
                local v82 = nil;
                local v83 = nil;
                if v80 then
                    v82 = v81;
                    v83 = v81 + UDim2.new(0, 0, -1, 0);
                else
                    v83 = v81;
                    v82 = v81 + UDim2.new(0, 0, 1, 0);
                end;
                local v84 = if if v80 then v76 else not v76 then v82 else v83;
                local v85 = v12.GetFrameFromInstance(v79);
                if not v85 then
                    warn("FrameData not found for", v79:GetFullName());
                else
                    v85.OpenPosition = v84;
                    if v85.IsOpen then
                        v12.OpenFrame(v79);
                    end;
                end;
            end;
            return;
        end;
    end;
    local function _(v86) --[[ Line: 201 ]] --[[ Name: fishingTopFrameButtonPressed ]]
        -- upvalues: v20 (copy), l_LocalPlayer_0 (copy), v0 (copy), v41 (copy)
        v20.SetSettingValue(l_LocalPlayer_0, "ShowFishingFrenzyBar", v86);
        v0.ShowFishingFrenzyBar(v86);
        v41:FireServer("ShowFishingFrenzyBar", v86);
    end;
    local function _() --[[ Line: 208 ]] --[[ Name: getFishingRodFromCharacter ]]
        -- upvalues: v40 (copy)
        if not v40.Character then
            return;
        else
            return v40.Character:FindFirstChild("FishingRod");
        end;
    end;
    local function v89() --[[ Line: 216 ]] --[[ Name: getFishingRodFromBackpack ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        return l_LocalPlayer_0.Backpack:FindFirstChild("FishingRod");
    end;
    local function v91(v90) --[[ Line: 221 ]] --[[ Name: setReelButton ]]
        -- upvalues: l_ReelButton_0 (copy), v22 (copy), v60 (copy)
        if v90 then
            l_ReelButton_0.ImageTransparency = 0;
            l_ReelButton_0.KeybindLabel.TextTransparency = 0;
            l_ReelButton_0.HoverUpLabel.ImageTransparency = 0;
            l_ReelButton_0.CatchLabel.Rotation = 0;
            l_ReelButton_0.CatchLabel.Visible = true;
            v22.AddElement(l_ReelButton_0.CatchLabel, {
                RotationSpeed = 60
            });
            v60:GiveTask(function() --[[ Line: 233 ]]
                -- upvalues: v22 (ref), l_ReelButton_0 (ref)
                v22.RemoveElement(l_ReelButton_0.CatchLabel);
            end);
            return;
        else
            v60:DoCleaning();
            l_ReelButton_0.CatchLabel.Visible = false;
            l_ReelButton_0.ImageTransparency = 0.25;
            l_ReelButton_0.KeybindLabel.TextTransparency = 0.65;
            l_ReelButton_0.HoverUpLabel.ImageTransparency = 0.5;
            return;
        end;
    end;
    local function v92() --[[ Line: 247 ]] --[[ Name: enteredZone ]]
        -- upvalues: v25 (copy), v0 (copy), v12 (copy), l_ContainerFrame_0 (copy), l_FishButton_0 (copy), v11 (copy), v91 (copy), v30 (copy)
        if not v25.CanDoActionInTutorial("Fishing") then
            return;
        else
            v0.InZone = true;
            v0._bindGamepadButtonFish();
            if not v12.MainFrameOpen then
                v12.OpenFrame(l_ContainerFrame_0);
            end;
            l_FishButton_0.Visible = true;
            if v11.IsFishingFrenzy() then
                v0.ShowFishingFrenzyBar(true, true);
            end;
            v91(false);
            l_FishButton_0.KeybindLabel.Text = "Start Fishing";
            v30.EnteredFishingZoneSignal:Fire();
            return;
        end;
    end;
    local function v93() --[[ Line: 273 ]] --[[ Name: exitedZone ]]
        -- upvalues: v0 (copy), v12 (copy), l_ContainerFrame_0 (copy), v11 (copy), v36 (copy), v20 (copy), l_LocalPlayer_0 (copy)
        v0.InZone = false;
        v0._unbindGamepadButtonFish();
        v12.CloseFrame(l_ContainerFrame_0);
        if v11.IsFishingFrenzy() then
            if v36 ~= true then
                v0.ShowFishingFrenzyBar(false, true);
            elseif v20.GetSetting(l_LocalPlayer_0, "ShowFishingFrenzyBar") == false then
                v0.ShowFishingFrenzyBar(false);
            end;
        end;
        v0:EndFishing();
    end;
    local function v96(v94) --[[ Line: 296 ]] --[[ Name: fishingNodeAdded ]]
        -- upvalues: v16 (copy), v92 (copy), v93 (copy)
        local v95 = v16.new(v94);
        v95.OnEntered:Connect(v92);
        v95.OnLeave:Connect(v93);
    end;
    local function v97() --[[ Line: 303 ]] --[[ Name: addFishingRodToFishingRod ]]
        -- upvalues: v0 (copy), v19 (copy)
        v0:EndFishing();
        v19.GetRemoteFunction("GetFishingRodRemote"):InvokeServer();
    end;
    local function _() --[[ Line: 310 ]] --[[ Name: getControls ]]
        -- upvalues: v31 (copy), v14 (copy)
        return v31[v14.GetInputTypeName()], v14.GetInputTypeName();
    end;
    local function _(v99, v100) --[[ Line: 315 ]] --[[ Name: setInputButton ]]
        if v100 then
            v99.ControlLabel.Image = v100.Image;
            v99.ControlLabel.ShadowLabel.Image = v100.Image;
            v99.ControlLabel.ImageRectOffset = v100.ImageRectOffset;
            v99.ControlLabel.ShadowLabel.ImageRectOffset = v100.ImageRectOffset;
            v99.ControlLabel.ImageRectSize = v100.ImageRectSize;
            v99.ControlLabel.ShadowLabel.ImageRectSize = v100.ImageRectSize;
            v99.ControlLabel.Visible = true;
            return;
        else
            v99.ControlLabel.Visible = false;
            return;
        end;
    end;
    local function v108() --[[ Line: 333 ]] --[[ Name: setDeviceControls ]]
        -- upvalues: v31 (copy), v14 (copy), l_FishButton_0 (copy), l_ReelButton_0 (copy), l_ContainerFrame_0 (copy), v32 (copy), l_ControlLabel_0 (copy)
        local v102 = v31[v14.GetInputTypeName()];
        local v103 = v14.GetInputTypeName();
        l_FishButton_0.ControlLabel.Visible = false;
        l_ReelButton_0.ControlLabel.Visible = false;
        if v102 then
            for v104, _ in pairs(v102) do
                local v106 = l_ContainerFrame_0.ButtonsFrame[v104 .. "Button"];
                local v107 = v32[v103][v104];
                if v107 then
                    v106.ControlLabel.Image = v107.Image;
                    v106.ControlLabel.ShadowLabel.Image = v107.Image;
                    v106.ControlLabel.ImageRectOffset = v107.ImageRectOffset;
                    v106.ControlLabel.ShadowLabel.ImageRectOffset = v107.ImageRectOffset;
                    v106.ControlLabel.ImageRectSize = v107.ImageRectSize;
                    v106.ControlLabel.ShadowLabel.ImageRectSize = v107.ImageRectSize;
                    v106.ControlLabel.Visible = true;
                else
                    v106.ControlLabel.Visible = false;
                end;
            end;
        end;
        l_ContainerFrame_0.Position = v14.IsMobileInputType() and UDim2.new(0.5, 0, 0.875, 0) or UDim2.new(0.5, 0, 0.81, 0);
        l_ControlLabel_0.Mobile.Visible = v14.IsMobileInputType();
        l_ControlLabel_0.Mouse.Visible = v14.GetInputType() == v14.InputTypes.Keyboard;
    end;
    v0.SetProgression = function(_, v110, v111) --[[ Line: 355 ]] --[[ Name: SetProgression ]]
        -- upvalues: l_TweenService_0 (copy), l_ClipFrame_0 (copy), l_MoverLabel_0 (copy)
        l_TweenService_0:Create(l_ClipFrame_0, TweenInfo.new(v111 and 0 or 0.1), {
            Position = UDim2.new(-1 + v110, 0, 0.5, 0)
        }):Play();
        l_TweenService_0:Create(l_MoverLabel_0, TweenInfo.new(v111 and 0 or 0.1), {
            Position = UDim2.new(1 - v110, 0, 0.5, 0)
        }):Play();
    end;
    local function v119(v112) --[[ Line: 368 ]] --[[ Name: checkCondition ]]
        -- upvalues: l_SpinRingFrame_0 (copy), l_SpinReelLabel_0 (copy)
        local v113 = nil;
        local l_Rotation_0 = l_SpinRingFrame_0.Rotation;
        local l_Rotation_1 = l_SpinReelLabel_0.Rotation;
        v113 = l_Rotation_0 < v112 and 1 or 360 - v112 < l_Rotation_0 and 2 or 3;
        local v116 = nil;
        if v113 == 1 then
            v116 = {
                {
                    Min = 360 + (l_Rotation_0 - v112), 
                    Max = 360
                }, 
                {
                    Min = 0, 
                    Max = l_Rotation_0 + v112
                }
            };
        elseif v113 == 2 then
            v116 = {
                {
                    Min = l_Rotation_0 - v112, 
                    Max = 360
                }, 
                {
                    Min = 0, 
                    Max = l_Rotation_0 + v112 - 360
                }
            };
        elseif v113 == 3 then
            v116 = {
                {
                    Min = l_Rotation_0 - v112, 
                    Max = l_Rotation_0 + v112
                }
            };
        end;
        for _, v118 in ipairs(v116) do
            if l_Rotation_1 <= v118.Max and v118.Min <= l_Rotation_1 then
                return true;
            end;
        end;
        return false;
    end;
    local function _() --[[ Line: 423 ]] --[[ Name: isReelInValidSpot ]]
        -- upvalues: v68 (ref), v119 (copy)
        if not v68 then
            return false, false;
        else
            return v119(v68.Valid.Angle), (v119(v68.Great.Angle));
        end;
    end;
    v0.Step = function(_, v122) --[[ Line: 433 ]] --[[ Name: Step ]]
        -- upvalues: v63 (ref), l_SpinReelLabel_0 (copy), v65 (ref)
        if v63 then
            return;
        else
            local l_l_SpinReelLabel_0_0 = l_SpinReelLabel_0;
            l_l_SpinReelLabel_0_0.Rotation = l_l_SpinReelLabel_0_0.Rotation + v65 * v122;
            if l_SpinReelLabel_0.Rotation >= 360 then
                l_l_SpinReelLabel_0_0 = l_SpinReelLabel_0;
                l_l_SpinReelLabel_0_0.Rotation = l_l_SpinReelLabel_0_0.Rotation - 360;
            end;
            return;
        end;
    end;
    local function v127(v124) --[[ Line: 443 ]] --[[ Name: randomizeRotation ]]
        -- upvalues: l_SpinRingFrame_0 (copy), v11 (copy), v0 (copy), v65 (ref), v67 (ref), v7 (copy), v40 (copy), v28 (copy)
        if v124 then
            l_SpinRingFrame_0.Rotation = 0;
        end;
        local l_Rotation_2 = l_SpinRingFrame_0.Rotation;
        local v126 = v11.GetNewRotation(l_Rotation_2, v0.Random);
        if #v0.FishAngles < v0.FishingRodClassClient.RequiredSuccesses then
            table.insert(v0.FishAngles, v126);
        end;
        v65 = Random.new():NextNumber(v67.SpinSpeed.Min, v67.SpinSpeed.Max);
        if v7.IsBoostActive(v40.Player, "EasyFishing") then
            v65 = v65 * 0.75;
        end;
        v28.target(l_SpinRingFrame_0, 0.5, 2, {
            Rotation = v126
        });
    end;
    local function v131(v128) --[[ Line: 474 ]] --[[ Name: showResult ]]
        -- upvalues: v64 (ref), v63 (ref), l_ResultFrame_0 (copy), l_TweenService_0 (copy), v127 (copy)
        v64 = true;
        v63 = true;
        local v129 = v128 and l_ResultFrame_0.CorrectLabel or l_ResultFrame_0.IncorrectLabel;
        l_ResultFrame_0.CorrectLabel.UIScale.Scale = 0;
        l_ResultFrame_0.IncorrectLabel.UIScale.Scale = 0;
        local v130 = l_TweenService_0:Create(v129.UIScale, TweenInfo.new(0.375, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Scale = 1
        });
        v130:Play();
        v130.Completed:Wait();
        task.wait(0.5);
        l_TweenService_0:Create(v129.UIScale, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Scale = 0
        }):Play();
        v127();
        v63 = false;
        task.wait(0.5);
        v64 = false;
    end;
    v0.Click = function(_) --[[ Line: 507 ]] --[[ Name: Click ]]
        -- upvalues: v64 (ref), v68 (ref), v119 (copy), v0 (copy), v131 (copy)
        if v64 then
            return;
        else
            local v133, v134;
            if not v68 then
                v134 = false;
                v133 = false;
            else
                local v135 = v119(v68.Valid.Angle);
                local v136 = v119(v68.Great.Angle);
                v134 = v135;
                v133 = v136;
            end;
            local v137 = v133 and "Great" or v134 and "Normal" or "Fail";
            v0.SuccessSignal:Fire(v137);
            v131(v137 ~= "Fail");
            return;
        end;
    end;
    local function v138() --[[ Line: 521 ]] --[[ Name: doReeling ]]
        -- upvalues: v0 (copy)
        if not v0.Snagged then
            return Enum.ContextActionResult.Pass;
        elseif not v0.Fishing then
            return Enum.ContextActionResult.Pass;
        else
            if v0.Reeling then
                v0:Click();
            else
                v0.ReelSignal:Fire();
            end;
            return Enum.ContextActionResult.Sink;
        end;
    end;
    local function v139() --[[ Line: 537 ]] --[[ Name: doFishing ]]
        -- upvalues: v0 (copy), v40 (copy)
        if v0.Fishing and if not v40.Character then nil else v40.Character:FindFirstChild("FishingRod") then
            v0:EndFishing();
            return;
        else
            v0:StartCasting();
            return;
        end;
    end;
    v0._bindGamepadButtonFish = function() --[[ Line: 546 ]] --[[ Name: _bindGamepadButtonFish ]]
        -- upvalues: v61 (ref), l_ContextActionService_0 (copy), v0 (copy), v40 (copy), v31 (copy)
        if v61 then
            return;
        else
            l_ContextActionService_0:BindActionAtPriority("FishingGamepadButtonFish", function(_, v141) --[[ Line: 550 ]]
                -- upvalues: v0 (ref), v40 (ref)
                if v141 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                else
                    if v0.Fishing and if not v40.Character then nil else v40.Character:FindFirstChild("FishingRod") then
                        v0:EndFishing();
                    else
                        v0:StartCasting();
                    end;
                    return Enum.ContextActionResult.Sink;
                end;
            end, false, 10, v31.Gamepad.Fish, v31.Keyboard.Fish);
            v61 = true;
            return;
        end;
    end;
    v0._bindGamepadButtonReel = function() --[[ Line: 562 ]] --[[ Name: _bindGamepadButtonReel ]]
        -- upvalues: v62 (ref), l_ContextActionService_0 (copy), v0 (copy), v31 (copy)
        if v62 then
            return;
        else
            l_ContextActionService_0:BindActionAtPriority("FishingGamepadButtonReel", function(_, v143) --[[ Line: 566 ]]
                -- upvalues: v0 (ref)
                if v143 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v0.Snagged then
                    return Enum.ContextActionResult.Pass;
                elseif not v0.Fishing then
                    return Enum.ContextActionResult.Pass;
                else
                    if v0.Reeling then
                        v0:Click();
                    else
                        v0.ReelSignal:Fire();
                    end;
                    return Enum.ContextActionResult.Sink;
                end;
            end, false, 10, v31.Gamepad.Reel, v31.Keyboard.Reel, v31.Touch.Reel);
            v62 = true;
            return;
        end;
    end;
    v0._unbindGamepadButtonFish = function() --[[ Line: 576 ]] --[[ Name: _unbindGamepadButtonFish ]]
        -- upvalues: v61 (ref), l_ContextActionService_0 (copy)
        if not v61 then
            return;
        else
            l_ContextActionService_0:UnbindAction("FishingGamepadButtonFish");
            v61 = false;
            return;
        end;
    end;
    v0._unbindGamepadButtonReel = function() --[[ Line: 585 ]] --[[ Name: _unbindGamepadButtonReel ]]
        -- upvalues: v62 (ref), l_ContextActionService_0 (copy)
        if not v62 then
            return;
        else
            l_ContextActionService_0:UnbindAction("FishingGamepadButtonReel");
            v62 = false;
            return;
        end;
    end;
    v0.StartCasting = function(v144) --[[ Line: 594 ]] --[[ Name: StartCasting ]]
        -- upvalues: v40 (copy), v89 (copy), l_FishButton_0 (copy), v0 (copy)
        workspace.Gravity = 196;
        v144.Fishing = true;
        if not if not v40.Character then nil else v40.Character:FindFirstChild("FishingRod") then
            v40.Character.Humanoid:EquipTool(v89());
        end;
        l_FishButton_0.KeybindLabel.Text = "End Fishing";
        v0._bindGamepadButtonReel();
    end;
    v0.StartFishing = function(v145, v146, v147) --[[ Line: 608 ]] --[[ Name: StartFishing ]]
        -- upvalues: v15 (copy), v0 (copy), v66 (ref), v67 (ref), v68 (ref), l_Difficulties_0 (copy), l_SpinLargeSegment_0 (copy), l_SpinSmallSegment_0 (copy), v127 (copy), l_ReelingFrame_0 (copy), v30 (copy)
        if v145.Reeling then
            return false;
        else
            v15:Disable();
            v0.FishingRodClassClient = v147;
            v0.FishAngles = {};
            v145.Reeling = true;
            v66 = v146;
            v67 = v66.Fishing;
            v68 = l_Difficulties_0[v66.Name] or l_Difficulties_0.Common;
            l_SpinLargeSegment_0.Image = v68.Valid.Image;
            l_SpinSmallSegment_0.Image = v68.Great.Image;
            l_SpinLargeSegment_0.ImageColor3 = v66.TextStrokeColor;
            l_SpinSmallSegment_0.ImageColor3 = v66.TextColor;
            v127(true);
            v145:SetProgression(0, true);
            l_ReelingFrame_0.Visible = true;
            v30.Fishing = true;
            return;
        end;
    end;
    v0.EndFishing = function(v148) --[[ Line: 636 ]] --[[ Name: EndFishing ]]
        -- upvalues: l_Gravity_0 (copy), v0 (copy), v15 (copy), l_ReelingFrame_0 (copy), l_FishButton_0 (copy), v91 (copy), v40 (copy), v30 (copy)
        workspace.Gravity = l_Gravity_0;
        v148.Reeling = false;
        v148.Fishing = false;
        v148.Snagged = false;
        v0._unbindGamepadButtonReel();
        v15:Enable();
        l_ReelingFrame_0.Visible = false;
        l_FishButton_0.Visible = true;
        l_FishButton_0.KeybindLabel.Text = "Start Fishing";
        v91(false);
        if if not v40.Character then nil else v40.Character:FindFirstChild("FishingRod") then
            v40.Character.Humanoid:UnequipTools();
        end;
        v30.Fishing = false;
    end;
    local function v153() --[[ Line: 662 ]] --[[ Name: updatePositionsToHotbar ]]
        -- upvalues: v40 (copy), v14 (copy), l_TweenService_0 (copy), l_ContainerFrame_0 (copy)
        local v149 = UDim2.fromScale(0, 0);
        local v150 = v40.HotbarWrapper:HasItemEquipped();
        if v14.IsMobileInputType() and v150 then
            v149 = UDim2.fromScale(0, -0.25);
        end;
        local v151 = (v40.CurrentDragon and v150 and UDim2.fromScale(0, -0.1) or UDim2.fromScale(0, 0.15)) + v149;
        l_TweenService_0:Create(l_ContainerFrame_0.ButtonsFrame, TweenInfo.new(0.075), {
            Position = v151
        }):Play();
        local v152 = (v40.CurrentDragon and v150 and UDim2.fromScale(0.5, -0.45) or UDim2.fromScale(0.5, -0.15)) + v149;
        l_TweenService_0:Create(l_ContainerFrame_0.ReelingFrame, TweenInfo.new(0.075), {
            Position = v152
        }):Play();
    end;
    local function v187() --[[ Line: 682 ]] --[[ Name: setupFishingFrenzyInterface ]]
        -- upvalues: v25 (copy), v40 (copy), l_TopFrame_0 (copy), v30 (copy), v18 (copy), v12 (copy), v42 (copy), v17 (copy), v6 (copy), v8 (copy), v24 (copy), v10 (copy), v23 (copy), v11 (copy), l_RewardsLabel_0 (copy), v26 (copy), v9 (copy), v36 (copy), v0 (copy), v20 (copy), l_LocalPlayer_0 (copy), v41 (copy)
        if not v25.HasCompletedPrimaryTutorial(v40) then
            l_TopFrame_0.Visible = false;
            repeat
                v30.TutorialChangedSignal:Wait();
            until v30.InTutorial == false;
        end;
        l_TopFrame_0.Visible = true;
        v18.PromoFrameView.CreateCustomButton({
            Image = "rbxassetid://93478387995341", 
            Name = "FishingFrenzy", 
            Promote = true, 
            onClick = function() --[[ Line: 697 ]] --[[ Name: onClick ]]
                -- upvalues: v12 (ref), v42 (ref)
                v12.OpenMainFrame(v42.PremiumShopGui.EventContainerFrame, {
                    CallbackArgs = {
                        "EventBoosts"
                    }
                });
            end
        });
        local v154 = v17.new();
        local function v164(v155) --[[ Line: 704 ]] --[[ Name: createSortedItemsWithData ]]
            -- upvalues: v6 (ref)
            local v156 = {};
            for _, v158 in v155 do
                local v159 = v6.GetObjectFromName(v158);
                table.insert(v156, {
                    Name = v158, 
                    Data = v159
                });
            end;
            table.sort(v156, function(v160, v161) --[[ Line: 714 ]]
                local v162 = v160.Data.Rarity and v160.Data.Rarity.Index or 1e999;
                local v163 = v161.Data.Rarity and v161.Data.Rarity.Index or 1e999;
                if v162 ~= v163 then
                    return v162 < v163;
                else
                    return v160.Name < v161.Name;
                end;
            end);
            return v156;
        end;
        local function v170(v165) --[[ Line: 728 ]] --[[ Name: createFrenzyTooltip ]]
            -- upvalues: v8 (ref), l_TopFrame_0 (ref), v154 (copy), v24 (ref), v10 (ref), v30 (ref)
            local v166 = v8.new(l_TopFrame_0.Container.RewardsLabel);
            v154:GiveTask(v166);
            v24.AddToolTip(v166, {
                Type = function() --[[ Line: 732 ]] --[[ Name: Type ]]
                    return "ListWithImages";
                end, 
                Get = function() --[[ Line: 735 ]] --[[ Name: Get ]]
                    -- upvalues: v165 (copy), v10 (ref), v30 (ref)
                    local v167 = {};
                    for _, v169 in v165 do
                        table.insert(v167, {
                            Text = v10.GetDisplayName(v169.Name, v169.Data), 
                            Image = v169.Data.Image, 
                            Value = "", 
                            TextPresetColors = v169.Data.Rarity or v30.PresetColors.White, 
                            ValuePresetColors = v30.PresetColors.White
                        });
                    end;
                    return "Rare Drops", v167;
                end
            });
        end;
        local function v171() --[[ Line: 752 ]] --[[ Name: setTimerLabel ]]
            -- upvalues: l_TopFrame_0 (ref), v23 (ref), v11 (ref)
            l_TopFrame_0.Container.TimeLabel.ValueLabel.Text = v23.FormatString(v11.FishingFrenzyTimer:GetTime());
        end;
        local function v173() --[[ Line: 757 ]] --[[ Name: createTimerTooltip ]]
            -- upvalues: v8 (ref), l_TopFrame_0 (ref), v24 (ref)
            local v172 = v8.new(l_TopFrame_0.Container.TimeLabel);
            v24.AddToolTip(v172, {
                Type = "Description", 
                Get = function() --[[ Line: 761 ]] --[[ Name: Get ]]
                    return "New potions appear when timer reaches zero";
                end
            });
        end;
        v11.FishingFrenzyTimer.TimeChanged:Connect(v171);
        l_TopFrame_0.Container.TimeLabel.ValueLabel.Text = v23.FormatString(v11.FishingFrenzyTimer:GetTime());
        v173();
        local function v183() --[[ Line: 771 ]] --[[ Name: setRewardsLabel ]]
            -- upvalues: v154 (copy), v11 (ref), v164 (copy), v170 (copy), l_RewardsLabel_0 (ref), v26 (ref), v9 (ref)
            v154:DoCleaning();
            local v174 = v11.GetFrenzyItems();
            local v175 = v164(v174);
            v170(v175);
            for v176, v177 in v175 do
                local l_Name_0 = v177.Name;
                local l_FirstChild_0 = l_RewardsLabel_0.Container:FindFirstChild((tostring(v176)));
                if l_FirstChild_0 then
                    l_FirstChild_0.Visible = true;
                    l_FirstChild_0.ImageTransparency = 1;
                    local v180 = v26.CreateItemImage(l_FirstChild_0, l_Name_0, true);
                    v180.ZIndex = v176 * 5;
                    v180:FindFirstChildOfClass("ImageLabel").ZIndex = v180.ZIndex - 1;
                    v154:GiveTask(v180);
                end;
            end;
            if v9.Count(v175) < 6 then
                for v181 = #v175 + 1, 6 do
                    local l_FirstChild_1 = l_RewardsLabel_0.Container:FindFirstChild((tostring(v181)));
                    if l_FirstChild_1 then
                        l_FirstChild_1.Visible = false;
                    end;
                end;
            end;
        end;
        v11.FrenzyItemsChangedSignal:Connect(v183);
        v183();
        v12.AddFrame(l_TopFrame_0.Container, {
            HUD = true, 
            TweenAnimation = true, 
            OpenPosition = l_TopFrame_0.Container.Position
        });
        local l_ExpandButton_0 = l_TopFrame_0.ExpandButton;
        local l_CloseButton_0 = l_TopFrame_0.CloseButton;
        if not v36 then
            v0.ShowFishingFrenzyBar(false, true);
            l_ExpandButton_0.Visible = false;
            l_CloseButton_0.Visible = false;
            return;
        else
            v8.new(l_ExpandButton_0);
            v8:RegisterClick(l_ExpandButton_0, function() --[[ Line: 829 ]]
                -- upvalues: v20 (ref), l_LocalPlayer_0 (ref), v0 (ref), v41 (ref)
                v20.SetSettingValue(l_LocalPlayer_0, "ShowFishingFrenzyBar", true);
                v0.ShowFishingFrenzyBar(true);
                v41:FireServer("ShowFishingFrenzyBar", true);
            end);
            v12.AddFrame(l_ExpandButton_0, {
                HUD = true, 
                TweenAnimation = true, 
                OpenPosition = l_ExpandButton_0.Position + UDim2.fromScale(0, -0.5), 
                ClosePosition = l_ExpandButton_0.Position
            });
            v8.new(l_CloseButton_0);
            v8:RegisterClick(l_CloseButton_0, function() --[[ Line: 841 ]]
                -- upvalues: v20 (ref), l_LocalPlayer_0 (ref), v0 (ref), v41 (ref)
                v20.SetSettingValue(l_LocalPlayer_0, "ShowFishingFrenzyBar", false);
                v0.ShowFishingFrenzyBar(false);
                v41:FireServer("ShowFishingFrenzyBar", false);
            end);
            v12.AddFrame(l_CloseButton_0, {
                HUD = true, 
                TweenAnimation = true, 
                OpenPosition = l_CloseButton_0.Position, 
                ClosePosition = l_CloseButton_0.Position + UDim2.fromScale(0, -0.5)
            });
            local v186 = v20.GetSetting(l_LocalPlayer_0, "ShowFishingFrenzyBar");
            v0.ShowFishingFrenzyBar(v186 ~= false);
            return;
        end;
    end;
    local function v189(v188) --[[ Line: 857 ]] --[[ Name: backpackAdded ]]
        -- upvalues: v0 (copy), v19 (copy)
        if v188.Name ~= "Backpack" then
            return;
        else
            v0:EndFishing();
            v19.GetRemoteFunction("GetFishingRodRemote"):InvokeServer();
            return;
        end;
    end;
    v0.SonarStart = function() --[[ Line: 865 ]] --[[ Name: SonarStart ]]
        -- upvalues: v0 (copy), v38 (copy), v40 (copy), v153 (copy), v30 (copy), v14 (copy), l_ResultFrame_0 (copy), v31 (copy), v32 (copy), v29 (copy), v91 (copy), v8 (copy), l_FishButton_0 (copy), v139 (copy), l_ReelButton_0 (copy), v138 (copy), l_Fishing_1 (copy), v96 (copy), v16 (copy), v92 (copy), v93 (copy), l_LocalPlayer_0 (copy), v189 (copy), l_FishingRod_0 (copy), v97 (copy), v12 (copy), l_ContainerFrame_0 (copy), v11 (copy), v187 (copy), v108 (copy)
        v0.SuccessRegisteredSignal:Connect(function(v190, v191) --[[ Line: 866 ]]
            -- upvalues: v38 (ref)
            if v191 then
                v38.ReelFinished:Play();
                return;
            elseif v190 == "Great" then
                v38.GreatReelSuccess:Play();
                return;
            elseif v190 == "Normal" then
                v38.ReelSuccess:Play();
                return;
            else
                v38.ReelError:Play();
                return;
            end;
        end);
        v40.HotbarWrapper.HotbarChangedSignal:Connect(v153);
        v30.CurrentDragonChangedSignal:Connect(v153);
        v14.InputTypeChanged:Connect(v153);
        v153();
        for _, v193 in l_ResultFrame_0:GetChildren() do
            local l_UIScale_0 = v193:FindFirstChild("UIScale");
            if l_UIScale_0 then
                l_UIScale_0.Scale = 0;
            end;
        end;
        for v195, v196 in v31 do
            if not v32[v195] then
                v32[v195] = {};
            end;
            for v197, v198 in pairs(v196) do
                v32[v195][v197] = v29:GetScaledImageLabel(v198, "Dark", v195);
            end;
        end;
        v0.SnaggedSignal:Connect(function() --[[ Line: 905 ]]
            -- upvalues: v0 (ref), v91 (ref)
            v0.Snagged = true;
            v91(true);
        end);
        v8.new(l_FishButton_0);
        v8:RegisterClick(l_FishButton_0, v139);
        v8.new(l_ReelButton_0);
        v8:RegisterClick(l_ReelButton_0, v138);
        l_Fishing_1.ChildAdded:Connect(v96);
        for _, v200 in l_Fishing_1:GetChildren() do
            local v201 = v16.new(v200);
            v201.OnEntered:Connect(v92);
            v201.OnLeave:Connect(v93);
        end;
        l_LocalPlayer_0.ChildAdded:Connect(v189);
        l_FishingRod_0:GetPropertyChangedSignal("Value"):Connect(v97);
        task.spawn(v97);
        v12.AddFrame(l_ContainerFrame_0, {
            HUD = true, 
            TweenAnimation = false, 
            OpenPosition = UDim2.new(0.5, 0, 0.81, 0), 
            MobileOpenPosition = UDim2.new(0.5, 0, 0.875, 0), 
            CheckVisibility = function() --[[ Line: 932 ]] --[[ Name: CheckVisibility ]]
                -- upvalues: v0 (ref)
                return v0.InZone;
            end
        });
        if v11.IsFishingFrenzy() then
            v187();
        end;
        v12.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 941 ]]
            -- upvalues: v0 (ref)
            v0:EndFishing();
        end);
        v14.InputTypeChanged:Connect(v108);
        v108();
    end;
    return v0;
end;