local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Array");
local v5 = l_Sonar_0("Button");
local v6 = l_Sonar_0("Button3D");
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GuiManager");
local v12 = l_Sonar_0("GuiSignals");
local v13 = l_Sonar_0("GuiUtils");
local v14 = l_Sonar_0("Maid");
local v15 = l_Sonar_0("MarketplaceService");
local v16 = l_Sonar_0("NotificationSignals");
local v17 = l_Sonar_0("PremiumShopState");
local v18 = l_Sonar_0("PremiumShopUtils");
local v19 = l_Sonar_0("StorageUtils");
local v20 = l_Sonar_0("TabManager");
local v21 = l_Sonar_0("TimeUtils");
local v22 = l_Sonar_0("TitlesService");
local v23 = l_Sonar_0("ToolTipClient");
local v24 = l_Sonar_0("Constants");
local l_CosmeticTraits_0 = l_Sonar_0(v19.Get("Genetics")).CosmeticTraits;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v27 = l_Sonar_0("PlayerWrapper").GetClient();
local l_PremiumShopGui_0 = v13.GetPlayerGui("PremiumShopGui").PremiumShopGui;
local l_ContainerFrame_0 = l_PremiumShopGui_0.ContainerFrame;
local l_EventContainerFrame_0 = l_PremiumShopGui_0.EventContainerFrame;
local l_ViewFrame_0 = l_ContainerFrame_0.ViewFrame;
local l_InnerFrame_0 = l_ViewFrame_0.InnerFrame;
local l_ViewFrame_1 = l_EventContainerFrame_0.ViewFrame;
local l_InnerFrame_1 = l_ViewFrame_1.InnerFrame;
local v35 = {};
local v36 = v14.new();
local v37 = false;
local function v45(v38, v39) --[[ Line: 59 ]] --[[ Name: createBundleFrame ]]
    -- upvalues: v35 (copy), l_ContainerFrame_0 (copy), v14 (copy), v17 (copy)
    local v40 = tostring(v38.ProductId);
    assert(v40, "Bundle Id could not be found");
    local v41 = v35[v40];
    if v41 ~= nil then
        v41:DoCleaning();
    end;
    local l_Default_0 = l_ContainerFrame_0.TabFrames.Bundles.Default;
    l_Default_0.Visible = false;
    l_Default_0.TimerLabel.Visible = false;
    l_Default_0.DeveloperFrame.Visible = false;
    local v43 = v39 and v39:FindFirstChild(v38.Name);
    local v44 = v43 or l_Default_0:Clone();
    v44.Name = v38.Name;
    v44.BestValueBanner.Visible = v38.BestValue;
    v44.Parent = v39 or l_ContainerFrame_0.TabFrames.Bundles;
    if not v41 then
        v41 = v14.new();
    end;
    v35[v40] = v41;
    assert(v41, "Luau");
    if not v43 then
        v41:GiveTask(v44);
    end;
    v41:LinkToInstance(v44);
    v17.OpenMaid:GiveTask(v41);
    return v44, v41;
end;
local function v50(v46, v47) --[[ Line: 96 ]] --[[ Name: setupBundleVisuals ]]
    -- upvalues: v24 (copy), v18 (copy)
    v46.BundleImageLabel.Image = typeof(v47.Image) == "string" and v47.Image or string.format(v24.ImageString, v47.Image);
    v46.BundleImageLabel.ImageRectSize = v47.ImageRectSize or v46.BundleImageLabel.ImageRectSize;
    v46.HeaderLabel.ImageColor3 = v47.Header.ImageColor3;
    v46.HeaderLabel.NameLabel.Text = v47.Header.NameLabel.Text;
    v46.HeaderLabel.NameLabel.UpperLabel.Text = v46.HeaderLabel.NameLabel.Text;
    v46.HeaderLabel.NameLabel.TextColor3 = v47.Header.NameLabel.Lower.TextColor3;
    v46.HeaderLabel.NameLabel.TextStrokeColor3 = v47.Header.NameLabel.Lower.TextStrokeColor3;
    v46.HeaderLabel.NameLabel.UpperLabel.TextColor3 = v47.Header.NameLabel.Upper.TextColor3;
    v46.HeaderLabel.NameLabel.UpperLabel.TextStrokeColor3 = v47.Header.NameLabel.Upper.TextStrokeColor3;
    v18.AddGradient(v47.HeaderGradient, v46.HeaderLabel);
    v18.AddGradient(v47.NameLabelGradient, v46.HeaderLabel.NameLabel.UpperLabel);
    v46.SaleLabel.Visible = v47.OnSale;
    if not v47.Developer then
        return nil, nil;
    else
        local v48, v49 = v18.SetDeveloperInfoToFrame(v46.DeveloperFrame, v47, 0);
        v46.DeveloperFrame.Visible = true;
        return v48, v49;
    end;
