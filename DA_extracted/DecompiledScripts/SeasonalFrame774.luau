local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("ColorUtils");
local v8 = l_Sonar_0("DisplayUtils");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiManager");
local v12 = l_Sonar_0("GuiUtils");
local v13 = l_Sonar_0("Maid");
local v14 = l_Sonar_0("MarketplaceService");
local v15 = l_Sonar_0("MathUtils");
local v16 = l_Sonar_0("MissionsClass");
local v17 = l_Sonar_0("MissionsService");
local v18 = l_Sonar_0("NotificationsClient");
local v19 = l_Sonar_0("PromptClient");
local v20 = l_Sonar_0("RemoteUtils");
local v21 = l_Sonar_0("SpinningLabelGui");
local v22 = l_Sonar_0("StorageUtils");
local v23 = l_Sonar_0("TabManager");
local v24 = l_Sonar_0("TimeUtils");
local v25 = l_Sonar_0("ToolTipClient");
local v26 = l_Sonar_0("ViewportUtils");
local l_RequiredPoints_0 = l_Sonar_0(v22.Get("ChallengeSeason")).RequiredPoints;
local v28 = l_Sonar_0(v22.Get("OtherProducts"));
local l_ProductId_0 = v28.PremiumDragonPass.ProductId;
local l_ProductId_1 = v28.SkipSeasonTier.ProductId;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v32 = l_Sonar_0("PlayerWrapper").GetClient();
local v33 = v12.GetPlayerGui();
local l_ContainerFrame_0 = v33.MissionsGui.ContainerFrame;
local l_Season_0 = l_ContainerFrame_0.TabFrames.Season;
local l_SeasonFrame_0 = l_Season_0.SeasonFrame;
local l_BuyButton_0 = l_SeasonFrame_0.Content.PassPurchase.BuyButton;
local l_PassPurchasedLabel_0 = l_SeasonFrame_0.Content.PassPurchase.PassPurchasedLabel;
local l_HUDGui_0 = v33.HUDGui;
local l_SideFrame_0 = l_HUDGui_0.MenuFrame.Other.SideFrame;
local l_CenterFrame_0 = l_HUDGui_0.MenuFrame.Mobile.CenterFrame;
local l_MissionsButton_0 = l_SeasonFrame_0:WaitForChild("Content"):WaitForChild("MissionsButton");
local l_Missions_0 = v32.PlayerData.Missions;
local l_Challenge_0 = l_Missions_0.Challenge;
local l_Points_0 = l_Challenge_0.Points;
local l_Premium_0 = l_Challenge_0.Premium;
local l_Season_1 = l_ReplicatedStorage_0:WaitForChild("Missions"):WaitForChild("Season");
local l_SeasonEnd_0 = l_ReplicatedStorage_0:WaitForChild("Missions"):WaitForChild("SeasonEnd");
local v49 = v13.new();
local v50 = v13.new();
local v51 = v13.new();
local v52 = v13.new();
local v53 = nil;
local v54 = false;
local v55 = v20.GetRemoteFunction("ClaimChallengeRemote");
local v56 = tick();
local l_TweenCorrection_0 = game:GetService("Lighting"):WaitForChild("TweenCorrection");
local v58 = v13.new();
local v59 = false;
local v60 = {};
local v61 = false;
local function v65() --[[ Line: 90 ]] --[[ Name: setBuyPremiumButton ]]
    -- upvalues: v52 (copy), l_SeasonFrame_0 (copy), v17 (copy), v32 (copy), v11 (copy), l_ContainerFrame_0 (copy), v23 (copy), l_Season_0 (copy), v21 (copy), l_BuyButton_0 (copy), l_PassPurchasedLabel_0 (copy)
    v52:DoCleaning();
    l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track.Intro.Premium.LockedLabel.Visible = not v17.HasPlayerGotPass(v32.PlayerData, "Premium");
    local v62 = v11.getFrameFromInstance(l_ContainerFrame_0);
    local v63 = v23.getTabFromInstance(l_Season_0);
    local v64 = v63 and v63.IsOpen and v62 and v62.IsOpen;
    if not v17.HasPlayerGotPass(v32.PlayerData, "Premium") and v64 then
        v21.AddElement(l_BuyButton_0.Parent.ImageLabel.RaysLabel, {
            RotationSpeed = 15
        });
        v52:GiveTask(function() --[[ Line: 105 ]]
            -- upvalues: v21 (ref), l_BuyButton_0 (ref)
            v21.RemoveElement(l_BuyButton_0.Parent.ImageLabel.RaysLabel);
        end);
    end;
    l_BuyButton_0.Visible = not v17.HasPlayerGotPass(v32.PlayerData, "Premium");
    l_PassPurchasedLabel_0.Visible = not l_BuyButton_0.Visible;
end;
local function v67() --[[ Line: 115 ]] --[[ Name: setPassLabel ]]
    -- upvalues: v17 (copy), l_SeasonFrame_0 (copy)
    local v66 = v17.GetCurrentSeason();
    l_SeasonFrame_0.Content.DragonThumbnail.Image = v66 and v66.SeasonImage or "";
end;
local function v68() --[[ Line: 121 ]] --[[ Name: purchasePremiumPass ]]
    -- upvalues: v17 (copy), v32 (copy), v14 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy)
    if v17.HasPlayerGotPass(v32.PlayerData, "Premium") then
        return;
    else
        v14.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
        return;
    end;
