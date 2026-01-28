local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("TimeSeedClass");
local _ = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("Signal");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("MarketplaceService");
local l_EventRestoreDailyMissions_0 = l_Sonar_0(v9.Get("OtherProducts")).EventRestoreDailyMissions;
local v12 = {
    [1] = {
        Item = v8.CurrencyName, 
        Amount = 100
    }, 
    [2] = {
        Item = v8.CurrencyName, 
        Amount = 150
    }, 
    [3] = {
        Item = v8.CurrencyName, 
        Amount = 200
    }, 
    [4] = {
        Item = v8.CurrencyName, 
        Amount = 250
    }, 
    [5] = {
        Item = v8.CurrencyName, 
        Amount = 300
    }, 
    [6] = {
        Item = v8.CurrencyName, 
        Amount = 350
    }, 
    [7] = {
        Item = v8.CurrencyName, 
        Amount = 400
    }, 
    [8] = {
        Item = v8.CurrencyName, 
        Amount = 100
    }, 
    [9] = {
        Item = v8.CurrencyName, 
        Amount = 150
    }, 
    [10] = {
        Item = v8.CurrencyName, 
        Amount = 200
    }, 
    [11] = {
        Item = v8.CurrencyName, 
        Amount = 250
    }, 
    [12] = {
        Item = v8.CurrencyName, 
        Amount = 300
    }, 
    [13] = {
        Item = v8.CurrencyName, 
        Amount = 350
    }, 
    [14] = {
        Item = v8.CurrencyName, 
        Amount = 400
    }, 
    [15] = {
        Item = v8.CurrencyName, 
        Amount = 100
    }, 
    [16] = {
        Item = v8.CurrencyName, 
        Amount = 150
    }, 
    [17] = {
        Item = v8.CurrencyName, 
        Amount = 200
    }, 
    [18] = {
        Item = v8.CurrencyName, 
        Amount = 250
    }, 
    [19] = {
        Item = v8.CurrencyName, 
        Amount = 300
    }, 
    [20] = {
        Item = v8.CurrencyName, 
        Amount = 350
    }, 
    [21] = {
        Item = v8.CurrencyName, 
        Amount = 400
    }
};
local v13 = {
    [1] = {
        Item = "Dratheros", 
        Amount = 1
    }, 
    [2] = {
        Item = "Djaevelhest", 
        Amount = 1
    }, 
    [3] = {
        Item = "Araneaix", 
        Amount = 1, 
        CosmeticTrait = "Ghost Aura"
    }
};
local function v17(v14, v15, v16) --[[ Line: 53 ]] --[[ Name: formatMinigameString ]]
    v16 = v16 or "Complete";
    if v15 == 1 then
        return string.format("%s %s Minigame!", v16, v14);
    else
        return string.format("%s %s Minigame %s times!", v16, v14, v15);
    end;
end;
local v51 = {
    CompleteMinigame_Any = function(v18) --[[ Line: 62 ]]
        return string.format("Complete %s Minigames!", v18);
    end, 
    CompleteMinigame_Bakery = function(v19) --[[ Line: 65 ]]
        -- upvalues: v17 (copy)
        return v17("Gingerbread Bakery", v19);
    end, 
    CompleteMinigame_DeliveryPresent = function(v20) --[[ Line: 68 ]]
        -- upvalues: v17 (copy)
        return v17("Santa's Helper", v20);
    end, 
    CompleteMinigame_Nutcracker = function(v21) --[[ Line: 71 ]]
        -- upvalues: v17 (copy)
        return v17("Nutcracker", v21);
    end, 
    CompleteMinigame_SnowmanShowdown = function(v22) --[[ Line: 74 ]]
        -- upvalues: v17 (copy)
        return v17("Snowman Showdown", v22);
    end, 
    CompleteMinigame_SpyPenguin = function(v23) --[[ Line: 77 ]]
        -- upvalues: v17 (copy)
        return v17("Cold War", v23);
    end, 
    CompleteMinigame_Snowdown = function(v24) --[[ Line: 80 ]]
        -- upvalues: v17 (copy)
        return v17("Snowdown", v24);
    end, 
    Win_Snowdown = function(v25) --[[ Line: 83 ]]
        -- upvalues: v17 (copy)
        return v17("Snowdown", v25, "Win");
    end, 
    WinFirst_Snowdown = function(v26) --[[ Line: 86 ]]
        return (function(v27) --[[ Line: 87 ]]
            local v28 = v27 == 1 and "time" or "times";
            return string.format("Place 1st in Snowdown %s %s!", v27, v28);
        end)(v26);
    end, 
    SnowdownHitPlayers = function(v29) --[[ Line: 92 ]]
        return (function(v30) --[[ Line: 93 ]]
            local v31 = v30 == 1 and "hit" or "hits";
            return string.format("Deal %s %s in Snowdown!", v30, v31);
        end)(v29);
    end, 
    SnowdownWithFriends = function(v32) --[[ Line: 98 ]]
        return (function(v33) --[[ Line: 99 ]]
            local v34 = v33 == 1 and "time" or "times";
            return string.format("Play Snowdown with friends %s %s!", v33, v34);
        end)(v32);
    end, 
    CollectGingerbreadCookies = function(v35) --[[ Line: 104 ]]
        return (function(v36) --[[ Line: 105 ]]
            local v37 = v36 == 1 and "Cookie" or "Cookies";
            return string.format("Collect %s Gingerbread Dragon %s from Rodger's Airdrop!", v36, v37);
        end)(v35);
    end, 
    HarvestPresent = function(v38) --[[ Line: 110 ]]
        return string.format("Break open %s Large Presents!", v38);
    end, 
    CatchFish = function(v39) --[[ Line: 113 ]]
        return string.format("Ice fish %s times!", v39);
    end, 
    FirePenguinCannon = function(v40) --[[ Line: 116 ]]
        return string.format("Fire the Penguin Cannon %s times!", v40);
    end, 
    CompleteWinterMissions = function(v41) --[[ Line: 119 ]]
        return (function(v42) --[[ Line: 120 ]]
            local v43 = v42 == 1 and "time" or "times";
            return string.format("Complete the Winter Wonderland Missions %s %s!", v42, v43);
        end)(v41);
    end, 
    CompleteSnowdownMissions = function(v44) --[[ Line: 125 ]]
        return (function(v45) --[[ Line: 126 ]]
            local v46 = v45 == 1 and "time" or "times";
            return string.format("Complete the Snowdown Missions %s %s!", v45, v46);
        end)(v44);
    end, 
    HatchWinterDragons = function(v47) --[[ Line: 131 ]]
        return string.format("Hatch %s Winter Dragons", v47);
    end, 
    DefeatMobsWithSnowball = function(v48) --[[ Line: 134 ]]
        return (function(v49) --[[ Line: 135 ]]
            local v50 = v49 == 1 and "Mob" or "Mobs";
            return string.format("Defeat %s %s with the Snowball Special Attack!", v49, v50);
        end)(v48);
    end
};
local v52 = {};
local v53 = {};
local l_Cycles_0 = v4.Cycles;
for _, v56 in ipairs(v52) do
    for _, v58 in pairs(v56) do
        v58.Description = v51[v58.Type](v58.Amount);
    end;