end;
local function v58(v51, v52, v53, v54) --[[ Line: 128 ]] --[[ Name: setupBundleTimer ]]
    -- upvalues: v21 (copy), v13 (copy)
    if not v52.RemoveTime or v52.IsComingSoon == true then
        return;
    else
        local function v56() --[[ Line: 138 ]] --[[ Name: refreshTimerLabel ]]
            -- upvalues: v52 (copy), v21 (ref), v54 (copy), v51 (copy)
            local v55 = v52.RemoveTime - v21.Get();
            if v55 <= 0 and not v54 then
                v51:Destroy();
                return;
            else
                v51.TimerLabel.Text = v21.FormatString(v55);
                return;
            end;
        end;
        v13.CreateDropShadowLabel(v51.TimerLabel);
        v51.TimerLabel.Visible = true;
        v53:GiveTask(v21.AttachToTime(v56));
        local v57 = v52.RemoveTime - v21.Get();
        if v57 <= 0 and not v54 then
            v51:Destroy();
            return;
        else
            v51.TimerLabel.Text = v21.FormatString(v57);
            return;
        end;
    end;
end;
local function v65(v59, v60, v61) --[[ Line: 155 ]] --[[ Name: setupComingSoonOverlay ]]
    -- upvalues: v16 (copy), v7 (copy)
    local v62 = v60.IsComingSoon == true;
    local l_ComingSoonOverlay_0 = v59.ComingSoonOverlay;
    l_ComingSoonOverlay_0.Visible = v62;
    if not v62 then
        return;
    else
        local l_NameLabel_0 = l_ComingSoonOverlay_0.NameLabel;
        l_NameLabel_0.TextColor3 = v60.Header.NameLabel.Lower.TextColor3;
        l_NameLabel_0.TextStrokeColor3 = v60.Header.NameLabel.Lower.TextStrokeColor3;
        l_NameLabel_0.UpperLabel.TextColor3 = v60.Header.NameLabel.Upper.TextColor3;
        l_NameLabel_0.UpperLabel.TextStrokeColor3 = v60.Header.NameLabel.Upper.TextStrokeColor3;
        v61:GiveTask((v59.MouseButton1Click:Connect(function() --[[ Line: 170 ]]
            -- upvalues: v16 (ref), v7 (ref), v60 (copy)
            v16.Notify:Fire({
                Type = "ComingSoon", 
                Preset = "Blue", 
                Message = ("The %* will be available soon!"):format((v7.GetDisplayName(v60.Name, v60)))
            });
        end)));
        return;
    end;
end;
local function v71(v66, v67) --[[ Line: 181 ]] --[[ Name: selectBundleFrame ]]
    -- upvalues: l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), v18 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy)
    local v68 = if not v67 and l_ContainerFrame_0.TabFrames.Bundles:FindFirstChild(v66.Name) then l_ContainerFrame_0 else l_EventContainerFrame_0;
    if not v68.Visible then
        v68 = l_ContainerFrame_0.Visible and l_ContainerFrame_0 or l_EventContainerFrame_0.Visible and l_EventContainerFrame_0 or v68;
        while not v68:FindFirstChild(v66.Name, true) do
            task.wait();
        end;
    end;
    local v69 = v18.HasBundleGotMainReward(v66);
    local v70 = if v66.Developer then l_InnerFrame_0.RewardsFrame.DeveloperFrame else if v69 then l_InnerFrame_0.RewardsFrame.MainFrame else l_InnerFrame_0.RewardsFrame.NoMainFrame;
    if v68 == l_EventContainerFrame_0 or v67 then
        v70 = v69 and l_InnerFrame_1.RewardsFrame.MainFrame or l_InnerFrame_1.RewardsFrame.NoMainFrame;
    end;
    return v68, v70;
