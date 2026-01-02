local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventConstants");
local v4 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("PlayerWrapper");
local v6 = l_Sonar_0("TimeSeedClass");
if not v3.IsActiveEvent("EventSolstice") then
    return {};
else
    local v7 = nil;
    local v8 = {
        EventDragons = {}, 
        EventEggs = {
            "SunEgg", 
            "SunChaosEgg", 
            "BlackHoleEgg"
        }, 
        EventName = "EventSolstice", 
        EventWorld = "Solstice2025", 
        HasCommunityEvent = false, 
        HasCountdown = true, 
        MaxEggSpawn = 0, 
        NumberOfWeeks = 4, 
        ShopItemWorlds = {
            "Solstice2025"
        }, 
        CurrencyName = "SunGold", 
        DoubleCurrencyTime = v4.Cycles.Hour * 3, 
        EventSpinnerWheel = {
            MaxItemsInWheel = 10, 
            SpinsByAmount = {
                {
                    Amount = 1, 
                    Cost = 500
                }, 
                {
                    Amount = 5, 
                    Cost = 2000
                }, 
                {
                    Amount = 10, 
                    Cost = 4500
                }
            }
        }
    };
    assert(v8, "Luau");
    v8.CurrencyBoostIfNeeded = function(v9, v10, v11, v12) --[[ Line: 56 ]] --[[ Name: CurrencyBoostIfNeeded ]]
        -- upvalues: v8 (copy)
        if v10 ~= v8.CurrencyName then
            return v11;
        elseif not table.find({
            "CountdownFlower", 
            "SolsticeFlyingRace", 
            "SolsticeGroundRace", 
            "SolsticeFlyingDeathRace", 
            "SolsticeGroundDeathRace", 
            "SunQuest", 
            "Minigame", 
            "MinigameBoostSunGold", 
            "EventBoss"
        }, v12) then
            return v11;
        else
            local v13 = 0;
            for _, v15 in v9.EventData.Boosts:GetChildren() do
                v13 = v13 + tonumber(v15.Name) * v15.Value;
            end;
            v11 = v11 + v11 * (v13 * 0.01);
            if v8.IsDoubleCurrencyTime() and v12 ~= "EventBoss" then
                v11 = v11 * 2;
            end;
            return (math.ceil(v11));
        end;
    end;
    v8.IsDoubleCurrencyTime = function() --[[ Line: 78 ]] --[[ Name: IsDoubleCurrencyTime ]]
        -- upvalues: v8 (copy)
        local l_Time_0 = v8.DoubleCurrencyTimer:GetTime();
        return v8.DoubleCurrencyTimer.Duration - l_Time_0 < v8.DoubleCurrencyTime;
    end;
    local function v17() --[[ Line: 85 ]] --[[ Name: eventStarted ]]

    end;
    v8.Init = function(v18) --[[ Line: 87 ]]
        -- upvalues: v7 (ref), v4 (copy), v8 (copy), v6 (copy), v1 (copy), l_Sonar_0 (copy), v17 (copy)
        v7 = v18;
        local v19 = math.max(0, v18.GetReleaseTime("EventSolstice") - v4.Get());
        v8.DoubleCurrencyTimer = v6.new({
            Duration = 86400, 
            Start = v18.GetReleaseTime("EventSolstice")
        });
        if v1 then
            task.defer(function() --[[ Line: 97 ]]
                -- upvalues: l_Sonar_0 (ref)
                l_Sonar_0("DailyMissionsService");
            end);
            l_Sonar_0("MarketplaceService").AddProductHandler("EventBoosts", function(v20, v21) --[[ Line: 101 ]]
                local v22 = v21.ProductId == 1902558732 and "75" or "25";
                v20.EventData.Boosts[v22].Value = 1;
                return {
                    ItemType = v21.BoostName, 
                    ItemId = v20.EventData.Boosts[v22].Value
                };
            end);
            if v18.IsOngoing("EventSolstice") then
                return;
            elseif not v18.IsEnded("EventSolstice") then
                task.delay(v19, v17);
                return;
            end;
        elseif not v18.IsEnded("EventSolstice") then
            task.delay(v19, function() --[[ Line: 127 ]]
                -- upvalues: l_Sonar_0 (ref)
                l_Sonar_0("GuiUtils").GetPlayerGui():WaitForChild("HUDGui");
            end);
        end;
    end;
    return v8;
end;