end;
local function v71(v69, v70) --[[ Line: 130 ]] --[[ Name: purchaseSkipFinalized ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_ProductId_1 (copy), v56 (ref)
    if v69 ~= l_LocalPlayer_0.UserId then
        return;
    elseif v70 ~= l_ProductId_1 then
        return;
    else
        v56 = tick();
        return;
    end;
end;
local function v74(v72) --[[ Line: 143 ]] --[[ Name: playPurchaseEffects ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), l_TweenCorrection_0 (copy), v15 (copy), v17 (copy), v32 (copy)
    if v72.ProductType == "PremiumDragonPass" then
        l_ReplicatedStorage_0.Assets.Audio.Seasonal.PremiumSound:Play();
        return;
    else
        if v72.ProductType == "SkipSeasonTier" then
            wait();
            l_TweenService_0:Create(l_TweenCorrection_0, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
                Brightness = 0.95
            }):Play();
            local l_SkipSound_0 = l_ReplicatedStorage_0.Assets.Audio.Seasonal.SkipSound;
            l_SkipSound_0.PitchShiftSoundEffect.Octave = v15.map(v17.GetTierFromPoints(v32.PlayerData), 1, 10, 0.55, 1);
            l_SkipSound_0:Play();
        end;
        return;
    end;
end;
local function v75() --[[ Line: 161 ]] --[[ Name: purchaseSkip ]]
    -- upvalues: v56 (ref), v18 (copy), v17 (copy), v32 (copy), l_RequiredPoints_0 (copy), v14 (copy), l_LocalPlayer_0 (copy), l_ProductId_1 (copy)
    if tick() - v56 < 5 then
        v18.Notify({
            Type = "SeasonPurchaseFast", 
            Preset = "Red", 
            Message = "You are trying to purchase this too quickly!"
        });
        return;
    elseif v17.GetTierFromPoints(v32.PlayerData) >= #l_RequiredPoints_0 then
        return;
    else
        v14.PromptPurchase(l_LocalPlayer_0, l_ProductId_1, "Product");
        return;
    end;
end;
local function v77() --[[ Line: 179 ]] --[[ Name: promptSeasonTierSkipTokenToken ]]
    -- upvalues: v19 (copy), v20 (copy), v75 (copy)
    v19.Prompt({
        Type = "YesNo", 
        Run = function() --[[ Line: 182 ]] --[[ Name: Run ]]
            -- upvalues: v20 (ref)
            v20.GetRemoteEvent("UseSeasonTierSkipTokenRemote"):FireServer();
            return true;
        end, 
        Cancel = function() --[[ Line: 186 ]] --[[ Name: Cancel ]]
            -- upvalues: v75 (ref)
            v75();
            return true;
        end, 
        Setup = function(v76) --[[ Line: 190 ]] --[[ Name: Setup ]]
            v76.DescriptionLabel.Text = "Use Season Tier Skip Token?";
            v76.Header.HeaderText.Text = "SKIP TOKEN";
            v76.Header.HeaderText.UpperLabel.Text = v76.Header.HeaderText.Text;
        end
    });
end;
local function _(v78) --[[ Line: 199 ]] --[[ Name: isTierClaimable ]]
    -- upvalues: l_Points_0 (copy), l_RequiredPoints_0 (copy)
    return l_Points_0.Value >= l_RequiredPoints_0[v78];
end;
local function _(v80, v81, v82) --[[ Line: 204 ]] --[[ Name: canClaimTier ]]
    -- upvalues: l_Challenge_0 (copy), l_Points_0 (copy), l_RequiredPoints_0 (copy), v17 (copy), v32 (copy)
    if l_Challenge_0[v81][v80].Value then
        return "AlreadyClaimed";
    elseif not (l_Points_0.Value >= l_RequiredPoints_0[v80]) then
        return "NotEnoughPoints";
    else
        local v83 = v17.CanClaimReward(v32, v82);
        if v83 ~= true then
            return v83;
        else
            return true;
        end;
    end;
end;
local function _(v85) --[[ Line: 221 ]] --[[ Name: isNextTier ]]
    -- upvalues: v17 (copy), v32 (copy)
    return v85 == v17.GetTierFromPoints(v32.PlayerData) + 1;
end;
local function _(v87) --[[ Line: 227 ]] --[[ Name: canShowAmountLabel ]]
    local v88 = false;
    if v87.Category ~= "Accessories" then
        v88 = false;
        if v87.Category ~= "PlotThemes" then
            v88 = v87.Category ~= "Cosmetics";
        end;
    end;
    return v88;
end;
local function v97(v90, v91, v92, v93) --[[ Line: 234 ]] --[[ Name: createViewportForTier ]]
    -- upvalues: v26 (copy)
    local v94 = nil;
    if v91.ItemType == "Dragons" then
        v94 = v26.CreateDragonViewport(v90.HoverUpLabel, {
            Species = v92, 
            Age = "Elder"
        });
        v94.AdornFrame.Size = UDim2.new(0.8, 0, 0.8, 0);
        v90.HoverUpLabel.AmountLabel.Visible = false;
        return v94;
    else
        v94 = v26.CreateItemImage(v90.HoverUpLabel, v91.Name, true);
        local l_AmountLabel_0 = v90.HoverUpLabel.AmountLabel;
        local v96 = false;
        if v91.Category ~= "Accessories" then
            v96 = false;
            if v91.Category ~= "PlotThemes" then
                v96 = v91.Category ~= "Cosmetics";
            end;
        end;
        l_AmountLabel_0.Visible = v96;
        v90.HoverUpLabel.AmountLabel.Text = "x" .. v93;
        return v94;
    end;
end;
local function v105(v98) --[[ Line: 255 ]] --[[ Name: scrollToTierCard ]]
    -- upvalues: v59 (ref), l_SeasonFrame_0 (copy), v13 (copy), l_TweenService_0 (copy)
    if v59 then
        repeat
            task.wait();
        until not v59;
    end;
    v59 = true;
    local l_ScrollingFrame_0 = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame;
    l_ScrollingFrame_0.ScrollingEnabled = false;
    local l_CanvasPosition_0 = l_ScrollingFrame_0.CanvasPosition;
    local v101 = Vector2.new(v98.AbsolutePosition.X - v98.Parent.AbsolutePosition.X, 0);
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = 0;
    local v103 = v13.new();
    v103:GiveTask(function() --[[ Line: 271 ]]
        -- upvalues: l_NumberValue_0 (copy), v59 (ref), l_ScrollingFrame_0 (copy)
        l_NumberValue_0:Destroy();
        v59 = false;
        l_ScrollingFrame_0.ScrollingEnabled = true;
    end);
    v103:GiveTask(l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 276 ]]
        -- upvalues: l_ScrollingFrame_0 (copy), l_CanvasPosition_0 (copy), v101 (copy), l_NumberValue_0 (copy)
        l_ScrollingFrame_0.CanvasPosition = l_CanvasPosition_0:Lerp(v101, l_NumberValue_0.Value);
    end));
    local v104 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.2), {
        Value = 1
    });
    v104.Completed:Connect(function() --[[ Line: 280 ]]
        -- upvalues: v103 (copy), v104 (ref)
        v103:Destroy();
        v104:Destroy();
        v104 = nil;
    end);
    v104:Play();