end;
local function v76(v72, v73, v74) --[[ Line: 224 ]] --[[ Name: setupBundleHeader ]]
    -- upvalues: l_EventContainerFrame_0 (copy), l_ContainerFrame_0 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy)
    local v75 = nil;
    v75 = if v73 == l_EventContainerFrame_0 then v73.TabFrames.Featured[v72.Name].HeaderLabel:Clone() else v73.TabFrames.Bundles[v72.Name].HeaderLabel:Clone();
    v75.Position = UDim2.new(0.5, 0, 0.057, 0);
    v75.Size = UDim2.new(0.45, 0, 0.144, 0);
    v75.Parent = v73 == l_ContainerFrame_0 and l_InnerFrame_0 or l_InnerFrame_1;
    v75.ZIndex = 14;
    v75.NameLabel.ZIndex = v75.ZIndex + 1;
    v75.NameLabel.UpperLabel.ZIndex = v75.NameLabel.ZIndex + 1;
    v74:GiveTask(v75);
end;
local function v94(v77, v78, v79) --[[ Line: 241 ]] --[[ Name: createMainRewards ]]
    -- upvalues: v18 (copy), v10 (copy), v7 (copy), v13 (copy), l_CosmeticTraits_0 (copy), v5 (copy), v23 (copy), v24 (copy)
    local v80, v81 = v18.HasBundleGotMainReward(v77);
    if not v80 then
        return;
    else
        local function v92(v82, v83) --[[ Line: 248 ]] --[[ Name: createMainReward ]]
            -- upvalues: v10 (ref), v7 (ref), v79 (copy), v13 (ref), v18 (ref), l_CosmeticTraits_0 (ref), v5 (ref), v23 (ref), v24 (ref)
            local v84 = v10.GetObjectFromName(v82.Name);
            local l_NameLabel_1 = v83:FindFirstChild("NameLabel");
            assert(l_NameLabel_1, "Name label does not exist");
            l_NameLabel_1.Text = v7.GetDisplayName(v84.Name, v84);
            v79:GiveTask(v13.CreateDropShadowLabel(l_NameLabel_1));
            local l_UpperLabel_0 = l_NameLabel_1:FindFirstChild("UpperLabel");
            assert(l_UpperLabel_0, "Name label upper does not exist");
            l_UpperLabel_0.TextColor3 = v84.Rarity.Name == "Common" and Color3.fromRGB(255, 255, 255) or v84.Rarity.TextColor;
            v79:GiveTask(v18.CreateViewportForItem(v83.ItemLabel, v84));
            local l_Cosmetic_0 = v83:FindFirstChild("Cosmetic");
            if l_Cosmetic_0 then
                local v88 = l_CosmeticTraits_0[v82.CosmeticTrait or ""];
                l_Cosmetic_0.Visible = v88 ~= nil;
                l_Cosmetic_0.Image = v88 and v88.Image or "";
            end;
            local v89 = v5.new(v83, {
                NoHoverColor = true
            });
            v79:GiveTask(v89);
            v23.AddToolTip(v89, {
                Type = function() --[[ Line: 278 ]] --[[ Name: Type ]]
                    -- upvalues: v84 (copy), v82 (copy)
                    if v84.ItemType == "ItemSet" then
                        return "ItemSet";
                    elseif v84.Category == "Potions" then
                        return "InventoryPotions";
                    elseif v84.Category == "Cosmetics" then
                        return "Inventory";
                    elseif v84.Category == "Eggs" then
                        return "InventoryEgg";
                    elseif v84.ItemType == "Dragons" and v82.CosmeticTrait then
                        return "ListWithImages";
                    else
                        return "SingleName";
                    end;
                end, 
                SubType = function() --[[ Line: 293 ]] --[[ Name: SubType ]]
                    -- upvalues: v84 (copy)
                    return v84.Category;
                end, 
                Get = function() --[[ Line: 296 ]] --[[ Name: Get ]]
                    -- upvalues: v84 (copy), v82 (copy), l_CosmeticTraits_0 (ref), v24 (ref), v7 (ref)
                    if v84.ItemType == "Dragons" and v82.CosmeticTrait then
                        local v90 = l_CosmeticTraits_0[v82.CosmeticTrait or ""];
                        local v91 = {
                            {
                                Text = "Cosmetic Trait: " .. v82.CosmeticTrait, 
                                Image = v90.Image or "", 
                                Value = "", 
                                TextPresetColors = v24.PresetColors.White, 
                                ValuePresetColors = v24.PresetColors.White
                            }
                        };
                        return {
                            Text = v7.GetDisplayName(v84.Name, v84), 
                            TextPresetColors = v84.Rarity or v24.PresetColors.White
                        }, v91;
                    else
                        return v84;
                    end;
                end
            });
        end;
        v92(v80, v78.Main);
        local l_Main2_0 = v78:FindFirstChild("Main2");
        if l_Main2_0 then
            l_Main2_0.Visible = v81 ~= nil;
        end;
        if v81 and l_Main2_0 then
            v92(v81, l_Main2_0);
            v78.Main.AnchorPoint = Vector2.new(0.5, 1);
            v78.Main.Size = UDim2.fromScale(0.195, 1);
            v78.Main.Position = UDim2.fromScale(0.5, 0.5);
            return;
        else
            v78.Main.AnchorPoint = Vector2.new(0.5, 0.5);
            v78.Main.Size = UDim2.fromScale(0.31, 0.739);
            v78.Main.Position = UDim2.fromScale(0.5, 0.5);
            return;
        end;
    end;
