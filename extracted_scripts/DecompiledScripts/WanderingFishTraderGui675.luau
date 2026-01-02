local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local v4 = v3.GetWorkspaceInteraction("FishTrader", 0);
if not v4 then
    return {};
else
    local v5 = l_Sonar_0("Button");
    local v6 = l_Sonar_0("Button3D");
    local v7 = l_Sonar_0("DisplayUtils");
    local v8 = l_Sonar_0("DragonControlsClient");
    local v9 = l_Sonar_0("FormatNumber");
    local v10 = l_Sonar_0("GuiManager");
    local v11 = l_Sonar_0("GuiUtils");
    local v12 = l_Sonar_0("InteractMenu");
    local v13 = l_Sonar_0("Maid");
    local v14 = l_Sonar_0("NotificationsClient");
    local v15 = l_Sonar_0("RemoteUtils");
    local v16 = l_Sonar_0("TimeUtils");
    local v17 = l_Sonar_0("ViewportUtils");
    local v18 = l_Sonar_0("WanderingFishTraderService");
    local v19 = l_Sonar_0("WorldService");
    local v20 = l_Sonar_0("Constants");
    local v21 = v19.GetWorldName();
    local l_MinimumDistance_0 = v12.MinimumDistance;
    local l_MaxSellAmounts_0 = v18.MaxSellAmounts;
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v25 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("WanderingFishTraderGui"):WaitForChild("ContainerFrame");
    local l_SellButton_0 = l_ContainerFrame_0:WaitForChild("SellButton");
    local l_InputTextBox_0 = l_ContainerFrame_0:WaitForChild("InputTextBox");
    local l_WanderingFishTrader_0 = l_ReplicatedStorage_0:WaitForChild("Storage"):WaitForChild("WanderingFishTrader");
    local v30 = {};
    local v31 = nil;
    local l_TraderTimer_0 = v18.TraderTimer;
    local v33 = nil;
    local v34 = nil;
    local v35 = v13.new();
    local v36 = nil;
    local v37 = nil;
    local v38 = 0;
    local v39 = v15.GetRemoteEvent("SellWanderingFishTraderRemote");
    local v40 = v18.GetFishForWorld(v21);
    local function v41() --[[ Line: 72 ]] --[[ Name: setTimeLabel ]]
        -- upvalues: l_ContainerFrame_0 (copy), v16 (copy), l_TraderTimer_0 (copy)
        l_ContainerFrame_0.TimerLabel.Text = v16.FormatString(l_TraderTimer_0:GetTime());
    end;
    local function v42() --[[ Line: 77 ]] --[[ Name: setSellButton ]]
        -- upvalues: v33 (ref), v38 (ref), l_SellButton_0 (copy), v20 (copy)
        if v33.Value <= 0 or v38 <= 0 then
            l_SellButton_0.Image = v20.GreyButtonImage;
            l_SellButton_0.ImageColor3 = v20.GreyButtonColor;
            l_SellButton_0.UpperLabel.Image = v20.GreyButtonUpperImage;
            l_SellButton_0.UpperLabel.ImageColor3 = v20.GreyButtonUpperColor;
            l_SellButton_0.UpperLabel.TextLabel.TextColor3 = v20.GreyButtonColor;
            l_SellButton_0:SetAttribute(v20.SelectedAttribute, true);
            return;
        else
            l_SellButton_0.Image = "rbxassetid://15160590069";
            l_SellButton_0.ImageColor3 = Color3.fromRGB(150, 54, 0);
            l_SellButton_0.UpperLabel.Image = "rbxassetid://15108957403";
            l_SellButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(255, 190, 33);
            l_SellButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(150, 54, 0);
            l_SellButton_0:SetAttribute(v20.SelectedAttribute, false);
            return;
        end;
    end;
    local function v47(v43, v44) --[[ Line: 96 ]] --[[ Name: setAmountToSell ]]
        -- upvalues: v18 (copy), v25 (copy), v33 (ref), v36 (ref), v38 (ref), v42 (copy), l_InputTextBox_0 (copy), v20 (copy), v9 (copy)
        if v43 and #tostring(v43) > 0 then
            local v45, v46 = v18.GetSellAmount(v25, v33, v36, v43);
            v43 = v45;
            v38 = v43;
            v42();
            l_InputTextBox_0.TextColor3 = (not (v33.Value > v43) or v46 <= v43) and v20.AmountErrorColor or v20.AmountCorrectColor;
            if v44 then
                v43 = v9.splice(v43);
            end;
            l_InputTextBox_0.Text = v43;
        else
            v38 = 0;
        end;
        v42();
    end;
    local function v48() --[[ Line: 122 ]] --[[ Name: setAmountOwned ]]
        -- upvalues: l_ContainerFrame_0 (copy), v9 (copy), v33 (ref), v42 (copy), l_InputTextBox_0 (copy), v47 (copy), v38 (ref)
        l_ContainerFrame_0.AmountOwnedLabel.Text = v9.splice(v33.Value);
        v42();
        if v33.Value <= 0 then
            l_InputTextBox_0.Text = "";
            v47(l_InputTextBox_0.Text);
            return;
        elseif v38 == 0 then
            l_InputTextBox_0.Text = "";
            return;
        else
            v47(v38, not l_InputTextBox_0:IsFocused());
            return;
        end;
    end;
    local function _() --[[ Line: 139 ]] --[[ Name: setRemainingLabel ]]
        -- upvalues: l_MaxSellAmounts_0 (copy), v36 (ref), v34 (ref), l_ContainerFrame_0 (copy), v9 (copy), v20 (copy)
        local v49 = l_MaxSellAmounts_0[v36];
        local v50 = math.clamp(v49 - v34.Value, 0, v49);
        l_ContainerFrame_0.AmountRemainingLabel.Text = v9.splice(v50);
        l_ContainerFrame_0.AmountRemainingLabel.TextColor3 = v50 <= 0 and v20.AmountErrorColor or v20.AmountCorrectColor;
    end;
    local function v59(v52) --[[ Line: 149 ]] --[[ Name: selectItem ]]
        -- upvalues: v35 (copy), v36 (ref), v37 (ref), v18 (copy), v3 (copy), l_ContainerFrame_0 (copy), v7 (copy), v17 (copy), v33 (ref), v25 (copy), v34 (ref), l_MaxSellAmounts_0 (copy), v9 (copy), v20 (copy), v48 (copy), v47 (copy)
        v35:DoCleaning();
        v36 = v52;
        v37 = v18.GetFishFromIndex(v52);
        local v53 = v3.GetItemFromCategory(v37.Name, "Food");
        l_ContainerFrame_0.ItemNameLabel.Text = v7.GetDisplayName(v53.Name, v53);
        local v54 = v17.CreateItemImage(l_ContainerFrame_0.ItemLabel, v53.Name, true);
        v54.Size = UDim2.new(0.9, 0, 0.9, 0);
        v54.Position = UDim2.new(0.5, 0, 0.55, 0);
        v35:GiveTask(v54);
        v33 = v25:_getItemIntValue(v53.Name);
        v34 = v18.GetSoldValue(v25, v52);
        v35:GiveTask(v34:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 166 ]]
            -- upvalues: l_MaxSellAmounts_0 (ref), v36 (ref), v34 (ref), l_ContainerFrame_0 (ref), v9 (ref), v20 (ref), v48 (ref)
            local v55 = l_MaxSellAmounts_0[v36];
            local v56 = math.clamp(v55 - v34.Value, 0, v55);
            l_ContainerFrame_0.AmountRemainingLabel.Text = v9.splice(v56);
            l_ContainerFrame_0.AmountRemainingLabel.TextColor3 = v56 <= 0 and v20.AmountErrorColor or v20.AmountCorrectColor;
            v48();
        end));
        local v57 = l_MaxSellAmounts_0[v36];
        local v58 = math.clamp(v57 - v34.Value, 0, v57);
        l_ContainerFrame_0.AmountRemainingLabel.Text = v9.splice(v58);
        l_ContainerFrame_0.AmountRemainingLabel.TextColor3 = v58 <= 0 and v20.AmountErrorColor or v20.AmountCorrectColor;
        v35:GiveTask(v33:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 173 ]]
            -- upvalues: v48 (ref)
            v48();
        end));
        v48();
        l_ContainerFrame_0.CoinLabel.AmountLabel.Text = v37.Sell;
        v47();
    end;
    local function _() --[[ Line: 183 ]] --[[ Name: getSpawnPosition ]]
        -- upvalues: v30 (copy), v18 (copy)
        return v30[Random.new(v18.TraderTimer.CurrentSeed):NextInteger(1, #v30)].Value;
    end;
    local function v64(v61) --[[ Line: 189 ]] --[[ Name: emitFogParticles ]]
        for _, v63 in pairs(v61:GetDescendants()) do
            if v63:IsA("ParticleEmitter") then
                v63:Emit(v63:GetAttribute("Emit"));
            end;
        end;
    end;
    local function v78() --[[ Line: 199 ]] --[[ Name: setTraderInWorld ]]
        -- upvalues: v18 (copy), v21 (copy), v30 (copy), l_WanderingFishTrader_0 (copy), v13 (copy), v31 (ref), v64 (copy), v4 (copy), v12 (copy), v10 (copy), l_ContainerFrame_0 (copy), v8 (copy), l_MinimumDistance_0 (copy), v3 (copy)
        if v18.WorldName == v21 then
            local l_Value_0 = v30[Random.new(v18.TraderTimer.CurrentSeed):NextInteger(1, #v30)].Value;
            local v66 = l_WanderingFishTrader_0.TraderModel:Clone();
            v66.InteractionGui.Enabled = true;
            local v67 = v13.new();
            v31 = {
                Position = l_Value_0, 
                Model = v66, 
                Maid = v67
            };
            v67:GiveTask(v66);
            local v68 = l_WanderingFishTrader_0.FogModel:Clone();
            v68:PivotTo(l_Value_0);
            v64(v68);
            v68.Parent = v4;
            task.wait(0.2);
            v66:PivotTo(l_Value_0);
            v66.Parent = v4;
            local l_NPC_0 = v66.NPC;
            l_NPC_0.Humanoid:LoadAnimation(l_NPC_0.Animation):Play();
            v67:GiveTask(v12.new(l_NPC_0.PrimaryPart, {
                Hint = "Open", 
                Run = function() --[[ Line: 230 ]] --[[ Name: Run ]]
                    -- upvalues: v10 (ref), l_ContainerFrame_0 (ref)
                    v10.OpenMainFrame(l_ContainerFrame_0);
                end, 
                GetRange = function() --[[ Line: 233 ]] --[[ Name: GetRange ]]
                    -- upvalues: v8 (ref), l_MinimumDistance_0 (ref)
                    local v70 = v8.GetMountedEntity();
                    if not v70 then
                        return l_MinimumDistance_0;
                    else
                        return (math.min(l_MinimumDistance_0 * v70.RealSizeMultiplier, 75));
                    end;
                end, 
                Visibility = function() --[[ Line: 241 ]] --[[ Name: Visibility ]]
                    -- upvalues: v18 (ref), v21 (ref)
                    return v18.IsTraderInWorld(v21);
                end
            }));
            local v71 = v18.GetFishForWorld(v21);
            for _, v73 in pairs(v66.CurrentGui.FishFrame:GetChildren()) do
                local v74 = v71[tonumber(v73.Name)];
                local v75 = v74 and v3.GetObjectFromName(v74.Name);
                v73.Image = v75 and v75.Image or "";
                v73:FindFirstChildOfClass("ImageLabel").Image = v75 and v75.Image or "";
                v73.Visible = v75;
            end;
            task.delay(3, function() --[[ Line: 256 ]]
                -- upvalues: v68 (copy)
                v68:Destroy();
            end);
            return;
        else
            local l_v31_0 = v31;
            if not l_v31_0 then
                return;
            else
                if v10.IsFrameOpen(l_ContainerFrame_0) then
                    v10.CloseMainFrame(l_ContainerFrame_0);
                end;
                local v77 = l_WanderingFishTrader_0.FogModel:Clone();
                v77:PivotTo(l_v31_0.Position);
                v64(v77);
                v77.Parent = v4;
                task.wait(0.2);
                l_v31_0.Maid:Destroy();
                task.delay(3, function() --[[ Line: 277 ]]
                    -- upvalues: v77 (copy)
                    v77:Destroy();
                end);
                return;
            end;
        end;
    end;
    local function v80() --[[ Line: 284 ]] --[[ Name: createGui ]]
        -- upvalues: v10 (copy), l_ContainerFrame_0 (copy), l_TraderTimer_0 (copy), v41 (copy), v16 (copy), v59 (copy)
        local v79 = v10.getFrameFromInstance(l_ContainerFrame_0);
        if v79.ContentsLoaded then
            return;
        else
            v79.ContentsLoaded = true;
            l_TraderTimer_0.TimeChanged:Connect(v41);
            l_ContainerFrame_0.TimerLabel.Text = v16.FormatString(l_TraderTimer_0:GetTime());
            v59(1);
            return;
        end;
    end;
    for _, v82 in pairs(v4:GetChildren()) do
        if tonumber(v82.Name) then
            v30[tonumber(v82.Name)] = v82;
        end;
    end;
    v18.WorldCycledSignal:Connect(v78);
    v78();
    v11.CreateInputTextBox(l_InputTextBox_0, v47, true);
    v10.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
    });
    v10.AddStateCallback(l_ContainerFrame_0, "OnOpen", v80);
    v10.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 319 ]]
        -- upvalues: l_InputTextBox_0 (copy), v47 (copy)
        l_InputTextBox_0.Text = "";
        v47(l_InputTextBox_0.Text);
    end);
    for _, v84 in pairs({
        "Left", 
        "Right"
    }) do
        local l_l_ContainerFrame_0_FirstChild_0 = l_ContainerFrame_0:FindFirstChild(v84 .. "Button");
        v5.new(l_l_ContainerFrame_0_FirstChild_0);
        v5:RegisterClick(l_l_ContainerFrame_0_FirstChild_0, function() --[[ Line: 328 ]]
            -- upvalues: v36 (ref), v84 (copy), v40 (copy), v59 (copy)
            v36 = v36 + (v84 == "Left" and -1 or 1);
            if v36 > #v40 then
                v36 = 1;
            elseif v36 <= 0 then
                v36 = #v40;
            end;
            v59(v36);
        end);
    end;
    v11.CreateDropShadowLabel(l_ContainerFrame_0.TimerLabel);
    v11.CreateDropShadowLabel(l_ContainerFrame_0.CoinLabel.AmountLabel);
    v11.CreateDropShadowLabel(l_ContainerFrame_0.ItemNameLabel);
    v6.new(l_SellButton_0);
    v6:RegisterClick(l_SellButton_0, function() --[[ Line: 344 ]]
        -- upvalues: v18 (copy), v25 (copy), v36 (ref), v14 (copy), v38 (ref), v39 (copy)
        local v86 = v18.CanSellFish(v25, v36);
        if v86 ~= true then
            if v86 == "MaxSold" then
                v14.Notify({
                    Message = "You cannot sell anymore of this fish, try another!", 
                    Preset = "Red", 
                    Type = "WanderingFishTraderSell"
                });
            end;
            return;
        elseif v38 <= 0 then
            return;
        else
            v39:FireServer(v36, v38);
            return;
        end;
    end);
    v6.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v6:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 365 ]]
        -- upvalues: v10 (copy), l_ContainerFrame_0 (copy)
        v10.CloseMainFrame(l_ContainerFrame_0);
    end);
    return v0;
end;