local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("ColorUtils");
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("Dictionary");
local v8 = l_Sonar_0("DisplayUtils");
local v9 = l_Sonar_0("EventService");
local v10 = l_Sonar_0("FastSpawn");
local v11 = l_Sonar_0("FishingService");
local v12 = l_Sonar_0("FormatNumber");
local v13 = l_Sonar_0("GameUtils");
local v14 = l_Sonar_0("GuiUtils");
local v15 = l_Sonar_0("MarketplaceService");
local v16 = l_Sonar_0("PremiumShopState");
local v17 = l_Sonar_0("PremiumShopUtils");
local v18 = l_Sonar_0("StorageUtils");
local v19 = l_Sonar_0("TimeUtils");
local v20 = l_Sonar_0("ToolTipClient");
local v21 = l_Sonar_0("DragonService");
local v22 = l_Sonar_0("TitlesService");
local v23 = l_Sonar_0("Constants");
local l_CosmeticTraits_0 = l_Sonar_0(v18.Get("Genetics")).CosmeticTraits;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v26 = l_Sonar_0("PlayerWrapper").GetClient();
local l_EventContainerFrame_0 = v14.GetPlayerGui().PremiumShopGui.EventContainerFrame;
local l_EventBoosts_0 = l_EventContainerFrame_0.TabFrames.EventBoosts;
local l_EventCurrency_0 = l_EventContainerFrame_0.TabFrames.EventCurrency;
v0.SetupEventCurrencyTab = function(_) --[[ Line: 54 ]] --[[ Name: SetupEventCurrencyTab ]]
    -- upvalues: v9 (copy), v7 (copy), l_EventCurrency_0 (copy), v10 (copy), v15 (copy), v13 (copy), v12 (copy), v8 (copy), v16 (copy), v17 (copy), v6 (copy), l_LocalPlayer_0 (copy), v5 (copy)
    if not v9.EventEnabled() then
        return;
    elseif v7.IsEmpty(v9.GetEventCurrencies()) then
        return;
    else
        for _, v32 in l_EventCurrency_0:GetDescendants() do
            if tonumber(v32.Name) then
                v10(function() --[[ Line: 68 ]]
                    -- upvalues: v32 (copy), v15 (ref), v13 (ref), v12 (ref), v8 (ref), v16 (ref), v17 (ref), v6 (ref), l_LocalPlayer_0 (ref), v5 (ref)
                    local v33 = tonumber(v32.Name);
                    local v34 = v15.GetProductInfo(v33, Enum.InfoType.Product);
                    local v35 = v15.GetProductFromId(v33);
                    if not v35 then
                        warn("No product data for event currency", v33);
                        return;
                    else
                        local v36 = v13.GetCurrencyFromName(v35.CurrencyName);
                        local l_v32_0 = v32;
                        l_v32_0.AmountLabel.Text = v12.splice(v35.Amount) .. " " .. v8.GetDisplayName(v36.Name, v36);
                        if v34 and v34.PriceInRobux then
                            v16.ProductsEnabled:Bind(function(v38) --[[ Line: 87 ]]
                                -- upvalues: v17 (ref), l_v32_0 (copy)
                                v17.SetPurchaseButton(l_v32_0.PurchaseButton, v38);
                            end);
                            l_v32_0.PurchaseButton.UpperLabel.PriceLabel.Text = v12.splice(v34.PriceInRobux);
                            v6.new(l_v32_0.PurchaseButton);
                            v6:RegisterClick(l_v32_0.PurchaseButton, function() --[[ Line: 95 ]]
                                -- upvalues: v16 (ref), v15 (ref), l_LocalPlayer_0 (ref), v33 (copy)
                                if not v16.ProductsEnabled:Get() then
                                    return;
                                else
                                    v15.PromptPurchase(l_LocalPlayer_0, v33, "Product");
                                    return;
                                end;
                            end);
                            v5.new(v32);
                            v5:RegisterClick(v32, function() --[[ Line: 104 ]]
                                -- upvalues: v16 (ref), v15 (ref), l_LocalPlayer_0 (ref), v33 (copy)
                                if not v16.ProductsEnabled:Get() then
                                    return;
                                else
                                    v15.PromptPurchase(l_LocalPlayer_0, v33, "Product");
                                    return;
                                end;
                            end);
                            return;
                        else
                            v17.SetPurchaseButton(l_v32_0.PurchaseButton, false);
                            l_v32_0.PurchaseButton.UpperLabel.PriceLabel.Text = "N/A";
                            return;
                        end;
                    end;
                end);
            end;
        end;
        return;
    end;