end;
local function v155(v106) --[[ Line: 289 ]] --[[ Name: createSeasonTier ]]
    -- upvalues: l_SeasonFrame_0 (copy), l_Challenge_0 (copy), v53 (ref), v10 (copy), v9 (copy), v17 (copy), v97 (copy), v50 (copy), v32 (copy), v14 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v77 (copy), v75 (copy), l_Points_0 (copy), l_RequiredPoints_0 (copy), v18 (copy), v55 (copy), v5 (copy), v7 (copy), v25 (copy), v8 (copy), v6 (copy), v21 (copy), l_Premium_0 (copy)
    local v107 = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track.Default:Clone();
    l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track.Default.Visible = false;
    v107.TierLabel.Label.Text = v106;
    for _, v109 in {
        v107.Standard, 
        v107.Premium
    } do
        local l_ImageColor3_0 = v109.ImageColor3;
        local v111 = v109.Name == "Premium";
        local v112 = l_Challenge_0[v109.Name][v106];
        local v113 = v53[v109.Name][tostring(v106)];
        if v113 then
            local v114 = v10.GetObjectNameFromData(v113);
            local v115 = v10.GetObjectFromName(v114);
            local v116 = v9.splice(v17.GetRewardAmountForItem(v113, v115));
            local v117 = nil;
            local v118 = {};
            local v119 = v97(v109, v115, v114, v116);
            v118[#v118 + 1] = v119;
            v50:GiveTask(v119);
            local v120 = v53[v109.Name .. "Compensation"];
            local v121 = v120 and v120[tostring(v106)];
            local l_Compensated_0 = v112:FindFirstChild("Compensated");
            do
                local l_v117_0 = v117;
                if v121 then
                    local v124 = v10.GetObjectNameFromData(v121);
                    local v125 = v10.GetObjectFromName(v124);
                    local v126 = v9.splice(v17.GetRewardAmountForItem(v121, v125));
                    local v127 = v97(v109, v125, v124, v126);
                    v118[#v118 + 1] = v127;
                    v50:GiveTask(v127);
                    local v128 = v10.GetItemOwnershipInfo(v115.ItemType);
                    local l_v128_0 = v128 --[[ copy: 24 -> 26 ]];
                    local l_v125_0 = v125 --[[ copy: 21 -> 27 ]];
                    local l_v127_0 = v127 --[[ copy: 23 -> 28 ]];
                    local l_v126_0 = v126 --[[ copy: 22 -> 29 ]];
                    local function v136() --[[ Line: 333 ]] --[[ Name: updateCompensationItem ]]
                        -- upvalues: v32 (ref), l_v128_0 (copy), v112 (copy), v114 (copy), l_Compensated_0 (copy), l_v117_0 (ref), l_v125_0 (copy), l_v127_0 (copy), v119 (copy), v115 (copy), v109 (copy), l_v126_0 (copy), v116 (copy)
                        if not v32.PlayerData then
                            return;
                        elseif not v32.PlayerData:FindFirstChild(l_v128_0.ItemFolder) then
                            return;
                        else
                            if not v112.Value and l_v128_0.Get(v32, v114) or v112.Value and l_Compensated_0.Value then
                                l_v117_0 = l_v125_0;
                                l_v127_0.Visible = true;
                                v119.Visible = false;
                            else
                                l_v117_0 = v115;
                                l_v127_0.Visible = false;
                                v119.Visible = true;
                            end;
                            local l_AmountLabel_1 = v109.HoverUpLabel.AmountLabel;
                            local l_l_v117_0_0 = l_v117_0;
                            local v135 = false;
                            if l_l_v117_0_0.Category ~= "Accessories" then
                                v135 = false;
                                if l_l_v117_0_0.Category ~= "PlotThemes" then
                                    v135 = l_l_v117_0_0.Category ~= "Cosmetics";
                                end;
                            end;
                            l_AmountLabel_1.Visible = v135;
                            v109.HoverUpLabel.AmountLabel.Text = "x" .. (l_v117_0 == l_v125_0 and l_v126_0 or v116);
                            return;
                        end;
                    end;
                    v50:GiveTask(v112:GetPropertyChangedSignal("Value"):Connect(v136));
                    v50:GiveTask(l_Compensated_0:GetPropertyChangedSignal("Value"):Connect(v136));
                    v50:GiveTask(v32.PlayerData[v128.ItemFolder].ChildRemoved:Connect(v136));
                    v50:GiveTask(v32.PlayerData[v128.ItemFolder].ChildAdded:Connect(v136));
                    v136();
                else
                    l_v117_0 = v115;
                end;
                local function v143() --[[ Line: 373 ]] --[[ Name: OnClick ]]
                    -- upvalues: v111 (copy), v17 (ref), v32 (ref), v14 (ref), l_LocalPlayer_0 (ref), l_ProductId_0 (ref), v106 (copy), v77 (ref), v75 (ref), v109 (copy), v115 (copy), l_Challenge_0 (ref), l_Points_0 (ref), l_RequiredPoints_0 (ref), v18 (ref), v55 (ref)
                    if v111 and not v17.HasPlayerGotPass(v32.PlayerData, "Premium") then
                        if v17.HasPlayerGotPass(v32.PlayerData, "Premium") then
                            return;
                        else
                            v14.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                            return;
                        end;
                    elseif v106 == v17.GetTierFromPoints(v32.PlayerData) + 1 then
                        local v137 = v32:_getCurrencyValue("SeasonTierSkipToken");
                        if v137 and v137.Value > 0 then
                            v77();
                            return;
                        else
                            v75();
                            return;
                        end;
                    else
                        local l_v106_0 = v106;
                        local l_Name_0 = v109.Name;
                        local l_v115_0 = v115;
                        local v141;
                        if l_Challenge_0[l_Name_0][l_v106_0].Value then
                            v141 = "AlreadyClaimed";
                        elseif not (l_Points_0.Value >= l_RequiredPoints_0[l_v106_0]) then
                            v141 = "NotEnoughPoints";
                        else
                            local v142 = v17.CanClaimReward(v32, l_v115_0);
                            v141 = v142 == true or v142;
                        end;
                        if v141 ~= true then
                            v18.Notify({
                                Type = "Mission" .. v141, 
                                Preset = "Red", 
                                Message = v17.GetIssueFromReason(v141, v115.ItemType)
                            });
                            return;
                        else
                            v55:InvokeServer(v109.Name, v106);
                            return;
                        end;
                    end;
                end;
                local v144 = v5.new(v109, {
                    HoverColor = not v111 and v7.DarkenColor(v7.DarkenColor(l_ImageColor3_0))
                });
                v50:GiveTask(v144);
                v5:RegisterClick(v109, v143);
                v25.AddToolTip(v144, {
                    Type = function() --[[ Line: 412 ]] --[[ Name: Type ]]
                        -- upvalues: l_Compensated_0 (copy), l_v117_0 (ref)
                        if l_Compensated_0 and l_Compensated_0.Value then
                            return "NameAndDescription";
                        elseif l_v117_0.ItemType == "ItemSet" then
                            return "ItemSet";
                        elseif l_v117_0.Category == "Potions" then
                            return "InventoryPotions";
                        elseif l_v117_0.Category == "Cosmetics" then
                            return "Inventory";
                        else
                            return "SingleName";
                        end;
                    end, 
                    SubType = function() --[[ Line: 425 ]] --[[ Name: SubType ]]
                        -- upvalues: l_v117_0 (ref)
                        return l_v117_0.Category;
                    end, 
                    Get = function() --[[ Line: 428 ]] --[[ Name: Get ]]
                        -- upvalues: l_Compensated_0 (copy), v8 (ref), l_v117_0 (ref), v115 (copy)
                        if l_Compensated_0 and l_Compensated_0.Value then
                            return v8.GetDisplayName(l_v117_0.Name, l_v117_0), "Because you already own " .. v8.GetDisplayName(v115.Name, v115);
                        else
                            return l_v117_0;
                        end;
                    end
                });
                v50:GiveTask(v6.new(v109.ClaimButton));
                v6:RegisterClick(v109.ClaimButton, v143);
                v50:GiveTask(v6.new(v109.SkipButton));
                v6:RegisterClick(v109.SkipButton, v143);
                local v145 = v111 and v109.BuyPassButton;
                if v145 then
                    v50:GiveTask(v6.new(v145));
                    v6:RegisterClick(v145, v143);
                end;
                local function v151(v146) --[[ Line: 456 ]] --[[ Name: setViewportColor ]]
                    -- upvalues: v112 (copy), v118 (copy)
                    if v112.Value or v146 then
                        for _, v148 in pairs(v118) do
                            v148.ImageColor3 = Color3.fromRGB(255, 255, 255);
                        end;
                        return;
                    else
                        for _, v150 in pairs(v118) do
                            v150.ImageColor3 = Color3.fromRGB(0, 0, 0);
                        end;
                        return;
                    end;
                end;
                v5:RegisterHover(v109, function() --[[ Line: 467 ]]
                    -- upvalues: v151 (copy)
                    v151(true);
                end);
                v5:RegisterLeave(v109, function() --[[ Line: 470 ]]
                    -- upvalues: v151 (copy)
                    v151(false);
                end);
                v50:GiveTask(v112:GetPropertyChangedSignal("Value"):Connect(v151));
                v151();
                local function v154() --[[ Line: 477 ]] --[[ Name: setPromptLabel ]]
                    -- upvalues: v145 (copy), v112 (copy), v109 (copy), v21 (ref), l_ImageColor3_0 (copy), v106 (copy), l_Points_0 (ref), l_RequiredPoints_0 (ref), v111 (copy), v17 (ref), v32 (ref), v7 (ref), v5 (ref)
                    if v145 then
                        v145.Visible = false;
                    end;
                    if v112.Value then
                        v109.LockedLabel.Visible = false;
                        v109.ClaimedLabel.Visible = true;
                        v109.HoverUpLabel.RaysLabel.Visible = false;
                        v21.RemoveElement(v109.HoverUpLabel.RaysLabel);
                        v109.ClaimButton.Visible = false;
                        v109.SkipButton.Visible = false;
                        v109.ImageColor3 = l_ImageColor3_0;
                    else
                        local l_v106_1 = v106;
                        if l_Points_0.Value >= l_RequiredPoints_0[l_v106_1] then
                            if v111 then
                                v109.LockedLabel.Visible = not v17.HasPlayerGotPass(v32.PlayerData, "Premium");
                            else
                                v109.LockedLabel.Visible = false;
                            end;
                            v109.ClaimedLabel.Visible = false;
                            v109.ImageColor3 = l_ImageColor3_0;
                            local v153 = v17.GetTierFromPoints(v32.PlayerData) == v106;
                            v109.HoverUpLabel.RaysLabel.Visible = v153;
                            if v153 and v109.HoverUpLabel.RaysLabel.Visible then
                                v21.AddElement(v109.HoverUpLabel.RaysLabel, {
                                    RotationSpeed = 15
                                });
                            else
                                v21.RemoveElement(v109.HoverUpLabel.RaysLabel);
                            end;
                            v109.ClaimButton.Visible = true;
                            v109.SkipButton.Visible = false;
                        else
                            v109.LockedLabel.Visible = v111 and not v17.HasPlayerGotPass(v32.PlayerData, "Premium");
                            v109.ClaimedLabel.Visible = false;
                            v109.HoverUpLabel.RaysLabel.Visible = false;
                            v21.RemoveElement(v109.HoverUpLabel.RaysLabel);
                            v109.ClaimButton.Visible = false;
                            if v111 then
                                v109.ImageColor3 = not v17.HasPlayerGotPass(v32.PlayerData, "Premium") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(170, 170, 170);
                            else
                                v109.ImageColor3 = v7.DarkenColor(l_ImageColor3_0);
                            end;
                            if v145 and not v17.HasPlayerGotPass(v32.PlayerData, "Premium") then
                                v145.Visible = v106 == v17.GetTierFromPoints(v32.PlayerData) + 1;
                                v109.SkipButton.Visible = false;
                            else
                                v109.SkipButton.Visible = v106 == v17.GetTierFromPoints(v32.PlayerData) + 1;
                            end;
                        end;
                    end;
                    v5.OriginalColor = v109.ImageColor3;
                end;
                v50:GiveTask(v112:GetPropertyChangedSignal("Value"):Connect(v154));
                v50:GiveTask(l_Premium_0:GetPropertyChangedSignal("Value"):Connect(v154));
                v50:GiveTask(l_Points_0:GetPropertyChangedSignal("Value"):Connect(v154));
                v154();
            end;
        else
            v109.Visible = false;
        end;
    end;
    v107.LayoutOrder = v106;
    v107.Visible = true;
    v107.Name = v106;
    v107.Parent = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track;
    v50:GiveTask(v107);
end;
local function v157() --[[ Line: 564 ]] --[[ Name: setSeasonTiers ]]
    -- upvalues: v54 (ref), v50 (copy), v51 (copy), v53 (ref), v17 (copy), l_RequiredPoints_0 (copy), v155 (copy)
    if v54 then
        repeat
            task.wait();
        until not v54;
    end;
    v54 = true;
    v50:DoCleaning();
    v51:DoCleaning();
    v53 = v17.GetRewardsInMission("Season");
    if not v53 then
        return;
    else
        for v156 = 1, #l_RequiredPoints_0 do
            v155(v156);
        end;
        v54 = false;
        return;
    end;
end;
local function v169() --[[ Line: 591 ]] --[[ Name: setProgressBarLabel ]]
    -- upvalues: v17 (copy), v32 (copy), l_RequiredPoints_0 (copy), l_SeasonFrame_0 (copy), v9 (copy), l_Points_0 (copy)
    local v158 = v17.GetTierFromPoints(v32.PlayerData);
    local l_Value_0 = v32.PlayerData.Missions.Challenge.Points.Value;
    local v160 = l_RequiredPoints_0[math.min(#l_RequiredPoints_0, v158 + 1)];
    local v161 = l_RequiredPoints_0[v158] or 0;
    local l_BarLabel_0 = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.ProgressLabel.BarLabel;
    local l_MoverLabel_0 = l_BarLabel_0.MoverLabel;
    local l_Default_0 = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track.Default;
    local v165 = v160 - v161;
    local v166 = math.max(0, v160 - l_Value_0) / v165;
    if v166 ~= v166 then
        v166 = 0;
    end;
    local l_X_0 = l_Default_0.AbsoluteSize.X;
    local v168 = (l_X_0 * (v158 - 1) + l_X_0 / 2 + l_X_0 * (1 - v166)) / l_BarLabel_0.AbsoluteSize.X;
    l_MoverLabel_0.Size = UDim2.fromScale(v168, 1);
    l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.ProgressLabel.Front.PointsLabel.Text = v9.splice((math.min(l_Points_0.Value, v160))) .. "/" .. v9.splice(v160);
end;
local function v171() --[[ Line: 622 ]] --[[ Name: setSeasonWaitingFrame ]]
    -- upvalues: v17 (copy), v23 (copy), l_SeasonFrame_0 (copy), l_Season_0 (copy)
    local v170 = v17.GetCurrentSeason();
    if v170 then
        v23.OpenTab(l_SeasonFrame_0);
        l_SeasonFrame_0.Content.SeasonHeaderText.Text = "Dragon Season " .. v170.Index;
        return;
    else
        v23.OpenTab(l_Season_0.WaitingFrame);
        if v17.GetNextSeason() then
            l_Season_0.WaitingFrame.NoNextSeasonLabel.Visible = false;
            l_Season_0.WaitingFrame.NextSeasonTimeLabel.Visible = true;
        else
            l_Season_0.WaitingFrame.NoNextSeasonLabel.Visible = true;
        end;
        l_Season_0.WaitingFrame.NextSeasonLabel.Visible = not l_Season_0.WaitingFrame.NoNextSeasonLabel.Visible;
        l_Season_0.WaitingFrame.NextSeasonTimeLabel.Visible = l_Season_0.WaitingFrame.NextSeasonLabel.Visible;
        return;
    end;
end;
local function v173() --[[ Line: 645 ]] --[[ Name: setTimeLabel ]]
    -- upvalues: v24 (copy), l_SeasonEnd_0 (copy), l_SeasonFrame_0 (copy), l_Season_0 (copy), l_ContainerFrame_0 (copy)
    local v172 = v24.FormatString(l_SeasonEnd_0.Value - v24.Get());
    l_SeasonFrame_0.Content.RefreshTimer.RefreshTimerLabel.Text = v172;
    l_Season_0.WaitingFrame.NextSeasonTimeLabel.Text = v172;
    l_ContainerFrame_0.TabButtons.Buttons.Season.UpperLabel.RefreshTimerLabel.Text = v172;
end;
local function _(v174) --[[ Line: 653 ]] --[[ Name: setButtonTimeLabel ]]
    -- upvalues: v24 (copy), l_SeasonEnd_0 (copy)
    v174.InfoFrame.TimeLabel.Text = v24.FormatDay(l_SeasonEnd_0.Value - v24.Get());
end;
local function v178() --[[ Line: 658 ]] --[[ Name: updateMissionTabButtonsState ]]
    -- upvalues: l_Season_0 (copy), l_TweenService_0 (copy)
    l_Season_0.MissionTabButtons.Visible = l_Season_0.DailyMissions.Visible or l_Season_0.WeeklyMissions.Visible;
    local v176 = l_Season_0.DailyMissions.Visible and UDim2.fromScale(1.3, 1.3) or UDim2.fromScale(1, 1);
    local v177 = l_Season_0.WeeklyMissions.Visible and UDim2.fromScale(1.3, 1.3) or UDim2.fromScale(1, 1);
    l_TweenService_0:Create(l_Season_0.MissionTabButtons.Dailies, TweenInfo.new(0.15), {
        Size = v176
    }):Play();
    l_TweenService_0:Create(l_Season_0.MissionTabButtons.Weeklys, TweenInfo.new(0.15), {
        Size = v177
    }):Play();
end;
local function v185() --[[ Line: 668 ]] --[[ Name: updateMissionProgress ]]
    -- upvalues: v60 (copy), l_SeasonFrame_0 (copy), l_ContainerFrame_0 (copy)
    local v179 = 0;
    local v180 = 0;
    local v181 = 0;
    for _, v183 in v60 do
        if not v183:_isTooDifficult() and v183.MissionFrame.Visible then
            v179 = v179 + 1;
            if v183.CompletedValue.Value and not v183.ClaimedValue.Value then
                v181 = v181 + 1;
            end;
            if v183.CompletedValue.Value then
                v180 = v180 + 1;
            end;
        end;
    end;
    l_SeasonFrame_0.Content.MissionProgress.ProgressLabel.Text = string.format("%s/%s", v180, v179);
    local v184 = v180 / v179;
    l_SeasonFrame_0.Content.MissionProgress.ClippingFrame.Position = UDim2.fromScale(0, 1 - v184);
    l_SeasonFrame_0.Content.MissionProgress.ClippingFrame.BarFill.Position = UDim2.fromScale(0, -(1 - v184));
    l_SeasonFrame_0.Content.MissionsButton.UpperLabel.NotificationLabel.Visible = v181 > 0;
    l_SeasonFrame_0.Content.MissionsButton.UpperLabel.NotificationLabel.AmountLabel.Text = v181;
    l_ContainerFrame_0.TabButtons.Buttons.Season.UpperLabel.NotificationLabel.Visible = v181 > 0;
    l_ContainerFrame_0.TabButtons.Buttons.Season.UpperLabel.NotificationLabel.AmountLabel.Text = v181;
end;
local function v194(v186, v187, v188) --[[ Line: 706 ]] --[[ Name: createMissionFramesFromFolder ]]
    -- upvalues: v16 (copy), v60 (copy), v58 (copy), v32 (copy), v185 (copy)
    for _, v190 in pairs(v186:GetChildren()) do
        for _, v192 in pairs(v190:GetChildren()) do
            local v193 = v16.new(v192, v187.ScrollFrame, v188);
            v60[v192] = v193;
            v58:GiveTask(v32.PlayerData.Missions.Difficulty:GetPropertyChangedSignal("Value"):Connect(v185));
            v58:GiveTask(v193.MissionFrame:GetPropertyChangedSignal("Visible"):Connect(v185));
            v58:GiveTask(v193.ClaimedValue:GetPropertyChangedSignal("Value"):Connect(v185));
            v58:GiveTask(v193.CompletedValue:GetPropertyChangedSignal("Value"):Connect(v185));
            v58:GiveTask(function() --[[ Line: 723 ]]
                -- upvalues: v60 (ref), v192 (copy), v193 (copy), v185 (ref)
                v60[v192] = nil;
                v193:Destroy();
                v185();
            end);
        end;
    end;
    v185();
end;
local function _(v195, v196) --[[ Line: 734 ]] --[[ Name: setRefreshLabel ]]
    -- upvalues: v24 (copy)
    v195.Text = "Refresh in " .. v24.FormatString(v196:GetTime());
end;
local function _(v198) --[[ Line: 738 ]] --[[ Name: updateCanvasSize ]]
    v198.CanvasSize = UDim2.fromOffset(0, v198.UIListLayout.AbsoluteContentSize.Y);
end;
local function _(v200) --[[ Line: 741 ]] --[[ Name: manageScrollingFrame ]]
    v200.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 742 ]]
        -- upvalues: v200 (copy)
        local l_v200_0 = v200;
        l_v200_0.CanvasSize = UDim2.fromOffset(0, l_v200_0.UIListLayout.AbsoluteContentSize.Y);
    end);
    v200.CanvasSize = UDim2.fromOffset(0, v200.UIListLayout.AbsoluteContentSize.Y);
end;
local v221 = {
    DailyMissions = function(v203) --[[ Line: 749 ]] --[[ Name: DailyMissions ]]
        -- upvalues: v23 (copy), v17 (copy), v58 (copy), v24 (copy), v194 (copy), l_Missions_0 (copy)
        local v204 = v23.getTabFromInstance(v203);
        if not v204.Opened then
            v204.Opened = true;
            local l_ScrollingFrame_1 = v203.ScrollFrame.ScrollingFrame;
            local l_l_ScrollingFrame_1_0 = l_ScrollingFrame_1 --[[ copy: 2 -> 4 ]];
            l_ScrollingFrame_1.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 742 ]]
                -- upvalues: l_l_ScrollingFrame_1_0 (copy)
                local l_l_l_ScrollingFrame_1_0_0 = l_l_ScrollingFrame_1_0;
                l_l_l_ScrollingFrame_1_0_0.CanvasSize = UDim2.fromOffset(0, l_l_l_ScrollingFrame_1_0_0.UIListLayout.AbsoluteContentSize.Y);
            end);
            l_ScrollingFrame_1.CanvasSize = UDim2.fromOffset(0, l_ScrollingFrame_1.UIListLayout.AbsoluteContentSize.Y);
        end;
        if not v204.ContentsLoaded then
            v204.ContentsLoaded = true;
            local l_DailyTimer_0 = v17.DailyTimer;
            local l_RefreshTimerLabel_0 = v203.RefreshTimerLabel;
            v58:GiveTask(l_DailyTimer_0.TimeChanged:Connect(function() --[[ Line: 763 ]]
                -- upvalues: l_RefreshTimerLabel_0 (copy), l_DailyTimer_0 (copy), v24 (ref)
                local l_l_RefreshTimerLabel_0_0 = l_RefreshTimerLabel_0;
                local l_l_DailyTimer_0_0 = l_DailyTimer_0;
                l_l_RefreshTimerLabel_0_0.Text = "Refresh in " .. v24.FormatString(l_l_DailyTimer_0_0:GetTime());
            end));
            l_RefreshTimerLabel_0.Text = "Refresh in " .. v24.FormatString(l_DailyTimer_0:GetTime());
            v194(l_Missions_0.Daily, v203, "Daily");
        end;
    end, 
    WeeklyMissions = function(v212) --[[ Line: 772 ]] --[[ Name: WeeklyMissions ]]
        -- upvalues: v23 (copy), v17 (copy), v58 (copy), v24 (copy), v194 (copy), l_Missions_0 (copy)
        local v213 = v23.getTabFromInstance(v212);
        if not v213.Opened then
            v213.Opened = true;
            local l_ScrollingFrame_2 = v212.ScrollFrame.ScrollingFrame;
            local l_l_ScrollingFrame_2_0 = l_ScrollingFrame_2 --[[ copy: 2 -> 4 ]];
            l_ScrollingFrame_2.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() --[[ Line: 742 ]]
                -- upvalues: l_l_ScrollingFrame_2_0 (copy)
                local l_l_l_ScrollingFrame_2_0_0 = l_l_ScrollingFrame_2_0;
                l_l_l_ScrollingFrame_2_0_0.CanvasSize = UDim2.fromOffset(0, l_l_l_ScrollingFrame_2_0_0.UIListLayout.AbsoluteContentSize.Y);
            end);
            l_ScrollingFrame_2.CanvasSize = UDim2.fromOffset(0, l_ScrollingFrame_2.UIListLayout.AbsoluteContentSize.Y);
        end;
        if not v213.ContentsLoaded then
            v213.ContentsLoaded = true;
            local l_WeeklyTimer_0 = v17.WeeklyTimer;
            local l_RefreshTimerLabel_1 = v212.RefreshTimerLabel;
            v58:GiveTask(l_WeeklyTimer_0.TimeChanged:Connect(function() --[[ Line: 788 ]]
                -- upvalues: l_RefreshTimerLabel_1 (copy), l_WeeklyTimer_0 (copy), v24 (ref)
                local l_l_RefreshTimerLabel_1_0 = l_RefreshTimerLabel_1;
                local l_l_WeeklyTimer_0_0 = l_WeeklyTimer_0;
                l_l_RefreshTimerLabel_1_0.Text = "Refresh in " .. v24.FormatString(l_l_WeeklyTimer_0_0:GetTime());
            end));
            l_RefreshTimerLabel_1.Text = "Refresh in " .. v24.FormatString(l_WeeklyTimer_0:GetTime());
            v194(l_Missions_0.Weekly, v212, "Weekly");
        end;
    end
};
local function _(v222) --[[ Line: 799 ]] --[[ Name: RunTabHandlers ]]
    -- upvalues: v221 (copy)
    if not v221[v222.Name] then
        return;
    else
        v221[v222.Name](v222);
        return;
    end;