end;
local function v123(v95, v96, v97) --[[ Line: 334 ]] --[[ Name: processItemsAndCompensation ]]
    -- upvalues: v18 (copy), v10 (copy), v22 (copy), v27 (copy), v9 (copy), v7 (copy), v13 (copy), v5 (copy), v23 (copy), v4 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy)
    local v98, v99 = v18.HasBundleGotMainReward(v95);
    local v100 = 0;
    local v101 = 0;
    local v102 = nil;
    local v103 = "";
    local v104 = 0;
    for v105, v106 in v95.Contents do
        if v105 == "Title" or v105 == "UGC" then
            v106 = {
                [v106] = 1
            };
        end;
        for v107, v108 in v106 do
            if v108 ~= v98 and (not v99 or v108 ~= v99) then
                local v109 = v10.GetObjectFromName(v107) or v22.GetTitleFromName(v107);
                local v110 = type(v108) == "number" and v108 or 1;
                local v111 = v98 and v96.Left.Default:Clone() or v96.TopFrame.Default:Clone();
                local v112 = v10.GetItemOwnershipInfo(v109.ItemType);
                local v113 = v112 and v112.Get(v27, v107) or false;
                if v113 then
                    local l_v109_0 = v109;
                    if v102 then
                        v104 = v104 + v95.Compensation;
                        v102.AmountLabel.Text = "x" .. v9.splice(v104);
                    else
                        v100 = v100 + 1;
                        v101 = v101 + 1;
                        v109 = v10.GetCurrencyFromName("Coins");
                        v110 = v95.Compensation;
                        v104 = v110;
                    end;
                    if v103 ~= "" then
                        v103 = v103 .. ", ";
                    end;
                    v103 = v103 .. v7.GetDisplayName(l_v109_0.Name, l_v109_0);
                    if l_v109_0.ItemType == "Title" then
                        v103 = v103 .. " Title";
                    end;
                else
                    v101 = v101 + 1;
                    v100 = v100 + 1;
                end;
                do
                    local l_v109_1 = v109;
                    if not v113 or not v102 then
                        if v113 then
                            v102 = v111;
                        end;
                        if l_v109_1.ItemType == "Title" then
                            v111.Name = "1" .. v107;
                            v111.TitleLabel.Visible = true;
                            v111.TitleNameLabel.Visible = true;
                            v111.NameLabel.Visible = false;
                            v111.AmountLabel.Visible = false;
                            v111.TitleNameLabel.Text = l_v109_1.Name;
                            v97:GiveTask(v13.CreateDropShadowLabel(v111.TitleNameLabel));
                            v111.TitleNameLabel.UpperLabel.TextColor3 = l_v109_1.TextColor;
                            v111.TitleNameLabel.UpperLabel.TextStrokeColor3 = l_v109_1.TextStrokeColor;
                            if l_v109_1.Gradient then
                                l_v109_1.Gradient:Clone().Parent = v111.TitleNameLabel.UpperLabel;
                            end;
                        else
                            v111.Name = "2" .. v107;
                            v111.NameLabel.Text = v7.GetDisplayName(l_v109_1.Name, l_v109_1);
                            v97:GiveTask(v13.CreateDropShadowLabel(v111.NameLabel));
                            local l_AmountLabel_0 = v111.AmountLabel;
                            local v117 = false;
                            if l_v109_1.Category ~= "Accessories" then
                                v117 = false;
                                if l_v109_1.Category ~= "PlotThemes" then
                                    v117 = false;
                                    if l_v109_1.Category ~= "Cosmetics" then
                                        v117 = l_v109_1.Category ~= "Dragons";
                                    end;
                                end;
                            end;
                            l_AmountLabel_0.Visible = v117;
                            v111.AmountLabel.Text = "x" .. v9.splice(v110);
                            v111.NameLabel.UpperLabel.TextColor3 = l_v109_1.Rarity and l_v109_1.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
                            v97:GiveTask(v18.CreateViewportForItem(v111.ItemLabel, l_v109_1));
                            l_AmountLabel_0 = v5.new(v111, {
                                NoHoverColor = true
                            });
                            v97:GiveTask(l_AmountLabel_0);
                            v23.AddToolTip(l_AmountLabel_0, {
                                Type = function() --[[ Line: 447 ]] --[[ Name: Type ]]
                                    -- upvalues: v102 (ref), v111 (copy), l_v109_1 (ref)
                                    if v102 and v111 == v102 then
                                        return "NameAndDescription";
                                    elseif l_v109_1.ItemType == "ItemSet" then
                                        return "ItemSet";
                                    elseif l_v109_1.Category == "Potions" then
                                        return "InventoryPotions";
                                    elseif l_v109_1.Category == "Cosmetics" then
                                        return "Inventory";
                                    elseif l_v109_1.Category == "Eggs" then
                                        return "InventoryEgg";
                                    else
                                        return "SingleName";
                                    end;
                                end, 
                                SubType = function() --[[ Line: 462 ]] --[[ Name: SubType ]]
                                    -- upvalues: l_v109_1 (ref)
                                    return l_v109_1.Category;
                                end, 
                                Get = function() --[[ Line: 465 ]] --[[ Name: Get ]]
                                    -- upvalues: v102 (ref), v111 (copy), l_v109_1 (ref), v103 (ref)
                                    if v102 and v111 == v102 then
                                        return l_v109_1.Name or "", "Because you already own " .. v103 .. ".";
                                    else
                                        return l_v109_1;
                                    end;
                                end
                            });
                        end;
                        v111.Visible = true;
                        local v118 = v100 % 2 == 0;
                        if v95.Developer then
                            v111.Parent = v96.Left;
                        elseif v98 then
                            v111.Parent = v118 and v96.Right or v96.Left;
                        else
                            v111.Parent = v118 and v96.BottomFrame or v96.TopFrame;
                        end;
                        v97:GiveTask(v111);
                    else
                        v111:Destroy();
                    end;
                end;
            end;
        end;
        for _, v120 in v4.Chain(l_InnerFrame_0.RewardsFrame:GetChildren(), l_InnerFrame_1.RewardsFrame:GetChildren()) do
            if v120:IsA("GuiObject") then
                v120.Visible = v120 == v96;
            end;
        end;
    end;
    if not v98 then
        return;
    else
        local l_UIGridLayout_0 = v96.Left:FindFirstChildWhichIsA("UIGridLayout");
        if l_UIGridLayout_0 then
            l_UIGridLayout_0.CellSize = v101 >= 9 and UDim2.new(0.35, 0, 0.35, 0) or UDim2.new(0.47, 0, 0.47, 0);
        end;
        local l_UIGridLayout_1 = v96.Right:FindFirstChildWhichIsA("UIGridLayout");
        if l_UIGridLayout_1 then
            l_UIGridLayout_1.CellSize = v101 >= 11 and UDim2.new(0.35, 0, 0.35, 0) or UDim2.new(0.47, 0, 0.47, 0);
        end;
        return;
    end;
