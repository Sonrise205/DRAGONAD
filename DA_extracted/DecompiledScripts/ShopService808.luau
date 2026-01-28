local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LegacyUtils");
local v5 = l_Sonar_0("MarketplaceService");
local v6 = l_Sonar_0("Signal");
local v7 = l_Sonar_0("StorageUtils");
local v8 = l_Sonar_0("TimeSeedClass");
local v9 = l_Sonar_0("TimeUtils");
local v10 = l_Sonar_0("WeightedProbability");
local v11 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("Constants");
local l_Cycles_0 = v9.Cycles;
local v14 = l_Sonar_0(v7.Get("Items"));
local l_Potions_0 = v14.Potions;
local l_Accessories_0 = v14.Accessories;
local l_Flairs_0 = v14.Flairs;
local v18 = l_Sonar_0(v7.Get("AccessorySets"));
local v19 = l_Sonar_0(v7.Get("WorldShops"))[v11.GetWorldName()];
local _ = {
    Food = 5, 
    Potions = 3, 
    Eggs = 3, 
    Resources = 4
};
local v21 = game:GetService("RunService"):IsServer();
local v22 = {
    AlreadyOwned = function() --[[ Line: 41 ]] --[[ Name: AlreadyOwned ]]
        return "You already own this item.";
    end, 
    CantAfford = function() --[[ Line: 44 ]] --[[ Name: CantAfford ]]
        return "You cannot afford to purchase this item.";
    end, 
    WorldLocked = function() --[[ Line: 47 ]] --[[ Name: WorldLocked ]]
        return "You have not unlocked the items origin world.";
    end, 
    MaxOwned = function() --[[ Line: 50 ]] --[[ Name: MaxOwned ]]
        return "You cannot own anymore of this item.";
    end, 
    MaxOwnedAccessory = function() --[[ Line: 53 ]] --[[ Name: MaxOwnedAccessory ]]
        return "You are at max capacity for accessories.";
    end, 
    MaxStock = function() --[[ Line: 56 ]] --[[ Name: MaxStock ]]
        return "You cannot purchase anymore of this item.";
    end
};
local function v36(v23, v24) --[[ Line: 62 ]] --[[ Name: getSetItemsWithPriority ]]
    -- upvalues: v3 (copy), v10 (copy)
    local v25 = Random.new(v23);
    local v26 = {};
    local v27 = {};
    for v28, v29 in pairs(v24) do
        if v29.ProductId and v3.VerifyItem(v29) then
            if v29.Priority and v23 <= v29.Priority then
                table.insert(v27, v28);
            else
                table.insert(v26, v28);
            end;
        end;
    end;
    for _, v31 in pairs({
        v26, 
        v27
    }) do
        table.sort(v31, function(v32, v33) --[[ Line: 83 ]]
            return v32:lower() < v33:lower();
        end);
    end;
    local v34 = {};
    if #v27 > 0 then
        v10.getRandomFromTableAndRemove(v27, v34, v25);
    end;
    if #v27 > 0 then
        v10.getRandomFromTableAndRemove(v27, v34, v25);
    end;
    for _ = 1, 2 - #v34 do
        v10.getRandomFromTableAndRemove(v26, v34, v25);
    end;
    return v34;