end;
local function v229(v224) --[[ Line: 807 ]] --[[ Name: openMissionsTabIfNeeded ]]
    -- upvalues: v60 (copy), v23 (copy), l_Season_0 (copy)
    local v225 = false;
    local v226 = false;
    for _, v228 in v60 do
        if v228.CompletedValue.Value and not v228.ClaimedValue.Value then
            if v228.MissionType == "Weekly" then
                v226 = true;
            elseif v228.MissionType == "Daily" then
                v225 = true;
            end;
        end;
    end;
    if v225 or v224 then
        v23.OpenTab(l_Season_0.DailyMissions);
        return;
    else
        if v226 then
            v23.OpenTab(l_Season_0.WeeklyMissions);
        end;
        return;
    end;
end;
v0.OnFirstOpened = function() --[[ Line: 831 ]] --[[ Name: OnFirstOpened ]]
    -- upvalues: v61 (ref), v6 (copy), l_BuyButton_0 (copy), v68 (copy), l_Premium_0 (copy), v65 (copy), v23 (copy), l_Season_0 (copy), v221 (copy), v178 (copy), l_SeasonFrame_0 (copy), l_MissionsButton_0 (copy), v5 (copy), v11 (copy), l_ContainerFrame_0 (copy), v0 (copy), v229 (copy)
    if v61 then
        return;
    else
        v61 = true;
        v6.new(l_BuyButton_0);
        v6:RegisterClick(l_BuyButton_0, v68);
        l_Premium_0:GetPropertyChangedSignal("Value"):Connect(v65);
        v65();
        v23.AddTab(l_Season_0.SeasonFrame, {
            ParentFrame = l_Season_0
        });
        v23.AddTab(l_Season_0.WaitingFrame, {
            ParentFrame = l_Season_0
        });
        v23.AddTab(l_Season_0.DailyMissions, {
            ParentFrame = l_Season_0
        });
        v23.AddTab(l_Season_0.WeeklyMissions, {
            ParentFrame = l_Season_0
        });
        for _, v231 in ipairs({
            l_Season_0.DailyMissions, 
            l_Season_0.WeeklyMissions
        }) do
            if v221[v231.Name] then
                v221[v231.Name](v231);
            end;
            v23.AddStateCallback(v231, "OnOpen", function() --[[ Line: 858 ]]
                -- upvalues: v231 (copy), v221 (ref), v178 (ref)
                local l_v231_0 = v231;
                if v221[l_v231_0.Name] then
                    v221[l_v231_0.Name](l_v231_0);
                end;
                v178();
            end);
            v23.AddStateCallback(v231, "OnClose", function() --[[ Line: 862 ]]
                -- upvalues: v178 (ref)
                v178();
            end);
            v6.new(v231.BackButton);
            v6:RegisterClick(v231.BackButton, function() --[[ Line: 867 ]]
                -- upvalues: v23 (ref), l_SeasonFrame_0 (ref)
                v23.OpenTab(l_SeasonFrame_0);
            end);
        end;
        v178();
        v6.new(l_MissionsButton_0);
        v6:RegisterClick(l_MissionsButton_0, function() --[[ Line: 875 ]]
            -- upvalues: v23 (ref), l_Season_0 (ref)
            v23.OpenTab(l_Season_0.DailyMissions);
        end);
        v5.new(l_Season_0.MissionTabButtons.Dailies);
        v5:RegisterClick(l_Season_0.MissionTabButtons.Dailies, function() --[[ Line: 880 ]]
            -- upvalues: v23 (ref), l_Season_0 (ref)
            v23.OpenTab(l_Season_0.DailyMissions);
        end);
        v5.new(l_Season_0.MissionTabButtons.Weeklys);
        v5:RegisterClick(l_Season_0.MissionTabButtons.Weeklys, function() --[[ Line: 885 ]]
            -- upvalues: v23 (ref), l_Season_0 (ref)
            v23.OpenTab(l_Season_0.WeeklyMissions);
        end);
        v11.AddStateCallback(l_ContainerFrame_0, "OnOpen", function() --[[ Line: 889 ]]
            -- upvalues: v65 (ref), v0 (ref)
            v65();
            v0.FrameOpened();
        end);
        v11.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 894 ]]
            -- upvalues: v65 (ref)
            v65();
        end);
        v23.AddStateCallback(l_Season_0, "OnOpen", function() --[[ Line: 900 ]]
            -- upvalues: v65 (ref), v229 (ref)
            v65();
            v229();
        end);
        v23.AddStateCallback(l_Season_0, "OnClose", v65);
        return;
    end;