end;
local function v130(v124, v125) --[[ Line: 514 ]] --[[ Name: setupPriceAndButtons ]]
    -- upvalues: v15 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy), v9 (copy), v18 (copy), v17 (copy)
    v125 = v125 or v15.GetProductInfo(v15.GetProductId(v124), Enum.InfoType.Product);
    for _, v127 in {
        l_InnerFrame_0.Buttons, 
        l_InnerFrame_1.Buttons
    } do
        local l_ValueTag_0 = v127.PurchaseButton.ValueTag;
        local v129 = false;
        if v124.ValueTag ~= nil then
            v129 = v124.ValueTag ~= "";
        end;
        l_ValueTag_0.Visible = v129;
        v127.PurchaseButton.ValueTag.TextLabel.Text = v124.ValueTag or "";
        if v125 and v125.PriceInRobux then
            v127.PurchaseButton.UpperLabel.PriceLabel.Text = v9.splice(v125.PriceInRobux);
            v18.SetPurchaseButton(v127.PurchaseButton, v17.ProductsEnabled:Get());
        else
            v127.PurchaseButton.UpperLabel.PriceLabel.Text = "N/A";
            v18.SetPurchaseButton(v127.PurchaseButton, false);
        end;
        v17.ProductsEnabled:Connect(function() --[[ Line: 529 ]]
            -- upvalues: v18 (ref), v127 (copy), v17 (ref)
            v18.SetPurchaseButton(v127.PurchaseButton, v17.ProductsEnabled:Get());
        end);
    end;
