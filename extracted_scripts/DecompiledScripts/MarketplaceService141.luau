local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Signal");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0("Table");
local v9 = l_Sonar_0("TimeUtils");
local v10 = l_Sonar_0("RemoteUtils");
local v11 = l_Sonar_0("Constants");
local v12 = {};
local v13 = {};
local v14 = l_Sonar_0(v7.Get("UGCItems"));
local l_ProductHandlers_0 = v11.ProductHandlers;
local l_GamepassHandlers_0 = v11.GamepassHandlers;
local l_AssetHandlers_0 = v11.AssetHandlers;
local v18 = {};
local v19 = {
    "CantAfford"
};
local v20 = l_RunService_0:IsServer();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v22 = {};
local v23 = {};
v0.GetProductId = function(v24, v25) --[[ Line: 46 ]] --[[ Name: GetProductId ]]
    if v25 then
        return v24.OnSale and v24.SaleGiftId or v24.GiftId;
    else
        return v24.OnSale and v24.SaleProductId or v24.ProductId;
    end;
end;
v0.GetProductInfo = function(v26, v27) --[[ Line: 56 ]] --[[ Name: GetProductInfo ]]
    -- upvalues: v22 (copy), v23 (copy), v0 (copy), l_MarketplaceService_0 (copy)
    if v22[v26] then
        return v22[v26];
    elseif v23[v26] then
        repeat
            task.wait();
        until not v23[v26];
        return v0.GetProductInfo(v26, v27);
    else
        v23[v26] = true;
        local v28 = 0;
        while true do
            local l_status_0, l_result_0 = pcall(l_MarketplaceService_0.GetProductInfo, l_MarketplaceService_0, v26, v27);
            if l_status_0 and l_result_0 then
                v22[v26] = l_result_0;
                v23[v26] = false;
                return l_result_0;
            else
                v28 = v28 + 1;
                task.wait();
                if v28 >= 5 then
                    v23[v26] = false;
                    return nil;
                end;
            end;
        end;
    end;
end;
v0.GetProductFromId = function(v31) --[[ Line: 88 ]] --[[ Name: GetProductFromId ]]
    -- upvalues: v12 (copy)
    return v12[v31];
end;
v0.GetGiftProductFromId = function(v32) --[[ Line: 92 ]] --[[ Name: GetGiftProductFromId ]]
    -- upvalues: v13 (copy)
    return v13[v32];
end;
v0.GetDeveloperProducts = function() --[[ Line: 98 ]] --[[ Name: GetDeveloperProducts ]]
    -- upvalues: v12 (copy)
    return v12;
end;
v0.GetGiftProducts = function() --[[ Line: 104 ]] --[[ Name: GetGiftProducts ]]
    -- upvalues: v13 (copy)
    return v13;
end;
v0.GetUGCItemFromId = function(v33) --[[ Line: 110 ]] --[[ Name: GetUGCItemFromId ]]
    -- upvalues: v14 (copy)
    for _, v35 in v14.Items do
        if v35.ItemId == v33 then
            return v35;
        end;
    end;
    return nil;
