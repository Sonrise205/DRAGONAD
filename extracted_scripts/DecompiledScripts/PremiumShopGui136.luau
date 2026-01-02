local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_PolicyService_0 = game:GetService("PolicyService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Workspace_0 = game:GetService("Workspace");
local v5 = require(script.TabHandlers.BoostsTab);
local v6 = require(script.TabHandlers.BundlesTab);
local v7 = require(script.TabHandlers.CoinsTab);
local v8 = require(script.TabHandlers.EventTabs);
local v9 = require(script.TabHandlers.FeaturedTab);
local v10 = require(script.TabHandlers.GamepassesTab);
local v11 = require(script.TabHandlers.MerchTab);
local v12 = require(script.PromoFrameView);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Array");
local v15 = l_Sonar_0("BundleService");
local v16 = l_Sonar_0("Button");
local v17 = l_Sonar_0("Button3D");
local v18 = l_Sonar_0("DragonRotationClient");
local v19 = l_Sonar_0("EventService");
local v20 = l_Sonar_0("FishingService");
local v21 = l_Sonar_0("GuiManager");
local v22 = l_Sonar_0("GuiUtils");
local _ = l_Sonar_0("MarketplaceService");
local v24 = l_Sonar_0("ModuleInit");
local v25 = l_Sonar_0("PlayerWrapper");
local v26 = l_Sonar_0("PremiumShopState");
local v27 = l_Sonar_0("RemoteConfigService");
local v28 = l_Sonar_0("StorageUtils");
local v29 = l_Sonar_0("Throttle");
local v30 = l_Sonar_0("Signal");
local v31 = l_Sonar_0("TimeUtils");
local v32 = l_Sonar_0("CommerceService");
local v33 = l_Sonar_0("TabManager");
l_Sonar_0(v28.Get("Products"));
local v34 = l_Sonar_0(v28.Get("Bundles"));
local v35 = l_Sonar_0(v28.Get("MerchProducts"));
local v36 = {
    "Monetization", 
    "Gifting"
};
local v37 = {
    "Monetization", 
    "Purchases", 
    "Products"
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local _ = v25.GetClient();
local v40 = v22.GetPlayerGui("HUDGui", "PremiumShopGui");
local l_PremiumShopGui_0 = v40.PremiumShopGui;
local l_ContainerFrame_0 = l_PremiumShopGui_0.ContainerFrame;
local l_SideTabs_0 = l_ContainerFrame_0.SideTabs;
local l_EventContainerFrame_0 = l_PremiumShopGui_0.EventContainerFrame;
local l_SideTabs_1 = l_EventContainerFrame_0.SideTabs;
local l_MenuFrame_0 = v40.HUDGui.MenuFrame;
local l_CenterFrame_0 = l_MenuFrame_0.Other.CenterFrame;
local l_CenterFrame_1 = l_MenuFrame_0.Mobile.CenterFrame;
local l_Merch_0 = l_ContainerFrame_0.TabButtons.Buttons.Merch;
local l_Merch_1 = l_ContainerFrame_0.TabFrames.Merch;
local v51 = {
    Coins = v7.SetupCoinsTab, 
    Gamepasses = v10.SetupGamepassesTab, 
    Boosts = v5.SetupBoostsTab, 
    Bundles = v6.SetupBundlesTab
};
local v52 = {
    EventBoosts = v8.SetupEventBoostsTab, 
    EventCurrency = v8.SetupEventCurrencyTab, 
    Leaderboard = v8.SetupLeaderboardTab, 
    Featured = v9.SetupFeaturedTab, 
    DailyMissions = function() --[[ Line: 90 ]]

    end
};
local l_OpenMaid_0 = v26.OpenMaid;
v0.SetupTabSystem = function() --[[ Line: 96 ]] --[[ Name: SetupTabSystem ]]
    -- upvalues: v33 (copy), l_ContainerFrame_0 (copy), v30 (copy), v17 (copy), v51 (copy), l_EventContainerFrame_0 (copy), v52 (copy), v19 (copy), v20 (copy)
    local function v61(v54, v55, v56) --[[ Line: 97 ]] --[[ Name: setupTabs ]]
        -- upvalues: v33 (ref), l_ContainerFrame_0 (ref), v30 (ref), v17 (ref)
        for _, v58 in v54:GetChildren() do
            if v58:IsA("ImageButton") and v58.Visible and v56[v58.Name] then
                local l_v55_FirstChild_0 = v55:FindFirstChild(v58.Name);
                if not l_v55_FirstChild_0 then
                    warn((("TabFrame not found for %*"):format(v58)));
                else
                    v33.AddTab(l_v55_FirstChild_0, {
                        ParentFrame = l_ContainerFrame_0.Parent, 
                        Button = v58
                    });
                    local v60 = {
                        Opened = v30.new(), 
                        Closed = v30.new()
                    };
                    v33.AddStateCallback(l_v55_FirstChild_0, "OnClose", function() --[[ Line: 126 ]]
                        -- upvalues: v60 (copy)
                        v60.Closed:Fire();
                    end);
                    v33.AddStateCallback(l_v55_FirstChild_0, "OnOpen", function() --[[ Line: 130 ]]
                        -- upvalues: v33 (ref), l_v55_FirstChild_0 (copy), v56 (copy), v58 (copy), v60 (copy)
                        v33.LoadContents(l_v55_FirstChild_0, function() --[[ Line: 131 ]]
                            -- upvalues: v56 (ref), v58 (ref), v60 (ref), l_v55_FirstChild_0 (ref)
                            v56[v58.Name](v60, l_v55_FirstChild_0);
                        end);
                        v60.Opened:Fire();
                    end);
                    v17.new(v58);
                    v17:RegisterClick(v58, function() --[[ Line: 138 ]]
                        -- upvalues: v33 (ref), l_v55_FirstChild_0 (copy)
                        v33.OpenTab(l_v55_FirstChild_0);
                    end);
                end;
            end;
        end;
    end;
    local function _() --[[ Line: 144 ]] --[[ Name: setupRegularTabs ]]
        -- upvalues: v61 (copy), l_ContainerFrame_0 (ref), v51 (ref)
        v61(l_ContainerFrame_0.TabButtons.Buttons, l_ContainerFrame_0.TabFrames, v51);
    end;
    local function _() --[[ Line: 148 ]] --[[ Name: setupEventTabs ]]
        -- upvalues: v61 (copy), l_EventContainerFrame_0 (ref), v52 (ref)
        v61(l_EventContainerFrame_0.TabButtons.Buttons, l_EventContainerFrame_0.TabFrames, v52);
    end;
    v61(l_ContainerFrame_0.TabButtons.Buttons, l_ContainerFrame_0.TabFrames, v51);
    if v19.EventEnabled() or v20.IsFishingFrenzy() then
        v61(l_EventContainerFrame_0.TabButtons.Buttons, l_EventContainerFrame_0.TabFrames, v52);
    end;
end;
v0.SetupGuiCallbacks = function() --[[ Line: 160 ]] --[[ Name: SetupGuiCallbacks ]]
    -- upvalues: l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), v17 (copy), v26 (copy), v21 (copy), v12 (copy), v33 (copy), v11 (copy), v0 (copy), l_OpenMaid_0 (copy), v19 (copy), v15 (copy), v18 (copy)
    for _, v65 in {
        l_ContainerFrame_0, 
        l_EventContainerFrame_0
    } do
        v17.new(v65.CloseButton);
        v17:RegisterClick(v65.CloseButton, function() --[[ Line: 163 ]]
            -- upvalues: v26 (ref), v21 (ref), v12 (ref), v65 (copy)
            local v66 = v26.ReturnFrame:Get();
            if v66 then
                v26.ReturnFrame:Set(nil);
                v21.OpenMainFrame(v66);
                return;
            else
                v12.ClosePromoFrame();
                v21.CloseMainFrame(v65);
                return;
            end;
        end);
    end;
    local function v70(v67, v68) --[[ Line: 175 ]] --[[ Name: onOpen ]]
        -- upvalues: v33 (ref), v11 (ref), v0 (ref), l_OpenMaid_0 (ref), v19 (ref)
        v68 = v68 or "Coins";
        local l_FirstChild_0 = v67.TabFrames:FindFirstChild(v68);
        if not l_FirstChild_0 then
            warn((("Could not open tab: %*"):format(v68)));
            return;
        else
            v33.OpenTab(l_FirstChild_0);
            v11.PreloadImages();
            v0.SetupSideTabs();
            l_OpenMaid_0:GiveTask(v19.EventStateSignal:Bind(function() --[[ Line: 189 ]]
                -- upvalues: v0 (ref)
                v0.SetupSideTabs();
            end));
            return;
        end;
    end;
    local function v71() --[[ Line: 194 ]] --[[ Name: onClose ]]
        -- upvalues: l_OpenMaid_0 (ref), v33 (ref), l_ContainerFrame_0 (ref), v15 (ref)
        l_OpenMaid_0:DoCleaning();
        v33.CloseAllTabs(l_ContainerFrame_0.Parent);
        v15.SelectBundle();
    end;
    for _, v73 in {
        l_ContainerFrame_0, 
        l_EventContainerFrame_0
    } do
        v21.SetGuiCallbacks(v73, {
            OnOpen = function(v74) --[[ Line: 202 ]] --[[ Name: OnOpen ]]
                -- upvalues: v70 (copy), v73 (copy)
                v70(v73, v74);
            end, 
            OnClose = v71
        });
    end;
    v18.SetupGuiCallbacks();
end;
v0.SetupNewLabel = function() --[[ Line: 213 ]] --[[ Name: SetupNewLabel ]]
    -- upvalues: v35 (copy), v31 (copy), v32 (copy), l_Merch_0 (copy), v21 (copy), l_ContainerFrame_0 (copy)
    local function v80() --[[ Line: 214 ]] --[[ Name: updateMerchNewLabel ]]
        -- upvalues: v35 (ref), v31 (ref), v32 (ref), l_Merch_0 (ref)
        local v75 = false;
        for _, v77 in v35 do
            if v77.New then
                local v78 = v31.Get();
                if not v77.ReleaseTime or v78 >= v77.ReleaseTime then
                    local v79 = v32.GetCommerceInfo(v77.CommerceId, false);
                    if v79 and v79.IsForSale then
                        v75 = true;
                        break;
                    end;
                end;
            end;
        end;
        l_Merch_0.UpperLabel.NewLabel.Visible = v75;
    end;
    v21.AddStateCallback(l_ContainerFrame_0, "OnOpen", v80);
end;
v0.SetupShopPolicies = function() --[[ Line: 237 ]] --[[ Name: SetupShopPolicies ]]
    -- upvalues: l_Merch_0 (copy), l_PolicyService_0 (copy), l_LocalPlayer_0 (copy), l_Merch_1 (copy), v33 (copy), l_ContainerFrame_0 (copy), v11 (copy), v17 (copy), v27 (copy), v37 (copy), v26 (copy), v36 (copy)
    local function v81() --[[ Line: 239 ]] --[[ Name: updateShopifyAsync ]]
        -- upvalues: l_Merch_0 (ref), l_PolicyService_0 (ref), l_LocalPlayer_0 (ref), v81 (copy), l_Merch_1 (ref), v33 (ref), l_ContainerFrame_0 (ref), v11 (ref), v17 (ref)
        l_Merch_0.Visible = false;
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 241 ]]
            -- upvalues: l_PolicyService_0 (ref), l_LocalPlayer_0 (ref)
            return l_PolicyService_0:GetPolicyInfoForPlayerAsync(l_LocalPlayer_0);
        end);
        if not l_status_0 then
            task.delay(10, v81);
            return;
        elseif not l_result_0.IsEligibleToPurchaseCommerceProduct then
            l_Merch_0.Visible = false;
            l_Merch_1.Visible = false;
            return;
        else
            l_Merch_0.Visible = true;
            v33.AddTab(l_Merch_1, {
                ParentFrame = l_ContainerFrame_0.Parent, 
                Button = l_Merch_0
            });
            v33.AddStateCallback(l_Merch_1, "OnOpen", function() --[[ Line: 263 ]]
                -- upvalues: v33 (ref), l_Merch_1 (ref), v11 (ref)
                v33.LoadContents(l_Merch_1, function() --[[ Line: 264 ]]
                    -- upvalues: v11 (ref)
                    v11.SetupMerchTab();
                end);
            end);
            v17.new(l_Merch_0);
            v17:RegisterClick(l_Merch_0, function() --[[ Line: 270 ]]
                -- upvalues: v33 (ref), l_Merch_1 (ref)
                v33.OpenTab(l_Merch_1);
            end);
            v11.RunMerchButton();
            v11.CreatePromoButton();
            return;
        end;
    end;
    task.defer(v81);
    v27.BindToEnabledConfigValue(v37, function(v84) --[[ Line: 280 ]]
        -- upvalues: v26 (ref)
        v26.ProductsEnabled:Set(v84);
    end, true);
    v27.BindToEnabledConfigValue(v36, function(v85) --[[ Line: 284 ]]
        -- upvalues: v26 (ref)
        v26.GiftingEnabled:Set(v85);
    end, true);