end;
local function v138(v131, v132) --[[ Line: 535 ]] --[[ Name: setupGiftAndComingSoon ]]
    -- upvalues: v17 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy)
    local v133 = v131.GiftId ~= nil;
    local v134 = v131.IsComingSoon == true;
    local function _() --[[ Line: 539 ]] --[[ Name: setEnabled ]]
        -- upvalues: v133 (copy), v17 (ref), v134 (copy), l_InnerFrame_0 (ref), l_InnerFrame_1 (ref)
        local v135 = v133 and v17.GiftingEnabled:Get() and not v134;
        l_InnerFrame_0.Buttons.GiftButton.Visible = v135;
        l_InnerFrame_1.Buttons.GiftButton.Visible = v135;
    end;
    v132:GiveTask(v17.GiftingEnabled:Bind(function() --[[ Line: 546 ]]
        -- upvalues: v133 (copy), v17 (ref), v134 (copy), l_InnerFrame_0 (ref), l_InnerFrame_1 (ref)
        local v137 = v133 and v17.GiftingEnabled:Get() and not v134;
        l_InnerFrame_0.Buttons.GiftButton.Visible = v137;
        l_InnerFrame_1.Buttons.GiftButton.Visible = v137;
    end));
    l_InnerFrame_0.Buttons.PurchaseButton.Visible = v134 ~= true;
    l_InnerFrame_1.Buttons.PurchaseButton.Visible = v134 ~= true;
end;
local function v146() --[[ Line: 554 ]] --[[ Name: setupBundleConnections ]]
    -- upvalues: v8 (copy), l_InnerFrame_0 (copy), l_InnerFrame_1 (copy), v6 (copy), v0 (copy), v17 (copy), v15 (copy), l_LocalPlayer_0 (copy), v12 (copy), v5 (copy), l_ViewFrame_1 (copy)
    local v139 = v8.EventEnabled();
    local v140 = {
        l_InnerFrame_0.Buttons
    };
    if v139 then
        table.insert(v140, l_InnerFrame_1.Buttons);
    end;
    for _, v142 in v140 do
        v6.new(v142.CancelButton);
        v6:RegisterClick(v142.CancelButton, function() --[[ Line: 564 ]]
            -- upvalues: v0 (ref)
            v0.SelectBundle();
        end);
        v6.new(v142.PurchaseButton);
        v6:RegisterClick(v142.PurchaseButton, function() --[[ Line: 569 ]]
            -- upvalues: v17 (ref), v15 (ref), l_LocalPlayer_0 (ref)
            local v143 = v17.SelectedBundle:Get();
            if not v143 or not v15.IsItemUnlocked(v143) then
                return;
            else
                v15.PromptPurchase(l_LocalPlayer_0, v15.GetProductId(v143), "Product");
                return;
            end;
        end);
        v6.new(v142.GiftButton);
        v6:RegisterClick(v142.GiftButton, function() --[[ Line: 579 ]]
            -- upvalues: v17 (ref), v12 (ref), v15 (ref)
            local v144 = v17.SelectedBundle:Get();
            local v145 = v17.GiftingEnabled:Get();
            if not v144 or not v144.GiftId or not v145 then
                return;
            else
                v12.OpenGiftingGui:Fire(v15.GetProductId(v144, true));
                return;
            end;
        end);
    end;
    if v139 then
        v5.new(l_ViewFrame_1, {
            NoHoverColor = true
        });
        v5:RegisterClick(l_ViewFrame_1, function() --[[ Line: 595 ]]
            -- upvalues: v0 (ref)
            v0.SelectBundle();
        end);
    end;