end;
v0.MissionTaskCompletedSignal = v7.new();
v0.HasClaimableDailyMission = function(v59) --[[ Line: 277 ]] --[[ Name: HasClaimableDailyMission ]]
    -- upvalues: v0 (copy)
    for v60 = 1, 21 do
        if not v0.GetMissionClaimedValueFor(v60, v59).Value and v0.CanClaimMission(v60, v59) then
            return true;
        end;
    end;
    return false;
end;
v0.MissionTaskCompleted = function(v61, v62, v63) --[[ Line: 288 ]] --[[ Name: MissionTaskCompleted ]]
    -- upvalues: v0 (copy)
    if v62 ~= "CompleteMinigame_Any" and string.sub(v62, 1, 17) == "CompleteMinigame_" then
        v0.MissionTaskCompleted(v61, "CompleteMinigame_Any", v63);
    end;
    v0.MissionTaskCompletedSignal:Fire(v61, v62, v63);
    local v64, v65 = v0.GetMissionsForDay(v0.TimeSeed.CurrentSeed, v61);
    if not v64 or not v65 then
        return;
    else
        for _, v67 in ipairs({
            v64, 
            v65
        }) do
            if v67.Data.Type == v62 and v67.MissionValue.Value < v67.Data.Amount then
                v67.MissionValue.Value = math.clamp(v67.MissionValue.Value + (v63 or 1), 0, v67.Data.Amount);
            end;
        end;
        return;
    end;
end;
v0.GetMissionClaimedValueFor = function(v68, v69) --[[ Line: 304 ]] --[[ Name: GetMissionClaimedValueFor ]]
    return v69.EventData.DailyMissions[v68];
end;
v0.GetMissionsForDay = function(v70, v71) --[[ Line: 309 ]] --[[ Name: GetMissionsForDay ]]
    -- upvalues: v52 (copy), v0 (copy)
    local v72 = v52[v70];
    if not v72 then
        return;
    else
        local v73 = v0.GetMissionClaimedValueFor(v70, v71);
        return {
            Data = v72.Mission1, 
            MissionValue = v73.Mission1
        }, {
            Data = v72.Mission2, 
            MissionValue = v73.Mission2
        };
    end;
end;
v0.CanClaimMission = function(v74, v75) --[[ Line: 319 ]] --[[ Name: CanClaimMission ]]
    -- upvalues: v0 (copy)
    local v76, v77 = v0.GetMissionsForDay(v74, v75);
    local v78 = true;
    for _, v80 in ipairs({
        v76, 
        v77
    }) do
        if v80.MissionValue.Value < v80.Data.Amount then
            return false;
        end;
    end;
    return v78;
end;
if v2 then
    v0.ClaimMission = function(...) --[[ Line: 335 ]]

    end;
    v10.AddProductHandler(l_EventRestoreDailyMissions_0.ProductType, function(v81, v82) --[[ Line: 336 ]]
        -- upvalues: v0 (copy)
        if not v81.SolsticeRestoringDay then
            return false;
        else
            local v83 = v0.GetMissionClaimedValueFor(v81.SolsticeRestoringDay, v81);
            if not v83 then
                return false;
            else
                local _ = v0.ClaimMission(v81, v81.SolsticeRestoringDay);
                v81.SolsticeRestoringDay = nil;
                return {
                    ItemType = v82.ProductType, 
                    ItemId = v83.Name
                };
            end;
        end;
    end);
end;
v0.TimeSeed = v5.new({
    Start = v8.ReleaseTime, 
    Duration = l_Cycles_0.Day
});
v0.Rewards = v12;
v0.WeeklyRewards = v13;
v0.RestoreProduct = l_EventRestoreDailyMissions_0;
v0.WeeksViewConfig = v53;
v0.MissionDescriptions = v51;
if not v2 then
    task.spawn(function() --[[ Line: 360 ]]
        -- upvalues: v10 (copy), l_EventRestoreDailyMissions_0 (copy), v0 (copy)
        v0.RestoreProductInfo = v10.GetProductInfo(l_EventRestoreDailyMissions_0.ProductId, Enum.InfoType.Product);
    end);
end;
return v0;