end;
v0.SetupPromoFrameIntegration = function() --[[ Line: 290 ]] --[[ Name: SetupPromoFrameIntegration ]]
    -- upvalues: v12 (copy), v0 (copy)
    v12.OpenBundleSignal:Connect(function(v86, v87) --[[ Line: 292 ]]
        -- upvalues: v0 (ref)
        v0.OpenToBundle(v86, v87);
    end);
end;
v0.OpenToBundle = function(v88, v89) --[[ Line: 298 ]] --[[ Name: OpenToBundle ]]
    -- upvalues: v26 (copy), v34 (copy), v21 (copy), l_EventContainerFrame_0 (copy), v33 (copy), l_ContainerFrame_0 (copy), v15 (copy)
    v26.ReturnFrame:Set(v88);
    local v90 = v34[v89];
    if not v90 then
        warn("PremiumShop Bundle not found:", v89);
        return;
    else
        if v90.EventBundle then
            v21.OpenMainFrame(l_EventContainerFrame_0, {
                CallbackArgs = {
                    "Featured"
                }
            });
            v33.YieldForContentsLoaded(l_EventContainerFrame_0.TabFrames.Featured);
        else
            v21.OpenMainFrame(l_ContainerFrame_0, {
                CallbackArgs = {
                    "Bundles"
                }
            });
        end;
        v15.SelectBundle(v90, v90.EventBundle);
        return;
    end;
