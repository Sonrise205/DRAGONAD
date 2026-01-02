local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_Players_0 = game:GetService("Players");
local v3 = shared.GBMod("Utilities");
local v4 = shared.GBMod("EngagementMarkers");
local v5 = shared.GBMod("ServerClientInfoHandler");
local v6 = {
    [Enum.InfoType.GamePass] = "gamepass", 
    [Enum.InfoType.Product] = "devproduct", 
    [Enum.InfoType.Asset] = "asset", 
    [Enum.InfoType.Subscription] = "subscription"
};
local v7 = {};
local v8 = false;
local v9 = {};
local _ = {};
local function v14(v11, v12) --[[ Line: 51 ]] --[[ Name: GetProductInfo ]]
    -- upvalues: v7 (copy), v3 (copy)
    if not v7[v12] then
        v7[v12] = {};
    end;
    local v13 = v7[v12][v11];
    if not v13 then
        v13 = v3.getProductInfo(v11, v12);
        if not v13 then
            return;
        else
            v7[v12][v11] = v13;
        end;
    end;
    return v13;
end;
local function v19(v15) --[[ Line: 69 ]] --[[ Name: FlushProductPurchaseCache ]]
    -- upvalues: v9 (copy), v0 (copy)
    local v16 = v9[v15];
    if not v16 then
        return;
    else
        for _, v18 in ipairs(v16) do
            task.spawn(function() --[[ Line: 76 ]]
                -- upvalues: v0 (ref), v15 (copy), v18 (copy)
                v0:UpdatePlayerSpend(v15, false, v18.itemId, Enum.InfoType.Product, {
                    position = v18.position, 
                    timestampOverride = v18.timestamp
                });
            end);
        end;
        v9[v15] = nil;
        return;
    end;
end;
v0.UpdatePlayerSpend = function(_, v21, v22, v23, v24, v25) --[[ Line: 86 ]] --[[ Name: UpdatePlayerSpend ]]
    -- upvalues: v3 (copy), v14 (copy), v5 (copy), v6 (copy), v4 (copy)
    local v26 = v3.resolvePlayerObject(v21);
    local v27 = v14(v23, v24);
    if not v27 then
        return;
    else
        local v28 = if v27.PriceInRobux then v5:GetProductPriceForPlayer(v26, v23, v24) else nil;
        if v28 then
            if v28 / v27.PriceInRobux < 0.3 then
                v28 = nil;
            end;
            if v27.PriceInRobux < v28 then
                v28 = nil;
            end;
        end;
        local v29 = {
            fromReceipt = v22, 
            type = v6[v24] or "unknown", 
            id = v23, 
            price = v28 or v27.PriceInRobux, 
            basePrice = v27.PriceInRobux, 
            name = v27.Name, 
            description = v27.Description, 
            imageId = "https://assetdelivery.roblox.com/v1/asset?id=" .. v23
        };
        local v30 = v25 or {};
        v30.player = v26;
        local v31 = v26 and v26.Character;
        if v30.position == nil and v31 and v31.PrimaryPart then
            v30.position = v31.PrimaryPart.Position;
        end;
        v4:SDKMarker("Purchase", v29, v30);
        return;
    end;
end;
v0.DevProductPurchased = function(v32, v33, v34, v35, v36) --[[ Line: 134 ]] --[[ Name: DevProductPurchased ]]
    -- upvalues: v8 (ref), l_Players_0 (copy), v14 (copy), v9 (copy), v19 (copy)
    if v8 and v33 == false then
        return;
    else
        local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v34);
        if not l_l_Players_0_PlayerByUserId_0 then
            return;
        elseif not v14(v35, Enum.InfoType.Product) then
            return;
        elseif v33 then
            v8 = true;
            v9[l_l_Players_0_PlayerByUserId_0] = nil;
            v32:UpdatePlayerSpend(v34, true, v35, Enum.InfoType.Product, {
                position = v36
            });
            return;
        else
            v9[l_l_Players_0_PlayerByUserId_0] = v9[l_l_Players_0_PlayerByUserId_0] or {};
            local v38 = v9[l_l_Players_0_PlayerByUserId_0];
            table.insert(v38, {
                itemId = v35, 
                position = v36, 
                timestamp = DateTime.now().UnixTimestampMillis
            });
            if #v38 >= 3 then
                v19(l_l_Players_0_PlayerByUserId_0);
            end;
            return;
        end;
    end;
end;
v0.Init = function(v39) --[[ Line: 173 ]] --[[ Name: Init ]]
    -- upvalues: l_MarketplaceService_0 (copy), l_Players_0 (copy), v19 (copy)
    l_MarketplaceService_0.PromptGamePassPurchaseFinished:Connect(function(v40, v41, v42) --[[ Line: 175 ]]
        -- upvalues: v39 (copy)
        if v42 then
            v39:UpdatePlayerSpend(v40, false, v41, Enum.InfoType.GamePass);
        end;
    end);
    l_MarketplaceService_0.PromptPurchaseFinished:Connect(function(v43, v44, v45) --[[ Line: 182 ]]
        -- upvalues: v39 (copy)
        if v45 then
            v39:UpdatePlayerSpend(v43, false, v44, Enum.InfoType.Asset);
        end;
    end);
    l_MarketplaceService_0.PromptSubscriptionPurchaseFinished:Connect(function(v46, v47, v48) --[[ Line: 189 ]]
        -- upvalues: l_MarketplaceService_0 (ref), v39 (copy)
        if v48 then
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 191 ]]
                -- upvalues: l_MarketplaceService_0 (ref), v46 (copy), v47 (copy)
                return l_MarketplaceService_0:GetUserSubscriptionStatusAsync(v46, v47);
            end);
            if l_status_0 and l_result_0.IsSubscribed then
                v39:UpdatePlayerSpend(v46, false, v47, Enum.InfoType.Subscription);
            end;
        end;
    end);
    l_Players_0.PlayerRemoving:Connect(v19);
end;
return v0;