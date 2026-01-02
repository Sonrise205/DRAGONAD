local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("Signal");
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("Table");
local v7 = l_Sonar_0("TimeSeedClass");
local v8 = l_Sonar_0("TimeUtils");
local v9 = l_Sonar_0("Constants");
local l_Cycles_0 = v8.Cycles;
local l_Food_0 = l_Sonar_0(v5.Get("Items")).Food;
local v12 = game:GetService("RunService"):IsServer();
local v13 = {};
local function v21(v14, v15, _) --[[ Line: 26 ]] --[[ Name: cycleMarketItem ]]
    -- upvalues: v6 (copy), v13 (copy), v3 (copy), v0 (copy), v12 (copy)
    local v17 = v6.Copy(v13);
    local v18 = math.floor(v14 / #v17);
    local v19 = v6.Shuffle(v17, v18)[v14 - v18 * #v17 + 1];
    local v20 = v3.GetItemFromCategory(v19, "Food");
    if not v20 then
        return;
    else
        v0.ItemName = v19;
        v0.SellPrice = v20.FarmMerchantPrice;
        v0.ItemCycledSignal:Fire(v15);
        if v12 then

        end;
        return;
    end;
end;
for v22, v23 in pairs(l_Food_0) do
    if v23.FarmMerchantPrice then
        table.insert(v13, v22);
        if v12 and v23.FarmMerchantPrice > v23.Buy then
            warn("Farm Merchant Sell price is higher than buy price for", v22);
        end;
    end;
end;
if #v13 <= 0 then
    warn("Farm Merchant Cycle is empty, no items found.");
end;
table.sort(v13, function(v24, v25) --[[ Line: 66 ]]
    return v24 < v25;
end);
v0.ItemCycledSignal = v4.new();
v0.SellMultiplier = 5;
v0.MerchantTimer = v7.new({
    Start = v9.TimeSyncStart - 7200, 
    Duration = l_Cycles_0.Day, 
    OnSeedChanged = v21
});
return v0;