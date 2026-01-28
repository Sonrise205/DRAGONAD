local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("Button3D");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("EventService");
local v8 = l_Sonar_0("FastSpawn");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("MarketplaceService");
local v13 = l_Sonar_0("NotificationSignals");
local v14 = l_Sonar_0("PremiumShopState");
local v15 = l_Sonar_0("PremiumShopUtils");
local v16 = l_Sonar_0("RemoteUtils");
local v17 = l_Sonar_0("ToolTipClient");
local v18 = l_Sonar_0("StorageUtils");
local v19 = l_Sonar_0("BundleService");
local v20 = l_Sonar_0("WorldService");
local v21 = l_Sonar_0("TimeUtils");
local v22 = l_Sonar_0("Maid");
local v23 = l_Sonar_0("Constants");
local v24 = l_Sonar_0(v18.Get("Bundles"));
local v25 = v20.GetWorldName();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v27 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Featured_0 = v11.GetPlayerGui().PremiumShopGui.EventContainerFrame.TabFrames.Featured;
local function v42(v29) --[[ Line: 47 ]] --[[ Name: setupBoostButtons ]]
    -- upvalues: v27 (copy), v12 (copy)
    local function v39() --[[ Line: 48 ]] --[[ Name: updateBoostButtons ]]
        -- upvalues: v27 (ref), v29 (copy), v12 (ref)
        for _, v31 in v27.EventData.Boosts:GetChildren() do
            local v32 = v29[v31.Name];
            local v33 = v12.GetProductFromId((tonumber(v32.Name)));
            if v33 then
                local v34 = v33.MaxBoost or 1;
                local v35 = v34 <= v31.Value;
                local l_PurchaseButton_0 = v32.PurchaseButton;
                local l_PurchasedLabel_0 = v32.PurchasedLabel;
                l_PurchaseButton_0.Visible = not v35;
                l_PurchasedLabel_0.Visible = v35;
                if v34 > 1 then
                    local l_v32_FirstChild_0 = v32:FindFirstChild("HeaderText", true);
                    if l_v32_FirstChild_0 then
                        l_v32_FirstChild_0.Text = string.format("STACKS [%d/%d]", v31.Value, v34);
                    end;
                end;
            end;
        end;
    end;
    for _, v41 in v27.EventData.Boosts:GetChildren() do
        v41:GetPropertyChangedSignal("Value"):Connect(v39);
    end;
    v39();