end;
local function _(v39, v40) --[[ Line: 119 ]] --[[ Name: handleStandardBoost ]]
    -- upvalues: v19 (copy)
    local l_TimerLabel_0 = v40.TimerContainer.TimerIcon.TimerLabel;
    local function v42() --[[ Line: 121 ]] --[[ Name: setTimeRemaining ]]
        -- upvalues: l_TimerLabel_0 (copy), v39 (copy), v19 (ref)
        l_TimerLabel_0.Text = v39.Value >= 86400 and v19.FormatDHM(v39.Value) or v19.FormatHMS(v39.Value);
    end;
    v39:GetPropertyChangedSignal("Value"):Connect(v42);
end;
local function v53(v44, v45) --[[ Line: 129 ]] --[[ Name: handleEventBoost ]]
    -- upvalues: v19 (copy)
    local l_End_0 = v44.End;
    local l_TimerLabel_1 = v45.TimerContainer.TimerIcon.TimerLabel;
    local function v50() --[[ Line: 133 ]] --[[ Name: setTimeRemaining ]]
        -- upvalues: l_End_0 (copy), v19 (ref), l_TimerLabel_1 (copy)
        local v48 = math.clamp(l_End_0.Value - v19.Get(), 0, 1e999);
        local v49 = v19.FormatHMS(v48);
        if v19.Cycles.Day < v48 then
            v49 = v49:gsub(" %d+s$", "");
        end;
        l_TimerLabel_1.Text = v49;
    end;
    v19.AttachToTime(v50);
    l_End_0:GetPropertyChangedSignal("Value"):Connect(v50);
    local v51 = math.clamp(l_End_0.Value - v19.Get(), 0, 1e999);
    local v52 = v19.FormatHMS(v51);
    if v19.Cycles.Day < v51 then
        v52 = v52:gsub(" %d+s$", "");
    end;
    l_TimerLabel_1.Text = v52;
