local v0 = {};
local _ = game:GetService("LocalizationService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameUtils");
if not v4.GetWorkspaceInteraction("GeneralStore", 0) then
    return v0;
else
    local v5 = l_Sonar_0("Button");
    local v6 = l_Sonar_0("Button3D");
    local v7 = l_Sonar_0("DisplayUtils");
    local v8 = l_Sonar_0("FormatNumber");
    local v9 = l_Sonar_0("GuiManager");
    local v10 = l_Sonar_0("GuiUtils");
    local v11 = l_Sonar_0("InteractZoneClass");
    local v12 = l_Sonar_0("Maid");
    local v13 = l_Sonar_0("MarketplaceService");
    local _ = l_Sonar_0("NotificationsClient");
    local v15 = l_Sonar_0("PremiumShopGui");
    local v16 = l_Sonar_0("RemoteUtils");
    local v17 = l_Sonar_0("ShopService");
    local v18 = l_Sonar_0("Signal");
    local v19 = l_Sonar_0("StorageUtils");
    local v20 = l_Sonar_0("TabManager");
    local v21 = l_Sonar_0("TimeUtils");
    local v22 = l_Sonar_0("ToolTipClient");
    local v23 = l_Sonar_0("TranslationHelper");
    local v24 = l_Sonar_0("TutorialService");
    local v25 = l_Sonar_0("ViewportUtils");
    local v26 = l_Sonar_0("WorldService");
    local v27 = l_Sonar_0("Constants");
    local l_IndexedWorlds_0 = v26.IndexedWorlds;
    local v29 = l_Sonar_0(v19.Get("ItemSets"));
    local v30 = {
        "Food", 
        "Resources", 
        "Healing"
    };
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v32 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_Coins_0 = v32.PlayerData.Currency.Coins;
    local l_GeneralStoreGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("GeneralStoreGui");
    local l_ContainerFrame_0 = l_GeneralStoreGui_0:WaitForChild("ContainerFrame");
    local l_SearchTextBox_0 = l_ContainerFrame_0:WaitForChild("SearchTextBox");
    local l_ItemSelected_0 = l_ContainerFrame_0:WaitForChild("SelectFrames"):WaitForChild("ItemSelected");
    local l_BuyButton_0 = l_ItemSelected_0:WaitForChild("Buy"):WaitForChild("BuyButton");
    local l_SellButton_0 = l_ItemSelected_0:WaitForChild("Sell"):WaitForChild("SellButton");
    local l_AmountInputBox_0 = l_ItemSelected_0:WaitForChild("Buy"):WaitForChild("AmountInputBox");
    local l_AmountInputBox_1 = l_ItemSelected_0:WaitForChild("Sell"):WaitForChild("AmountInputBox");
    local v42 = {};
    local v43 = {};
    local v44 = v12.new();
    local v45 = v12.new();
    local _ = v12.new();
    local v47 = nil;
    local v48 = nil;
    local v49 = nil;
    local v50 = 0;
    local v51 = 0;
    local l_TimeSeed_0 = v17.AllShops.AccessoryShop.TimeSeed;
    local l_ShuffleTimer_0 = v17.ShuffleTimer;
    local v54 = v16.GetRemoteEvent("PurchaseItemRemote");
    local v55 = v16.GetRemoteEvent("SellItemRemote");
    local v56 = v18.new();
    local v57 = v18.new();
    local v58 = nil;
    local function v63() --[[ Line: 93 ]] --[[ Name: getSelectedItemAmountOwned ]]
        -- upvalues: v48 (ref), v32 (copy)
        local v59 = 0;
        if v48.ItemValue then
            return v48.ItemValue.Value;
        elseif v48.Category == "Tools" then
            return v32.PlayerData.Tools:FindFirstChild(v48.Name) and 1 or 0;
        else
            if v48.Category == "ItemSet" then
                local v60 = true;
                for _, v62 in v48.Items do
                    if not v32.PlayerData.Tools:FindFirstChild(v62) then
                        v60 = false;
                        break;
                    end;
                end;
                v59 = v60 and 1 or 0;
            end;
            return v59;
        end;
    end;
    local function _(v64) --[[ Line: 115 ]] --[[ Name: isItemPurchasable ]]
        -- upvalues: v17 (copy)
        return v17.IsItemPurchasable(v64, nil, "GeneralStore");
    end;
    local function v68(v66, v67) --[[ Line: 120 ]] --[[ Name: setVisibility ]]
        -- upvalues: v49 (ref), v17 (copy), l_SearchTextBox_0 (copy), v23 (copy)
        if v49 == "Sell" and not v17.IsItemSellable(v66) or v49 == "Buy" and not v17.IsItemPurchasable(v66, nil, "GeneralStore") then
            v67.Visible = false;
            return;
        elseif #l_SearchTextBox_0.Text <= 0 or string.find(v23.Translate(v67.NameLabel.Text):lower(), l_SearchTextBox_0.Text:lower()) then
            v67.Visible = true;
            return;
        else
            v67.Visible = false;
            return;
        end;
    end;
    local function v71() --[[ Line: 139 ]] --[[ Name: searchInput ]]
        -- upvalues: v42 (ref), v68 (copy)
        for _, v70 in pairs(v42) do
            v68(v70.ItemData, v70.Frame);
        end;
    end;
    local function v74(v72, v73) --[[ Line: 146 ]] --[[ Name: setTabButtonActive ]]
        -- upvalues: v27 (copy)
        if not v72:GetAttribute("OriginalImage") then
            v72:SetAttribute("OriginalImage", v72.Image);
            v72:SetAttribute("OriginalImageColor", v72.ImageColor3);
            v72:SetAttribute("OriginalUpperImage", v72.UpperLabel.Image);
            v72:SetAttribute("OriginalUpperImageColor", v72.UpperLabel.ImageColor3);
            v72:SetAttribute("OriginalTextColor", v72.UpperLabel.TextLabel.TextColor3);
        end;
        if v73 then
            v72.Image = v72:GetAttribute("OriginalImage");
            v72.ImageColor3 = v72:GetAttribute("OriginalImageColor");
            v72.UpperLabel.Image = v72:GetAttribute("OriginalUpperImage");
            v72.UpperLabel.ImageColor3 = v72:GetAttribute("OriginalUpperImageColor");
            v72.UpperLabel.TextLabel.TextColor3 = v72:GetAttribute("OriginalTextColor");
            v72:SetAttribute(v27.SelectedAttribute, false);
            return;
        else
            v72.Image = v27.GreyButtonImage;
            v72.ImageColor3 = v27.GreyButtonColor;
            v72.UpperLabel.Image = v27.GreyButtonUpperImage;
            v72.UpperLabel.ImageColor3 = v27.GreyButtonUpperColor;
            v72.UpperLabel.TextLabel.TextColor3 = v27.GreyButtonColor;
            v72:SetAttribute(v27.SelectedAttribute, true);
            return;
        end;
    end;
    local function v80(v75) --[[ Line: 174 ]] --[[ Name: setActiveTabs ]]
        -- upvalues: l_ContainerFrame_0 (copy), v74 (copy), v30 (copy)
        if v75 then
            for _, v77 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
                if v77:IsA("ImageButton") then
                    v74(v77, table.find(v30, v77.Name));
                end;
            end;
            return;
        else
            for _, v79 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
                if v79:IsA("ImageButton") then
                    v74(v79, true);
                end;
            end;
            return;
        end;
    end;
    local function v81() --[[ Line: 193 ]] --[[ Name: setTimeLabel ]]
        -- upvalues: v17 (copy), l_ContainerFrame_0 (copy), v21 (copy), l_ShuffleTimer_0 (copy), l_TimeSeed_0 (copy)
        if v17.IsShopShuffled(v17.ShuffleValue) then
            l_ContainerFrame_0.TimerLabel.Text = "New Potions in " .. v21.FormatString(l_ShuffleTimer_0:GetTime());
            return;
        else
            l_ContainerFrame_0.TimerLabel.Text = "New Potions in " .. v21.FormatString(l_TimeSeed_0:GetTime());
            return;
        end;
    end;
    local function v85(v82, v83, v84) --[[ Line: 202 ]] --[[ Name: setIssueLabel ]]
        -- upvalues: v49 (ref), v17 (copy), v32 (copy)
        if v49 == "Buy" then
            if not v17.IsItemUnlocked(v83, v32.PlayerData) then
                if v82:FindFirstChild("LockedLabel") then
                    v82.LockedLabel.Visible = true;
                end;
                v82.Visible = true;
                if v84 then
                    v82.ReasonLabel.Text = "You have not unlocked this item's origin world.";
                    return;
                end;
            elseif not v17.IsItemPurchasable(v83, nil, "GeneralStore") then
                if v82:FindFirstChild("LockedLabel") then
                    v82.LockedLabel.Visible = false;
                end;
                v82.Visible = true;
                if v84 then
                    v82.ReasonLabel.Text = "This item cannot be purchased.";
                    return;
                end;
            else
                v82.Visible = false;
                return;
            end;
        elseif not v17.IsItemSellable(v83) then
            if v82:FindFirstChild("LockedLabel") then
                v82.LockedLabel.Visible = false;
            end;
            v82.Visible = true;
            if v84 then
                v82.ReasonLabel.Text = "This item cannot be sold.";
                return;
            end;
        else
            v82.Visible = false;
        end;
    end;
    local function v90() --[[ Line: 247 ]] --[[ Name: setSelectFramePrompt ]]
        -- upvalues: v48 (ref), l_ContainerFrame_0 (copy), l_ItemSelected_0 (copy)
        if v48 then
            for _, v87 in pairs(l_ContainerFrame_0.SelectFrames:GetChildren()) do
                v87.Visible = v87 == l_ItemSelected_0;
            end;
            return;
        else
            for _, v89 in pairs(l_ContainerFrame_0.SelectFrames:GetChildren()) do
                v89.Visible = v89 == l_ContainerFrame_0.SelectFrames.NoneSelected;
            end;
            return;
        end;
    end;
    local function v93(v91, v92) --[[ Line: 260 ]] --[[ Name: setOptionFocus ]]
        -- upvalues: v49 (ref), l_IndexedWorlds_0 (copy), v85 (copy), v68 (copy)
        if v49 == "Buy" then
            v92.Frame.AmountLabel.Visible = false;
            if v91.ProductId then
                v92.Frame.RobuxLabel.Visible = true;
                v92.Frame.PriceLabel.Visible = false;
            else
                v92.Frame.PriceLabel.Visible = true;
                v92.Frame.RobuxLabel.Visible = false;
            end;
            v92.Frame.ImageColor3 = Color3.fromRGB(255, 255, 255);
            v92.Button.OriginalColor = v92.Button.Button.ImageColor3;
            v92.Frame.LayoutOrder = v91.DisplayOrder or v92.World and v92.World.Index or #l_IndexedWorlds_0 + 1;
        else
            v92.Frame.PriceLabel.Visible = false;
            v92.Frame.RobuxLabel.Visible = false;
            v92.Frame.ImageColor3 = v91.ItemValue and v91.ItemValue.Value > 0 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200);
            v92.Button.OriginalColor = v92.Button.Button.ImageColor3;
            v92.Frame.AmountLabel.Visible = true;
            v92.Frame.LayoutOrder = (v91.ItemValue and v91.ItemValue.Value > 0 and 0 or 50) + (v92.World and v92.World.Index or #l_IndexedWorlds_0 + 1);
        end;
        v85(v92.Frame.IssueLabel, v91);
        v68(v91, v92.Frame);
    end;
    local function v99(v94) --[[ Line: 298 ]] --[[ Name: setSelectedOption ]]
        -- upvalues: v49 (ref), l_ContainerFrame_0 (copy), v27 (copy), v80 (copy), v42 (ref), v93 (copy), l_ItemSelected_0 (copy), v48 (ref), v85 (copy), v24 (copy), v90 (copy)
        v49 = v94;
        for _, v96 in pairs(l_ContainerFrame_0.OptionButtons:GetChildren()) do
            if v96:IsA("ImageButton") then
                v96:SetAttribute(v27.TabSelectedAttribute, v96.Name == v94);
            end;
        end;
        v80(v94 == "Sell");
        for _, v98 in pairs(v42) do
            v93(v98.ItemData, v98);
        end;
        l_ItemSelected_0.Buy.Visible = v94 == "Buy";
        l_ItemSelected_0.Sell.Visible = v94 == "Sell";
        if v48 then
            v85(l_ItemSelected_0.IssueLabel, v48, true);
        end;
        if not v24.GetTutorialState("KeepShopItemSelected") then
            v48 = nil;
            v90();
        end;
        v90();
    end;
    local function v104(v100) --[[ Line: 330 ]] --[[ Name: setActiveOptionTabs ]]
        -- upvalues: v24 (copy), v30 (copy), l_ContainerFrame_0 (copy), v74 (copy), v49 (ref), v99 (copy), v47 (ref)
        local v101 = {
            v24.GetTutorialState("EnableShopBuy") and "Buy"
        };
        if table.find(v30, v100) then
            table.insert(v101, "Sell");
        end;
        for _, v103 in pairs(l_ContainerFrame_0.OptionButtons:GetChildren()) do
            if v103:IsA("ImageButton") then
                v74(v103, table.find(v101, v103.Name));
            end;
        end;
        if not table.find(v101, v49) then
            v99(v101[1]);
        end;
        v47 = v100;
    end;
    local function v108() --[[ Line: 351 ]] --[[ Name: setPurchaseButton ]]
        -- upvalues: v48 (ref), v32 (copy), v63 (copy), v17 (copy), v50 (ref), l_BuyButton_0 (copy), v27 (copy), v13 (copy), v8 (copy)
        if not v48 then
            return;
        else
            local v105 = v48.ItemValue and not v32:CanGiveValueItem(v48.ItemValue) or false;
            if v48.Category == "Tools" and v32:GetAmountToPurchaseOfTool(v48.Name, 1) <= 0 then
                v105 = true;
            elseif v48.Category == "ItemSet" then
                v105 = v63() == 1;
            end;
            local l_v48_0 = v48;
            if not v17.IsItemPurchasable(l_v48_0, nil, "GeneralStore") or v105 or v48.Buy and not v32:CanAffordItem(v48.Buy * v50, "Coins") or v48.Buy and v50 <= 0 then
                l_BuyButton_0.Image = v27.GreyButtonImage;
                l_BuyButton_0.ImageColor3 = v27.GreyButtonColor;
                l_BuyButton_0.UpperLabel.Image = v27.GreyButtonUpperImage;
                l_BuyButton_0.UpperLabel.ImageColor3 = v27.GreyButtonUpperColor;
                l_BuyButton_0.UpperLabel.TextLabel.TextColor3 = v27.GreyButtonColor;
                l_BuyButton_0.UpperLabel.PriceLabel.TextColor3 = v27.GreyButtonColor;
                l_BuyButton_0.UpperLabel.PriceLabel.RobuxIcon.ImageColor3 = v27.GreyButtonColor;
                l_BuyButton_0:SetAttribute(v27.SelectedAttribute, true);
                if v105 then
                    l_BuyButton_0.UpperLabel.PriceLabel.Visible = false;
                    l_BuyButton_0.UpperLabel.TextLabel.Text = "Max Owned";
                    l_BuyButton_0.UpperLabel.TextLabel.Visible = true;
                    return;
                else
                    l_BuyButton_0.UpperLabel.TextLabel.Text = "Buy";
                    if v48.ProductId then
                        l_BuyButton_0.UpperLabel.PriceLabel.Visible = true;
                        l_BuyButton_0.UpperLabel.TextLabel.Visible = false;
                        return;
                    else
                        l_BuyButton_0.UpperLabel.TextLabel.Visible = true;
                        l_BuyButton_0.UpperLabel.PriceLabel.Visible = false;
                        return;
                    end;
                end;
            else
                l_BuyButton_0.Image = "rbxassetid://15169825226";
                l_BuyButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
                l_BuyButton_0.UpperLabel.Image = "rbxassetid://15169825226";
                l_BuyButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
                l_BuyButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
                l_BuyButton_0.UpperLabel.PriceLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
                l_BuyButton_0.UpperLabel.PriceLabel.RobuxIcon.ImageColor3 = Color3.fromRGB(4, 96, 70);
                l_BuyButton_0.UpperLabel.TextLabel.Text = "Buy";
                if v48.ProductId then
                    l_BuyButton_0.UpperLabel.PriceLabel.Visible = true;
                    l_BuyButton_0.UpperLabel.TextLabel.Visible = false;
                    local v107 = v13.GetProductInfo(v48.ProductId, Enum.InfoType.Product);
                    if v107 and v107.PriceInRobux then
                        l_BuyButton_0.UpperLabel.PriceLabel.Text = v8.splice(v107.PriceInRobux);
                    else
                        l_BuyButton_0.UpperLabel.PriceLabel.Text = "N/A";
                    end;
                else
                    l_BuyButton_0.UpperLabel.TextLabel.Visible = true;
                    l_BuyButton_0.UpperLabel.PriceLabel.Visible = false;
                end;
                l_BuyButton_0:SetAttribute(v27.SelectedAttribute, false);
                return;
            end;
        end;
    end;
    local function v111(v109, v110) --[[ Line: 433 ]] --[[ Name: setAmountToBuy ]]
        -- upvalues: v48 (ref), v32 (copy), v50 (ref), v108 (copy), l_AmountInputBox_0 (copy), v27 (copy), v8 (copy), v56 (copy)
        if v109 and #tostring(v109) > 0 then
            v109 = v48.ItemValue and v32:GetAmountToPurchase(v48.ItemValue, v109) or 1;
            v50 = v109;
            v108();
            l_AmountInputBox_0.TextColor3 = v48.ItemValue and v50 >= v32:GetResourceLimit(v48.ItemValue.Name) - v48.ItemValue.Value and v27.AmountErrorColor or v27.AmountCorrectColor;
            if v110 then
                v109 = v8.splice(v109);
            end;
            l_AmountInputBox_0.Text = v109;
        else
            v50 = 0;
        end;
        v108();
        v56:Fire();
    end;
    local function v112() --[[ Line: 460 ]] --[[ Name: setSellButton ]]
        -- upvalues: v48 (ref), v63 (copy), v51 (ref), l_SellButton_0 (copy), v27 (copy)
        if not v48 then
            return;
        elseif v63() <= 0 or v51 <= 0 then
            l_SellButton_0.Image = v27.GreyButtonImage;
            l_SellButton_0.ImageColor3 = v27.GreyButtonColor;
            l_SellButton_0.UpperLabel.Image = v27.GreyButtonUpperImage;
            l_SellButton_0.UpperLabel.ImageColor3 = v27.GreyButtonUpperColor;
            l_SellButton_0.UpperLabel.TextLabel.TextColor3 = v27.GreyButtonColor;
            l_SellButton_0:SetAttribute(v27.SelectedAttribute, true);
            return;
        else
            l_SellButton_0.Image = "rbxassetid://15160590069";
            l_SellButton_0.ImageColor3 = Color3.fromRGB(86, 12, 6);
            l_SellButton_0.UpperLabel.Image = "rbxassetid://15108957403";
            l_SellButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
            l_SellButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
            l_SellButton_0:SetAttribute(v27.SelectedAttribute, false);
            return;
        end;
    end;
    local function v115(v113, v114) --[[ Line: 482 ]] --[[ Name: setAmountToSell ]]
        -- upvalues: v32 (copy), v48 (ref), v51 (ref), v112 (copy), l_AmountInputBox_1 (copy), v63 (copy), v27 (copy), v8 (copy), v57 (copy)
        if v113 and #tostring(v113) > 0 then
            v113 = v32:GetAmountToUse(v48.ItemValue, v113);
            v51 = v113;
            v112();
            l_AmountInputBox_1.TextColor3 = v63() <= v113 and v27.AmountErrorColor or v27.AmountCorrectColor;
            if v114 then
                v113 = v8.splice(v113);
            end;
            l_AmountInputBox_1.Text = v113;
        else
            v51 = 0;
        end;
        v112();
        v57:Fire();
    end;
    local function v117() --[[ Line: 506 ]] --[[ Name: setAmountOwned ]]
        -- upvalues: v63 (copy), l_ItemSelected_0 (copy), v8 (copy), v108 (copy), v111 (copy), l_AmountInputBox_0 (copy), l_AmountInputBox_1 (copy), v112 (copy), v115 (copy)
        local v116 = v63();
        l_ItemSelected_0.AmountLabel.Text = "x" .. v8.splice(v116);
        v108();
        v111(l_AmountInputBox_0.Text, true);
        l_AmountInputBox_1.Text = v116 > 0 and l_AmountInputBox_1.Text or "";
        v112();
        v115(l_AmountInputBox_1.Text, true);
    end;
    local function v120() --[[ Line: 520 ]] --[[ Name: setPriceLabel ]]
        -- upvalues: v48 (ref), l_ItemSelected_0 (copy), v8 (copy), v51 (ref), v50 (ref)
        if not v48 then
            return;
        else
            for _, v119 in pairs({
                l_ItemSelected_0.Sell, 
                l_ItemSelected_0.Buy
            }) do
                if v48[v119.Name] then
                    v119.PriceLabel.Text = v8.splice((v119.Name == "Sell" and math.max(1, v51) or math.max(1, v50)) * v48[v119.Name]);
                end;
            end;
            return;
        end;
    end;
    local function v135(v121) --[[ Line: 537 ]] --[[ Name: selectItem ]]
        -- upvalues: v44 (copy), l_ItemSelected_0 (copy), v7 (copy), v10 (copy), v25 (copy), v48 (ref), v32 (copy), v108 (copy), v117 (copy), v56 (copy), v120 (copy), v57 (copy), v47 (ref), l_BuyButton_0 (copy), v85 (copy), v90 (copy), v115 (copy), l_AmountInputBox_0 (copy), v111 (copy)
        v44:DoCleaning();
        l_ItemSelected_0.NameLabel.Text = v7.GetDisplayName(v121.Name, v121);
        v44:GiveTask(v10.CreateDropShadowLabel(l_ItemSelected_0.NameLabel));
        local v122 = v25.CreateItemImage(l_ItemSelected_0.ItemLabel, v121.Name, true);
        v44:GiveTask(v122);
        v48 = v121;
        if v121.PurchaseAmount then
            local v123 = v25.CreateItemImage(l_ItemSelected_0.ItemLabel, v121.Name, true);
            for _, v125 in pairs({
                v123, 
                v123.ImageLabel
            }) do
                v125.ZIndex = v125.ZIndex + 2;
            end;
            v123.Position = UDim2.new(0.65, 0, 0.5, 0);
            v44:GiveTask(v123);
            v122.Position = UDim2.new(0.35, 0, 0.5, 0);
        end;
        if v121.Category == "Tools" or v121.Category == "ItemSet" then
            v44:GiveTask(v32.PlayerData.Tools.ChildAdded:Connect(function() --[[ Line: 564 ]]
                -- upvalues: v108 (ref), v117 (ref)
                v108();
                v117();
            end));
            v44:GiveTask(v32.PlayerData.Tools.ChildRemoved:Connect(function() --[[ Line: 568 ]]
                -- upvalues: v108 (ref), v117 (ref)
                v108();
                v117();
            end));
            v117();
        elseif v121.ItemValue then
            v44:GiveTask(v32.BackpackLimitChangedSignal:Connect(v117));
            v44:GiveTask(v121.ItemValue:GetPropertyChangedSignal("Value"):Connect(v117));
            v117();
        else
            l_ItemSelected_0.AmountLabel.Text = "";
        end;
        v44:GiveTask(v56:Connect(v120));
        v44:GiveTask(v57:Connect(v120));
        if v121.ProductId or not v121.ItemValue and v47 ~= "Tools" then
            l_ItemSelected_0.Image = "rbxassetid://7188603129";
            for _, v127 in pairs(l_ItemSelected_0.Buy:GetChildren()) do
                v127.Visible = v127 == l_BuyButton_0;
            end;
            for _, v129 in pairs(l_ItemSelected_0.Sell:GetChildren()) do
                v129.Visible = false;
            end;
        else
            l_ItemSelected_0.Image = "rbxassetid://7316062642";
            for _, v131 in pairs(l_ItemSelected_0.Buy:GetChildren()) do
                v131.Visible = true;
            end;
            for _, v133 in pairs(l_ItemSelected_0.Sell:GetChildren()) do
                v133.Visible = true;
            end;
        end;
        v85(l_ItemSelected_0.IssueLabel, v48, true);
        v90();
        v108();
        if v121.ItemValue then
            v115(v121.ItemValue.Value, true);
            local v134 = #l_AmountInputBox_0.Text <= 0 and 1 or tonumber(l_AmountInputBox_0.Text) == 0 and 1 or l_AmountInputBox_0.Text;
            v111(v134, true);
            return;
        else
            v111(1, true);
            return;
        end;
    end;
    local function v151(v136, v137, v138) --[[ Line: 623 ]] --[[ Name: createItem ]]
        -- upvalues: v32 (copy), v17 (copy), v12 (copy), l_ContainerFrame_0 (copy), v5 (copy), v25 (copy), v10 (copy), v7 (copy), v8 (copy), v42 (ref), v93 (copy), v13 (copy), v22 (copy), v135 (copy), v26 (copy), v68 (copy), v43 (ref)
        local v139 = v32:_getItemIntValue(v136.Name);
        if not v17.IsItemPurchasable(v136, nil, "GeneralStore") and not v17.IsItemSellable(v136) then
            return;
        else
            local v140 = v139 or v136;
            local v141 = v12.new();
            local v142 = v137:FindFirstChild("Default") or l_ContainerFrame_0.TabFrames.Food.Default;
            v142.Visible = false;
            v142 = v142:Clone();
            local v143 = v5.new(v142);
            v141:GiveTask(v143);
            local v144 = v25.CreateItemImage(v142.ItemLabel, v136.Name, true);
            v141:GiveTask(v144);
            v141:GiveTask(v10.CreateDropShadowLabel(v142.NameLabel));
            v142.NameLabel.Text = v7.GetDisplayName(v136.Name, v136);
            if v136.DisplayRays then
                v142.ItemLabel.RaysLabel.ImageColor3 = v136.DisplayRays;
                v142.ItemLabel.RaysLabel.Visible = true;
            else
                v142.ItemLabel.RaysLabel.Visible = false;
            end;
            if v136.PurchaseAmount then
                local v145 = v25.CreateItemImage(v142.ItemLabel, v136.Name, true);
                for _, v147 in pairs({
                    v145, 
                    v145.ImageLabel
                }) do
                    v147.ZIndex = v147.ZIndex + 2;
                end;
                v145.Position = UDim2.new(0.65, 0, 0.5, 0);
                v141:GiveTask(v145);
                v144.Position = UDim2.new(0.35, 0, 0.5, 0);
            end;
            if v139 and v136.Category ~= "Tools" then
                v136.ItemValue = v139;
                local function v149(_) --[[ Line: 670 ]] --[[ Name: setAmountOwned ]]
                    -- upvalues: v142 (ref), v8 (ref), v139 (copy), v42 (ref), v93 (ref), v136 (copy)
                    v142.AmountLabel.Text = "x" .. v8.splice(v139.Value);
                    if v42[v139] then
                        v93(v136, v42[v139]);
                    end;
                end;
                v141:GiveTask(v139:GetPropertyChangedSignal("Value"):Connect(v149));
                v142.AmountLabel.Text = "x" .. v8.splice(v139.Value);
                if v42[v139] then
                    v93(v136, v42[v139]);
                end;
            end;
            if v136.Buy then
                v142.PriceLabel.Text = v8.splice(v136.Buy);
            elseif v136.ProductId then
                local v150 = v13.GetProductInfo(v136.ProductId, Enum.InfoType.Product);
                if v150 and v150.PriceInRobux then
                    v142.RobuxLabel.PriceLabel.Text = v8.splice(v150.PriceInRobux);
                else
                    v142.RobuxLabel.PriceLabel.Text = "N/A";
                end;
                v141:GiveTask(v10.CreateDropShadowLabel(v142.RobuxLabel.PriceLabel));
            end;
            if v136.Origin then
                v141:GiveTask(v32.PlayerData.Worlds:FindFirstChild(v136.Origin):GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 698 ]]
                    -- upvalues: v93 (ref), v136 (copy), v42 (ref), v139 (copy)
                    v93(v136, v42[v139]);
                end));
            end;
            v22.AddToolTip(v143, {
                Type = function() --[[ Line: 705 ]] --[[ Name: Type ]]
                    -- upvalues: v136 (copy)
                    if v136.Category == "Eggs" then
                        return "InventoryEgg";
                    elseif v136.Category == "Potions" then
                        return "InventoryPotions";
                    elseif v136.Category == "ItemSet" then
                        return "ItemSet";
                    else
                        return "Inventory";
                    end;
                end, 
                SubType = function() --[[ Line: 711 ]] --[[ Name: SubType ]]
                    -- upvalues: v136 (copy)
                    if v136.Category == "Food" or v136.Category == "Resources" or v136.Category == "Tools" then
                        return "Basic";
                    else
                        return v136.Category;
                    end;
                end, 
                Get = function() --[[ Line: 718 ]] --[[ Name: Get ]]
                    -- upvalues: v136 (copy)
                    return v136;
                end
            });
            v142.NameLabel.UpperLabel.TextColor3 = v136.Rarity.TextColor;
            v143:RegisterClick(v142, function() --[[ Line: 726 ]]
                -- upvalues: v135 (ref), v136 (copy)
                v135(v136);
            end);
            v42[v140] = {
                Button = v143, 
                ItemData = v136, 
                World = v26.GetWorldFromItem(v136), 
                Frame = v142, 
                Maid = v141
            };
            v68(v136, v142);
            v93(v136, v42[v140]);
            v142.Name = v136.Name;
            v142.Parent = v137;
            v141:GiveTask(v142);
            if v138 then
                v43[v139] = v42[v140];
            end;
            return;
        end;
    end;
    local function v154() --[[ Line: 754 ]] --[[ Name: cleanPotionItems ]]
        -- upvalues: v43 (ref), v42 (ref)
        for v152, v153 in pairs(v43) do
            v153.Maid:DoCleaning();
            v42[v152] = nil;
        end;
        v43 = {};
    end;
    local v170 = {
        Potions = function(v155) --[[ Line: 763 ]] --[[ Name: Potions ]]
            -- upvalues: v4 (copy), v151 (copy), v154 (copy), v17 (copy), v45 (copy)
            for _, v157 in pairs(v4.GetItemCategory(v155.Name)) do
                if v157.ProductId then
                    task.spawn(v151, v157, v155);
                end;
            end;
            local function v161() --[[ Line: 773 ]] --[[ Name: setPotionItems ]]
                -- upvalues: v154 (ref), v17 (ref), v151 (ref), v4 (ref), v155 (copy)
                v154();
                local v158 = v17.GetItemsInShop("GeneralStorePotions", v17.ShuffleValue);
                for _, v160 in pairs(v158) do
                    v151(v4.GetItemFromCategory(v160, "Potions"), v155, true);
                end;
            end;
            v45:GiveTask(v17.ShuffledShopSignal:Connect(v161));
            v45:GiveTask(v17.GetItemsCycledSignal("GeneralStorePotions"):Connect(v161));
            v161();
        end, 
        Tools = function(v162) --[[ Line: 785 ]] --[[ Name: Tools ]]
            -- upvalues: v29 (copy), v151 (copy), v4 (copy)
            for _, v164 in v29 do
                if v164.GeneralStoreToolSet then
                    v151(v164, v162);
                end;
            end;
            for _, v166 in pairs(v4.GetItemCategory(v162.Name)) do
                v151(v166, v162);
            end;
        end, 
        IntValue = function(v167) --[[ Line: 797 ]] --[[ Name: IntValue ]]
            -- upvalues: v4 (copy), v151 (copy)
            for _, v169 in pairs(v4.GetItemCategory(v167.Name)) do
                v151(v169, v167);
            end;
        end
    };
    local function _(v171) --[[ Line: 806 ]] --[[ Name: createItems ]]
        -- upvalues: v20 (copy), v170 (copy)
        local v172 = v20.getTabFromInstance(v171);
        if not v172.ContentsLoaded then
            v172.ContentsLoaded = true;
            (v170[v171.Name] or v170.IntValue)(v171);
        end;
    end;
    local function v178() --[[ Line: 817 ]] --[[ Name: cleanShop ]]
        -- upvalues: v154 (copy), v42 (ref), l_SearchTextBox_0 (copy), v48 (ref), v90 (copy), l_AmountInputBox_0 (copy), v111 (copy), l_AmountInputBox_1 (copy), v115 (copy), l_ContainerFrame_0 (copy), v20 (copy), v44 (copy), v45 (copy)
        v154();
        for _, v175 in pairs(v42) do
            v175.Maid:Destroy();
        end;
        v42 = {};
        l_SearchTextBox_0.Text = "";
        v48 = nil;
        v90();
        l_AmountInputBox_0.Text = "";
        v111(l_AmountInputBox_0.Text);
        l_AmountInputBox_1.Text = "";
        v115(l_AmountInputBox_1.Text);
        for _, v177 in pairs(l_ContainerFrame_0.TabFrames:GetChildren()) do
            v20.CleanContents(v177);
        end;
        v44:DoCleaning();
        v45:DoCleaning();
    end;
    v27.GuiStateChangedSignal:Connect(function() --[[ Line: 847 ]]
        -- upvalues: v24 (copy), v99 (copy), v49 (ref), v20 (copy), l_GeneralStoreGui_0 (copy), v104 (copy)
        if not v24.GetTutorialState("EnableShopBuy") then
            v99("Sell");
            return;
        else
            v99(v49);
            local v179 = v20.getOpenedTab(l_GeneralStoreGui_0);
            if v179 then
                v104(v179.Name);
            end;
            return;
        end;
    end);
    v10.CreateInputTextBox(l_AmountInputBox_0, v111, true);
    v10.CreateInputTextBox(l_AmountInputBox_1, v115, true);
    for _, v181 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
        if v181:IsA("ImageButton") then
            local v182 = l_ContainerFrame_0.TabFrames[v181.Name];
            v10.manageScrollFrame(v182.UIGridLayout, v182);
            v20.AddTab(v182, {
                ParentFrame = l_GeneralStoreGui_0, 
                Button = v181
            });
            v20.AddStateCallback(v182, "OnOpen", function() --[[ Line: 876 ]]
                -- upvalues: v182 (copy), v20 (copy), v170 (copy), v104 (copy)
                local l_v182_0 = v182;
                local v184 = v20.getTabFromInstance(l_v182_0);
                if not v184.ContentsLoaded then
                    v184.ContentsLoaded = true;
                    (v170[l_v182_0.Name] or v170.IntValue)(l_v182_0);
                end;
                v104(v182.Name);
            end);
            v6.new(v181);
            v6:RegisterClick(v181, function() --[[ Line: 883 ]]
                -- upvalues: v181 (copy), v27 (copy), v24 (copy), v20 (copy), v182 (copy)
                if v181:GetAttribute(v27.SelectedAttribute) == true then
                    return;
                else
                    local v185 = v24.GetTutorialState("ShopTabsToOpen");
                    if type(v185) == "string" and v181.Name ~= v185 then
                        v24.NotifyCannotDoAction("ShopTabsToOpen");
                        return;
                    else
                        v20.OpenTab(v182);
                        return;
                    end;
                end;
            end);
        end;
    end;
    for _, v187 in pairs(l_ContainerFrame_0.OptionButtons:GetChildren()) do
        if v187:IsA("ImageButton") then
            v6.new(v187);
            v6:RegisterClick(v187, function() --[[ Line: 905 ]]
                -- upvalues: v187 (copy), v27 (copy), v24 (copy), v99 (copy)
                if v187:GetAttribute(v27.SelectedAttribute) == true then
                    return;
                elseif not v24.CanDoActionInTutorial("EnableShop" .. v187.Name) then
                    return;
                else
                    v99(v187.Name);
                    return;
                end;
            end);
        end;
    end;
    v99("Buy");
    l_SearchTextBox_0:GetPropertyChangedSignal("Text"):Connect(v71);
    v6.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v6:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 922 ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy)
        v9.CloseMainFrame(l_ContainerFrame_0);
    end);
    v6.new(l_BuyButton_0);
    v6:RegisterClick(l_BuyButton_0, function() --[[ Line: 928 ]]
        -- upvalues: v48 (ref), v13 (copy), l_LocalPlayer_0 (copy), v50 (ref), v32 (copy), v54 (copy)
        if v48.ProductId then
            v13.PromptPurchase(l_LocalPlayer_0, v48.ProductId, "Product");
            return;
        elseif v50 > 0 and not v32:CanAffordItem(v48.Buy * v50, "Coins") then
            v13.PromptCurrencyFromReason("CantAfford", v32, v48.Buy * v50, "Coins");
            return;
        else
            v54:FireServer({
                ItemName = v48.Name, 
                Amount = v50
            });
            return;
        end;
    end);
    v6.new(l_SellButton_0);
    v6:RegisterClick(l_SellButton_0, function() --[[ Line: 972 ]]
        -- upvalues: v55 (copy), v48 (ref), v51 (ref)
        v55:FireServer({
            ItemName = v48.Name, 
            Amount = v51
        });
    end);
    v9.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v9.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v188) --[[ Line: 983 ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy), v10 (copy), v32 (copy), v6 (copy), v58 (ref), v20 (copy), l_GeneralStoreGui_0 (copy), v15 (copy), l_Coins_0 (copy), v108 (copy), v22 (copy), v5 (copy), l_ItemSelected_0 (copy), v48 (ref), v45 (copy), v17 (copy), v81 (copy), l_TimeSeed_0 (copy), v24 (copy)
        local v189 = v9.getFrameFromInstance(l_ContainerFrame_0);
        if not v189.Opened then
            v189.Opened = true;
            v10.CreateCurrencyLabel(l_ContainerFrame_0.CoinLabel, v32.PlayerData.Currency.Coins);
            v6.new(l_ContainerFrame_0.CoinLabel.PurchaseButton);
            v6:RegisterClick(l_ContainerFrame_0.CoinLabel.PurchaseButton, function() --[[ Line: 993 ]]
                -- upvalues: v58 (ref), v20 (ref), l_GeneralStoreGui_0 (ref), v15 (ref), l_ContainerFrame_0 (ref)
                v58 = v20.getOpenedTab(l_GeneralStoreGui_0).Name;
                v15.CoinPrompt(l_ContainerFrame_0);
            end);
            l_Coins_0:GetPropertyChangedSignal("Value"):Connect(v108);
            v22.AddToolTip(v5.new(l_ItemSelected_0), {
                Type = "Capacity", 
                Get = function() --[[ Line: 1003 ]] --[[ Name: Get ]]
                    -- upvalues: v48 (ref)
                    return v48;
                end, 
                CanShow = function() --[[ Line: 1006 ]] --[[ Name: CanShow ]]
                    -- upvalues: v48 (ref), v32 (ref)
                    if not v48 then
                        return;
                    elseif v48.NotPurchasable or v48.ProductId then
                        return;
                    else
                        return v32:_getResourceValue(v48.Name);
                    end;
                end
            });
        end;
        if not v189.ContentsLoaded then
            v189.ContentsLoaded = true;
            v45:GiveTask(v17.ShuffledShopSignal:Connect(v81));
            v45:GiveTask(l_TimeSeed_0.TimeChanged:Connect(v81));
            v81();
        end;
        local v190 = v58 or v188 or v24.GetTutorialState("OpenDefaultShopTab") and "Potions" or "Food";
        v20.OpenTab(l_ContainerFrame_0.TabFrames[v190]);
        v58 = nil;
    end);
    v9.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v178);
    task.spawn(function() --[[ Line: 1034 ]]
        -- upvalues: v11 (copy), v4 (copy), v24 (copy), v9 (copy), l_ContainerFrame_0 (copy), v32 (copy)
        local v191 = v11.new(v4.GetWorkspaceInteraction("GeneralStore"));
        v191.OnEntered:Connect(function() --[[ Line: 1036 ]]
            -- upvalues: v24 (ref), v9 (ref), l_ContainerFrame_0 (ref), v32 (ref)
            if not v24.CanDoActionInTutorial("InteractZones") then
                return;
            else
                v9.OpenMainFrame(l_ContainerFrame_0, {
                    DisableControls = true
                });
                v32.PostTutorialAnalyticsWrapper:TaskCompleted("VisitStore");
                return;
            end;
        end);
        v191.OnLeave:Connect(function() --[[ Line: 1048 ]]
            -- upvalues: v9 (ref), l_ContainerFrame_0 (ref)
            v9.CloseMainFrame(l_ContainerFrame_0);
        end);
    end);
    return v0;
end;