end;
v0.SetupFeaturedTab = function(v43) --[[ Line: 78 ]] --[[ Name: SetupFeaturedTab ]]
    -- upvalues: l_Featured_0 (copy), v8 (copy), v12 (copy), v10 (copy), v9 (copy), v6 (copy), v5 (copy), v14 (copy), l_LocalPlayer_0 (copy), v4 (copy), v15 (copy), v17 (copy), v22 (copy), v24 (copy), v21 (copy), v19 (copy), v7 (copy), v0 (copy)
    local l_UIListLayout_0 = l_Featured_0:FindFirstChildWhichIsA("UIListLayout");
    if l_UIListLayout_0 then
        local function v45() --[[ Line: 82 ]] --[[ Name: updateCanvasSize ]]
            -- upvalues: l_Featured_0 (ref), l_UIListLayout_0 (copy)
            l_Featured_0.CanvasSize = UDim2.new(0, l_UIListLayout_0.AbsoluteContentSize.X, 0, 0);
        end;
        l_UIListLayout_0:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v45);
        l_Featured_0.CanvasSize = UDim2.new(0, l_UIListLayout_0.AbsoluteContentSize.X, 0, 0);
    end;
    for _, v47 in l_Featured_0:GetDescendants() do
        if tonumber(v47.Name) then
            v8(function() --[[ Line: 95 ]]
                -- upvalues: v47 (copy), v12 (ref), v10 (ref), v9 (ref), v6 (ref), v5 (ref), v14 (ref), l_LocalPlayer_0 (ref), v4 (ref), v15 (ref), v17 (ref)
                local v48 = tonumber(v47.Name);
                local v49 = v12.GetProductInfo(v48, Enum.InfoType.Product);
                if not v49 then
                    warn("No product info for event currency", v48);
                    return;
                else
                    local v50 = v12.GetProductFromId(v48);
                    if not v50 then
                        return;
                    else
                        local l_v47_0 = v47;
                        local v52 = v50.CurrencyName and v10.GetCurrencyFromName(v50.CurrencyName);
                        if v52 then
                            l_v47_0.AmountLabel.Text = v9.splice(v50.Amount) .. " " .. v6.GetDisplayName(v52.Name, v52);
                        end;
                        if v49 and v49.PriceInRobux then
                            l_v47_0.PurchaseButton.UpperLabel.PriceLabel.Text = v9.splice(v49.PriceInRobux);
                            v5.new(l_v47_0.PurchaseButton);
                            v5:RegisterClick(l_v47_0.PurchaseButton, function() --[[ Line: 123 ]]
                                -- upvalues: v14 (ref), v12 (ref), l_LocalPlayer_0 (ref), v48 (copy)
                                if not v14.ProductsEnabled:Get() then
                                    return;
                                else
                                    v12.PromptPurchase(l_LocalPlayer_0, v48, "Product");
                                    return;
                                end;
                            end);
                            local v53 = v4.new(v47);
                            v4:RegisterClick(v47, function() --[[ Line: 132 ]]
                                -- upvalues: v14 (ref), v12 (ref), l_LocalPlayer_0 (ref), v48 (copy)
                                if not v14.ProductsEnabled:Get() then
                                    return;
                                else
                                    v12.PromptPurchase(l_LocalPlayer_0, v48, "Product");
                                    return;
                                end;
                            end);
                            v14.ProductsEnabled:Bind(function() --[[ Line: 140 ]]
                                -- upvalues: v15 (ref), l_v47_0 (copy), v14 (ref)
                                v15.SetPurchaseButton(l_v47_0.PurchaseButton, v14.ProductsEnabled:Get());
                            end);
                            if v50.Description then
                                v17.AddToolTip(v53, {
                                    Type = "Description", 
                                    Get = function() --[[ Line: 150 ]] --[[ Name: Get ]]
                                        -- upvalues: v50 (copy)
                                        return v50.Description;
                                    end
                                });
                                return;
                            end;
                        else
                            v15.SetPurchaseButton(l_v47_0.PurchaseButton, false);
                            l_v47_0.PurchaseButton.UpperLabel.PriceLabel.Text = "N/A";
                        end;
                        return;
                    end;
                end;
            end);
        end;
    end;
    local v54 = v22.new();
    v43.Opened:Connect(function() --[[ Line: 164 ]]
        -- upvalues: v54 (copy), l_Featured_0 (ref), v24 (ref), v21 (ref), v19 (ref), v14 (ref)
        v54:DoCleaning();
        for _, v56 in l_Featured_0:GetChildren() do
            local v57 = v24[v56.Name];
            if v57 then
                if v57.RemoveTime and v21.Get() >= v57.RemoveTime then
                    v56.Visible = false;
                else
                    v19.CreateBundle(v57, l_Featured_0);
                    if v57.UnlockTime and v21.Get() < v57.UnlockTime then
                        v56.Visible = false;
                        v54:GiveTask(task.delay(v57.UnlockTime - v21.Get(), function() --[[ Line: 182 ]]
                            -- upvalues: v56 (copy)
                            v56.Visible = true;
                        end));
                    end;
                end;
            end;
        end;
        v14.BundlesUpdated:Fire();
    end);
    v43.Closed:Connect(function() --[[ Line: 189 ]]
        -- upvalues: v54 (copy)
        v54:DoCleaning();
    end);
    if v7.IsActiveEvent("EventGalaxy") then
        v0.GalaxyTab();
    end;
    if v7.IsActiveEvent("EventSolstice") then
        v0.SolsticeTab();
    end;
    if v7.IsActiveEvent("EventHalloween") then
        v0.HalloweenTab();
    end;
    if v7.IsActiveEvent("EventChristmas") then
        v0.ChristmasTab();
    end;