end;
v0.SetupEventBoostsTab = function(v54) --[[ Line: 150 ]] --[[ Name: SetupEventBoostsTab ]]
    -- upvalues: v11 (copy), l_EventContainerFrame_0 (copy), l_Sonar_0 (copy), v18 (copy), v7 (copy), v10 (copy), v14 (copy), l_EventBoosts_0 (copy), v4 (copy), v26 (copy), v19 (copy), v53 (copy), v5 (copy), v16 (copy), v15 (copy), l_LocalPlayer_0 (copy), v20 (copy), v12 (copy), v17 (copy), v6 (copy)
    if not v11.IsFishingFrenzy() then
        return;
    else
        v54.Opened:Connect(function() --[[ Line: 155 ]]
            -- upvalues: l_EventContainerFrame_0 (ref)
            l_EventContainerFrame_0.BoostDisclaimer.Visible = true;
        end);
        v54.Closed:Connect(function() --[[ Line: 159 ]]
            -- upvalues: l_EventContainerFrame_0 (ref)
            l_EventContainerFrame_0.BoostDisclaimer.Visible = false;
        end);
        local v55 = l_Sonar_0(v18.Get("EventFishingFrenzyBoosts"));
        local v56 = {
            "fe00f6", 
            "06caf8", 
            "03ff2f", 
            "ffcb00"
        };
        local v57 = v7.Entries(v55);
        table.sort(v57, function(v58, v59) --[[ Line: 168 ]]
            return (v58[2].LayoutOrder or 1e999) < (v59[2].LayoutOrder or 1e999);
        end);
        local v60 = 1;
        for _, v62 in v57 do
            local v63 = v62[1];
            local v64 = v62[2];
            v10(function() --[[ Line: 176 ]]
                -- upvalues: v14 (ref), l_EventBoosts_0 (ref), v63 (copy), v64 (copy), v56 (copy), v60 (ref), v4 (ref), v26 (ref), v19 (ref), v53 (ref), v5 (ref), v16 (ref), v15 (ref), l_LocalPlayer_0 (ref), v20 (ref), v10 (ref), v12 (ref), v17 (ref), v6 (ref)
                local v65 = v14.GetTemplate(l_EventBoosts_0.Default);
                v65.Visible = false;
                v65.Name = v63;
                v14.CreateDropShadowLabel(v65.NameLabel);
                v65.NameLabel.Text = v64.Name;
                local v66 = v56[v60];
                v60 = v60 % #v56 + 1;
                v65.NameLabel.TextLabel.UIGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHex(v66)), 
                    ColorSequenceKeypoint.new(1, v4.DarkenColor(Color3.fromHex(v66)))
                });
                local l_FirstChild_0 = v26.EventData.FishingBoosts:FindFirstChild(v63);
                if not l_FirstChild_0 then
                    l_FirstChild_0 = v26.PlayerData.Boosts:FindFirstChild(v63);
                    assert(l_FirstChild_0, "Could not find boost value");
                    local l_l_FirstChild_0_0 = l_FirstChild_0;
                    local l_TimerLabel_2 = v65.TimerContainer.TimerIcon.TimerLabel;
                    local l_l_l_FirstChild_0_0_0 = l_l_FirstChild_0_0 --[[ copy: 4 -> 10 ]];
                    local function v71() --[[ Line: 121 ]] --[[ Name: setTimeRemaining ]]
                        -- upvalues: l_TimerLabel_2 (copy), l_l_l_FirstChild_0_0_0 (copy), v19 (ref)
                        l_TimerLabel_2.Text = l_l_l_FirstChild_0_0_0.Value >= 86400 and v19.FormatDHM(l_l_l_FirstChild_0_0_0.Value) or v19.FormatHMS(l_l_l_FirstChild_0_0_0.Value);
                    end;
                    l_l_FirstChild_0_0:GetPropertyChangedSignal("Value"):Connect(v71);
                else
                    assert(l_FirstChild_0, "Could not find boost value");
                    v53(l_FirstChild_0, v65);
                end;
                local v72 = v5.new(v65);
                v5:RegisterClick(v65, function() --[[ Line: 206 ]]
                    -- upvalues: v16 (ref), v15 (ref), l_LocalPlayer_0 (ref), v64 (ref)
                    if not v16.ProductsEnabled:Get() then
                        return;
                    else
                        v15.PromptPurchase(l_LocalPlayer_0, v64.Products[1], "Product");
                        return;
                    end;
                end);
                v20.AddToolTip(v72, {
                    Type = "Description", 
                    Get = function() --[[ Line: 215 ]] --[[ Name: Get ]]
                        -- upvalues: v64 (ref)
                        return v64.Description;
                    end
                });
                for v73, v74 in v64.Products do
                    v10(function() --[[ Line: 221 ]]
                        -- upvalues: v65 (copy), v73 (copy), v15 (ref), v74 (copy), v12 (ref), v16 (ref), v17 (ref), v6 (ref), l_LocalPlayer_0 (ref), v64 (ref)
                        local l_FirstChild_1 = v65.BoostButtons:FindFirstChild((tostring(v73)));
                        assert(l_FirstChild_1, "BoostButtonInstance not found");
                        local v76 = v15.GetProductInfo(v74, Enum.InfoType.Product);
                        if v76 and v76.PriceInRobux then
                            l_FirstChild_1.UpperLabel.PriceLabel.Text = v12.splice(v76.PriceInRobux);
                            v16.ProductsEnabled:Bind(function(v77) --[[ Line: 232 ]]
                                -- upvalues: v17 (ref), l_FirstChild_1 (copy)
                                v17.SetPurchaseButton(l_FirstChild_1, v77);
                            end);
                            v6.new(l_FirstChild_1);
                            v6:RegisterClick(l_FirstChild_1, function() --[[ Line: 237 ]]
                                -- upvalues: v16 (ref), v15 (ref), l_LocalPlayer_0 (ref), v74 (ref)
                                if not v16.ProductsEnabled:Get() then
                                    return;
                                else
                                    v15.PromptPurchase(l_LocalPlayer_0, v74, "Product");
                                    return;
                                end;
                            end);
                        else
                            v17.SetPurchaseButton(l_FirstChild_1, false);
                            l_FirstChild_1.UpperLabel.PriceLabel.Text = "N/A";
                        end;
                        v65.IconContainer.Icon.Image = v64.Image;
                    end);
                end;
                v65.Visible = true;
                v65.LayoutOrder = v64.LayoutOrder or v65.LayoutOrder;
                v65.Parent = l_EventBoosts_0;
            end);
        end;
        return;
    end;