end;
v0.CoinPrompt = function(v91, v92) --[[ Line: 326 ]] --[[ Name: CoinPrompt ]]
    -- upvalues: v26 (copy), l_EventContainerFrame_0 (copy), v21 (copy), l_ContainerFrame_0 (copy)
    v26.ReturnFrame:Set(v91);
    local v93 = v92 or "Coins";
    local l_FirstChild_1 = l_EventContainerFrame_0.TabFrames:FindFirstChild(v93);
    v21.OpenMainFrame(l_FirstChild_1 and l_EventContainerFrame_0 or l_ContainerFrame_0, {
        CallbackArgs = {
            v93
        }
    });
end;
v0.SetupSideTabs = function() --[[ Line: 340 ]] --[[ Name: SetupSideTabs ]]
    -- upvalues: v19 (copy), l_SideTabs_0 (copy), l_ContainerFrame_0 (copy), l_SideTabs_1 (copy), l_EventContainerFrame_0 (copy), v21 (copy), l_OpenMaid_0 (copy), v16 (copy)
    local v95 = v19.GetEventCurrencies();
    local v96 = nil;
    for v97, v98 in v95 do
        if v19.CanShowGuiElement(v97) then
            v96 = v98;
            break;
        end;
    end;
    for v99, _ in pairs({
        [l_SideTabs_0] = l_ContainerFrame_0, 
        [l_SideTabs_1] = l_EventContainerFrame_0
    }) do
        if not v96 then
            if v21.IsFrameOpen(l_EventContainerFrame_0) then
                v21.CloseMainFrame(l_EventContainerFrame_0);
            end;
            v99.Visible = false;
        else
            v99.Visible = true;
            for _, v102 in v99:GetChildren() do
                if v102:IsA("ImageButton") then
                    local v103 = if v102.Name == "EventContainerFrame" then l_EventContainerFrame_0 else l_ContainerFrame_0;
                    local v104 = v102.Name == "EventContainerFrame" and "Featured" or "Coins";
                    l_OpenMaid_0:GiveTask(v16.new(v102));
                    v16:RegisterClick(v102, function() --[[ Line: 375 ]]
                        -- upvalues: v21 (ref), v103 (copy), v104 (copy)
                        v21.OpenMainFrame(v103, {
                            CallbackArgs = {
                                v104
                            }
                        });
                    end);
                end;
            end;
        end;
    end;
