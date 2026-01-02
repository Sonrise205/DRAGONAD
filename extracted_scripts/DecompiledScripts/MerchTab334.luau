local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(script.Parent.Parent.PromoFrameView);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Array");
local v6 = l_Sonar_0("Button");
local v7 = l_Sonar_0("CommerceService");
local v8 = l_Sonar_0("Dictionary");
local v9 = l_Sonar_0("DisplayUtils");
local v10 = l_Sonar_0("EventUtils");
local v11 = l_Sonar_0("FastSpawn");
local v12 = l_Sonar_0("GameUtils");
local v13 = l_Sonar_0("GuiSignals");
local v14 = l_Sonar_0("GuiUtils");
local v15 = l_Sonar_0("PreloadUtils");
local v16 = l_Sonar_0("StorageUtils");
local v17 = l_Sonar_0("TimeUtils");
local v18 = l_Sonar_0(v16.Get("MerchProducts"));
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_ContainerFrame_0 = v14.GetPlayerGui().PremiumShopGui.ContainerFrame;
local l_Merch_0 = l_ContainerFrame_0.TabFrames.Merch;
local v22 = nil;
local v23 = {};
local v24 = {};
local v25 = 1;
v0.SetupMerchTab = function() --[[ Line: 45 ]] --[[ Name: SetupMerchTab ]]
    -- upvalues: l_Merch_0 (copy), v10 (copy), v17 (copy), v9 (copy), v6 (copy), v7 (copy), l_LocalPlayer_0 (copy), v18 (copy), v11 (copy), v12 (copy)
    local v26 = {};
    local v27 = {};
    local v28 = 1;
    local l_Default_0 = l_Merch_0.Default;
    l_Default_0.Visible = false;
    local v30 = {};
    local v31 = {};
    v10.spawnLoop(function() --[[ Line: 56 ]]
        -- upvalues: v30 (copy)
        for _, v33 in v30 do
            v33();
        end;
    end, 120, true);
    v17.AttachToTime(function() --[[ Line: 62 ]]
        -- upvalues: v31 (copy)
        for _, v35 in v31 do
            v35();
        end;
    end);
    local function v39(v36, v37) --[[ Line: 68 ]] --[[ Name: createProductFrame ]]
        -- upvalues: l_Default_0 (copy), v9 (ref)
        local v38 = l_Default_0:Clone();
        v38.Name = v36.Name;
        v38.TitleLabel.Text = v9.GetDisplayName(v36.Name, v36);
        v38.ProductImage.HoverUpLabel.Text = v36.SubText;
        v38.NewLabel.Visible = v36.New;
        v38.LayoutOrder = v36.LayoutOrder or v37;
        if v36.New then
            v38.LayoutOrder = v38.LayoutOrder - 999;
        end;
        v38.Parent = l_Default_0.Parent;
        return v38;
    end;
    local function _(v40, v41) --[[ Line: 85 ]] --[[ Name: setupProductImage ]]
        -- upvalues: v26 (copy)
        local l_ProductImage_0 = v40.ProductImage;
        l_ProductImage_0.Image = v41.ProductImages[1];
        table.insert(v26, {
            Frame = l_ProductImage_0, 
            Images = v41.ProductImages
        });
    end;
    local function v48(v44, v45) --[[ Line: 91 ]] --[[ Name: setupCustomGradients ]]
        if not v45.CustomGradient and not v45.CustomGradientTitle then
            return;
        else
            for _, v47 in (v44:GetDescendants()) do
                if v47:IsA("UIGradient") then
                    if v47.Name == "CustomGradient" and v45.CustomGradient then
                        v47.Color = v45.CustomGradient.Color;
                    elseif v47.Name == "CustomGradientTitle" and v45.CustomGradientTitle then
                        v47.Color = v45.CustomGradientTitle.Color;
                    end;
                end;
            end;
            return;
        end;
    end;
    local function _(v49, v50) --[[ Line: 109 ]] --[[ Name: setupItemViewport ]]
        -- upvalues: v27 (copy)
        if v50.Items then
            table.insert(v27, {
                Frame = v49.ItemImage, 
                Items = v50.Items, 
                ItemName = v49.ItemName
            });
            return;
        else
            v49.ItemImage.Visible = false;
            v49.ItemBacking.Visible = false;
            v49.ItemName.Visible = false;
            return;
        end;
    end;
    local function v54(v52, v53) --[[ Line: 122 ]] --[[ Name: setupPurchaseButton ]]
        -- upvalues: v6 (ref), v7 (ref), l_LocalPlayer_0 (ref)
        v6.new(v52, {});
        v6:RegisterClick(v52, function() --[[ Line: 124 ]]
            -- upvalues: v7 (ref), l_LocalPlayer_0 (ref), v53 (copy)
            v7:PromptCommerceProductPurchase(l_LocalPlayer_0, v53.CommerceId);
        end);
    end;
    local function v59(v55, v56) --[[ Line: 129 ]] --[[ Name: updateSaleLabel ]]
        -- upvalues: v17 (ref)
        local v57 = v17.Get();
        local v58 = if v56.SaleTime then v56.SaleTime.Start <= v57 and (v57 < v56.SaleTime.End or false) else false;
        v55.SaleLabel.Visible = v58;
        if v58 then
            if v56.SaleDiscount then
                v55.SaleLabel.TextLabel.Text = string.format("%s%% OFF", v56.SaleDiscount * 100);
                return;
            else
                v55.SaleLabel.TextLabel.Text = "ON SALE";
            end;
        end;
    end;
    local function _(v60) --[[ Line: 143 ]] --[[ Name: canShowProductFromReleaseTime ]]
        -- upvalues: v17 (ref)
        if v60.ReleaseTime then
            return v17.Get() >= v60.ReleaseTime;
        else
            return true;
        end;
    end;
    local function _(v62, v63) --[[ Line: 151 ]] --[[ Name: createUpdateMerchFunctions ]]
        -- upvalues: v17 (ref), v7 (ref), v59 (copy)
        local v64 = nil;
        return function() --[[ Line: 157 ]]
            -- upvalues: v64 (ref), v7 (ref), v63 (copy), v62 (copy), v17 (ref), v59 (ref)
            local v65 = false;
            v64 = v7.GetCommerceInfo(v63.CommerceId, true);
            local l_v62_0 = v62;
            local v67;
            if v64 and v64.IsForSale then
                local l_v63_0 = v63;
                v67 = not l_v63_0.ReleaseTime or v17.Get() >= l_v63_0.ReleaseTime;
                v65 = v67;
            end;
            if not v65 then
                v67 = false;
            end;
            v65 = false;
            l_v62_0.Visible = v67;
            if not v64 then
                return;
            else
                v62.BuyButton.UpperLabel.TextLabel.Text = v64.Item.DisplayPrice;
                v62.SoldOutOverlay.Visible = not v64.Item.IsPurchasable;
                v59(v62, v63);
                return;
            end;
        end, function() --[[ Line: 153 ]] --[[ Name: updateVisibility ]]
            -- upvalues: v62 (copy), v64 (ref), v63 (copy), v17 (ref)
            local v69 = false;
            local l_v62_1 = v62;
            local v71;
            if v64 and v64.IsForSale then
                local l_v63_1 = v63;
                v71 = not l_v63_1.ReleaseTime or v17.Get() >= l_v63_1.ReleaseTime;
                v69 = v71;
            end;
            if not v69 then
                v71 = false;
            end;
            v69 = false;
            l_v62_1.Visible = v71;
        end;
    end;
    for v74, v75 in v18 do
        v11(function() --[[ Line: 173 ]]
            -- upvalues: v75 (copy), v39 (copy), v74 (copy), v26 (copy), v48 (copy), v27 (copy), v54 (copy), v17 (ref), v7 (ref), v59 (copy), v30 (copy), v31 (copy)
            if not v75.Visible then
                return;
            else
                local v76 = v39(v75, v74);
                local l_v75_0 = v75;
                local l_ProductImage_1 = v76.ProductImage;
                l_ProductImage_1.Image = l_v75_0.ProductImages[1];
                table.insert(v26, {
                    Frame = l_ProductImage_1, 
                    Images = l_v75_0.ProductImages
                });
                v48(v76, v75);
                l_v75_0 = v75;
                if l_v75_0.Items then
                    table.insert(v27, {
                        Frame = v76.ItemImage, 
                        Items = l_v75_0.Items, 
                        ItemName = v76.ItemName
                    });
                else
                    v76.ItemImage.Visible = false;
                    v76.ItemBacking.Visible = false;
                    v76.ItemName.Visible = false;
                end;
                v54(v76, v75);
                local l_v75_1 = v75;
                local v80 = nil;
                do
                    local l_v80_0 = v80;
                    local function v86() --[[ Line: 153 ]] --[[ Name: updateVisibility ]]
                        -- upvalues: v76 (copy), l_v80_0 (ref), l_v75_1 (copy), v17 (ref)
                        local v82 = false;
                        local l_v76_0 = v76;
                        local v84;
                        if l_v80_0 and l_v80_0.IsForSale then
                            local l_l_v75_1_0 = l_v75_1;
                            v84 = not l_l_v75_1_0.ReleaseTime or v17.Get() >= l_l_v75_1_0.ReleaseTime;
                            v82 = v84;
                        end;
                        if not v82 then
                            v84 = false;
                        end;
                        v82 = false;
                        l_v76_0.Visible = v84;
                    end;
                    l_v75_0 = function() --[[ Line: 157 ]]
                        -- upvalues: l_v80_0 (ref), v7 (ref), l_v75_1 (copy), v76 (copy), v17 (ref), v59 (ref)
                        local v87 = false;
                        l_v80_0 = v7.GetCommerceInfo(l_v75_1.CommerceId, true);
                        local l_v76_1 = v76;
                        local v89;
                        if l_v80_0 and l_v80_0.IsForSale then
                            local l_l_v75_1_1 = l_v75_1;
                            v89 = not l_l_v75_1_1.ReleaseTime or v17.Get() >= l_l_v75_1_1.ReleaseTime;
                            v87 = v89;
                        end;
                        if not v87 then
                            v89 = false;
                        end;
                        v87 = false;
                        l_v76_1.Visible = v89;
                        if not l_v80_0 then
                            return;
                        else
                            v76.BuyButton.UpperLabel.TextLabel.Text = l_v80_0.Item.DisplayPrice;
                            v76.SoldOutOverlay.Visible = not l_v80_0.Item.IsPurchasable;
                            v59(v76, l_v75_1);
                            return;
                        end;
                    end;
                    l_ProductImage_1 = v86;
                end;
                table.insert(v30, l_v75_0);
                l_v75_0();
                if v75.SaleTime then
                    table.insert(v31, function() --[[ Line: 190 ]]
                        -- upvalues: v59 (ref), v76 (copy), v75 (ref)
                        v59(v76, v75);
                    end);
                end;
                if v75.ReleaseTime then
                    v80 = v75;
                    if not (not v80.ReleaseTime or v17.Get() >= v80.ReleaseTime) then
                        table.insert(v31, l_ProductImage_1);
                    end;
                end;
                return;
            end;
        end);
    end;
    task.spawn(function() --[[ Line: 202 ]]
        -- upvalues: v26 (copy), v28 (ref), v27 (copy), v12 (ref), v9 (ref)
        while true do
            for _, v92 in v26 do
                local l_Frame_0 = v92.Frame;
                local l_Images_0 = v92.Images;
                local v95 = #l_Images_0;
                local v96 = v28 % v95;
                if v96 == 0 then
                    v96 = v95;
                end;
                if l_Images_0[v96] then
                    l_Frame_0.Image = l_Images_0[v96];
                end;
            end;
            for _, v98 in v27 do
                local l_Frame_1 = v98.Frame;
                local l_Items_0 = v98.Items;
                local v101 = #l_Items_0;
                local v102 = v28 % v101;
                if v102 == 0 then
                    v102 = v101;
                end;
                if l_Items_0[v102] then
                    local v103 = v12.GetObjectFromName(l_Items_0[v102].Name);
                    l_Frame_1.Image = v103.Image;
                    v98.ItemName.Text = v9.GetDisplayName(v103.Name, v103);
                end;
            end;
            task.wait(1.5);
            v28 = v28 + 1;
        end;
    end);