end;
v0.GalaxyTab = function() --[[ Line: 210 ]] --[[ Name: GalaxyTab ]]
    -- upvalues: v7 (copy), l_Featured_0 (copy), v10 (copy), v27 (copy), v13 (copy), v14 (copy), v23 (copy), v5 (copy), v16 (copy), v4 (copy), v17 (copy)
    local v58 = v7.InWorld("EventGalaxy");
    for _, v60 in {
        "CyberEgg", 
        "BinaryEgg", 
        "SuperchargedEgg"
    } do
        local l_l_Featured_0_FirstChild_0 = l_Featured_0:FindFirstChild(v60);
        if not l_l_Featured_0_FirstChild_0 then
            warn((("No EggButton found for %*"):format(v60)));
        else
            l_l_Featured_0_FirstChild_0.Visible = v58;
            if v58 then
                local v62 = v10.GetItemFromCategory(v60, "Eggs");
                local v63 = v27:_getItemIntValue(v60);
                local l_Text_0 = l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.Text;
                local v65 = false;
                local v66 = v60 == "BinaryEgg" and "CyberEgg" or v60 == "SuperchargedEgg" and "BinaryEgg" or nil;
                local v67 = v66 and v27:_getItemIntValue(v66);
                local function _(v68) --[[ Line: 244 ]] --[[ Name: notify ]]
                    -- upvalues: v13 (ref)
                    v13.Notify:Fire({
                        Type = "PurchaseBoostNotification", 
                        Preset = "Red", 
                        Message = v68
                    });
                end;
                do
                    local l_v65_0 = v65;
                    local function v72(v71) --[[ Line: 252 ]] --[[ Name: canPurchase ]]
                        -- upvalues: v14 (ref), v13 (ref), l_v65_0 (ref), v27 (ref), v63 (copy), l_Text_0 (copy), v67 (copy)
                        if not v14.ProductsEnabled:Get() then
                            if v71 then
                                v13.Notify:Fire({
                                    Type = "PurchaseBoostNotification", 
                                    Preset = "Red", 
                                    Message = "Products are currently disabled"
                                });
                            end;
                            return "PRODUCTS CURRENTLY DISABLED";
                        elseif l_v65_0 then
                            return "PROCESSING";
                        elseif not v27:CanGiveValueItem(v63, "Eggs") then
                            if v71 then
                                v13.Notify:Fire({
                                    Type = "PurchaseBoostNotification", 
                                    Preset = "Red", 
                                    Message = "You are at maximum capacity for this item"
                                });
                            end;
                            return "MAX";
                        elseif not v27:CanAffordItem(tonumber(l_Text_0), "CrystalShards") then
                            if v71 then
                                v13.Notify:Fire({
                                    Type = "PurchaseBoostNotification", 
                                    Preset = "Red", 
                                    Message = "You don't have enough Crystal Shards to purchase this"
                                });
                            end;
                            return string.format("CAN'T AFFORD (%s)", l_Text_0);
                        elseif v67 and v67.Value <= 0 then
                            if v71 then
                                v13.Notify:Fire({
                                    Type = "PurchaseBoostNotification", 
                                    Preset = "Red", 
                                    Message = "You are missing a Cyber Egg!"
                                });
                            end;
                            return "MISSING CYBER EGG";
                        else
                            return true;
                        end;
                    end;
                    local function v74() --[[ Line: 292 ]] --[[ Name: updatePurchaseButton ]]
                        -- upvalues: v72 (copy), l_l_Featured_0_FirstChild_0 (copy), v23 (ref), v5 (ref), l_l_Featured_0_FirstChild_0 (copy), l_Text_0 (copy), v67 (copy)
                        local v73 = v72();
                        if v73 ~= true then
                            l_l_Featured_0_FirstChild_0.PurchaseButton.Image = v23.GreyButtonImage;
                            l_l_Featured_0_FirstChild_0.PurchaseButton.ImageColor3 = v23.GreyButtonColor;
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.Image = v23.GreyButtonUpperImage;
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.ImageColor3 = v23.GreyButtonUpperColor;
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.TextColor3 = Color3.fromRGB(53, 44, 67);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.CurrencyIcon.ImageColor3 = Color3.fromRGB(53, 44, 67);
                            v5.SetClickInfo(l_l_Featured_0_FirstChild_0.PurchaseButton, {
                                HoverColor = Color3.fromRGB(136, 217, 42), 
                                HoverReleaseColor = Color3.fromRGB(136, 217, 42)
                            });
                            l_l_Featured_0_FirstChild_0:SetAttribute(v23.SelectedAttribute, true);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.Text = v73;
                        else
                            l_l_Featured_0_FirstChild_0.PurchaseButton.Image = "rbxassetid://15169825226";
                            l_l_Featured_0_FirstChild_0.PurchaseButton.ImageColor3 = Color3.fromRGB(0, 93, 34);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.Image = "rbxassetid://15169825226";
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.CurrencyIcon.ImageColor3 = Color3.fromRGB(255, 255, 255);
                            v5.SetClickInfo(l_l_Featured_0_FirstChild_0.PurchaseButton, {
                                HoverColor = Color3.fromRGB(136, 217, 42), 
                                HoverReleaseColor = Color3.fromRGB(136, 217, 42)
                            });
                            l_l_Featured_0_FirstChild_0:SetAttribute(v23.SelectedAttribute, false);
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.Text = l_Text_0;
                        end;
                        if v67 then
                            l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.EggLabel.TextColor3 = l_l_Featured_0_FirstChild_0.PurchaseButton.UpperLabel.PriceLabel.TextColor3;
                        end;
                    end;
                    local function _() --[[ Line: 331 ]] --[[ Name: purchaseEgg ]]
                        -- upvalues: v72 (copy), l_v65_0 (ref), v74 (copy), v16 (ref), v60 (copy)
                        if v72(true) ~= true then
                            return;
                        else
                            l_v65_0 = true;
                            v74();
                            v16.GetRemoteFunction("GetConvertedEggFromPremiumShopRemote"):InvokeServer(v60);
                            l_v65_0 = false;
                            v74();
                            return;
                        end;
                    end;
                    v5.new(l_l_Featured_0_FirstChild_0.PurchaseButton);
                    v5:RegisterClick(l_l_Featured_0_FirstChild_0.PurchaseButton, function() --[[ Line: 344 ]]
                        -- upvalues: v72 (copy), l_v65_0 (ref), v74 (copy), v16 (ref), v60 (copy)
                        if v72(true) ~= true then
                            return;
                        else
                            l_v65_0 = true;
                            v74();
                            v16.GetRemoteFunction("GetConvertedEggFromPremiumShopRemote"):InvokeServer(v60);
                            l_v65_0 = false;
                            v74();
                            return;
                        end;
                    end);
                    local v76 = v4.new(l_l_Featured_0_FirstChild_0);
                    v4:RegisterClick(l_l_Featured_0_FirstChild_0, function() --[[ Line: 349 ]]
                        -- upvalues: v72 (copy), l_v65_0 (ref), v74 (copy), v16 (ref), v60 (copy)
                        if v72(true) ~= true then
                            return;
                        else
                            l_v65_0 = true;
                            v74();
                            v16.GetRemoteFunction("GetConvertedEggFromPremiumShopRemote"):InvokeServer(v60);
                            l_v65_0 = false;
                            v74();
                            return;
                        end;
                    end);
                    v17.AddToolTip(v76, {
                        Type = "InventoryEgg", 
                        SubType = "Basic", 
                        Get = function() --[[ Line: 356 ]] --[[ Name: Get ]]
                            -- upvalues: v62 (copy), v63 (copy)
                            return v62, v63;
                        end
                    });
                    if v67 then
                        v67:GetPropertyChangedSignal("Value"):Connect(v74);
                    end;
                    v27:_getCurrencyValue("CrystalShards"):GetPropertyChangedSignal("Value"):Connect(v74);
                    v63:GetPropertyChangedSignal("Value"):Connect(v74);
                    v74();
                end;
            end;
        end;
    end;
    local l_1270800935_0 = l_Featured_0:FindFirstChild("1270800935");
    if not l_1270800935_0 then
        return;
    else
        l_1270800935_0.Visible = not v58;
        l_Featured_0.UIListLayout.HorizontalAlignment = v58 and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center;
        return;
    end;