end;
v0.AddDeveloperProducts = function(v36, v37, v38) --[[ Line: 124 ]] --[[ Name: AddDeveloperProducts ]]
    -- upvalues: v0 (copy), v8 (copy)
    for v39, v40 in v36 do
        if type(v40) == "table" then
            if v40.GiftId then
                v0.AddDeveloperProduct(v40.GiftId, v8.Copy(v40), v38, true, true);
            end;
            if v40.SaleProductId or v40.SaleGiftId then
                local v41 = false;
                do
                    local l_v41_0 = v41;
                    local function v43() --[[ Line: 137 ]] --[[ Name: addSaleIds ]]
                        -- upvalues: l_v41_0 (ref), v40 (copy), v0 (ref), v8 (ref), v38 (copy)
                        if l_v41_0 then
                            return;
                        elseif not v40.OnSale then
                            return;
                        else
                            l_v41_0 = true;
                            if v40.SaleProductId then
                                v0.AddDeveloperProduct(v40.SaleProductId, v8.Copy(v40), v38);
                            end;
                            if v40.SaleGiftId then
                                v0.AddDeveloperProduct(v40.SaleGiftId, v8.Copy(v40), v38, true, true);
                            end;
                            return;
                        end;
                    end;
                    if v40.OnSaleUpdatedSignal then
                        v40.OnSaleUpdatedSignal:Connect(v43);
                    end;
                    v43();
                end;
            end;
            if v40.Products then
                for _, v45 in v40.Products do
                    v0.AddDeveloperProduct(v45, v8.Copy(v40), v38);
                end;
            else
                v39 = v37 and v40[v37] or v40.ProductId or v39;
                if type(v39) == "number" then
                    v0.AddDeveloperProduct(v39, v40, v38);
                end;
            end;
        end;
    end;
end;
v0.AddDeveloperProduct = function(v46, v47, v48, v49, v50) --[[ Line: 173 ]] --[[ Name: AddDeveloperProduct ]]
    -- upvalues: v13 (copy), v12 (copy), v18 (copy)
    if v50 == true then
        v13[v46] = v47;
    else
        v12[v46] = v47;
    end;
    v47.ProductId = if v49 then v47.ProductId else v46;
    v47.ProductType = v47.ProductType or v48;
    if not v47.ProductType then
        warn("No Product Type found for ", v46, v47);
    end;
    if v47.CurrencyName then
        if not v18[v47.CurrencyName] then
            v18[v47.CurrencyName] = {};
        end;
        table.insert(v18[v47.CurrencyName], v47);
        table.sort(v18[v47.CurrencyName], function(v51, v52) --[[ Line: 195 ]]
            return v51.Amount < v52.Amount;
        end);
    end;
end;
local function v56(v53, v54) --[[ Line: 202 ]] --[[ Name: promptBoostPurchase ]]
    -- upvalues: v20 (copy), v10 (copy), l_Sonar_0 (copy), l_MarketplaceService_0 (copy)
    if v20 then
        return false;
    elseif v53.Data.Monetization.PromptedBoostDisclaimer.Value then
        return false;
    else
        v10.GetRemoteEvent("PromptBoostDisclaimer"):FireServer();
        l_Sonar_0("PromptClient").Prompt({
            Type = "YesNo", 
            Run = function() --[[ Line: 215 ]] --[[ Name: Run ]]
                -- upvalues: l_MarketplaceService_0 (ref), v53 (copy), v54 (copy)
                l_MarketplaceService_0:PromptProductPurchase(v53, v54);
                return true;
            end, 
            Cancel = function() --[[ Line: 219 ]] --[[ Name: Cancel ]]
                return true;
            end, 
            Setup = function(v55) --[[ Line: 222 ]] --[[ Name: Setup ]]
                v55.DescriptionLabel.Text = "Boosts remain active while offline!";
                v55.Header.HeaderText.Text = "PURCHASE BOOST";
                v55.Header.HeaderText.UpperLabel.Text = v55.Header.HeaderText.Text;
                v55.CancelButton.UpperLabel.TextLabel.Text = "Cancel";
                v55.RunButton.UpperLabel.TextLabel.Text = "Purchase";
            end
        });
        return true;
    end;
end;
v0.PromptPurchase = function(v57, v58, v59) --[[ Line: 235 ]] --[[ Name: PromptPurchase ]]
    -- upvalues: l_MarketplaceService_0 (copy), v0 (copy), l_Sonar_0 (copy), v56 (copy)
    if v59 == "Gamepass" then
        l_MarketplaceService_0:PromptGamePassPurchase(v57, v58);
        return;
    elseif v59 == "UGCShop" then
        l_MarketplaceService_0:PromptPurchase(v57, v58, true);
        return;
    else
        local v60 = v0.GetProductFromId(v58) or v0.GetGiftProductFromId(v58);
        if v60 and table.find({
            "Boosts", 
            not l_Sonar_0("EventService").IsActiveEvent("EventSolstice") and "EventBoosts" or "_"
        }, v60.ProductType) and v56(v57, v58) then
            return;
        else
            l_MarketplaceService_0:PromptProductPurchase(v57, v58);
            return;
        end;
    end;