end;
v0.SelectBundle = function(v147, v148) --[[ Line: 603 ]] --[[ Name: SelectBundle ]]
    -- upvalues: v36 (copy), l_ViewFrame_0 (copy), l_ViewFrame_1 (copy), v17 (copy), v71 (copy), v76 (copy), v18 (copy), v94 (copy), v123 (copy), v130 (copy), v138 (copy), v37 (ref), v146 (copy)
    v36:DoCleaning();
    if not v147 then
        l_ViewFrame_0.Visible = false;
        l_ViewFrame_1.Visible = false;
        return;
    else
        v17.SelectedBundle:Set(v147);
        local v149, v150 = v71(v147, v148);
        v76(v147, v149, v36);
        if v147.Developer then
            local v151 = v18.SetDeveloperInfoToFrame(v150.Right, v147, -15);
            v36:GiveTask(v151);
        end;
        v94(v147, v150, v36);
        v123(v147, v150, v36);
        v130(v147);
        if v147.OnSaleUpdatedSignal then
            v36:GiveTask(v147.OnSaleUpdatedSignal:Connect(function() --[[ Line: 628 ]]
                -- upvalues: v130 (ref), v147 (copy)
                v130(v147);
            end));
        end;
        l_ViewFrame_0.Visible = true;
        l_ViewFrame_1.Visible = true;
        v138(v147, v36);
        if v37 then
            return;
        else
            v37 = true;
            v146();
            return;
        end;
    end;
end;
v0.SetupBundleFrame = function(v152, v153, v154) --[[ Line: 647 ]] --[[ Name: SetupBundleFrame ]]
    -- upvalues: v5 (copy), v17 (copy), v15 (copy), l_LocalPlayer_0 (copy), v6 (copy), v0 (copy), l_EventContainerFrame_0 (copy), v9 (copy), v12 (copy)
    if not v153.IsComingSoon then
        v154:GiveTask(v5.new(v152, {
            HoverUpLabel = v152.HeaderLabel, 
            NoHoverColor = true, 
            HoverUpPosition = UDim2.new(0.5, 0, 0.8, 0)
        }));
        v5:RegisterClick(v152, function() --[[ Line: 656 ]]
            -- upvalues: v17 (ref), v15 (ref), v153 (copy), l_LocalPlayer_0 (ref)
            if not v17.ProductsEnabled:Get() or not v15.IsItemUnlocked(v153) then
                return;
            else
                v15.PromptPurchase(l_LocalPlayer_0, v15.GetProductId(v153), "Product");
                return;
            end;
        end);
    end;
    v154:GiveTask(v6.new(v152.ViewButton));
    v6:RegisterClick(v152.ViewButton, function() --[[ Line: 668 ]]
        -- upvalues: v0 (ref), v153 (copy), l_EventContainerFrame_0 (ref)
        v0.SelectBundle(v153, l_EventContainerFrame_0.Visible);
    end);
    v154:GiveTask(v6.new(v152.InspectButton));
    v6:RegisterClick(v152.InspectButton, function() --[[ Line: 672 ]]
        -- upvalues: v0 (ref), v153 (copy), l_EventContainerFrame_0 (ref)
        v0.SelectBundle(v153, l_EventContainerFrame_0.Visible);
    end);
    local function v156() --[[ Line: 677 ]] --[[ Name: updatePrice ]]
        -- upvalues: v15 (ref), v153 (copy), v152 (copy), v9 (ref)
        local v155 = v15.GetProductInfo(v15.GetProductId(v153), Enum.InfoType.Product);
        if v155 and v155.PriceInRobux then
            v152.PriceHeaderLabel.Header.PriceLabel.Text = ("\238\128\130%*"):format((v9.splice(v155.PriceInRobux)));
            return;
        else
            v152.PriceHeaderLabel.Header.PriceLabel.Text = "N/A";
            return;
        end;
    end;
    if v153.OnSaleUpdatedSignal then
        v154:GiveTask(v153.OnSaleUpdatedSignal:Connect(v156));
    end;
    v156();
    local v157 = v153.GiftId ~= nil;
    v154:GiveTask(v17.GiftingEnabled:Bind(function(v158) --[[ Line: 693 ]] --[[ Name: onGiftingEnabledChanged ]]
        -- upvalues: v152 (copy), v157 (copy)
        v152.GiftButton.Visible = v157 and v158;
    end));
    if v157 then
        v154:GiveTask(v6.new(v152.GiftButton));
        v6:RegisterClick(v152.GiftButton, function() --[[ Line: 701 ]]
            -- upvalues: v12 (ref), v15 (ref), v153 (copy)
            v12.OpenGiftingGui:Fire(v15.GetProductId(v153, true));
        end);
    end;