end;
v0.SetupLeaderboardTab = function(_, v79) --[[ Line: 261 ]] --[[ Name: SetupLeaderboardTab ]]
    -- upvalues: v9 (copy), l_Sonar_0 (copy), v18 (copy), v26 (copy), l_ReplicatedStorage_0 (copy), v12 (copy), v13 (copy), v21 (copy), v23 (copy), l_CosmeticTraits_0 (copy), v14 (copy), v8 (copy), v22 (copy)
    if not v9.IsActiveEvent("EventChristmas") then
        return;
    else
        local v80 = l_Sonar_0(v18.Get("EventEggLeaderboardRewards"));
        local v81 = v9.GetEventWorldName("EventChristmas");
        assert(v81, "EventChristmas world name not found");
        local l_FirstChild_2 = v26.PlayerData.Worlds:FindFirstChild(v81);
        assert(l_FirstChild_2, "World Value not found");
        local l_EggsCollected_0 = l_FirstChild_2:FindFirstChild("EggsCollected");
        local l_EventEggsCollectedLeaderboard_0 = l_ReplicatedStorage_0:WaitForChild("EventEggsCollectedLeaderboard");
        local function v92(v85, v86) --[[ Line: 276 ]] --[[ Name: updateValue ]]
            -- upvalues: v12 (ref)
            local v87 = tostring(v85.Value);
            local v88 = v85:GetAttribute("Username") or v87;
            local v89 = v85:GetAttribute("DisplayName") or v87;
            local v90 = v85:GetAttribute("EggsCollected") or 0;
            local v91 = tonumber(v85.Name);
            v86.PlayerLabel.Text = v89:upper();
            v86.PlayerUsernameLabel.Text = string.format("@%*", v88:upper());
            v86.AmountLabel.Text = v90;
            v86.PositionLabel.Text = v12.GetOrdinalOfNumber(v91);
            v86.LayoutOrder = v91;
        end;
        local l_EggType_0 = v80.Dragon1.Data.EggType;
        local v94 = v13.GetObjectFromName(l_EggType_0);
        for _, v96 in l_EventEggsCollectedLeaderboard_0:GetChildren() do
            local v97 = tonumber(v96.Name);
            local v98 = nil;
            v98 = if v97 <= 1 then v79.ScrollingFrame.UIGridLayout.DefaultGold:Clone() else if v97 <= 10 then v79.ScrollingFrame.UIGridLayout.DefaultSilver:Clone() else v79.ScrollingFrame.UIGridLayout.Default:Clone();
            v98.ImageLabel.Image = v94.Image;
            do
                local l_v98_0 = v98;
                v96:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 314 ]]
                    -- upvalues: v92 (copy), v96 (copy), l_v98_0 (ref)
                    v92(v96, l_v98_0);
                end);
                for _, v101 in {
                    "Username", 
                    "DisplayName", 
                    "EggsCollected"
                } do
                    v96:GetAttributeChangedSignal(v101):Connect(function() --[[ Line: 318 ]]
                        -- upvalues: v92 (copy), v96 (copy), l_v98_0 (ref)
                        v92(v96, l_v98_0);
                    end);
                end;
                v92(v96, l_v98_0);
                l_v98_0.Parent = v79.ScrollingFrame;
            end;
        end;
        local function v102() --[[ Line: 327 ]] --[[ Name: updateAmount ]]
            -- upvalues: v79 (copy), v12 (ref), l_EggsCollected_0 (copy)
            v79.LeaderboardFrame.RankLabel.Text = string.format("You have collected %* Eggs", v12.splice(l_EggsCollected_0.Value));
        end;
        l_EggsCollected_0:GetPropertyChangedSignal("Value"):Connect(v102);
        v79.LeaderboardFrame.RankLabel.Text = string.format("You have collected %* Eggs", v12.splice(l_EggsCollected_0.Value));
        for _, v104 in v80 do
            if v104.ItemType == "Dragon" then
                local v105 = v79.PrizesFrame["Top" .. v104.Threshold];
                local v106 = v21.GetSpeciesFromName(v104.Data.Species);
                v105.Container.DragonImage.Image = string.format(v23.AssetString, v106.Image);
                local v107 = l_CosmeticTraits_0[v104.Data.CosmeticTrait];
                v105.Container.CosmeticTrait.Image = v107 and v107.Image or "";
            else
                local v108 = v13.GetObjectFromName(v104.Data);
                if not v108 then
                    error("NO ITEM DATA FOR EVENT REWARDS");
                end;
                if v108.ItemType == "Title" then
                    local v109 = v79.PrizesFrame["Top" .. v104.Threshold];
                    v14.CreateDropShadowLabel(v109.Container.TitleNameLabel);
                    v109.Container.TitleNameLabel.Text = v8.GetDisplayName(v108.Name, v108);
                    v109.Container.TitleNameLabel.UpperLabel.TextColor3 = v108.TextColor;
                    v109.Container.TitleNameLabel.UpperLabel.TextStrokeColor3 = v108.TextStrokeColor;
                    v22.AddTitleDataToLabel(v109.Container.TitleNameLabel.UpperLabel, v108);
                end;
            end;
        end;
        return;
    end;
end;
return v0;