end;
local v104 = false;
v0.PreloadImages = function() --[[ Line: 246 ]] --[[ Name: PreloadImages ]]
    -- upvalues: v104 (ref), l_ContainerFrame_0 (copy), v5 (copy), v8 (copy), v18 (copy), v15 (copy)
    if v104 then
        return;
    elseif not l_ContainerFrame_0.TabButtons.Buttons.Merch.Visible then
        return;
    else
        local v106 = v5.Flatten(v5.MapFiltered(v8.Values(v18), function(v105) --[[ Line: 257 ]]
            if not v105.Visible then
                return nil;
            else
                return v105.ProductImages;
            end;
        end));
        task.spawn(function() --[[ Line: 265 ]]
            -- upvalues: v15 (ref), v106 (copy), v104 (ref)
            v15.PreloadImageIdsAsync(v106);
            v104 = true;
        end);
        return;
    end;
end;
v0.CreatePromoButton = function() --[[ Line: 271 ]] --[[ Name: CreatePromoButton ]]
    -- upvalues: v3 (copy), v25 (ref), v24 (copy), v23 (copy), v13 (copy), l_ContainerFrame_0 (copy)
    v3.CreateCustomButton({
        Image = function() --[[ Line: 273 ]] --[[ Name: Image ]]
            -- upvalues: v25 (ref), v24 (ref)
            v25 = v25 % #v24 + 1;
            local v107 = v24[v25];
            assert(v107, "No image found for merch button");
            return v107;
        end, 
        Name = "Merch", 
        Promote = true, 
        onOpen = function(v108) --[[ Line: 281 ]] --[[ Name: onOpen ]]
            -- upvalues: v23 (ref)
            v108.Visible = true;
            table.insert(v23, v108);
        end, 
        onClick = function() --[[ Line: 285 ]] --[[ Name: onClick ]]
            -- upvalues: v13 (ref), l_ContainerFrame_0 (ref), v3 (ref)
            v13.OpenMainFrame:Fire(l_ContainerFrame_0, {
                CallbackArgs = {
                    "Merch"
                }
            });
            v3.ClosePromoFrame();
        end, 
        onClose = function(v109) --[[ Line: 291 ]] --[[ Name: onClose ]]
            -- upvalues: v23 (ref)
            table.remove(v23, table.find(v23, v109));
        end
    });