end;
v0.LoadContents = function() --[[ Line: 908 ]] --[[ Name: LoadContents ]]
    -- upvalues: v49 (copy), l_Points_0 (copy), v169 (copy), l_Season_1 (copy), v157 (copy), v17 (copy), l_SeasonEnd_0 (copy), v171 (copy), v67 (copy), l_SeasonFrame_0 (copy)
    v49:GiveTask(l_Points_0:GetPropertyChangedSignal("Value"):Connect(v169));
    v169();
    v49:GiveTask(l_Season_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 912 ]]
        -- upvalues: v157 (ref)
        v157();
    end));
    v49:GiveTask(v17.GetRewardsCycledSignal("Season"):Connect(function() --[[ Line: 915 ]]
        -- upvalues: v157 (ref)
        v157();
    end));
    v157();
    v49:GiveTask(l_SeasonEnd_0:GetPropertyChangedSignal("Value"):Connect(v171));
    v49:GiveTask(l_Season_1:GetPropertyChangedSignal("Value"):Connect(v171));
    v49:GiveTask(l_Season_1:GetPropertyChangedSignal("Value"):Connect(v67));
    local v233 = v17.GetCurrentSeason();
    l_SeasonFrame_0.Content.DragonThumbnail.Image = v233 and v233.SeasonImage or "";
