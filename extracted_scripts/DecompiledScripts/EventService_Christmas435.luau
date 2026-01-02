local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Signal");
local v5 = l_Sonar_0("TimeUtils");
local v6 = l_Sonar_0("WorldService");
local v7 = v6.GetWorldName() == "Christmas2024";
local v8 = {
    "WinterEgg2024", 
    "WonderlandEgg2024"
};
local v9 = {
    "Mobs", 
    "TreasureChest", 
    "Fishing", 
    "EventSpinnerWheel", 
    "DailyMissions", 
    "TimedEggSpawning", 
    "Nests", 
    "Nodes", 
    "EggSpawner"
};
local l_DiscoveredSpecies_0 = v6.GetWorldFromName("Christmas2024").DiscoveredSpecies;
local l_EventReleaseTime_0 = l_ReplicatedStorage_0:WaitForChild("EventReleaseTime");
local v12 = v4.new();
local v13 = false;
local v14 = false;
local v15 = {};
v0.EventWorldEggFound = function(v16, v17, v18, v19) --[[ Line: 47 ]] --[[ Name: EventWorldEggFound ]]
    -- upvalues: v7 (copy), v8 (copy), v9 (copy)
    if not v7 then
        return;
    elseif not v17 then
        return;
    elseif not v19 then
        return;
    elseif not table.find(v8, v17) then
        return;
    elseif not table.find(v9, v19) then
        return;
    else
        local l_EggsCollected_0 = v16.PlayerData.Worlds.Christmas2024:FindFirstChild("EggsCollected");
        if l_EggsCollected_0 then
            l_EggsCollected_0.Value = l_EggsCollected_0.Value + (v18 or 1);
        end;
        return;
    end;
end;
local function v23(_, v22) --[[ Line: 71 ]] --[[ Name: setRelease ]]
    -- upvalues: v13 (ref), v5 (copy), v0 (copy), v12 (copy)
    if v13 then
        return;
    else
        v13 = v5.Get() >= v0.ReleaseTime;
        if v13 and not v22 then
            v12:Fire();
        end;
        return;
    end;
end;
local function v29(_, v25) --[[ Line: 84 ]] --[[ Name: setWeeks ]]
    -- upvalues: v14 (ref), v15 (copy), v5 (copy), v0 (copy), v12 (copy)
    if v14 then
        return;
    else
        for v26 = 2, 4 do
            if not v15[v26] then
                v15[v26] = false;
            end;
            local v27 = v15[v26];
            local v28 = v5.Get() >= v0["Week" .. v26 .. "Time"];
            if v27 ~= v28 then
                v15[v26] = v28;
                if not v25 then
                    v12:Fire();
                end;
            end;
        end;
        return;
    end;
end;
local function v32(_, v31) --[[ Line: 110 ]] --[[ Name: setEnd ]]
    -- upvalues: v14 (ref), v5 (copy), v0 (copy), v12 (copy)
    if v14 then
        return;
    else
        v14 = v5.Get() >= v0.EndTime;
        if v14 and not v31 then
            v12:Fire();
        end;
        return;
    end;
end;
v0.CanShowGuiElement = function(v33) --[[ Line: 123 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v7 (copy), v0 (copy)
    if v7 then
        return true;
    elseif v33 and not v7 then
        return false;
    else
        return v0.EventOngoing();
    end;
end;
v0.GetStartedWeeks = function() --[[ Line: 136 ]] --[[ Name: GetStartedWeeks ]]
    -- upvalues: v5 (copy), v0 (copy)
    local v34 = v5.Get();
    return {
        ["Week" .. 2] = v0["Week" .. 2 .. "Time"] <= v34, 
        ["Week" .. 3] = v0["Week" .. 3 .. "Time"] <= v34, 
        ["Week" .. 4] = v0["Week" .. 4 .. "Time"] <= v34
    };
end;
v0.EventStarted = function() --[[ Line: 148 ]] --[[ Name: EventStarted ]]
    -- upvalues: v7 (copy), v13 (ref)
    if v7 then
        return true;
    else
        return v13;
    end;
end;
v0.EventEnded = function() --[[ Line: 156 ]] --[[ Name: EventEnded ]]
    -- upvalues: v14 (ref)
    return v14;
end;
v0.EventOngoing = function() --[[ Line: 161 ]] --[[ Name: EventOngoing ]]
    -- upvalues: v0 (copy), v7 (copy)
    if v0.EventEnded() then
        return;
    elseif v7 then
        return true;
    else
        return v0.EventStarted();
    end;
end;
v0.CurrencyBoostIfNeeded = function(v35, v36, v37, v38) --[[ Line: 174 ]] --[[ Name: CurrencyBoostIfNeeded ]]
    if v36 ~= "Snowflakes" then
        return v37;
    elseif not v35.EventData or not v35.EventData:FindFirstChild("Boosts") then
        return v37;
    else
        if v38 and table.find({
            "TreasureChest", 
            "Fishing", 
            "EventSpinnerWheel", 
            "DailyMissions", 
            "Snowglobe", 
            "LargeNode_BOOST", 
            "Minigame_BOOST"
        }, v38) then
            local v39 = 0;
            for _, v41 in ipairs(v35.EventData.Boosts:GetChildren()) do
                v39 = v39 + tonumber(v41.Name) * v41.Value;
            end;
            v37 = v37 + v37 * (v39 * 0.01);
        end;
        return (math.ceil(v37));
    end;
end;
if l_EventReleaseTime_0.Value <= 0 then
    l_EventReleaseTime_0:GetPropertyChangedSignal("Value"):Wait();
end;
v0.ReleaseTime = l_EventReleaseTime_0.Value;
v0["Week" .. 2 .. "Time"] = v0.ReleaseTime + v5.Cycles.Week * 1;
v0["Week" .. 3 .. "Time"] = v0.ReleaseTime + v5.Cycles.Week * 2;
v0["Week" .. 4 .. "Time"] = v0.ReleaseTime + v5.Cycles.Week * 3;
v0.EndTime = l_EventReleaseTime_0.Value + v5.Cycles.Week * 4;
v0.EventStateSignal = v12;
v0.CurrencyName = "Snowflakes";
v0.EventWorld = "Christmas2024";
v0.IsWorld = v7;
v0.MaxEggSpawn = 10;
v0.EventDragons = l_DiscoveredSpecies_0;
if v2 then
    l_Sonar_0("MarketplaceService").AddProductHandler("EventBoosts", function(v42, v43) --[[ Line: 225 ]]
        local v44 = v42.EventData.Boosts[v43.BoostValueName];
        v44.Value = v44.Value + 1;
        return {
            ItemType = v43.BoostName, 
            ItemId = v42.EventData.Boosts[v43.BoostValueName].Value
        };
    end);
end;
for _, v46 in pairs({
    v23, 
    v32, 
    v29
}) do
    v5.AttachToTime(v46);
    v46(nil, true);
end;
return v0;