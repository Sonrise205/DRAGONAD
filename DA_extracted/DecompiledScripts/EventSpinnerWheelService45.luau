local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_HttpService_0 = game:GetService("HttpService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("StorageUtils");
local v5 = l_Sonar_0("TimeSeedClass");
local v6 = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0("Signal");
local v8 = l_Sonar_0("Table");
local v9 = l_Sonar_0("WeightedProbability");
local v10 = l_Sonar_0("EventService");
local v11 = l_Sonar_0("WorldService");
local v12 = game:GetService("RunService"):IsServer();
local v13 = l_Sonar_0("Constants");
local v14 = nil;
for _, v16 in v10.GetCurrentEvents() do
    local v17 = v10.GetService(v16);
    if v17.EventWorld == v11.GetWorldName() then
        v14 = v17;
        break;
    end;
end;
local v18 = l_Sonar_0(v4.Get("SpinnerWheelItems"));
local l_MaxItemsInWheel_0 = v14.EventSpinnerWheel.MaxItemsInWheel;
local l_CurrencyName_0 = v14.CurrencyName;
local v21 = l_Sonar_0(v4.Get(l_CurrencyName_0));
local l_SpinsByAmount_0 = v14.EventSpinnerWheel.SpinsByAmount;
local l_Cycles_0 = v6.Cycles;
local l_PresetAmountsByCategory_0 = v13.PresetAmountsByCategory;
local l_SeedValues_0 = l_ReplicatedStorage_0:WaitForChild("SeedValues");
local v26 = nil;
if v12 then
    v26 = Instance.new("StringValue");
    v26.Name = "SpinnerWheel";
    v26.Parent = l_SeedValues_0;
else
    v26 = l_SeedValues_0:WaitForChild("SpinnerWheel");
end;
table.sort(l_SpinsByAmount_0, function(v27, v28) --[[ Line: 56 ]]
    return v28.Amount > v27.Amount;
end);
local v29 = 0;
for _, v31 in l_SpinsByAmount_0 do
    if v29 < v31.Amount then
        v29 = v31.Amount;
    end;
end;
local v32 = {};
local function v39(v33, v34) --[[ Line: 73 ]] --[[ Name: setItemsForTier ]]
    -- upvalues: v8 (copy), l_MaxItemsInWheel_0 (copy), v32 (ref), v9 (copy)
    local v35 = v8.Copy(v33.Drops);
    local v36 = v33.Amount or l_MaxItemsInWheel_0 - #v32;
    for _ = 1, v36 do
        local v38 = v9.getRandomWeightedItem(v35, v34);
        table.insert(v32, v33.Drops[v38]);
        v35[v38] = nil;
    end;
end;
local function v43(v40) --[[ Line: 85 ]] --[[ Name: cycleWheelItems ]]
    -- upvalues: v32 (ref), v18 (copy), v39 (copy), v26 (ref), l_HttpService_0 (copy), v0 (copy)
    v32 = {};
    for _, v42 in ipairs(v18) do
        v39(v42, v40);
    end;
    v26.Value = l_HttpService_0:JSONEncode(v32);
    v0.OnItemsCycled:Fire();
end;
v0.GetRewardAmountForItem = function(v44, v45) --[[ Line: 98 ]] --[[ Name: GetRewardAmountForItem ]]
    -- upvalues: l_PresetAmountsByCategory_0 (copy)
    if v44.Amount then
        return v44.Amount;
    else
        return l_PresetAmountsByCategory_0[v45.Category] or v45.Rarity.SpinnerWheel.Amount or 1;
    end;
end;
v0.GetCostForSpins = function(v46) --[[ Line: 107 ]] --[[ Name: GetCostForSpins ]]
    -- upvalues: l_SpinsByAmount_0 (copy)
    local v47 = nil;
    for _, v49 in l_SpinsByAmount_0 do
        if v49.Amount == v46 then
            return v49.Cost;
        end;
    end;
    return v47;
end;
v0.HasEnoughCurrency = function(v50, v51) --[[ Line: 120 ]] --[[ Name: HasEnoughCurrency ]]
    -- upvalues: v0 (copy)
    local v52 = v0.GetCostForSpins(v51);
    if not v52 then
        return false;
    else
        return v52 <= v0.GetCurrencyValue(v50).Value, v52;
    end;
end;
v0.GetProductForSpins = function(v53, v54) --[[ Line: 127 ]] --[[ Name: GetProductForSpins ]]
    -- upvalues: v0 (copy), v21 (copy)
    local v55 = v0.GetCostForSpins(v54);
    if not v55 then
        return nil;
    else
        local v56 = v55 - v0.GetCurrencyValue(v53).Value;
        local v57 = table.clone(v21);
        table.sort(v57, function(v58, v59) --[[ Line: 133 ]]
            return v59.Amount > v58.Amount;
        end);
        for _, v61 in v57 do
            if v56 <= v61.Amount then
                return v61.ProductId;
            end;
        end;
        return;
    end;
end;
v0.GetCurrencyValue = function(v62) --[[ Line: 145 ]] --[[ Name: GetCurrencyValue ]]
    -- upvalues: l_CurrencyName_0 (copy)
    return v62:_getCurrencyValue(l_CurrencyName_0);
end;
v0.GetItemsInWheel = function() --[[ Line: 150 ]] --[[ Name: GetItemsInWheel ]]
    -- upvalues: v12 (copy), v32 (ref), l_HttpService_0 (copy), v26 (ref)
    if v12 then
        return v32;
    else
        return l_HttpService_0:JSONDecode(v26.Value);
    end;
end;
if v12 then
    v0.OnItemsCycled = v7.new();
else
    v0.OnItemsCycled = v26.Changed;
end;
v0.CurrencyName = l_CurrencyName_0;
v0.SpinsByAmount = l_SpinsByAmount_0;
v0.RewardAmountsByCategory = l_PresetAmountsByCategory_0;
v0.MaxItemsInWheel = l_MaxItemsInWheel_0;
v0.MaxSpins = v29;
v0.ItemsCycledSignal = v7.new();
v0.WheelTimer = v5.new({
    Duration = l_Cycles_0.Day
});
v0.OnItemsCycled:Connect(function() --[[ Line: 176 ]]
    -- upvalues: v32 (ref), v0 (copy)
    v32 = v0.GetItemsInWheel();
end);
if v12 then
    v0.WheelTimer.SeedChanged:Connect(v43);
    v43(v0.WheelTimer.CurrentSeed);
end;
return v0;