end;
v0.RunMerchButton = function() --[[ Line: 297 ]] --[[ Name: RunMerchButton ]]
    -- upvalues: v22 (ref), v24 (copy), v7 (copy), v18 (copy), v17 (copy), v23 (copy)
    if v22 ~= nil then
        task.cancel(v22);
    end;
    local function v119() --[[ Line: 302 ]] --[[ Name: updateMerchIndexedImages ]]
        -- upvalues: v24 (ref), v7 (ref), v18 (ref), v17 (ref)
        table.clear(v24);
        local function _(v110) --[[ Line: 305 ]] --[[ Name: tryAdd ]]
            -- upvalues: v7 (ref), v24 (ref)
            local v111 = v7.GetCommerceInfo(v110.CommerceId, false);
            if not v111 or not v111.IsForSale then
                return;
            else
                table.insert(v24, v110.ProductImages[1]);
                return;
            end;
        end;
        for _, v114 in v18 do
            if v114.Visible then
                local v115 = v114.ReleaseTime and math.max(v114.ReleaseTime - v17.Get(), 0) or 0;
                if v115 > 0 then
                    task.delay(v115, function() --[[ Line: 320 ]]
                        -- upvalues: v114 (copy), v7 (ref), v24 (ref)
                        local l_v114_0 = v114;
                        local v117 = v7.GetCommerceInfo(l_v114_0.CommerceId, false);
                        if v117 then
                            if not v117.IsForSale then
                                return;
                            else
                                table.insert(v24, l_v114_0.ProductImages[1]);
                            end;
                        end;
                    end);
                else
                    local v118 = v7.GetCommerceInfo(v114.CommerceId, false);
                    if v118 and v118.IsForSale then
                        table.insert(v24, v114.ProductImages[1]);
                    end;
                end;
            end;
        end;
    end;
    v119();
    v22 = task.spawn(function() --[[ Line: 331 ]]
        -- upvalues: v24 (ref), v119 (copy), v23 (ref)
        local v120 = 0;
        while true do
            v120 = v120 + 1;
            if #v24 < v120 then
                v119();
                v120 = 1;
            end;
            for _, v122 in v23 do
                local l_HoverUpLabel_0 = v122:FindFirstChild("HoverUpLabel");
                assert(l_HoverUpLabel_0, "HoverUp label not found");
                l_HoverUpLabel_0.Image = v24[v120];
            end;
            task.wait(3);
        end;
    end);
end;
return v0;