local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventConstants");
local v4 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("TimeSeedClass");
local v7 = l_Sonar_0("WorldService");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("MathUtils");
local v10 = l_Sonar_0(v8.Get("Dragons"));
if not v3.IsActiveEvent("EventHalloween") then
    return {};
else
    local v11 = nil;
    local v12 = {
        EventDragons = {}, 
        EventEggs = {
            "PossessedEgg", 
            "BalefireEgg", 
            "CursedEgg", 
            "LanternEgg"
        }, 
        EventName = "EventHalloween", 
        EventWorld = "Halloween2025", 
        HasCommunityEvent = false, 
        HasCountdown = true, 
        MaxEggSpawn = 0, 
        NumberOfWeeks = 4, 
        ShopItemWorlds = {
            "Halloween2025"
        }, 
        CurrencyName = "HalloweenCandy", 
        DoubleCurrencyStartTime = 1761944400, 
        DoubleCurrencyEndTime = 1762156740, 
        EventSpinnerWheel = {
            MaxItemsInWheel = 16, 
            SpinsByAmount = {
                {
                    Amount = 1, 
                    Cost = 200
                }, 
                {
                    Amount = 5, 
                    Cost = 800
                }, 
                {
                    Amount = 10, 
                    Cost = 1500
                }
            }
        }
    };
    assert(v12, "Luau");
    v12.CurrencyBoostIfNeeded = function(v13, v14, v15, v16) --[[ Line: 61 ]] --[[ Name: CurrencyBoostIfNeeded ]]
        -- upvalues: v12 (copy), l_Sonar_0 (copy)
        if v14 ~= v12.CurrencyName then
            return v15;
        elseif not (v16 and table.find({
            "Mobs", 
            "HalloweenLanterns", 
            "TrickOrTreatingPlayer", 
            "TrickOrTreatDoor", 
            "SmashablePumpkins", 
            "PumpkinSmash", 
            "GhostHunt", 
            "TreasureChest", 
            "Fishing", 
            "EventSpinnerWheel", 
            "DailyMissions", 
            "BalefireCrystalShard", 
            "EventBoss"
        }, v16)) then
            l_Sonar_0("DailyMissionsService").MissionTaskCompleted(v13, "CollectCandy", v15);
            return v15;
        else
            if v12.IsDoubleCurrencyTime() then
                v15 = v15 * 2;
            end;
            local v17 = 0;
            for _, v19 in v13.EventData.Boosts:GetChildren() do
                v17 = v17 + tonumber(v19.Name) * v19.Value;
            end;
            v15 = math.ceil(v15 + v15 * (v17 * 0.01));
            l_Sonar_0("DailyMissionsService").MissionTaskCompleted(v13, "CollectCandy", v15);
            return v15;
        end;
    end;
    v12.IsDoubleCurrencyTime = function() --[[ Line: 103 ]] --[[ Name: IsDoubleCurrencyTime ]]
        -- upvalues: v12 (copy), v4 (copy), v11 (ref)
        local l_DoubleCurrencyStartTime_0 = v12.DoubleCurrencyStartTime;
        local l_DoubleCurrencyEndTime_0 = v12.DoubleCurrencyEndTime;
        local v22 = v4.Get();
        return l_DoubleCurrencyStartTime_0 <= v22 and v22 < l_DoubleCurrencyEndTime_0 or v11.IsWeek("EventHalloween", 4);
    end;
    v12.GetEventDamageForDragon = function(v23) --[[ Line: 110 ]] --[[ Name: GetEventDamageForDragon ]]
        -- upvalues: v10 (copy), v9 (copy)
        local v24 = v10[v23];
        local v25 = 1;
        if v24 then
            v25 = v24.BreathAttack.Damage;
        end;
        return v9.round(v25);
    end;
    local function _() --[[ Line: 119 ]] --[[ Name: eventStarted ]]

    end;
    v12.Init = function(v27) --[[ Line: 121 ]]
        -- upvalues: v11 (ref), v4 (copy), v1 (copy), l_Sonar_0 (copy), v12 (copy), v7 (copy)
        v11 = v27;
        local _ = math.max(0, v27.GetReleaseTime("EventHalloween") - v4.Get());
        if v1 then
            l_Sonar_0("MarketplaceService").AddProductHandler("EventMinigame", function(v29, v30) --[[ Line: 126 ]]
                -- upvalues: v12 (ref), v7 (ref), l_Sonar_0 (ref)
                if v12.EventWorld == v7.GetWorldName() then
                    l_Sonar_0("RandomEventManager").RandomEventPurchased(v29.Player, v30);
                end;
                return {
                    ItemType = "Event_" .. v30.Minigame, 
                    ItemId = 1
                };
            end);
            l_Sonar_0("MarketplaceService").AddProductHandler("EventBoosts", function(v31, v32) --[[ Line: 133 ]]
                local v33 = v32.ProductId == 2151424998 and "75" or "25";
                v31.EventData.Boosts[v33].Value = 1;
                return {
                    ItemType = v32.BoostName, 
                    ItemId = v31.EventData.Boosts[v33].Value
                };
            end);
            return;
        else
            if not v27.IsEnded("EventHalloween") then
                local v34 = l_Sonar_0("PlayerWrapper").GetClient();
                local l_HUDGui_0 = v34.PlayerGui:WaitForChild("HUDGui");
                for _, v37 in {
                    "Other", 
                    "Mobile"
                } do
                    local l_FirstChild_0 = l_HUDGui_0:WaitForChild("MenuFrame"):WaitForChild(v37):FindFirstChild("EventButton", true);
                    if l_FirstChild_0 then
                        local function v39() --[[ Line: 146 ]] --[[ Name: update ]]
                            -- upvalues: l_FirstChild_0 (copy), v11 (ref)
                            l_FirstChild_0.Visible = v11.CanShowGuiElement("EventHalloween");
                        end;
                        l_FirstChild_0.Visible = v11.CanShowGuiElement("EventHalloween");
                        v11.EventStateSignal:Connect(v39);
                        local v40 = l_Sonar_0("Button");
                        v40.new(l_FirstChild_0);
                        v40:RegisterClick(l_FirstChild_0, function() --[[ Line: 154 ]]
                            -- upvalues: l_Sonar_0 (ref)
                            l_Sonar_0("PremiumShopGui").CoinPrompt(nil, "Leaderboard");
                        end);
                    end;
                end;
                if v7.GetWorldName() == v12.EventWorld then
                    local l_EventHelpButton_0 = v34.PlayerGui:WaitForChild("PremiumShopGui"):WaitForChild("EventContainerFrame"):WaitForChild("EventHelpButton");
                    local v42 = l_Sonar_0("Button3D");
                    v42.new(l_EventHelpButton_0);
                    v42:RegisterClick(l_EventHelpButton_0, function() --[[ Line: 164 ]]
                        -- upvalues: l_Sonar_0 (ref)
                        l_Sonar_0("OnboardingGui").Open("HalloweenOnboardingGui");
                    end);
                    l_EventHelpButton_0.Visible = true;
                end;
            end;
            return;
        end;
    end;
    return v12;
end;