end;
v0.CreateBundle = function(v159, v160, v161) --[[ Line: 707 ]] --[[ Name: CreateBundle ]]
    -- upvalues: v21 (copy), v45 (copy), v0 (copy), l_EventContainerFrame_0 (copy), v27 (copy), v50 (copy), v11 (copy), l_ContainerFrame_0 (copy), v20 (copy), v58 (copy), v65 (copy)
    local v162 = v161 or false;
    if v159.RemoveTime and v21.Get() >= v159.RemoveTime and not v162 then
        return;
    else
        local v163, v164 = v45(v159, v160);
        if v162 then
            v163:SetAttribute("IsRotationBundle", true);
        end;
        if v159.EventBundle and not v160 then
            v0.CreateBundle(v159, l_EventContainerFrame_0.TabFrames.Featured, v162);
        end;
        if v159.GetLayoutOrderChangedSignals then
            for _, v166 in v159.GetLayoutOrderChangedSignals(v27) do
                v164:GiveTask(v166:Connect(function() --[[ Line: 729 ]]
                    -- upvalues: v0 (ref), v163 (copy), v159 (copy)
                    v0.UpdateBundleFrameLayoutOrder(v163, v159);
                end));
            end;
        end;
        v0.UpdateBundleFrameLayoutOrder(v163, v159);
        local v167, v168 = v50(v163, v159);
        if v159.Developer and v167 and v168 then
            v164:GiveTask(v167);
            v164:GiveTask(v11.AddStateCallback(l_ContainerFrame_0, "OnOpen", v168));
            v164:GiveTask(v11.AddStateCallback(l_ContainerFrame_0, "OnClose", v168));
            v164:GiveTask(v20.AddStateCallback(l_ContainerFrame_0.TabFrames.Bundles, "OnOpen", v168));
            v164:GiveTask(v20.AddStateCallback(l_ContainerFrame_0.TabFrames.Bundles, "OnClose", v168));
        end;
        if v159.OnSaleUpdatedSignal then
            v164:GiveTask(v159.OnSaleUpdatedSignal:Connect(function() --[[ Line: 749 ]]
                -- upvalues: v163 (copy), v159 (copy)
                v163.SaleLabel.Visible = v159.OnSale;
            end));
        end;
        v58(v163, v159, v164, v162);
        v65(v163, v159, v164);
        v0.SetupBundleFrame(v163, v159, v164);
        v163.Visible = true;
        return;
    end;
end;
v0.UpdateBundleFrameLayoutOrder = function(v169, v170) --[[ Line: 760 ]] --[[ Name: UpdateBundleFrameLayoutOrder ]]
    -- upvalues: v27 (copy)
    if v170.GetLayoutOrder then
        v169.LayoutOrder = v170.GetLayoutOrder(v27);
        return;
    else
        if v170.LayoutOrder then
            v169.LayoutOrder = v170.LayoutOrder;
        end;
        return;
    end;
end;
v0.SonarStart = function() --[[ Line: 768 ]] --[[ Name: SonarStart ]]
    -- upvalues: l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), v11 (copy), v35 (copy)
    for _, v172 in {
        l_ContainerFrame_0, 
        l_EventContainerFrame_0
    } do
        v11.AddStateCallback(v172, "OnClose", function() --[[ Line: 770 ]]
            -- upvalues: v35 (ref)
            for _, v174 in v35 do
                v174:Destroy();
            end;
        end);
    end;
end;
return v0;