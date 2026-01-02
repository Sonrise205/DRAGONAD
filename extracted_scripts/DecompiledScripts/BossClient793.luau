local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("BossService");
local v8 = l_Sonar_0("GameUtils");
if not v7.GetBossWorkspaceFolder() then
    return v0;
else
    local v9 = l_Sonar_0("AtmosphereZoneClass");
    local v10 = l_Sonar_0("BossClassClient");
    local v11 = l_Sonar_0("Button");
    local v12 = l_Sonar_0("Button3D");
    local v13 = l_Sonar_0("DisplayUtils");
    local v14 = l_Sonar_0("DragonClassClient");
    local v15 = l_Sonar_0("FormatNumber");
    local v16 = l_Sonar_0("FullscreenFrame");
    local v17 = l_Sonar_0("GamepadClient");
    local v18 = l_Sonar_0("GuiManager");
    local v19 = l_Sonar_0("GuiUtils");
    local v20 = l_Sonar_0("InteractMenu");
    local v21 = l_Sonar_0("LightingTracker");
    local v22 = l_Sonar_0("Maid");
    local v23 = l_Sonar_0("MarketplaceService");
    local v24 = l_Sonar_0("MathUtils");
    local v25 = l_Sonar_0("NotificationsClient");
    local v26 = l_Sonar_0("RemoteUtils");
    local v27 = l_Sonar_0("SoundClient");
    local v28 = l_Sonar_0("StorageUtils");
    local v29 = l_Sonar_0("TeleportService");
    local v30 = l_Sonar_0("TimeUtils");
    local v31 = l_Sonar_0("TransitionClient");
    local v32 = l_Sonar_0("ViewportUtils");
    local v33 = l_Sonar_0("WorldService");
    local v34 = l_Sonar_0("Constants");
    local _ = v34.Characters;
    local l_BossClass_0 = l_ReplicatedStorage_0.Assets.Audio.BossClass;
    local v37 = v7.GetWorldBossData();
    local l_ProductId_0 = l_Sonar_0(v28.Get("OtherProducts")).BossChest.ProductId;
    local l_MaxChests_0 = v7.MaxChests;
    local l_FightDuration_0 = v7.FightDuration;
    local v41 = {
        "Emerald", 
        "Sapphire", 
        "Ruby"
    };
    local l_TotalStages_0 = v7.TotalStages;
    local _ = v7.TotalStageMobs;
    local v44 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local _ = l_LocalPlayer_0:GetMouse();
    local l_BossGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("BossGui");
    local l_TopFrame_0 = l_BossGui_0:WaitForChild("TopFrame");
    local l_HealthLabel_0 = l_TopFrame_0:WaitForChild("HealthLabel");
    local l_MovingBarLabel_0 = l_HealthLabel_0:WaitForChild("BarLabel"):WaitForChild("MovingBarLabel");
    local l_CountdownLabel_0 = l_TopFrame_0:WaitForChild("CountdownLabel");
    local l_SideFrame_0 = l_BossGui_0:WaitForChild("SideFrame");
    local l_InfoFrame_0 = l_SideFrame_0:WaitForChild("InfoFrame");
    local l_LootFrame_0 = l_BossGui_0:WaitForChild("LootFrame");
    local l_ClaimButton_0 = l_LootFrame_0:WaitForChild("ClaimButton");
    local l_LeaveButton_0 = l_LootFrame_0:WaitForChild("LeaveButton");
    local l_DeadFrame_0 = l_BossGui_0:WaitForChild("DeadFrame");
    local _ = l_BossGui_0:WaitForChild("EffectsFrame");
    local v59 = v26.GetRemoteFunction("GetBossLootRemote");
    local v60 = {};
    local v61 = {};
    local v62 = nil;
    local v63 = nil;
    local v64 = nil;
    local v65 = nil;
    local v66 = nil;
    local v67 = v22.new();
    local v68 = false;
    local v69 = nil;
    local v70 = nil;
    local function v71() --[[ Line: 111 ]] --[[ Name: setClaimButton ]]
        -- upvalues: v62 (ref), l_ClaimButton_0 (copy), v34 (copy), v60 (ref)
        if v62 then
            l_ClaimButton_0.Image = "rbxassetid://15169825226";
            l_ClaimButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
            l_ClaimButton_0.UpperLabel.Image = "rbxassetid://15169825226";
            l_ClaimButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            l_ClaimButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
            l_ClaimButton_0:SetAttribute(v34.SelectedAttribute, false);
            l_ClaimButton_0:SetAttribute(v34.TabSelectedAttribute, false);
            return;
        else
            l_ClaimButton_0.Image = v34.GreyButtonImage;
            l_ClaimButton_0.ImageColor3 = v34.GreyButtonColor;
            l_ClaimButton_0.UpperLabel.Image = v34.GreyButtonUpperImage;
            l_ClaimButton_0.UpperLabel.ImageColor3 = v34.GreyButtonUpperColor;
            l_ClaimButton_0.UpperLabel.TextLabel.TextColor3 = v34.GreyButtonColor;
            if #v60 >= 1 then
                l_ClaimButton_0:SetAttribute(v34.SelectedAttribute, false);
                l_ClaimButton_0:SetAttribute(v34.TabSelectedAttribute, true);
                return;
            else
                l_ClaimButton_0:SetAttribute(v34.SelectedAttribute, true);
                l_ClaimButton_0:SetAttribute(v34.TabSelectedAttribute, false);
                return;
            end;
        end;
    end;
    local function v72() --[[ Line: 138 ]] --[[ Name: setLeaveLootButton ]]
        -- upvalues: v60 (ref), l_LeaveButton_0 (copy), v34 (copy)
        if #v60 >= 1 then
            l_LeaveButton_0.Image = "rbxassetid://15160590069";
            l_LeaveButton_0.ImageColor3 = Color3.fromRGB(86, 12, 6);
            l_LeaveButton_0.UpperLabel.Image = "rbxassetid://15108957403";
            l_LeaveButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
            l_LeaveButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
            l_LeaveButton_0:SetAttribute(v34.SelectedAttribute, false);
            return;
        else
            l_LeaveButton_0.Image = v34.GreyButtonImage;
            l_LeaveButton_0.ImageColor3 = v34.GreyButtonColor;
            l_LeaveButton_0.UpperLabel.Image = v34.GreyButtonUpperImage;
            l_LeaveButton_0.UpperLabel.ImageColor3 = v34.GreyButtonUpperColor;
            l_LeaveButton_0.UpperLabel.TextLabel.TextColor3 = v34.GreyButtonColor;
            l_LeaveButton_0:SetAttribute(v34.SelectedAttribute, true);
            return;
        end;
    end;
    local function v75(v73, v74) --[[ Line: 157 ]] --[[ Name: setPurchaseButton ]]
        -- upvalues: v34 (copy)
        if v74 then
            v73.Image = "rbxassetid://15169825226";
            v73.ImageColor3 = Color3.fromRGB(0, 93, 34);
            v73.UpperLabel.Image = "rbxassetid://15169825226";
            v73.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            v73.UpperLabel.PriceLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
            v73.UpperLabel.RobuxIcon.ImageColor3 = Color3.fromRGB(4, 96, 70);
            v73:SetAttribute(v34.SelectedAttribute, false);
            return;
        else
            v73.Image = v34.GreyButtonImage;
            v73.ImageColor3 = v34.GreyButtonColor;
            v73.UpperLabel.Image = v34.GreyButtonUpperImage;
            v73.UpperLabel.ImageColor3 = v34.GreyButtonUpperColor;
            v73.UpperLabel.PriceLabel.TextColor3 = v34.GreyButtonColor;
            v73.UpperLabel.RobuxIcon.ImageColor3 = v34.GreyButtonColor;
            v73:SetAttribute(v34.SelectedAttribute, true);
            v73.UpperLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
            return;
        end;
    end;
    local function v80() --[[ Line: 179 ]] --[[ Name: setPurchasedButtons ]]
        -- upvalues: v61 (copy), v23 (copy), l_ProductId_0 (copy), v15 (copy), v75 (copy)
        for _, v77 in pairs(v61) do
            local l_PurchaseButton_0 = v77.Frame.PurchaseButton;
            local v79 = v23.GetProductInfo(l_ProductId_0, Enum.InfoType.Product);
            if v79 and v79.PriceInRobux then
                l_PurchaseButton_0.UpperLabel.PriceLabel.Text = v15.splice(v79.PriceInRobux);
                v75(l_PurchaseButton_0, true);
            else
                v75(l_PurchaseButton_0, false);
                l_PurchaseButton_0.UpperLabel.PriceLabel.Text = "N/A";
            end;
        end;
    end;
    local function _() --[[ Line: 195 ]] --[[ Name: openChest ]]
        -- upvalues: v62 (ref), v60 (ref), v59 (copy), v63 (ref), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy)
        if not v62 then
            return;
        elseif #v60 == 0 then
            v59:InvokeServer(v62);
            return;
        else
            v63 = true;
            v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
            return;
        end;
    end;
    local function v84() --[[ Line: 212 ]] --[[ Name: setChestButtons ]]
        -- upvalues: v61 (copy), v60 (ref), v62 (ref)
        for v82, v83 in pairs(v61) do
            if table.find(v60, v82) then
                v83.Button.Button.ImageColor3 = Color3.fromRGB(200, 200, 200);
                v83.Button.Button.ClaimedLabel.Visible = true;
                v83.Frame.PurchaseButton.Visible = false;
                v83.Frame.ChestLabel.Visible = false;
                v83.Frame.ItemLabel.Visible = true;
            else
                v83.Button.Button.ClaimedLabel.Visible = false;
                v83.Button.Button.ImageColor3 = v62 == v82 and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(255, 255, 255);
                v83.Frame.PurchaseButton.Visible = #v60 >= 1;
                v83.Frame.ChestLabel.Visible = true;
                v83.Frame.ItemLabel.Visible = false;
            end;
            v83.Button.OriginalColor = v83.Button.Button.ImageColor3;
        end;
    end;
    local function _(v85) --[[ Line: 237 ]] --[[ Name: selectChest ]]
        -- upvalues: v60 (ref), v62 (ref), v84 (copy), l_MaxChests_0 (copy), v59 (copy), v63 (ref), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v71 (copy)
        if table.find(v60, v85) then
            return;
        else
            v62 = v85;
            v84();
            if #v60 >= 1 then
                if #v60 >= l_MaxChests_0 then
                    return;
                elseif not v62 then
                    return;
                elseif #v60 == 0 then
                    v59:InvokeServer(v62);
                    return;
                else
                    v63 = true;
                    v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                    return;
                end;
            else
                v71();
                return;
            end;
        end;
    end;
    local function v94(v87, v88) --[[ Line: 257 ]] --[[ Name: setCameraPosition ]]
        -- upvalues: v44 (copy), v70 (ref), v69 (ref), l_TweenService_0 (copy), l_CurrentCamera_0 (copy), v34 (copy), v66 (ref)
        if v87 == "Character" then
            if not v88 then
                local v89 = v44.Character.Head.Position + v70;
                local v90 = CFrame.new(v89, v89 + v69.LookVector);
                local v91 = l_TweenService_0:Create(l_CurrentCamera_0, TweenInfo.new(1), {
                    CFrame = v90, 
                    FieldOfView = 70
                });
                v91.Completed:Connect(function() --[[ Line: 264 ]]
                    -- upvalues: v44 (ref)
                    v44:ResetCameraToPlayer(true);
                end);
                v91:Play();
                return;
            else
                v44:ResetCameraToPlayer();
                return;
            end;
        else
            v34.InCutscene = true;
            local v92 = v66.CameraPart:WaitForChild(v87);
            local v93 = v66.CameraPart:WaitForChild(v87 .. "LookAt");
            l_CurrentCamera_0.CameraType = Enum.CameraType.Scriptable;
            l_CurrentCamera_0.CFrame = CFrame.new(v92.WorldPosition, v93.WorldPosition);
            l_CurrentCamera_0.FieldOfView = v92:WaitForChild("FieldOfView").Value;
            return;
        end;
    end;
    local function v97(v95) --[[ Line: 284 ]] --[[ Name: setCountdownLabel ]]
        -- upvalues: v66 (ref), l_CountdownLabel_0 (copy), l_BossClass_0 (copy), v34 (copy)
        local l_Value_0 = v66.CountdownValue.Value;
        if l_Value_0 == -1 then
            l_CountdownLabel_0.Visible = false;
            return;
        else
            if l_Value_0 == 0 then
                l_CountdownLabel_0.Text = "FIGHT!";
            else
                l_CountdownLabel_0.Text = l_Value_0;
            end;
            l_CountdownLabel_0.Visible = true;
            if not v95 then
                l_BossClass_0.CountdownSound:Play();
            end;
            if l_Value_0 == 0 then
                task.delay(2, function() --[[ Line: 302 ]]
                    -- upvalues: v34 (ref), l_CountdownLabel_0 (ref)
                    if not v34.BossFight then
                        return;
                    else
                        l_CountdownLabel_0.Visible = false;
                        return;
                    end;
                end);
            end;
            return;
        end;
    end;
    local function v102(v98) --[[ Line: 313 ]] --[[ Name: setHealthLabel ]]
        -- upvalues: v66 (ref), l_TotalStages_0 (copy), l_MovingBarLabel_0 (copy), l_TweenService_0 (copy)
        local v99 = nil;
        if v66.StageValue.Value == 2 then
            local v100 = 1 / l_TotalStages_0;
            v99 = UDim2.new(v100 * 2 - v100 * (v66.MobsKilledValue.Value / v66.TotalStageMobsValue.Value), 0, l_MovingBarLabel_0.Size.Y.Scale, 0);
        else
            local v101 = math.clamp(v66.HealthValue.Value / v66.MaxHealthValue.Value, 0, 1);
            v99 = UDim2.new(v101, 0, l_MovingBarLabel_0.Size.Y.Scale, 0);
        end;
        if v98 then
            l_MovingBarLabel_0.Size = v99;
            return;
        else
            l_TweenService_0:Create(l_MovingBarLabel_0, TweenInfo.new(), {
                Size = v99
            }):Play();
            return;
        end;
    end;
    local function v103() --[[ Line: 336 ]] --[[ Name: setLivesLabel ]]
        -- upvalues: l_InfoFrame_0 (copy), v66 (ref), v68 (ref), v29 (copy), v64 (ref), l_DeadFrame_0 (copy), v44 (copy), v94 (copy)
        l_InfoFrame_0.LivesLabel.AmountLabel.Text = v66.LivesValue.Value;
        if v66.LivesValue.Value > 0 then
            l_InfoFrame_0.LivesLabel.Image = "rbxassetid://7122284530";
        else
            l_InfoFrame_0.LivesLabel.Image = "rbxassetid://7122285170";
        end;
        l_InfoFrame_0.LivesLabel.ShadowLabel.Image = l_InfoFrame_0.LivesLabel.Image;
        v68 = v66.LivesValue.Value == 0;
        if v68 then
            v29.ToBossInstance({
                FightId = v64, 
                Spawn = false
            }, {
                Transition = true, 
                Rotations = 1, 
                TransitionFunction = function() --[[ Line: 356 ]] --[[ Name: TransitionFunction ]]
                    -- upvalues: l_DeadFrame_0 (ref), v44 (ref), v94 (ref)
                    l_DeadFrame_0.PromptFrame.Visible = true;
                    v44:DisablePlayerControls();
                    v94("Countdown");
                end, 
                Boundary = true
            });
        end;
    end;
    local function v105() --[[ Line: 373 ]] --[[ Name: setTimeLeftLabel ]]
        -- upvalues: v66 (ref), v30 (copy), l_InfoFrame_0 (copy), l_FightDuration_0 (copy), v24 (copy), v34 (copy), l_BossClass_0 (copy), v0 (copy)
        if v66.DeadValue.Value then
            return;
        else
            local v104 = v66.EndValue.Value - v30.Get();
            if v66.EndValue.Value == -1 then
                l_InfoFrame_0.TimeLabel.AmountLabel.Text = v30.FormatString(l_FightDuration_0);
                return;
            else
                l_InfoFrame_0.TimeLabel.AmountLabel.Text = v30.FormatString(v66.EndValue.Value - v30.Get());
                if v104 > 0 and v104 <= 20 then
                    l_InfoFrame_0.TimeLabel.AmountLabel.UpperLabel.TextColor3 = v24.isEven(v104) and v34.AmountErrorColor or Color3.fromRGB(255, 255, 255);
                    l_BossClass_0.TimeLeftSound:Play();
                else
                    l_InfoFrame_0.TimeLabel.AmountLabel.UpperLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
                end;
                if v104 > 0 then
                    return;
                elseif v66.DeadValue.Value then
                    return;
                else
                    v0.LeaveFight();
                    return;
                end;
            end;
        end;
    end;
    local function v109() --[[ Line: 408 ]] --[[ Name: animateLivesOverhead ]]
        -- upvalues: l_ReplicatedStorage_0 (copy), v44 (copy), v19 (copy), l_TweenService_0 (copy)
        local v106 = l_ReplicatedStorage_0.Assets.BillboardGuis.Boss.LifeGui:Clone();
        v106.Enabled = true;
        v106.Adornee = v44.Character.Head;
        v19.ParentToWorkspaceGui(v106);
        local l_LivesLabel_0 = v106.LivesLabel;
        l_LivesLabel_0.Visible = true;
        l_TweenService_0:Create(l_LivesLabel_0.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        local v108 = l_TweenService_0:Create(v106, TweenInfo.new(3.5, Enum.EasingStyle.Linear), {
            StudsOffsetWorldSpace = v106.StudsOffsetWorldSpace + Vector3.new(0, 20, 0, 0)
        });
        v108:Play();
        l_TweenService_0:Create(l_LivesLabel_0, TweenInfo.new(3.25, Enum.EasingStyle.Linear), {
            ImageTransparency = 1
        }):Play();
        l_TweenService_0:Create(l_LivesLabel_0.ShadowLabel, TweenInfo.new(3.25, Enum.EasingStyle.Linear), {
            ImageTransparency = 1
        }):Play();
        l_TweenService_0:Create(l_LivesLabel_0.MinusLabel, TweenInfo.new(3.25, Enum.EasingStyle.Linear), {
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }):Play();
        l_TweenService_0:Create(l_LivesLabel_0.MinusLabel.UpperLabel, TweenInfo.new(3.25, Enum.EasingStyle.Linear), {
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }):Play();
        v108.Completed:Wait();
        v106:Destroy();
    end;
    local function v116(v110) --[[ Line: 454 ]] --[[ Name: setCurrentDragonsAnchored ]]
        -- upvalues: v44 (copy), v14 (copy)
        for _, v112 in v44.DragonsFolder:GetChildren() do
            local v113 = v14.getDragonFromParentModel(v112);
            if v113 then
                v113:_setAttack(false);
                for _, v115 in pairs(v112:GetChildren()) do
                    if v115:IsA("BasePart") then
                        v115.Anchored = v110;
                    end;
                end;
            end;
        end;
    end;
    local function _(v117) --[[ Line: 472 ]] --[[ Name: tweenFreezeFrame ]]
        -- upvalues: v16 (copy), v33 (copy)
        if v117 then
            v16.OpenOverlay("BossFreeze_" .. v33.GetWorldName());
            return;
        else
            v16.CloseOverlay("BossFreeze_" .. v33.GetWorldName());
            return;
        end;
    end;
    local function v121(v119) --[[ Line: 481 ]] --[[ Name: setPlayerFreeze ]]
        -- upvalues: v66 (ref), v16 (copy), v33 (copy), v34 (copy), v116 (copy), l_BossClass_0 (copy), v7 (copy), l_RunService_0 (copy), v30 (copy)
        if v66.FreezeTimer then
            v66.FreezeTimer:Disconnect();
        end;
        if v119 then
            v16.CloseOverlay("BossFreeze_" .. v33.GetWorldName());
            v34.BossFreeze = false;
            v116(false);
            return;
        elseif not v66.FreezeGui then
            return;
        else
            v34.BossFreeze = true;
            v116(true);
            v66.FreezeGui.FreezeFrame.Visible = true;
            v16.OpenOverlay("BossFreeze_" .. v33.GetWorldName());
            l_BossClass_0.FreezeSound:Play();
            local v120 = tick() + v7.FreezeDuration;
            v66.FreezeTimer = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 505 ]]
                -- upvalues: v66 (ref), v30 (ref), v120 (copy), v34 (ref), v116 (ref), v16 (ref), v33 (ref)
                if not v66 or not v66.FreezeGui then
                    return;
                else
                    v66.FreezeGui.FreezeFrame.TimeLabel.Text = v30.FormatString(v120 - tick());
                    if tick() >= v120 or not v66.FreezeGui.Parent then
                        v34.BossFreeze = false;
                        v116(false);
                        if v66.FreezeTimer then
                            v66.FreezeTimer:Disconnect();
                        end;
                        if v66.FreezeGui.Parent then
                            v66.FreezeGui.FreezeFrame.Visible = false;
                        end;
                        v16.CloseOverlay("BossFreeze_" .. v33.GetWorldName());
                    end;
                    return;
                end;
            end);
            return;
        end;
    end;
    local function v122() --[[ Line: 531 ]] --[[ Name: setDeadPromptLabel ]]
        -- upvalues: v66 (ref), l_DeadFrame_0 (copy)
        if v66:_areAllPlayersDead() then
            l_DeadFrame_0.PromptFrame.DeadPromptLabel.Text = "All party members have fainted! Better luck next time!";
            return;
        else
            l_DeadFrame_0.PromptFrame.DeadPromptLabel.Text = "You can leave the fight, but you won't receive any rewards!";
            return;
        end;
    end;
    local function v124(v123) --[[ Line: 540 ]] --[[ Name: setFireIgnoreList ]]
        -- upvalues: v66 (ref), v14 (copy)
        if not v66 then
            return;
        elseif not v123 and v66.BossModel:GetAttribute("IgnoreRaycast") then
            if not v66 or not v66.BossModel then
                return;
            else
                v14.SetFireIgnoreList(v66.BossModel, true);
                return;
            end;
        else
            v14.SetFireIgnoreList(v66.BossModel);
            return;
        end;
    end;
    local function v128(v125) --[[ Line: 558 ]] --[[ Name: setBossFight ]]
        -- upvalues: v67 (copy), v34 (copy), l_HealthLabel_0 (copy), l_InfoFrame_0 (copy), v21 (copy), v9 (copy), v18 (copy), v7 (copy), v20 (copy), v66 (ref), v10 (copy), v64 (ref), v65 (ref), v102 (copy), v124 (copy), v97 (copy), v103 (copy), v122 (copy), l_DeadFrame_0 (copy), v109 (copy), v105 (copy), v30 (copy), l_ReplicatedStorage_0 (copy), v44 (copy), v19 (copy), l_LocalPlayer_0 (copy), v121 (copy), v14 (copy), v94 (copy), l_CountdownLabel_0 (copy)
        v67:DoCleaning();
        v34.BossFight = v125;
        if v34.BossFight then
            l_HealthLabel_0.Visible = true;
            l_InfoFrame_0.Visible = true;
            v21.setLightingMode("BossFight", true);
            local v126 = v9.GetAtmosphereProperties("AtmosphereBossFight");
            if v126 then
                v9.SetOverideAtmosphere(v126);
            end;
            v18.OpenHUD();
            if v7.HasQueue() then
                v20:Disable();
            end;
            v66 = v10.new(v64, v65);
            v67:GiveTask(v66);
            v9.SetTerrainColors(v66.BossData.TerrainColors);
            v67:GiveTask(v66.StageValue:GetPropertyChangedSignal("Value"):Connect(v102));
            v67:GiveTask(v66.MobsKilledValue:GetPropertyChangedSignal("Value"):Connect(v102));
            v67:GiveTask(v66.MaxHealthValue:GetPropertyChangedSignal("Value"):Connect(v102));
            v67:GiveTask(v66.HealthValue:GetPropertyChangedSignal("Value"):Connect(v102));
            v102(true);
            v67:GiveTask(v66.BossModel:GetAttributeChangedSignal("IgnoreRaycast"):Connect(v124));
            v124();
            if v7.HasQueue() then
                v67:GiveTask(v66.CountdownValue:GetPropertyChangedSignal("Value"):Connect(v97));
                v97(true);
                v67:GiveTask(v66.LivesValue:GetPropertyChangedSignal("Value"):Connect(v103));
                v103();
                v67:GiveTask(v66.PlayerLifeSignal:Connect(v122));
                if v66:_areAllPlayersDead() then
                    l_DeadFrame_0.PromptFrame.DeadPromptLabel.Text = "All party members have fainted! Better luck next time!";
                else
                    l_DeadFrame_0.PromptFrame.DeadPromptLabel.Text = "You can leave the fight, but you won't receive any rewards!";
                end;
                v67:GiveTask(v66.LivesValue:GetPropertyChangedSignal("Value"):Connect(v109));
                v67:GiveTask(v66.EndValue:GetPropertyChangedSignal("Value"):Connect(v105));
                v67:GiveTask(v30.AttachToTime(v105));
                v105();
            end;
            local v127 = l_ReplicatedStorage_0.Assets.BillboardGuis.Boss.FreezeGui:Clone();
            v127.Enabled = true;
            v127.Adornee = v44.PrimaryPart;
            v19.ParentToWorkspaceGui(v127);
            v66.FreezeGui = v127;
            v67:GiveTask(v127);
            v67:GiveTask(v19.CreateDropShadowLabel(v127.FreezeFrame.TimeLabel));
            v67:GiveTask(l_LocalPlayer_0:GetAttributeChangedSignal(v7.FreezeAttribute):Connect(v121));
        else
            v9.SetOverideAtmosphere();
            v9.SetTerrainColors();
            v121(true);
            if v66 then
                v14.SetFireIgnoreList(v66.BossModel);
            end;
            v21.setLightingMode("BossFight", false);
            if v7.HasQueue() then
                v94("Character", true);
            end;
            l_DeadFrame_0.PromptFrame.Visible = false;
            l_HealthLabel_0.Visible = false;
            l_InfoFrame_0.Visible = false;
            l_CountdownLabel_0.Visible = false;
            v18.OpenHUD();
        end;
        v34.BossFightSignal:Fire();
    end;
    v0.SetWorldBossFight = function(v129) --[[ Line: 668 ]] --[[ Name: SetWorldBossFight ]]
        -- upvalues: v64 (ref), v65 (ref), v128 (copy)
        v64 = "WorldBoss";
        v65 = "WorldBoss";
        v128(v129);
    end;
    local function v130(v131, v132, v133) --[[ Line: 675 ]] --[[ Name: teleportToInstance ]]
        -- upvalues: v29 (copy), v64 (ref), v128 (copy), v14 (copy), v130 (copy), v37 (copy)
        v29.ToBossInstance({
            FightId = v64, 
            Spawn = v132
        }, {
            Transition = true, 
            StopMusic = v132 and true, 
            TransitionFunction = function() --[[ Line: 683 ]] --[[ Name: TransitionFunction ]]
                -- upvalues: v132 (copy), v128 (ref), v14 (ref)
                if v132 then
                    v128(true);
                    v14.MountSelectedDragon();
                end;
            end, 
            Boundary = {
                Position = v133, 
                Return = function() --[[ Line: 697 ]] --[[ Name: Return ]]
                    -- upvalues: v130 (ref), v131 (copy), v133 (copy)
                    v130(v131, false, v133);
                end, 
                Distance = v37.Name == "Ocean" and 250 or v37.Name == "Fantasy" and 210 or 500
            }, 
            KickRiders = true
        });
    end;
    local function v136(v134, v135) --[[ Line: 708 ]] --[[ Name: chestPurchaseCancelled ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v63 (ref), v62 (ref), v84 (copy)
        if v134 ~= l_LocalPlayer_0.UserId then
            return;
        elseif v135 ~= l_ProductId_0 then
            return;
        else
            v63 = false;
            v62 = nil;
            v84();
            return;
        end;
    end;
    v0.ShowChests = function() --[[ Line: 723 ]] --[[ Name: ShowChests ]]
        -- upvalues: v64 (ref), v27 (copy), v7 (copy), v68 (ref), v31 (copy), v94 (copy), v63 (ref), v60 (ref), v80 (copy), v62 (ref), v84 (copy), l_MaxChests_0 (copy), v59 (copy), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v71 (copy), v72 (copy), v17 (copy), v18 (copy), l_LootFrame_0 (copy)
        if not v64 then
            return;
        else
            print("Bosses - Boss killed, showing loot");
            v27.StartMusic();
            wait(5);
            if v7.HasQueue() then
                if not v68 then
                    v31:Start(false, 1);
                    v94("Countdown");
                end;
                v63 = false;
                v60 = {};
                task.spawn(v80);
                if not table.find(v60, nil) then
                    v62 = nil;
                    v84();
                    if #v60 >= 1 then
                        if #v60 < l_MaxChests_0 and v62 then
                            if #v60 == 0 then
                                v59:InvokeServer(v62);
                            else
                                v63 = true;
                                v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                            end;
                        end;
                    else
                        v71();
                    end;
                end;
                v71();
                v72();
                v17.SetSelectionObject();
                v18.OpenMainFrame(l_LootFrame_0, {
                    DisableControls = true
                });
                wait(0.5);
                if not v68 then
                    v31:End();
                end;
            end;
            return;
        end;
    end;
    v0.LeaveFight = function(v137, _, v139) --[[ Line: 768 ]] --[[ Name: LeaveFight ]]
        -- upvalues: v64 (ref), v26 (copy), v31 (copy), v34 (copy), v128 (copy), v29 (copy), v25 (copy)
        if not v64 then
            return;
        else
            v64 = nil;
            if not v137 and not v26.GetRemoteFunction("LeaveBossInstanceRemote"):InvokeServer() then
                return;
            else
                repeat
                    wait();
                until not v31.Transitioning;
                if v34.WaitingForUnlockCutscene then
                    v128(false);
                    return;
                else
                    v29.ToBossReturn({
                        Transition = true, 
                        Plot = nil, 
                        TransitionFunction = function() --[[ Line: 797 ]] --[[ Name: TransitionFunction ]]
                            -- upvalues: v128 (ref), v31 (ref), v139 (copy), v25 (ref)
                            v128(false);
                            task.spawn(function() --[[ Line: 800 ]]
                                -- upvalues: v31 (ref), v139 (ref), v25 (ref)
                                repeat
                                    wait();
                                until not v31.Transitioning;
                                if v139 == "NotEnoughHits" then
                                    v25.Notify({
                                        Message = "You didn't do enough damage to get a reward!", 
                                        Type = v139, 
                                        Preset = "Red"
                                    });
                                end;
                            end);
                        end
                    });
                    return;
                end;
            end;
        end;
    end;
    v26.GetRemoteEvent("StartBossDropRemote").OnClientEvent:Connect(v0.ShowChests);
    v26.GetRemoteEvent("LeaveBossFightRemote").OnClientEvent:Connect(v0.LeaveFight);
    v26.GetRemoteEvent("TeleportPlayerToBossRemote").OnClientEvent:Connect(function(v140, v141, v142) --[[ Line: 820 ]]
        -- upvalues: v64 (ref), v65 (ref), v69 (ref), l_CurrentCamera_0 (copy), v70 (ref), v44 (copy), v130 (copy)
        v64 = v140;
        v65 = v141;
        v69 = l_CurrentCamera_0.CFrame;
        v70 = v69.p - v44.Character.Head.Position;
        v130(v140, true, v142);
    end);
    v26.GetRemoteEvent("SendBossDropRemote").OnClientEvent:Connect(function(v143, v144) --[[ Line: 830 ]]
        -- upvalues: v60 (ref), v63 (ref), v62 (ref), v84 (copy), l_MaxChests_0 (copy), v59 (copy), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v71 (copy), v72 (copy), v61 (copy), v8 (copy), v32 (copy), v67 (copy), v15 (copy), v13 (copy)
        if v144 then
            table.insert(v60, v144);
        elseif v63 then
            v144 = v62;
            table.insert(v60, v62);
        end;
        v63 = false;
        if not table.find(v60, nil) then
            v62 = nil;
            v84();
            if #v60 >= 1 then
                if #v60 < l_MaxChests_0 and v62 then
                    if #v60 == 0 then
                        v59:InvokeServer(v62);
                    else
                        v63 = true;
                        v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                    end;
                end;
            else
                v71();
            end;
        end;
        v71();
        v72();
        local v145 = v61[v144];
        local v146 = v8.GetObjectFromName(v143.Name);
        local v147 = v32.CreateItemImage(v145.Frame.ItemLabel, v143.Name, true);
        v67:GiveTask(v147);
        v145.Frame.ItemLabel.NameLabel.UpperLabel.TextColor3 = v146.Rarity and v146.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
        v145.Frame.ItemLabel.RaysLabel.ImageColor3 = v8.GetRarityFromName(v143.Rarity).TextColor;
        v145.Frame.ItemLabel.AmountLabel.Text = "x" .. v15.splice(v143.Amount);
        v145.Frame.ItemLabel.AmountLabel.Visible = v146.Category ~= "Accessories";
        v145.Frame.ItemLabel.NameLabel.Text = v13.GetDisplayName(v146.Name, v146);
        v84();
    end);
    l_MarketplaceService_0.PromptProductPurchaseFinished:Connect(v136);
    if v7.HasQueue() then
        l_Sonar_0("BossQueueGui");
    else
        l_Sonar_0("InWorldBossQueue"):Init(v0);
    end;
    if v37.Soundtrack then
        v27.CreatePlaylist("BossFight", v37.Soundtrack);
        v21.AddLightingMode("BossFight", {
            Priority = 999, 
            MusicPlaylist = "BossFight"
        });
    end;
    v19.CreateDropShadowLabel(l_CountdownLabel_0);
    v19.CreateDropShadowLabel(l_InfoFrame_0.LivesLabel.AmountLabel);
    v19.CreateDropShadowLabel(l_InfoFrame_0.TimeLabel.AmountLabel);
    v19.CreateDropShadowLabel(l_DeadFrame_0.PromptFrame.DeadPromptLabel);
    v12.new(l_ClaimButton_0);
    v12:RegisterClick(l_ClaimButton_0, function() --[[ Line: 891 ]]
        -- upvalues: v60 (ref), v25 (copy), v62 (ref), v59 (copy), v63 (ref), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy)
        if #v60 >= 1 then
            v25.Notify({
                Message = "You have already claimed your free chest!", 
                Type = "ClaimedChest", 
                Preset = "Red"
            });
            return;
        elseif not v62 then
            v25.Notify({
                Message = "Select a chest to open!", 
                Type = "ClaimBeforeSelect"
            });
            return;
        elseif not v62 then
            return;
        elseif #v60 == 0 then
            v59:InvokeServer(v62);
            return;
        else
            v63 = true;
            v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
            return;
        end;
    end);
    v12.new(l_LeaveButton_0);
    v12:RegisterClick(l_LeaveButton_0, function() --[[ Line: 909 ]]
        -- upvalues: v60 (ref), v25 (copy), v0 (copy)
        if #v60 <= 0 then
            v25.Notify({
                Message = "Claim a reward before you leave the fight!", 
                Type = "LeaveBeforeClaim"
            });
            return;
        else
            v0.LeaveFight();
            return;
        end;
    end);
    v12.new(l_DeadFrame_0.PromptFrame.LeaveButton);
    v12:RegisterClick(l_DeadFrame_0.PromptFrame.LeaveButton, function() --[[ Line: 923 ]]
        -- upvalues: v66 (ref), v0 (copy)
        if v66.DeadValue.Value then
            return;
        else
            v0.LeaveFight();
            return;
        end;
    end);
    for _, v149 in pairs(l_LootFrame_0.ChestsFrame:GetChildren()) do
        if v149:IsA("ImageButton") then
            local v150 = tonumber(v149.Name);
            local v151 = v41[v150];
            v32.CreateViewport(v149.ChestLabel, v32.CreateViewportFromModel(l_ReplicatedStorage_0.Assets.Models.BossChestModels[v151]), true);
            v19.CreateDropShadowLabel(v149.ItemLabel.NameLabel);
            local v152 = v11.new(v149);
            v11:RegisterClick(v149, function() --[[ Line: 948 ]]
                -- upvalues: v63 (ref), v150 (copy), v60 (ref), v62 (ref), v84 (copy), l_MaxChests_0 (copy), v59 (copy), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v71 (copy)
                if v63 then
                    return;
                else
                    local l_v150_0 = v150;
                    if table.find(v60, l_v150_0) then
                        return;
                    else
                        v62 = l_v150_0;
                        v84();
                        if #v60 >= 1 then
                            if #v60 >= l_MaxChests_0 then
                                return;
                            elseif not v62 then
                                return;
                            elseif #v60 == 0 then
                                v59:InvokeServer(v62);
                                return;
                            else
                                v63 = true;
                                v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                                return;
                            end;
                        else
                            v71();
                            return;
                        end;
                    end;
                end;
            end);
            v12.new(v149.PurchaseButton);
            v12:RegisterClick(v149.PurchaseButton, function() --[[ Line: 956 ]]
                -- upvalues: v63 (ref), v150 (copy), v60 (ref), v62 (ref), v84 (copy), l_MaxChests_0 (copy), v59 (copy), v23 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v71 (copy)
                if v63 then
                    return;
                else
                    local l_v150_1 = v150;
                    if table.find(v60, l_v150_1) then
                        return;
                    else
                        v62 = l_v150_1;
                        v84();
                        if #v60 >= 1 then
                            if #v60 >= l_MaxChests_0 then
                                return;
                            elseif not v62 then
                                return;
                            elseif #v60 == 0 then
                                v59:InvokeServer(v62);
                                return;
                            else
                                v63 = true;
                                v23.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                                return;
                            end;
                        else
                            v71();
                            return;
                        end;
                    end;
                end;
            end);
            v61[v150] = {
                Frame = v149, 
                Button = v152
            };
        end;
    end;
    v18.AddFrame(l_LootFrame_0, {
        TweenAnimation = true, 
        OpenPosition = UDim2.new(0.5, 0, 0.45, 0)
    });
    v18.SetGamepadData(l_LootFrame_0, {
        PreventBClose = true
    });
    v18.AddStateCallback(l_LootFrame_0, "OnClose", v0.LeaveFight);
    v18.AddFrame(l_TopFrame_0, {
        HUD = true, 
        TweenAnimation = true, 
        OpenPosition = l_TopFrame_0.Position, 
        ClosePosition = UDim2.new(0.5, 0, -0.3, 0)
    });
    v18.AddFrame(l_SideFrame_0, {
        HUD = v7.HasQueue(), 
        TweenAnimation = true, 
        OpenPosition = l_SideFrame_0.Position, 
        ClosePosition = UDim2.new(1.2, 0, 0.015, 0)
    });
    v18.AddFrame(l_DeadFrame_0, {
        HUD = true, 
        TweenAnimation = true, 
        OpenPosition = l_DeadFrame_0.Position, 
        ClosePosition = UDim2.new(0, 0, 0.5, 0)
    });
    v29.ToBossInstance = function(v155, v156) --[[ Line: 999 ]] --[[ Name: ToBossInstance ]]
        -- upvalues: v29 (copy)
        local v157 = v29.TeleportRemote:InvokeServer("ToBossInstance", v155);
        v29:TeleportToPosition(v157, v156);
    end;
    v29.ToBossReturn = function(v158) --[[ Line: 1004 ]] --[[ Name: ToBossReturn ]]
        -- upvalues: v29 (copy)
        local v159 = v29.TeleportRemote:InvokeServer("ToBossReturn");
        v29:TeleportToPosition(v159, v158);
    end;
    return v0;
end;