local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
if not v3.GetWorkspaceInteraction("WorldShop", 0) then
    return v0;
else
    local v4 = l_Sonar_0("Button");
    local v5 = l_Sonar_0("Button3D");
    local v6 = l_Sonar_0("CosmeticsService");
    local v7 = l_Sonar_0("DisplayUtils");
    local v8 = l_Sonar_0("FormatNumber");
    local v9 = l_Sonar_0("GuiManager");
    local v10 = l_Sonar_0("GuiUtils");
    local v11 = l_Sonar_0("InteractZoneClass");
    local v12 = l_Sonar_0("Maid");
    local v13 = l_Sonar_0("MarketplaceService");
    local v14 = l_Sonar_0("NotificationsClient");
    local v15 = l_Sonar_0("PlotThemeService");
    local v16 = l_Sonar_0("PremiumShopGui");
    local v17 = l_Sonar_0("RemoteUtils");
    local v18 = l_Sonar_0("ShopService");
    local v19 = l_Sonar_0("StorageUtils");
    local v20 = l_Sonar_0("ToolTipClient");
    local v21 = l_Sonar_0("TutorialService");
    local v22 = l_Sonar_0("ViewportUtils");
    local v23 = l_Sonar_0("WorldService");
    local v24 = l_Sonar_0("Constants");
    local v25 = v23.GetWorldName();
    local v26 = l_Sonar_0(v19.Get("WorldShops"));
    local v27 = l_Sonar_0("PlayerWrapper").GetClient();
    local _ = v27.PlayerData.Currency.Coins;
    local l_ContainerFrame_0 = v10.GetPlayerGui():WaitForChild("WorldShopGui").ContainerFrame;
    local l_PurchaseButton_0 = l_ContainerFrame_0.SideFrame.PurchaseButton;
    local v31 = v12.new();
    local v32 = v12.new();
    local v33 = nil;
    local v34 = nil;
    local v35 = v17.GetRemoteEvent("PurchaseWorldItemRemote");
    local v36 = v12.new();
    local function v37() --[[ Line: 68 ]] --[[ Name: canPurchaseItem ]]
        -- upvalues: v33 (ref), v6 (copy), v27 (copy), v15 (copy), v34 (ref), v18 (copy)
        if v33.ItemType == "Cosmetics" and v6.IsCosmeticOwned(v27.PlayerData, v33.Name) or v33.ItemType == "PlotThemes" and v15.IsPlotThemeOwned(v27.PlayerData, v33.Name) or v33.ItemType == "Buildings" and v27.BuildingRecipesData:FindFirstChild(v33.Name) then
            return "AlreadyOwned";
        elseif not v27:CanAffordItem(v33.Buy * 1, v34.Name) then
            return "CantAfford";
        elseif not v18.IsItemUnlocked(v33, v27.PlayerData) then
            return "WorldLocked";
        elseif v33.ItemType ~= "Cosmetics" and v27:GetAmountToPurchase(v33.ItemValue, 1) <= 0 then
            return "MaxOwned";
        else
            return true;
        end;
    end;
    local function v39() --[[ Line: 100 ]] --[[ Name: setPurchaseButton ]]
        -- upvalues: v33 (ref), v37 (copy), l_PurchaseButton_0 (copy), v24 (copy)
        if not v33 then
            return;
        else
            local v38 = v37();
            if v38 ~= true then
                l_PurchaseButton_0.Image = v24.GreyButtonImage;
                l_PurchaseButton_0.ImageColor3 = v24.GreyButtonColor;
                l_PurchaseButton_0.UpperLabel.Image = v24.GreyButtonUpperImage;
                l_PurchaseButton_0.UpperLabel.ImageColor3 = v24.GreyButtonUpperColor;
                l_PurchaseButton_0.UpperLabel.TextLabel.TextColor3 = v24.GreyButtonColor;
                l_PurchaseButton_0:SetAttribute(v24.SelectedAttribute, true);
            else
                l_PurchaseButton_0.Image = "rbxassetid://15169825226";
                l_PurchaseButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
                l_PurchaseButton_0.UpperLabel.Image = "rbxassetid://15169825226";
                l_PurchaseButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
                l_PurchaseButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
                l_PurchaseButton_0:SetAttribute(v24.SelectedAttribute, false);
            end;
            l_PurchaseButton_0.UpperLabel.TextLabel.Text = v38 == "AlreadyOwned" and "Owned" or "Buy";
            l_PurchaseButton_0.UpperLabel.TextLabel.Text = v38 == "MaxOwned" and "Max Owned" or l_PurchaseButton_0.UpperLabel.TextLabel.Text;
            return;
        end;
    end;
    local function v41() --[[ Line: 128 ]] --[[ Name: setAmountOwned ]]
        -- upvalues: l_ContainerFrame_0 (copy), v8 (copy), v33 (ref), v27 (copy), v24 (copy), v39 (copy)
        l_ContainerFrame_0.SideFrame.AmountLabel.Text = v8.splice(v33.ItemValue.Value);
        local l_v27_ResourceLimit_0 = v27:GetResourceLimit(v33.Name, v33.Category);
        l_ContainerFrame_0.SideFrame.AmountLabel.TextColor3 = l_v27_ResourceLimit_0 <= v33.ItemValue.Value and v24.AmountErrorColor or v24.AmountCorrectColor;
        v39();
    end;
    local function _() --[[ Line: 140 ]] --[[ Name: setSelectedFrame ]]
        -- upvalues: v33 (ref), l_ContainerFrame_0 (copy)
        if v33 then
            l_ContainerFrame_0.SideFrame.Visible = true;
        else
            l_ContainerFrame_0.SideFrame.Visible = false;
        end;
        l_ContainerFrame_0.NoneSelected.Visible = not l_ContainerFrame_0.SideFrame.Visible;
    end;
    local function v47(v43) --[[ Line: 150 ]] --[[ Name: selectItem ]]
        -- upvalues: v31 (copy), v33 (ref), l_ContainerFrame_0 (copy), v7 (copy), v22 (copy), v8 (copy), v34 (ref), v27 (copy), v41 (copy), v39 (copy)
        v31:DoCleaning();
        v33 = v43;
        l_ContainerFrame_0.SideFrame.NameLabel.Text = v7.GetDisplayName(v43.Name, v43);
        local v44 = v22.CreateItemImage(l_ContainerFrame_0.SideFrame.ItemLabel, v43.Name, true);
        v31:GiveTask(v44);
        l_ContainerFrame_0.SideFrame.PriceLabel.Text = v8.splice(v43.Buy);
        l_ContainerFrame_0.SideFrame.PriceLabel.CoinIcon.Image = v34.Image;
        l_ContainerFrame_0.SideFrame.PriceLabel.TextColor3 = v34.TextColor;
        l_ContainerFrame_0.SideFrame.PriceLabel.TextStrokeColor3 = v34.TextStrokeColor;
        if v33 then
            l_ContainerFrame_0.SideFrame.Visible = true;
        else
            l_ContainerFrame_0.SideFrame.Visible = false;
        end;
        l_ContainerFrame_0.NoneSelected.Visible = not l_ContainerFrame_0.SideFrame.Visible;
        local l_RecipeLabel_0 = l_ContainerFrame_0.SideFrame.RecipeLabel;
        local v46 = false;
        if v33.ItemType == "Buildings" then
            v46 = v33.RecipeRequired;
        end;
        l_RecipeLabel_0.Visible = v46;
        if not v33.ItemValue then
            l_ContainerFrame_0.SideFrame.Image = "rbxassetid://7188603129";
            l_ContainerFrame_0.SideFrame.AmountLabel.Visible = false;
            l_ContainerFrame_0.SideFrame.AmountTextLabel.Visible = false;
            if v33.ItemType == "Cosmetics" then
                l_ContainerFrame_0.SideFrame.CosmeticLabel.Text = "This is a cosmetic item!";
            elseif v33.ItemType == "PlotThemes" then
                l_ContainerFrame_0.SideFrame.CosmeticLabel.Text = "This is a theme for base plots!";
            elseif v33.ItemType == "Buildings" then
                l_ContainerFrame_0.SideFrame.CosmeticLabel.Text = "This is a building recipe!";
            end;
            l_ContainerFrame_0.SideFrame.CosmeticLabel.Visible = true;
        else
            l_ContainerFrame_0.SideFrame.Image = "rbxassetid://7188599339";
            l_ContainerFrame_0.SideFrame.AmountLabel.Visible = true;
            l_ContainerFrame_0.SideFrame.AmountTextLabel.Visible = true;
            l_ContainerFrame_0.SideFrame.CosmeticLabel.Visible = false;
            v31:GiveTask(v27.BackpackLimitChangedSignal:Connect(v41));
            v31:GiveTask(v33.ItemValue:GetPropertyChangedSignal("Value"):Connect(v41));
            v41();
        end;
        v39();
    end;
    local function v56() --[[ Line: 200 ]] --[[ Name: setShopItems ]]
        -- upvalues: v26 (copy), v25 (copy), l_ContainerFrame_0 (copy), v3 (copy), v27 (copy), v7 (copy), v8 (copy), v34 (ref), v22 (copy), v32 (copy), v10 (copy), v4 (copy), v47 (copy), v20 (copy)
        local v48 = v26[v25];
        for _, v50 in pairs(v48.Items) do
            local v51 = l_ContainerFrame_0.ItemsFrame.Default:Clone();
            l_ContainerFrame_0.ItemsFrame.Default.Visible = false;
            local v52 = v3.GetObjectFromName(v50);
            v52.ItemValue = v27:_getItemIntValue(v50);
            v51.Name = v50;
            v51.NameLabel.Text = v7.GetDisplayName(v52.Name, v52);
            v51.PriceLabel.Text = v8.splice(v52.Buy);
            v51.PriceLabel.CoinIcon.Image = v34.Image;
            v51.PriceLabel.TextColor3 = v34.TextColor;
            v51.PriceLabel.TextStrokeColor3 = v34.TextStrokeColor;
            local v53 = v22.CreateItemImage(v51.ItemLabel, v52.Name, true);
            v32:GiveTask(v53);
            v32:GiveTask(v10.CreateDropShadowLabel(v51.NameLabel));
            v51.NameLabel.UpperLabel.TextColor3 = v52.Rarity.TextColor;
            local l_RecipeLabel_1 = v51.RecipeLabel;
            local v55 = false;
            if v52.ItemType == "Buildings" then
                v55 = v52.RecipeRequired;
            end;
            l_RecipeLabel_1.Visible = v55;
            v51.Visible = true;
            v51.Parent = l_ContainerFrame_0.ItemsFrame;
            v32:GiveTask(v51);
            l_RecipeLabel_1 = v4.new(v51);
            v32:GiveTask(l_RecipeLabel_1);
            l_RecipeLabel_1:RegisterClick(v51, function() --[[ Line: 235 ]]
                -- upvalues: v47 (ref), v52 (copy)
                v47(v52);
            end);
            v20.AddToolTip(l_RecipeLabel_1, {
                Type = function() --[[ Line: 241 ]] --[[ Name: Type ]]
                    -- upvalues: v52 (copy)
                    if v52.Category == "Eggs" then
                        return "InventoryEgg";
                    elseif v52.Category == "Potions" then
                        return "InventoryPotions";
                    else
                        return "Inventory";
                    end;
                end, 
                SubType = function() --[[ Line: 246 ]] --[[ Name: SubType ]]
                    -- upvalues: v52 (copy)
                    if v52.Category == "Food" or v52.Category == "Resources" then
                        return "Basic";
                    else
                        return v52.Category;
                    end;
                end, 
                Get = function() --[[ Line: 253 ]] --[[ Name: Get ]]
                    -- upvalues: v52 (copy)
                    return v52;
                end
            });
        end;
    end;
    local function v60() --[[ Line: 261 ]] --[[ Name: guiOpened ]]
        -- upvalues: v26 (copy), v25 (copy), v34 (ref), v3 (copy), v9 (copy), l_ContainerFrame_0 (copy), v5 (copy), v16 (copy), v10 (copy), l_PurchaseButton_0 (copy), v33 (ref), v37 (copy), v14 (copy), v18 (copy), v13 (copy), v27 (copy), v35 (copy), v39 (copy), v36 (copy), v56 (copy)
        local v57 = v26[v25];
        v34 = v3.GetCurrencyFromName(v57.Currency);
        local v58 = v9.getFrameFromInstance(l_ContainerFrame_0);
        if not v58.Opened then
            v58.Opened = true;
            v5.new(l_ContainerFrame_0.CoinLabel.PurchaseButton);
            v5:RegisterClick(l_ContainerFrame_0.CoinLabel.PurchaseButton, function() --[[ Line: 271 ]]
                -- upvalues: v16 (ref), l_ContainerFrame_0 (ref)
                v16.CoinPrompt(l_ContainerFrame_0);
            end);
            v10.CreateDropShadowLabel(l_ContainerFrame_0.SideFrame.NameLabel);
            v5.new(l_PurchaseButton_0);
            v5:RegisterClick(l_PurchaseButton_0, function() --[[ Line: 280 ]]
                -- upvalues: v33 (ref), v37 (ref), v14 (ref), v18 (ref), v13 (ref), v27 (ref), v34 (ref), v35 (ref)
                if not v33 then
                    return;
                else
                    local v59 = v37();
                    if v59 ~= true then
                        v14.Notify({
                            Message = v18.GetIssueFromReason(v59), 
                            Type = "WorldShop" .. v59, 
                            Preset = "Red"
                        });
                        v13.PromptCurrencyFromReason(v59, v27, v33.Buy, v34.Name);
                        return;
                    else
                        v35:FireServer({
                            Amount = 1, 
                            Name = v33.Name
                        });
                        return;
                    end;
                end;
            end);
            v27.PlayerData.Worlds[v25]:GetPropertyChangedSignal("Value"):Connect(v39);
            v27.PlayerData.Cosmetics.ChildAdded:Connect(v39);
            v27.PlayerData.PlotThemes.ChildAdded:Connect(v39);
            v27.PlayerData.BuildingRecipes.ChildAdded:Connect(v39);
        end;
        v36:GiveTask(v10.CreateCurrencyLabel(l_ContainerFrame_0.CoinLabel, v27:_getCurrencyValue(v34.Name)));
        l_ContainerFrame_0.CoinLabel.CoinIcon.Image = v34.Image;
        v36:GiveTask(v27:_getCurrencyValue(v34.Name):GetPropertyChangedSignal("Value"):Connect(v39));
        l_ContainerFrame_0.CoinLabel.PurchaseButton.Visible = v34.Name == "Coins";
        if not v58.ContentsLoaded then
            v58.ContentsLoaded = true;
            v56();
        end;
    end;
    local function v61() --[[ Line: 326 ]] --[[ Name: cleanShopItems ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy), v33 (ref), v32 (copy), v31 (copy)
        v9.CleanContents(l_ContainerFrame_0);
        v33 = nil;
        v32:DoCleaning();
        v31:DoCleaning();
    end;
    v5.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v5:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 338 ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy)
        v9.CloseMainFrame(l_ContainerFrame_0);
    end);
    v9.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v9.AddStateCallback(l_ContainerFrame_0, "OnOpen", function() --[[ Line: 346 ]]
        -- upvalues: v33 (ref), l_ContainerFrame_0 (copy), v60 (copy)
        if v33 then
            l_ContainerFrame_0.SideFrame.Visible = true;
        else
            l_ContainerFrame_0.SideFrame.Visible = false;
        end;
        l_ContainerFrame_0.NoneSelected.Visible = not l_ContainerFrame_0.SideFrame.Visible;
        v60();
    end);
    v9.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v61);
    local v62 = v11.new(v3.GetWorkspaceInteraction("WorldShop"));
    v62.OnEntered:Connect(function() --[[ Line: 354 ]]
        -- upvalues: v21 (copy), v11 (copy), v9 (copy), l_ContainerFrame_0 (copy), v27 (copy)
        if not v21.CanDoActionInTutorial("InteractZones") then
            return;
        elseif not v11.CanInteractWithZone() then
            return;
        else
            v9.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true
            });
            v27.PostTutorialAnalyticsWrapper:TaskCompleted("VisitStore");
            return;
        end;
    end);
    v62.OnLeave:Connect(function() --[[ Line: 370 ]]
        -- upvalues: v9 (copy), l_ContainerFrame_0 (copy)
        v9.CloseMainFrame(l_ContainerFrame_0);
    end);
    return v0;
end;