end;
v0.UpdateTabButtonBackgroundSize = function() --[[ Line: 384 ]] --[[ Name: UpdateTabButtonBackgroundSize ]]
    -- upvalues: l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), l_Workspace_0 (copy), v29 (copy)
    for _, v106 in {
        l_ContainerFrame_0, 
        l_EventContainerFrame_0
    } do
        local l_UIListLayout_0 = v106.TabButtons.Buttons.UIListLayout;
        local v109 = v29(function() --[[ Line: 388 ]] --[[ Name: onAbsoluteContentSizeChanged ]]
            -- upvalues: l_Workspace_0 (ref), v106 (copy), l_UIListLayout_0 (copy)
            local v108 = 71 * (l_Workspace_0.CurrentCamera.ViewportSize.Y / 1080);
            v106.TabButtons.TabButtonsBackground.Size = UDim2.new(0, l_UIListLayout_0.AbsoluteContentSize.X + v108, 1, 0);
        end, {
            Wait = 0.1, 
            Leading = false, 
            Trailing = true
        });
        l_UIListLayout_0:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v109.Run);
        local v110 = 71 * (l_Workspace_0.CurrentCamera.ViewportSize.Y / 1080);
        v106.TabButtons.TabButtonsBackground.Size = UDim2.new(0, l_UIListLayout_0.AbsoluteContentSize.X + v110, 1, 0);
    end;
