local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
if not v2.GetWorkspaceInteraction("Alchemy") then
    return {};
else
    local v3 = l_Sonar_0("AlchemyService");
    local v4 = l_Sonar_0("Button");
    local v5 = l_Sonar_0("Button3D");
    local v6 = l_Sonar_0("DisplayUtils");
    local v7 = l_Sonar_0("FormatNumber");
    local v8 = l_Sonar_0("GuiManager");
    local v9 = l_Sonar_0("GuiUtils");
    local v10 = l_Sonar_0("InteractZoneClass");
    local v11 = l_Sonar_0("InventoryGui");
    local v12 = l_Sonar_0("Maid");
    local v13 = l_Sonar_0("MarketplaceService");
    local v14 = l_Sonar_0("NotificationsClient");
    local v15 = l_Sonar_0("RemoteUtils");
    local v16 = l_Sonar_0("StorageUtils");
    local v17 = l_Sonar_0("TabManager");
    local v18 = l_Sonar_0("TimeUtils");
    local v19 = l_Sonar_0("ToolTipClient");
    local v20 = l_Sonar_0("TutorialService");
    local v21 = l_Sonar_0("ViewportUtils");
    local v22 = l_Sonar_0(v16.Get("ItemRarity"));
    local v23 = l_Sonar_0("Constants");
    local l_ProductId_0 = l_Sonar_0(v16.Get("OtherProducts")).AlchemyBottles.ProductId;
    local _ = v3.MaxBottles;
    local l_BottleWait_0 = v3.BottleWait;
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v28 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_AlchemyData_0 = v28.AlchemyData;
    local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
    local l_AlchemyGui_0 = l_PlayerGui_0:WaitForChild("AlchemyGui");
    local l_ContainerFrame_0 = l_AlchemyGui_0:WaitForChild("ContainerFrame");
    local _ = l_ContainerFrame_0:WaitForChild("TabFrames"):WaitForChild("Factory");
    local l_Brewery_0 = l_ContainerFrame_0:WaitForChild("TabFrames"):WaitForChild("Brewery");
    local l_SelectedFrame_0 = l_Brewery_0:WaitForChild("SelectedFrame");
    local l_BrewButton_0 = l_SelectedFrame_0:WaitForChild("BrewButton");
    local l_ClaimButton_0 = l_Brewery_0:WaitForChild("ClaimButton");
    local l_Alchemy_0 = l_PlayerGui_0:WaitForChild("InventoryGui"):WaitForChild("ContainerFrame"):WaitForChild("SelectFrames"):WaitForChild("SelectFrames"):WaitForChild("Alchemy");
    local l_SalvageButton_0 = l_Alchemy_0:WaitForChild("SalvageButton");
    local l_AmountInputBox_0 = l_Alchemy_0:WaitForChild("AmountInputBox");
    local v41 = v12.new();
    local v42 = v12.new();
    local v43 = nil;
    local v44 = nil;
    local v45 = v12.new();
    local v46 = 0;
    local v47 = nil;
    local v48 = nil;
    local v49 = v12.new();
    local l_AlchemyTimer_0 = v3.AlchemyTimer;
    local v51 = v15.GetRemoteFunction("RecycleResourceRemote");
    local v52 = v15.GetRemoteFunction("BrewPotionRemote");
    local v53 = v15.GetRemoteEvent("ClaimBottleRemote");
    local function v54() --[[ Line: 83 ]] --[[ Name: setInventorySalvageButton ]]
        -- upvalues: v44 (ref), v46 (ref), l_SalvageButton_0 (copy), v23 (copy)
        if v44.Value <= 0 or v46 <= 0 then
            l_SalvageButton_0.Image = v23.GreyButtonImage;
            l_SalvageButton_0.ImageColor3 = v23.GreyButtonColor;
            l_SalvageButton_0.UpperLabel.Image = v23.GreyButtonUpperImage;
            l_SalvageButton_0.UpperLabel.ImageColor3 = v23.GreyButtonUpperColor;
            l_SalvageButton_0.UpperLabel.TextLabel.TextColor3 = v23.GreyButtonColor;
            l_SalvageButton_0:SetAttribute(v23.SelectedAttribute, true);
            return;
        else
            l_SalvageButton_0.Image = "rbxassetid://15160590069";
            l_SalvageButton_0.ImageColor3 = Color3.fromRGB(86, 12, 6);
            l_SalvageButton_0.UpperLabel.Image = "rbxassetid://15108957403";
            l_SalvageButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(226, 54, 63);
            l_SalvageButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(92, 17, 13);
            l_SalvageButton_0:SetAttribute(v23.SelectedAttribute, false);
            return;
        end;
    end;
    local function v57(v55, v56) --[[ Line: 102 ]] --[[ Name: setAmountToSalvage ]]
        -- upvalues: v44 (ref), v28 (copy), v46 (ref), v54 (copy), l_AmountInputBox_0 (copy), v23 (copy), v7 (copy)
        if not v44 then
            return;
        else
            if v55 and #tostring(v55) > 0 then
                v55 = v28:GetAmountToUse(v44, v55);
                v46 = v55;
                v54();
                l_AmountInputBox_0.TextColor3 = v44.Value <= v55 and v23.AmountErrorColor or v23.AmountCorrectColor;
                if v56 then
                    v55 = v7.splice(v55);
                end;
                l_AmountInputBox_0.Text = v55;
            else
                v46 = 0;
            end;
            v54();
            return;
        end;
    end;
    local function v58() --[[ Line: 129 ]] --[[ Name: setAmountOwned ]]
        -- upvalues: v54 (copy), v44 (ref), l_AmountInputBox_0 (copy), v57 (copy)
        v54();
        if v44.Value <= 0 then
            l_AmountInputBox_0.Text = "";
            v57(l_AmountInputBox_0.Text);
            return;
        else
            v57(l_AmountInputBox_0.Text, not l_AmountInputBox_0:IsFocused());
            return;
        end;
    end;
    local function _(v59, v60) --[[ Line: 141 ]] --[[ Name: setIssueLabel ]]
        -- upvalues: v3 (copy), v47 (ref)
        local v61 = v3.CanRecycleItem(nil, v60, nil, v47);
        if v61 == true then
            v59.Visible = false;
            return;
        else
            v59.ReasonLabel.Text = v3.GetIssueFromReason(v61, v60, v47);
            v59.Visible = true;
            return;
        end;
    end;
    local function v66(v63) --[[ Line: 152 ]] --[[ Name: selectInventoryItem ]]
        -- upvalues: v11 (copy), l_Alchemy_0 (copy), v45 (copy), v43 (ref), v44 (ref), v57 (copy), v58 (copy), v54 (copy), l_AmountInputBox_0 (copy), v3 (copy), v47 (ref)
        if not v11.IsFrameSelected(l_Alchemy_0) then
            return;
        else
            v45:DoCleaning();
            v43 = v63;
            v44 = v63.ItemValue;
            v57(v44.Value, true);
            v45:GiveTask(v63.ItemValue:GetPropertyChangedSignal("Value"):Connect(v58));
            v54();
            if v44.Value <= 0 then
                l_AmountInputBox_0.Text = "";
                v57(l_AmountInputBox_0.Text);
            else
                v57(l_AmountInputBox_0.Text, not l_AmountInputBox_0:IsFocused());
            end;
            local l_IssueLabel_0 = l_Alchemy_0.IssueLabel;
            local v65 = v3.CanRecycleItem(nil, v63, nil, v47);
            if v65 == true then
                l_IssueLabel_0.Visible = false;
                return;
            else
                l_IssueLabel_0.ReasonLabel.Text = v3.GetIssueFromReason(v65, v63, v47);
                l_IssueLabel_0.Visible = true;
                return;
            end;
        end;
    end;
    local function v67() --[[ Line: 172 ]] --[[ Name: setTimeLabel ]]
        -- upvalues: l_Brewery_0 (copy), v18 (copy), l_AlchemyTimer_0 (copy)
        l_Brewery_0.TimerLabel.Text = "New Potions in " .. v18.FormatString(l_AlchemyTimer_0:GetTime());
    end;
    local function v68() --[[ Line: 177 ]] --[[ Name: setBottlesLabel ]]
        -- upvalues: l_Brewery_0 (copy), l_AlchemyData_0 (copy), v23 (copy)
        l_Brewery_0.BottlesLabel.Text = l_AlchemyData_0.Bottles.Value;
        l_Brewery_0.BottlesLabel.TextColor3 = l_AlchemyData_0.Bottles.Value <= 0 and v23.AmountErrorColor or v23.AmountCorrectColor;
    end;
    local function _() --[[ Line: 184 ]] --[[ Name: setSelectedFrame ]]
        -- upvalues: l_SelectedFrame_0 (copy), v48 (ref), l_Brewery_0 (copy)
        l_SelectedFrame_0.Visible = v48 and true or false;
        l_Brewery_0.NoneSelected.Visible = not l_SelectedFrame_0.Visible;
    end;
    local function v70() --[[ Line: 190 ]] --[[ Name: setBrewButton ]]
        -- upvalues: v3 (copy), l_AlchemyData_0 (copy), v48 (ref), l_BrewButton_0 (copy), v23 (copy)
        if v3.CanBrewPotion(l_AlchemyData_0, v48.Name) ~= true then
            l_BrewButton_0.Image = v23.GreyButtonImage;
            l_BrewButton_0.ImageColor3 = v23.GreyButtonColor;
            l_BrewButton_0.UpperLabel.Image = v23.GreyButtonUpperImage;
            l_BrewButton_0.UpperLabel.ImageColor3 = v23.GreyButtonUpperColor;
            l_BrewButton_0.UpperLabel.TextLabel.TextColor3 = v23.GreyButtonColor;
            l_BrewButton_0:SetAttribute(v23.SelectedAttribute, true);
            return;
        else
            l_BrewButton_0.Image = "rbxassetid://15160590069";
            l_BrewButton_0.ImageColor3 = Color3.fromRGB(52, 18, 100);
            l_BrewButton_0.UpperLabel.Image = "rbxassetid://6936306893";
            l_BrewButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(61, 19, 104);
            l_BrewButton_0:SetAttribute(v23.SelectedAttribute, false);
            return;
        end;
    end;
    local function v72() --[[ Line: 208 ]] --[[ Name: setClaimButton ]]
        -- upvalues: v3 (copy), l_AlchemyData_0 (copy), l_ClaimButton_0 (copy), v23 (copy), v18 (copy), l_BottleWait_0 (copy)
        local v71 = v3.CanClaimBottle(l_AlchemyData_0);
        if v71 ~= true then
            l_ClaimButton_0.Image = v23.GreyButtonImage;
            l_ClaimButton_0.ImageColor3 = v23.GreyButtonColor;
            l_ClaimButton_0.UpperLabel.Image = v23.GreyButtonUpperImage;
            l_ClaimButton_0.UpperLabel.ImageColor3 = v23.GreyButtonUpperColor;
            l_ClaimButton_0.UpperLabel.TextLabel.TextColor3 = v23.GreyButtonColor;
            l_ClaimButton_0:SetAttribute(v23.SelectedAttribute, true);
            if v71 == "BottleTime" then
                l_ClaimButton_0.UpperLabel.TextLabel.Text = v18.FormatString(l_AlchemyData_0.LastBottle.Value + l_BottleWait_0 - v18.Get());
                return;
            else
                l_ClaimButton_0.UpperLabel.TextLabel.Text = "Max Bottles";
                return;
            end;
        else
            l_ClaimButton_0.Image = "rbxassetid://15169825226";
            l_ClaimButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
            l_ClaimButton_0.UpperLabel.Image = "rbxassetid://15169825226";
            l_ClaimButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
            l_ClaimButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
            l_ClaimButton_0.UpperLabel.TextLabel.Text = "Claim Bottle";
            l_ClaimButton_0:SetAttribute(v23.SelectedAttribute, false);
            return;
        end;
    end;
    local function _(v73, v74, v75) --[[ Line: 237 ]] --[[ Name: setPotionAmountColor ]]
        -- upvalues: v23 (copy)
        v73.TextColor3 = v75 <= v74 and v23.AmountCorrectColor or v23.AmountErrorColor;
    end;
    local function v79(v77) --[[ Line: 242 ]] --[[ Name: selectPotion ]]
        -- upvalues: v49 (copy), v48 (ref), l_SelectedFrame_0 (copy), v6 (copy), v9 (copy), v21 (copy), v3 (copy), l_AlchemyData_0 (copy), v23 (copy), v70 (copy), l_Brewery_0 (copy)
        v49:DoCleaning();
        v48 = v77;
        l_SelectedFrame_0.NameLabel.Text = v6.GetDisplayName(v77.Name, v77);
        v49:GiveTask(v9.CreateDropShadowLabel(l_SelectedFrame_0.NameLabel));
        v49:GiveTask(v21.CreateItemImage(l_SelectedFrame_0.ItemLabel, v77.Name, true));
        local v78 = v3.GetElixirForPotion(v77.Name);
        l_SelectedFrame_0.ElixirAmountLabel.Text = v78;
        v49:GiveTask(l_AlchemyData_0.Elixir:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 256 ]]
            -- upvalues: l_SelectedFrame_0 (ref), l_AlchemyData_0 (ref), v78 (copy), v23 (ref)
            l_SelectedFrame_0.ElixirAmountLabel.TextColor3 = l_AlchemyData_0.Elixir.Value >= v78 and v23.AmountCorrectColor or v23.AmountErrorColor;
        end));
        l_SelectedFrame_0.ElixirAmountLabel.TextColor3 = v78 <= l_AlchemyData_0.Elixir.Value and v23.AmountCorrectColor or v23.AmountErrorColor;
        l_SelectedFrame_0.BottlesAmountLabel.Text = 1;
        v49:GiveTask(l_AlchemyData_0.Bottles:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 263 ]]
            -- upvalues: l_SelectedFrame_0 (ref), l_AlchemyData_0 (ref), v23 (ref)
            l_SelectedFrame_0.BottlesAmountLabel.TextColor3 = l_AlchemyData_0.Bottles.Value >= 1 and v23.AmountCorrectColor or v23.AmountErrorColor;
        end));
        l_SelectedFrame_0.BottlesAmountLabel.TextColor3 = l_AlchemyData_0.Bottles.Value >= 1 and v23.AmountCorrectColor or v23.AmountErrorColor;
        v49:GiveTask(l_AlchemyData_0.Elixir:GetPropertyChangedSignal("Value"):Connect(v70));
        v49:GiveTask(l_AlchemyData_0.Bottles:GetPropertyChangedSignal("Value"):Connect(v70));
        v70();
        l_SelectedFrame_0.Visible = v48 and true or false;
        l_Brewery_0.NoneSelected.Visible = not l_SelectedFrame_0.Visible;
    end;
    local function v86() --[[ Line: 277 ]] --[[ Name: createPotions ]]
        -- upvalues: v48 (ref), l_SelectedFrame_0 (copy), l_Brewery_0 (copy), v42 (copy), v3 (copy), v2 (copy), v21 (copy), v4 (copy), v79 (copy), v19 (copy)
        v48 = nil;
        l_SelectedFrame_0.Visible = v48 and true or false;
        l_Brewery_0.NoneSelected.Visible = not l_SelectedFrame_0.Visible;
        v42:DoCleaning();
        for _, v81 in pairs(v3.GetItemsInAlchemy()) do
            local v82 = v2.GetItemFromName(v81);
            local v83 = l_Brewery_0.PotionsFrame.Default:Clone();
            v83.Name = v81;
            l_Brewery_0.PotionsFrame.Default.Visible = false;
            local v84 = v3.GetElixirForPotion(v81);
            v83.PriceLabel.Text = v84;
            v42:GiveTask(v21.CreateItemImage(v83.ItemLabel, v82.Name, true));
            local v85 = v4.new(v83);
            v42:GiveTask(v85);
            v4:RegisterClick(v83, function() --[[ Line: 300 ]]
                -- upvalues: v79 (ref), v82 (copy)
                v79(v82);
            end);
            v19.AddToolTip(v85, {
                Type = "InventoryPotions", 
                SubType = "Potions", 
                Get = function() --[[ Line: 308 ]] --[[ Name: Get ]]
                    -- upvalues: v82 (copy)
                    return v82;
                end
            });
            v83.Visible = true;
            v83.Parent = l_Brewery_0.PotionsFrame;
            v42:GiveTask(v83);
        end;
    end;
    local v100 = {
        Brewery = function(v87) --[[ Line: 320 ]] --[[ Name: Brewery ]]
            -- upvalues: l_ContainerFrame_0 (copy), v17 (copy), v5 (copy), l_BrewButton_0 (copy), v3 (copy), l_AlchemyData_0 (copy), v48 (ref), v14 (copy), v13 (copy), l_LocalPlayer_0 (copy), l_ProductId_0 (copy), v52 (copy), l_ReplicatedStorage_0 (copy), v68 (copy), l_Brewery_0 (copy), v23 (copy), v18 (copy), v72 (copy), l_ClaimButton_0 (copy), v53 (copy), v9 (copy), v41 (copy), v86 (copy), l_AlchemyTimer_0 (copy), v67 (copy)
            l_ContainerFrame_0.Image = "rbxassetid://7279417842";
            local v88 = v17.getTabFromInstance(v87);
            if not v88.Opened then
                v88.Opened = true;
                v5.new(l_BrewButton_0);
                v5:RegisterClick(l_BrewButton_0, function() --[[ Line: 328 ]]
                    -- upvalues: v3 (ref), l_AlchemyData_0 (ref), v48 (ref), v14 (ref), v13 (ref), l_LocalPlayer_0 (ref), l_ProductId_0 (ref), v52 (ref), l_ReplicatedStorage_0 (ref)
                    local v89 = v3.CanBrewPotion(l_AlchemyData_0, v48.Name);
                    if v89 ~= true then
                        if v89 then
                            v14.Notify({
                                Type = "Alchemy" .. v89, 
                                Message = v3.GetIssueFromReason(v89), 
                                Preset = "Red"
                            });
                        end;
                        if v89 == "NoBottles" then
                            v13.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                            return;
                        end;
                    elseif v52:InvokeServer(v48.Name) then
                        l_ReplicatedStorage_0.Assets.Audio.Alchemy.BrewSound:Play();
                    end;
                end);
                l_AlchemyData_0.Bottles:GetPropertyChangedSignal("Value"):Connect(v68);
                l_Brewery_0.BottlesLabel.Text = l_AlchemyData_0.Bottles.Value;
                l_Brewery_0.BottlesLabel.TextColor3 = l_AlchemyData_0.Bottles.Value <= 0 and v23.AmountErrorColor or v23.AmountCorrectColor;
                v18.AttachToTime(v72);
                l_AlchemyData_0.LastBottle:GetPropertyChangedSignal("Value"):Connect(v72);
                l_AlchemyData_0.Bottles:GetPropertyChangedSignal("Value"):Connect(v72);
                v5.new(v87.PurchaseBottleButton);
                v5:RegisterClick(v87.PurchaseBottleButton, function() --[[ Line: 356 ]]
                    -- upvalues: v13 (ref), l_LocalPlayer_0 (ref), l_ProductId_0 (ref)
                    v13.PromptPurchase(l_LocalPlayer_0, l_ProductId_0, "Product");
                end);
                v5.new(l_ClaimButton_0);
                v5:RegisterClick(l_ClaimButton_0, function() --[[ Line: 361 ]]
                    -- upvalues: v53 (ref)
                    v53:FireServer();
                end);
                v72();
                v9.CreateCurrencyLabel(v87.ElixirLabel, l_LocalPlayer_0.Data.Alchemy.Elixir);
            end;
            local v90 = v17.getTabFromInstance(v87);
            if not v90.ContentsLoaded then
                v90.ContentsLoaded = true;
                v41:GiveTask(v3.OnItemsCycled:Connect(v86));
                v86();
                v41:GiveTask(l_AlchemyTimer_0.TimeChanged:Connect(v67));
                l_Brewery_0.TimerLabel.Text = "New Potions in " .. v18.FormatString(l_AlchemyTimer_0:GetTime());
            end;
        end, 
        Factory = function(v91) --[[ Line: 381 ]] --[[ Name: Factory ]]
            -- upvalues: l_ContainerFrame_0 (copy), v17 (copy), l_AlchemyData_0 (copy), v22 (copy), v41 (copy), v5 (copy), v11 (copy), v47 (ref), v3 (copy)
            l_ContainerFrame_0.Image = "rbxassetid://7279694350";
            local v92 = v17.getTabFromInstance(v91);
            if not v92.ContentsLoaded then
                v92.ContentsLoaded = true;
                for _, v94 in pairs(v91.ElixirFrame:GetChildren()) do
                    if v94:IsA("ImageLabel") then
                        local v95 = l_AlchemyData_0.Rarities[v94.Name];
                        local l_ElixirRecyleAmount_0 = v22[v94.Name].Alchemy.ElixirRecyleAmount;
                        v41:GiveTask(v95:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 396 ]] --[[ Name: setElixirAmount ]]
                            -- upvalues: v94 (copy), v95 (copy), l_ElixirRecyleAmount_0 (copy)
                            v94.AmountLabel.Text = v95.Value .. "/" .. l_ElixirRecyleAmount_0;
                            local v97 = math.clamp(v95.Value / l_ElixirRecyleAmount_0, 0, 1);
                            v94.BarFrame.BarLabel.Size = UDim2.new(1, 0, v97, 0);
                        end));
                        v94.AmountLabel.Text = v95.Value .. "/" .. l_ElixirRecyleAmount_0;
                        local v98 = math.clamp(v95.Value / l_ElixirRecyleAmount_0, 0, 1);
                        v94.BarFrame.BarLabel.Size = UDim2.new(1, 0, v98, 0);
                        v41:GiveTask(v5.new(v94.FillButton));
                        v5:RegisterClick(v94.FillButton, function() --[[ Line: 406 ]]
                            -- upvalues: v11 (ref), v47 (ref), v22 (ref), v94 (copy), v3 (ref), l_ContainerFrame_0 (ref)
                            v11.CreateTabFrames({
                                "Food", 
                                "Resources", 
                                "Potions"
                            });
                            v11.SetSelectFrame("Alchemy");
                            v11.SetActiveTabs({
                                "Food", 
                                "Resources", 
                                "Potions"
                            });
                            v47 = v22[v94.Name];
                            v11.SetIssueCheck(function(v99) --[[ Line: 416 ]]
                                -- upvalues: v3 (ref), v47 (ref)
                                return v3.CanRecycleItem(nil, v99, nil, v47) ~= true;
                            end);
                            v11.OpenWithReturnFrame(l_ContainerFrame_0, "Food");
                        end);
                    end;
                end;
            end;
        end
    };
    local function v103() --[[ Line: 428 ]] --[[ Name: cleanAlchemy ]]
        -- upvalues: v41 (copy), v42 (copy), l_ContainerFrame_0 (copy), v17 (copy), v49 (copy), v48 (ref), l_SelectedFrame_0 (copy), l_Brewery_0 (copy)
        v41:DoCleaning();
        v42:DoCleaning();
        for _, v102 in pairs(l_ContainerFrame_0.TabFrames:GetChildren()) do
            v17.CleanContents(v102);
        end;
        v49:DoCleaning();
        v48 = nil;
        l_SelectedFrame_0.Visible = v48 and true or false;
        l_Brewery_0.NoneSelected.Visible = not l_SelectedFrame_0.Visible;
    end;
    v11.GetItemSelectedSignal("Alchemy"):Connect(v66);
    v9.CreateInputTextBox(l_AmountInputBox_0, v57, true);
    v5.new(l_SalvageButton_0);
    v5:RegisterClick(l_SalvageButton_0, function() --[[ Line: 448 ]]
        -- upvalues: v46 (ref), v51 (copy), v43 (ref)
        if v46 <= 0 then
            return;
        else
            v51:InvokeServer({
                [v43.Name] = v46
            });
            return;
        end;
    end);
    v5.new(l_ContainerFrame_0:WaitForChild("CloseButton"));
    v5:RegisterClick(l_ContainerFrame_0:WaitForChild("CloseButton"), function() --[[ Line: 459 ]]
        -- upvalues: v8 (copy), l_ContainerFrame_0 (copy)
        v8.CloseMainFrame(l_ContainerFrame_0);
    end);
    v8.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.55, 0)
    });
    v8.AddStateCallback(l_ContainerFrame_0, "OnCleanup", v103);
    v8.AddStateCallback(l_ContainerFrame_0, "OnOpen", function(v104) --[[ Line: 470 ]]
        -- upvalues: v17 (copy), l_ContainerFrame_0 (copy)
        if v104 ~= "Brewery" then
            return;
        else
            v17.OpenTab(l_ContainerFrame_0.TabFrames.Brewery);
            return;
        end;
    end);
    for _, v106 in pairs(l_ContainerFrame_0.TabButtons:GetChildren()) do
        if v106:IsA("ImageButton") then
            local v107 = l_ContainerFrame_0.TabFrames[v106.Name];
            v17.AddTab(v107, {
                ParentFrame = l_AlchemyGui_0, 
                Button = v106
            });
            v17.AddStateCallback(v107, "OnOpen", function() --[[ Line: 487 ]]
                -- upvalues: v100 (copy), v106 (copy), v107 (copy)
                if not v100[v106.Name] then
                    return;
                else
                    v100[v106.Name](v107);
                    return;
                end;
            end);
            v5.new(v106);
            v5:RegisterClick(v106, function() --[[ Line: 496 ]]
                -- upvalues: v17 (copy), v107 (copy)
                v17.OpenTab(v107);
            end);
        end;
    end;
    local v108 = v10.new(v2.GetWorkspaceInteraction("Alchemy"));
    v108.OnEntered:Connect(function() --[[ Line: 502 ]]
        -- upvalues: v20 (copy), v10 (copy), v8 (copy), l_ContainerFrame_0 (copy)
        if not v20.CanDoActionInTutorial("InteractZones") then
            return;
        elseif not v10.CanInteractWithZone() then
            return;
        else
            v8.OpenMainFrame(l_ContainerFrame_0, {
                DisableControls = true, 
                CallbackArgs = {
                    "Brewery"
                }
            });
            return;
        end;
    end);
    v108.OnLeave:Connect(function() --[[ Line: 516 ]]
        -- upvalues: v8 (copy), l_ContainerFrame_0 (copy)
        v8.CloseMainFrame(l_ContainerFrame_0);
    end);
    return {};
end;