end;
v0.FrameOpened = function(v234) --[[ Line: 928 ]] --[[ Name: FrameOpened ]]
    -- upvalues: v16 (copy), v171 (copy), v17 (copy), v32 (copy), l_SeasonFrame_0 (copy), v105 (copy), v229 (copy)
    v16.CloseDiscardPrompt();
    v171();
    local v235 = v17.GetTierFromPoints(v32.PlayerData);
    local l_FirstChild_0 = l_SeasonFrame_0.ScrollingFrameContainer.ScrollingFrame.Track:FindFirstChild(v235 == 0 and "Intro" or v235);
    if l_FirstChild_0 then
        task.spawn(v105, l_FirstChild_0);
    end;
    v229(v234);
end;
v0.CleanupSeason = function() --[[ Line: 945 ]] --[[ Name: CleanupSeason ]]
    -- upvalues: v49 (copy), v51 (copy)
    v49:DoCleaning();
    v51:DoCleaning();
end;
l_MarketplaceService_0.PromptProductPurchaseFinished:Connect(v71);
v14.OnProductPurchased:Connect(v74);
v49:GiveTask(v24.AttachToTime(v173));
v49:GiveTask(l_SeasonEnd_0:GetPropertyChangedSignal("Value"):Connect(v173));
local v237 = v24.FormatString(l_SeasonEnd_0.Value - v24.Get());
l_SeasonFrame_0.Content.RefreshTimer.RefreshTimerLabel.Text = v237;
l_Season_0.WaitingFrame.NextSeasonTimeLabel.Text = v237;
l_ContainerFrame_0.TabButtons.Buttons.Season.UpperLabel.RefreshTimerLabel.Text = v237;
v185();
for _, v239 in {
    l_SideFrame_0, 
    l_CenterFrame_0
} do
    local l_v239_FirstChild_0 = v239:FindFirstChild("SeasonButton", true);
    v12.CreateDropShadowLabel(l_v239_FirstChild_0.InfoFrame.TimeLabel);
    v24.AttachToTime(function() --[[ Line: 964 ]]
        -- upvalues: l_v239_FirstChild_0 (copy), v24 (copy), l_SeasonEnd_0 (copy)
        l_v239_FirstChild_0.InfoFrame.TimeLabel.Text = v24.FormatDay(l_SeasonEnd_0.Value - v24.Get());
    end);
    l_SeasonEnd_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 967 ]]
        -- upvalues: l_v239_FirstChild_0 (copy), v24 (copy), l_SeasonEnd_0 (copy)
        l_v239_FirstChild_0.InfoFrame.TimeLabel.Text = v24.FormatDay(l_SeasonEnd_0.Value - v24.Get());
    end);
    l_v239_FirstChild_0.InfoFrame.TimeLabel.Text = v24.FormatDay(l_SeasonEnd_0.Value - v24.Get());
end;
v169();
return v0;