end;
local v37 = {};
local v38 = {};
local v59 = {
    GeneralStorePotions = {
        Duration = l_Cycles_0.Hour, 
        Create = function(v39) --[[ Line: 112 ]] --[[ Name: Create ]]
            -- upvalues: l_Potions_0 (copy), v0 (copy), v10 (copy)
            local v40 = Random.new(v39);
            local v41 = {};
            local v42 = {};
            for v43, v44 in pairs(l_Potions_0) do
                if v0.IsItemPurchasable(v44) then
                    if v44.ForceInShop then
                        table.insert(v41, v43);
                    elseif v44.Cycled then
                        table.insert(v42, v43);
                    end;
                end;
            end;
            table.sort(v42, function(v45, v46) --[[ Line: 128 ]]
                return v45:lower() < v46:lower();
            end);
            for _ = 1, 12 do
                v10.getRandomFromTableAndRemove(v42, v41, v40);
            end;
            return v41;
        end
    }, 
    AccessoryShop = {
        Duration = l_Cycles_0.Hour, 
        Create = function(v48) --[[ Line: 143 ]] --[[ Name: Create ]]
            -- upvalues: l_Accessories_0 (copy), v0 (copy), v10 (copy)
            local v49 = Random.new(v48);
            local v50 = {};
            for v51, v52 in pairs(l_Accessories_0) do
                if v0.IsItemPurchasable(v52) then
                    table.insert(v50, v51);
                end;
            end;
            table.sort(v50, function(v53, v54) --[[ Line: 153 ]]
                return v53:lower() < v54:lower();
            end);
            local v55 = {};
            for _ = 1, 12 do
                v10.getRandomFromTableAndRemove(v50, v55, v49);
            end;
            return v55;
        end
    }, 
    AccessorySetShop = {
        Duration = l_Cycles_0.Hour, 
        Create = function(v57) --[[ Line: 167 ]] --[[ Name: Create ]]
            -- upvalues: v36 (copy), v18 (copy)
            return (v36(v57, v18));
        end
    }, 
    FlairShop = {
        Duration = l_Cycles_0.Hour, 
        Create = function(v58) --[[ Line: 173 ]] --[[ Name: Create ]]
            -- upvalues: v36 (copy), l_Flairs_0 (copy)
            return (v36(v58, l_Flairs_0));
        end
    }
};
local function _(v60, v61) --[[ Line: 180 ]] --[[ Name: cycleShopItems ]]
    -- upvalues: v38 (copy), v0 (copy), v21 (copy)
    v38[v60].Items = v0.CreateItemsInShop(v60);
    if not v61 then
        v38[v60].ItemsCycledSignal:Fire(v38[v60].Items);
    end;
    if v21 then

    end;
end;
v0.IsItemInShopCycle = function(v63, v64, v65) --[[ Line: 194 ]] --[[ Name: IsItemInShopCycle ]]
    -- upvalues: v38 (copy), v0 (copy)
    if not v64.Cycled then
        return true;
    elseif not v38[v63] then
        return;
    else
        return table.find(v0.GetItemsInShop(v63, v65), v64.Name);
    end;
end;
v0.IsItemPurchasable = function(v66, v67, v68) --[[ Line: 207 ]] --[[ Name: IsItemPurchasable ]]
    -- upvalues: v3 (copy), v19 (copy), v0 (copy)
    if not v3.VerifyItem(v66) then
        return;
    elseif v68 == "GeneralStore" and v66.ProductId then
        return v66.ProductIdSellInGeneralStore;
    elseif v66.NotPurchasable then
        return;
    elseif not v66.Buy then
        return;
    elseif v68 == "WanderingTrader" and not v66.Discount then
        return;
    elseif v68 == "WorldShop" and not table.find(v19.Items, v66.Name) then
        return;
    elseif v67 and not v0.IsItemUnlocked(v66, v67) then
        return;
    elseif v68 == "GeneralStore" and v66.NotInGeneralStore then
        return;
    else
        return true;
    end;
end;
v0.IsItemUnlocked = function(v69, v70) --[[ Line: 239 ]] --[[ Name: IsItemUnlocked ]]
    if not v69.Origin then
        return true;
    else
        local l_FirstChild_0 = v70.Worlds:FindFirstChild(v69.Origin);
        if not l_FirstChild_0 then
            warn("World not found for Item Origin", v69.Name, v69.Origin);
            return true;
        else
            return l_FirstChild_0.Value;
        end;
    end;
end;
v0.IsItemSellable = function(v72) --[[ Line: 255 ]] --[[ Name: IsItemSellable ]]
    if not v72.Sell then
        return;
    else
        return true;
    end;
end;
v0.CreateItemsInShop = function(v73, v74) --[[ Line: 264 ]] --[[ Name: CreateItemsInShop ]]
    -- upvalues: v59 (copy), v0 (copy)
    assert(v59[v73], "Shop Handler doesn't exist " .. v73);
    return v59[v73].Create(v74 or v0.GetSeedForShop(v73));
