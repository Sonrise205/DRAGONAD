local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("Array");
local _ = l_Sonar_0("Signal");
local _ = l_Sonar_0("TimeSeedClass");
local _ = l_Sonar_0("Types");
local v6 = {
    "EventChristmas"
};
local v7 = {
    "Mobs", 
    "TreasureChest", 
    "Fishing", 
    "EventSpinnerWheel", 
    "DailyMissions", 
    "TimedEggSpawning", 
    "Nests", 
    "Nodes", 
    "EggSpawner", 
    "EventBoss", 
    "EasterChest", 
    "BeeHive", 
    "OreMining", 
    "Meteorites", 
    "MechaMeteor", 
    "BatteryCrates", 
    "EggConverter", 
    "EggForge", 
    "SunQuest", 
    "Minigame", 
    "CountdownFlower", 
    "SolsticeFlyingRace", 
    "SolsticeGroundRace", 
    "SolsticeFlyingDeathRace", 
    "SolsticeGroundDeathRace", 
    "HalloweenLanterns"
};
table.freeze(v7);
return {
    CURRENT_EVENTS = v6, 
    CreateEventService = function(v8) --[[ Line: 211 ]] --[[ Name: CreateEventService ]]
        return v8;
    end, 
    EVENT_EGGS_GA_ITEM_TYPES = v7, 
    EventEnabled = function() --[[ Line: 192 ]] --[[ Name: EventEnabled ]]
        -- upvalues: v2 (copy), v6 (copy)
        return not v2.IsEmpty(v6);
    end, 
    GetCurrentEvents = function() --[[ Line: 201 ]] --[[ Name: GetCurrentEvents ]]
        -- upvalues: v6 (copy)
        return v6;
    end, 
    IsActiveEvent = function(v9) --[[ Line: 177 ]] --[[ Name: IsActiveEvent ]]
        -- upvalues: v2 (copy), v6 (copy)
        assert(type(v9) == "string", "Event must be a string");
        if v2.IsEmpty(v6) then
            return false;
        else
            return table.find(v6, v9) ~= nil;
        end;
    end
};