end;
v0.IsItemUnlocked = function(v61) --[[ Line: 253 ]] --[[ Name: IsItemUnlocked ]]
    -- upvalues: v9 (copy)
    if v61.UnlockTime then
        local v62 = v61.UnlockTime - v9.Get();
        return v62 <= 0, v62;
    else
        return true, 0;
    end;
end;
v0.AddProductHandler = function(v63, v64) --[[ Line: 263 ]] --[[ Name: AddProductHandler ]]
    -- upvalues: l_ProductHandlers_0 (copy)
    if l_ProductHandlers_0[v63] then
        warn("Product Handler already added for", v63);
    end;
    l_ProductHandlers_0[v63] = v64;
end;
v0.AddGamepassHandler = function(v65, v66) --[[ Line: 272 ]] --[[ Name: AddGamepassHandler ]]
    -- upvalues: l_GamepassHandlers_0 (copy)
    if l_GamepassHandlers_0[v65] then
        warn("Gamepass Handler already added for", v65);
    end;
    l_GamepassHandlers_0[v65] = v66;
end;
v0.AddAssetHandler = function(v67, v68) --[[ Line: 281 ]] --[[ Name: AddAssetHandler ]]
    -- upvalues: l_AssetHandlers_0 (copy)
    if l_AssetHandlers_0[v67] then
        warn("Asset Handler already added for", v67);
    end;
    l_AssetHandlers_0[v67] = v68;
end;
v0.PromptDynamicCurrency = function(v69, v70, v71) --[[ Line: 290 ]] --[[ Name: PromptDynamicCurrency ]]
    -- upvalues: v18 (copy), v0 (copy)
    if not v18[v71] then
        return;
    else
        local v72 = math.abs(v69:_getCurrencyValue(v71).Value - v70);
        if v72 <= 0 then
            return;
        else
            local v73 = v18[v71][#v18[v71]];
            for _, v75 in v18[v71] do
                if v75.Amount >= v72 then
                    v73 = v75;
                    break;
                end;
            end;
            if v73 then
                v0.PromptPurchase(v69.Player, v73.ProductId, "Product");
            end;
            return;
        end;
    end;
end;
v0.PromptCurrencyFromReason = function(v76, v77, v78, v79) --[[ Line: 316 ]] --[[ Name: PromptCurrencyFromReason ]]
    -- upvalues: v19 (copy), v0 (copy)
    if not table.find(v19, v76) then
        return;
    else
        v0.PromptDynamicCurrency(v77, v78, v79);
        return;
    end;
end;
v0.OnProductPurchased = v6.new();
v0.OnUGCPurchased = v6.new();
if not v20 then
    l_MarketplaceService_0.PromptProductPurchaseFinished:Connect(function(v80, v81, v82) --[[ Line: 330 ]]
        -- upvalues: l_LocalPlayer_0 (copy), v0 (copy)
        if not v82 then
            return;
        elseif v80 ~= l_LocalPlayer_0.UserId then
            return;
        else
            local v83 = v0.GetProductFromId(v81);
            if not v83 then
                return;
            else
                v0.OnProductPurchased:Fire(v83);
                return;
            end;
        end;
    end);
end;
l_MarketplaceService_0.PromptPurchaseFinished:Connect(function(v84, v85, v86) --[[ Line: 348 ]]
    -- upvalues: v0 (copy)
    if not v86 then
        return;
    else
        local v87 = v0.GetUGCItemFromId(v85);
        if not v87 then
            return;
        else
            v0.OnUGCPurchased:Fire(v84, v87, true);
            return;
        end;
    end;
end);
return v0;