end;
v0.GetItemsInShop = function(v75, v76) --[[ Line: 271 ]] --[[ Name: GetItemsInShop ]]
    -- upvalues: v0 (copy), v37 (copy), v21 (copy), v38 (copy)
    v0.CreateShop(v75);
    if v0.IsShopShuffled(v76) then
        if not v37[v75] then
            v37[v75] = {};
        end;
        local v77 = v0.CreateItemsInShop(v75, v76.Value);
        v37[v75][v76.Value] = v77;
        if not v21 then
            print("Shop - Shuffled Items in pool", v75, v77);
        end;
        return v77;
    else
        return v38[v75].Items;
    end;
end;
v0.IsShopShuffled = function(v78) --[[ Line: 298 ]] --[[ Name: IsShopShuffled ]]
    -- upvalues: v9 (copy)
    return v9.Get() <= v78.Value;
end;
v0.GetSeedForShop = function(v79) --[[ Line: 304 ]] --[[ Name: GetSeedForShop ]]
    -- upvalues: v38 (copy)
    return v38[v79].TimeSeed.CurrentSeed;
end;
v0.GetDiscountedPrice = function(v80, v81) --[[ Line: 310 ]] --[[ Name: GetDiscountedPrice ]]
    return math.floor(v80.Buy * (1 - v80.Discount / 100)) * v81;
end;
v0.GetItemsCycledSignal = function(v82) --[[ Line: 315 ]] --[[ Name: GetItemsCycledSignal ]]
    -- upvalues: v38 (copy), v0 (copy)
    assert(v38[v82], "Shop Items do not exist " .. v82);
    v0.CreateShop(v82);
    return v38[v82].ItemsCycledSignal;
end;
v0.GetIssueFromReason = function(v83) --[[ Line: 325 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v22 (copy)
    return v22[v83]();
end;
v0.CreateShop = function(v84) --[[ Line: 330 ]] --[[ Name: CreateShop ]]
    -- upvalues: v38 (copy), v0 (copy), v21 (copy)
    if v38[v84].Instanced then
        return;
    else
        v38[v84].Instanced = true;
        v38[v84].TimeSeed.SeedChanged:Connect(function() --[[ Line: 337 ]]
            -- upvalues: v84 (copy), v38 (ref), v0 (ref), v21 (ref)
            local l_v84_0 = v84;
            v38[l_v84_0].Items = v0.CreateItemsInShop(l_v84_0);
            v38[l_v84_0].ItemsCycledSignal:Fire(v38[l_v84_0].Items);
            if v21 then

            end;
        end);
        v38[v84].Items = v0.CreateItemsInShop(v84);
        if v21 then

        end;
        return;
    end;
end;
local v86 = v8.new({
    Duration = l_Cycles_0.Hour
});
v0.ShuffleTimer = v86;
v0.AllShops = v38;
v0.WorldItems = v19 and v19.Items;
for v87, v88 in pairs(v59) do
    v38[v87] = {};
    v38[v87].ItemsCycledSignal = v6.new();
    local v89 = v8.new({
        Duration = v88.Duration or l_Cycles_0.Hour
    });
    v38[v87].TimeSeed = v89;
end;
if not v21 then
    v0.ShuffleValue = l_Sonar_0("PlayerWrapper").GetClient().ShopShuffleValue;
    v0.ShuffledShopSignal = v6.new();
    local v90 = false;
    do
        local l_v90_0 = v90;
        v0.ShuffleValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 366 ]]
            -- upvalues: v86 (copy), v0 (copy), l_v90_0 (ref)
            v86.EndTime = v0.ShuffleValue.Value;
            if not v0.IsShopShuffled(v0.ShuffleValue) then
                return;
            else
                l_v90_0 = true;
                v0.ShuffledShopSignal:Fire(true);
                return;
            end;
        end);
        v9.AttachToTime(function() --[[ Line: 378 ]]
            -- upvalues: l_v90_0 (ref), v0 (copy)
            if not l_v90_0 then
                return;
            elseif v0.IsShopShuffled(v0.ShuffleValue) then
                return;
            else
                l_v90_0 = false;
                v0.ShuffledShopSignal:Fire(false);
                return;
            end;
        end);
    end;
end;
if v21 then
    v5.AddProductHandler("ShopShuffle", function(v92, _) --[[ Line: 391 ]]
        -- upvalues: v9 (copy)
        v92.ShopShuffleValue.Value = v9.Get() + 20;
        return {
            ItemType = "ShopShuffle", 
            ItemId = "ShopShuffle"
        };
    end);
end;
return v0;