end;
v0.SolsticeTab = function() --[[ Line: 381 ]] --[[ Name: SolsticeTab ]]
    -- upvalues: v42 (copy), l_Featured_0 (copy)
    v42({
        ["75"] = l_Featured_0:WaitForChild("Boosts"):WaitForChild("1902558732"), 
        ["25"] = l_Featured_0:WaitForChild("Boosts"):WaitForChild("1902558455")
    });
end;
v0.HalloweenTab = function() --[[ Line: 388 ]] --[[ Name: HalloweenTab ]]
    -- upvalues: v42 (copy), l_Featured_0 (copy), v25 (copy), v7 (copy)
    v42({
        ["75"] = l_Featured_0:WaitForChild("Boosts"):WaitForChild("2151424998"), 
        ["25"] = l_Featured_0:WaitForChild("Boosts"):WaitForChild("2151424516")
    });
    l_Featured_0:WaitForChild("Minigames").Visible = v25 == v7.GetService("EventHalloween").EventWorld;
end;
v0.ChristmasTab = function() --[[ Line: 396 ]] --[[ Name: ChristmasTab ]]
    -- upvalues: v42 (copy), l_Featured_0 (copy)
    v42({
        WinterEggCosmeticBoost = l_Featured_0:WaitForChild("Boosts"):WaitForChild("3472661693"), 
        ["25"] = l_Featured_0:WaitForChild("Boosts"):WaitForChild("2668568352")
    });
end;
return v0;