end;
v0.SonarStart = function() --[[ Line: 406 ]] --[[ Name: SonarStart ]]
    -- upvalues: v21 (copy), l_ContainerFrame_0 (copy), l_EventContainerFrame_0 (copy), l_CenterFrame_0 (copy), l_CenterFrame_1 (copy), v16 (copy), v24 (copy), v12 (copy), v0 (copy)
    v21.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
    });
    v21.AddFrame(l_EventContainerFrame_0, {
        TweenAnimation = true, 
        OpenPosition = UDim2.new(0.5, 0, 0.5, 0), 
        MobileOpenPosition = UDim2.new(0.5, 0, 0.525, 0)
    });
    for _, v112 in {
        l_CenterFrame_0, 
        l_CenterFrame_1
    } do
        v16.new(v112:FindFirstChild("PremiumShopButton", true));
        v16:RegisterClick(v112:FindFirstChild("PremiumShopButton", true), function() --[[ Line: 421 ]]
            -- upvalues: v21 (ref), l_ContainerFrame_0 (ref)
            if v21.IsFrameOpen(l_ContainerFrame_0) then
                return;
            else
                v21.OpenMainFrame(l_ContainerFrame_0, {
                    CallbackArgs = {
                        "Bundles"
                    }
                });
                return;
            end;
        end);
    end;
    v24.Init(v12, "PromoFrameView");
    v0.SetupGuiCallbacks();
    v0.SetupShopPolicies();
    v0.SetupPromoFrameIntegration();
    v0.SetupTabSystem();
    v0.UpdateTabButtonBackgroundSize();
    v0.SetupNewLabel();
end;
v0.PromoFrameView = v12;
return v0;