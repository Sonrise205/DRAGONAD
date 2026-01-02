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
local _ = v8.Cycles;
local v11 = l_Sonar_0(v5.Get("Worlds"));
local l_Fishing_0 = l_Sonar_0(v5.Get("Nodes")).Fishing;
local v13 = game:GetService("RunService"):IsServer();
local v14 = {};
local v15 = {};
local v16 = {
    300, 
    300, 
    300
};
local function v22(v17, v18, _) --[[ Line: 32 ]] --[[ Name: cycleWorld ]]
    -- upvalues: v6 (copy), v14 (copy), v0 (copy), v13 (copy)
    local v20 = v6.Copy(v14);
    local v21 = math.floor(v17 / #v20);
    v0.WorldName = v6.Shuffle(v20, v21)[v17 - v21 * #v20 + 1];
    v0.WorldCycledSignal:Fire(v18);
    if v13 then

    end;
end;
v0.GetFishForWorld = function(v23) --[[ Line: 50 ]] --[[ Name: GetFishForWorld ]]
    -- upvalues: v15 (copy)
    return v15[v23];
end;
v0.GetFishFromIndex = function(v24) --[[ Line: 55 ]] --[[ Name: GetFishFromIndex ]]
    -- upvalues: v15 (copy), v0 (copy)
    return v15[v0.WorldName][v24];
end;
v0.IsTraderInWorld = function(v25) --[[ Line: 60 ]] --[[ Name: IsTraderInWorld ]]
    -- upvalues: v0 (copy)
    return v25 == v0.WorldName;
end;
v0.CanSellFish = function(v26, v27) --[[ Line: 65 ]] --[[ Name: CanSellFish ]]
    -- upvalues: v0 (copy), v16 (copy)
    local v28 = v0.GetFishFromIndex(v27);
    if not v28 then
        return;
    elseif v0.GetSoldValue(v26, v27).Value >= v16[v27] then
        return "MaxSold";
    else
        return true, v28;
    end;
end;
v0.GetSellAmount = function(v29, v30, v31, v32) --[[ Line: 80 ]] --[[ Name: GetSellAmount ]]
    -- upvalues: v0 (copy), v16 (copy)
    local v33 = v0.GetSoldValue(v29, v31);
    return math.min(v29:GetAmountToUse(v30, v32), v16[v31] - v33.Value), v16[v31];
end;
v0.GetSoldValue = function(v34, v35) --[[ Line: 93 ]] --[[ Name: GetSoldValue ]]
    return v34.PlayerData.WanderingFishTrader[tostring(v35)];
end;
for v36, v37 in pairs(v11) do
    if v37.WanderingFishTrader then
        table.insert(v14, v36);
        local v38 = l_Fishing_0.Drops[v36];
        if not v38 then
            if v13 then
                warn("No Fishing drops found for", v36);
            end;
        else
            v15[v36] = {};
            for v39 = 1, #v38 do
                local v40 = typeof(v38[v39]) == "table" and v38[v39].Name or v38[v39];
                local v41 = v3.GetObjectFromName(v40);
                if not v41.WanderingFishTraderSell then
                    if v13 then
                        warn("No Fish Trade Sell price is found for", v40, v36);
                    end;
                else
                    v15[v36][v39] = {
                        Name = v40, 
                        Sell = v41.WanderingFishTraderSell
                    };
                    if v41.Buy and v41.WanderingFishTraderSell > v41.Buy and v13 then
                        warn("Wandering Fish Trader Sell price is higher than buy price for", v40);
                    end;
                end;
            end;
        end;
    end;
end;
if #v14 <= 0 then
    warn("Wandering Fish Trader Cycle is empty, no worlds found.");
end;
table.sort(v14, function(v42, v43) --[[ Line: 140 ]]
    return v42 < v43;
end);
v0.WorldCycledSignal = v4.new();
v0.TraderTimer = v7.new({
    Start = v9.TimeSyncStart - 3600, 
    Duration = 86400, 
    OnSeedChanged = v22
});
v0.MaxSellAmounts = v16;
return v0;