local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local _ = l_Sonar_0("ChinaPolicyService");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("MarketplaceService");
local v8 = l_Sonar_0("Signal");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("Table");
local v11 = l_Sonar_0("TimeSeedClass");
local v12 = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("WeightedProbability");
local v14 = l_Sonar_0(v9.Get("AlchemyPotions"));
local l_Cycles_0 = v12.Cycles;
local v16 = {
    "Resources", 
    "Food", 
    "Potions"
};
local v19 = {
    NotRarity = function(_, v18) --[[ Line: 36 ]] --[[ Name: NotRarity ]]
        return string.format("This item is not of %s rarity.", v18.Name);
    end, 
    NoBottles = function() --[[ Line: 39 ]] --[[ Name: NoBottles ]]
        return "You don't have enough glass bottles.";
    end, 
    NotEnoughElixir = function() --[[ Line: 42 ]] --[[ Name: NotEnoughElixir ]]
        return "You don't have enough elixir.";
    end, 
    CantAlchemy = function() --[[ Line: 45 ]] --[[ Name: CantAlchemy ]]
        return "You cannot salvage this item.";
    end
};
local l_SeedValues_0 = l_ReplicatedStorage_0:WaitForChild("SeedValues");
local v21 = nil;
if v3 then
    v21 = Instance.new("StringValue");
    v21.Name = "Alchemy";
    v21.Parent = l_SeedValues_0;
else
    v21 = l_SeedValues_0:WaitForChild("Alchemy");
end;
local v22 = {};
local v23 = {};
local function v28(v24) --[[ Line: 68 ]] --[[ Name: cycleAlchemyItems ]]
    -- upvalues: v10 (copy), v22 (copy), v23 (ref), v13 (copy), v21 (ref), l_HttpService_0 (copy)
    local v25 = v10.Copy(v22);
    v23 = {};
    for _ = 1, 10 do
        local v27 = v13.getRandomWeightedItem(v25, v24);
        table.insert(v23, v27);
        v25[v27] = nil;
    end;
    v21.Value = l_HttpService_0:JSONEncode(v23);
end;
local function v29() --[[ Line: 83 ]] --[[ Name: setItemsInCycle ]]
    -- upvalues: v23 (ref), v0 (copy)
    v23 = v0.GetItemsInAlchemy();
end;
v0.CanClaimBottle = function(v30) --[[ Line: 89 ]] --[[ Name: CanClaimBottle ]]
    -- upvalues: v12 (copy)
    if v30.Bottles.Value >= 4 then
        return "MaxBottles";
    elseif v12.Get() - v30.LastBottle.Value < 72000 then
        return "BottleTime";
    else
        return true;
    end;
end;
v0.CanBrewPotion = function(v31, v32) --[[ Line: 102 ]] --[[ Name: CanBrewPotion ]]
    -- upvalues: v0 (copy), v23 (ref)
    if v31.Bottles.Value <= 0 then
        return "NoBottles";
    elseif v31.Elixir.Value < v0.GetElixirForPotion(v32) then
        return "NotEnoughElixir";
    elseif not table.find(v23, v32) then
        return;
    else
        return true;
    end;
end;
v0.CanRecycleItem = function(v33, v34, v35, v36) --[[ Line: 120 ]] --[[ Name: CanRecycleItem ]]
    -- upvalues: v0 (copy)
    if v35 then
        if v33.Value <= 0 then
            return;
        elseif v33.Value < v35 then
            return;
        end;
    end;
    if v36 and v34.Rarity ~= v36 then
        return "NotRarity";
    elseif not table.find(v0.CategoryWhitelist, v34.Category) then
        return "CantAlchemy";
    elseif v34.ProductId and not v34.ForceAllowAlchemy then
        return "CantAlchemy";
    elseif v34.CantAlchemy then
        return "CantAlchemy";
    else
        return true;
    end;
end;
v0.IsItemRarityOfTier = function(v37, v38) --[[ Line: 152 ]] --[[ Name: IsItemRarityOfTier ]]
    return v37.Rarity == v38;
end;
v0.GetElixirForPotion = function(v39) --[[ Line: 158 ]] --[[ Name: GetElixirForPotion ]]
    -- upvalues: v14 (copy)
    return v14[v39];
end;
v0.GetItemsInAlchemy = function() --[[ Line: 164 ]] --[[ Name: GetItemsInAlchemy ]]
    -- upvalues: v3 (copy), v23 (ref), l_HttpService_0 (copy), v21 (ref)
    if v3 then
        return v23;
    else
        return l_HttpService_0:JSONDecode(v21.Value);
    end;
end;
v0.GetIssueFromReason = function(v40, ...) --[[ Line: 173 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v19 (copy)
    return v19[v40](...);
end;
for v41, _ in pairs(v14) do
    local v43 = v6.GetItemFromName(v41);
    if v43 then
        if not v6.VerifyItem(v43) then
            return;
        else
            v22[v41] = {
                P = v43.Rarity.Alchemy.DropChance
            };
        end;
    end;
end;
if v3 then

end;
v0.MaxBottles = 4;
v0.MaxItemsInShop = 10;
v0.BottleWait = 72000;
v0.CategoryWhitelist = v16;
v0.ItemsCycledSignal = v8.new();
v0.OnItemsCycled = v21.Changed;
v0.AlchemyTimer = v11.new({
    Duration = l_Cycles_0.Day
});
v0.OnItemsCycled:Connect(v29);
v23 = v0.GetItemsInAlchemy();
if v3 then
    v0.AlchemyTimer.SeedChanged:Connect(v28);
    v28(v0.AlchemyTimer.CurrentSeed);
    v7.AddProductHandler("AlchemyBottles", function(v44, v45) --[[ Line: 214 ]]
        v44:GiveItem("AlchemyBottles", v45.Amount, "ProductPurchase");
        return {
            ItemType = "AlchemyBottle", 
            ItemId = v45.Amount
        };
    end);
end;
return v0;