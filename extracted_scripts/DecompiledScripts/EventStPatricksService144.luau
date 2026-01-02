local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("StorageUtils");
v0.PurchasableCurrency = false;
v0.NumberOfWeeks = 2;
v0.EventWorld = "";
v0.CurrencyName = "CloverCoins2025";
v0.MaxEggSpawn = 0;
v0.EventDragons = {};
v0.EventEggs = {};
local l_StPatricksEvent_0 = v2.StorageContainers.World:FindFirstChild("StPatricksEvent");
local v4 = l_StPatricksEvent_0 and l_StPatricksEvent_0:WaitForChild("LeprechaunSpawns");
local v5 = nil;
v0.Init = function(v6) --[[ Line: 25 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref)
    v5 = v6;
end;
v0.GetSpawnIndexForToday = function(v7) --[[ Line: 30 ]] --[[ Name: GetSpawnIndexForToday ]]
    -- upvalues: v5 (ref), v4 (copy)
    local v8 = v7.UserId + v5.DayTimer.CurrentSeed;
    return Random.new(v8):NextInteger(1, #v4:GetChildren());
end;
v0.GetLeprechaunSpawns = function() --[[ Line: 38 ]] --[[ Name: GetLeprechaunSpawns ]]
    -- upvalues: v4 (copy)
    return v4;
end;
return v0;