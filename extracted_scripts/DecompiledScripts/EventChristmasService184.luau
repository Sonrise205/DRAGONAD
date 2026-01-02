local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("EventConstants");
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0("WorldService");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("MathUtils");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("PlayerWrapper");
local v10 = v1 and l_Sonar_0("AnalyticsManager") or nil;
local v11 = l_Sonar_0("Constants");
local v12 = l_Sonar_0(v6.Get("Dragons"));
if not v3.IsActiveEvent("EventChristmas") then
    return {};
else
    local l_Configs_0 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):GetService("Configs");
    local v14 = nil;
    local v15 = nil;
    v15 = {
        EventDragons = {}, 
        EventEggs = {
            "WinterEgg", 
            "WonderlandEgg", 
            "IceboundEgg"
        }, 
        EventName = "EventChristmas", 
        EventWorld = "Christmas2025", 
        HasCommunityEvent = false, 
        HasCountdown = true, 
        MaxEggSpawn = 10, 
        NumberOfWeeks = 4, 
        ShopItemWorlds = {
            "Christmas2025"
        }, 
        CurrencyName = "Snowflakes", 
        DoubleCurrencyStartTime = 0, 
        DoubleCurrencyEndTime = 1, 
        DragonMergeUnlockWeek = v8.IsTestGame() and 2 or 4, 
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
        }, 
        WinterPresent = {
            Tag = "WinterPresent", 
            SpawnLocationTag = "WinterPresentSpawn", 
            Health = 500, 
            DamagePercentage = 0.06, 
            Drops = {
                [{
                    Item = "GingerbreadDragonCookie", 
                    Amount = NumberRange.new(1, 1)
                }] = 10, 
                [{
                    Item = "GuidingStarTraitPotion", 
                    Amount = NumberRange.new(1, 1)
                }] = 0.2, 
                [{
                    Item = "LegendaryColorPotion", 
                    Amount = NumberRange.new(1, 1)
                }] = 0.2, 
                [{
                    Item = "LegendaryPupilPotion", 
                    Amount = NumberRange.new(1, 1)
                }] = 0.2, 
                [{
                    Item = "BlueCozyHoodie", 
                    Amount = NumberRange.new(1, 1)
                }] = 0.8, 
                [{
                    Item = "Snowflakes", 
                    Amount = NumberRange.new(20, 20)
                }] = 76.1, 
                [{
                    Item = "CandyCanePresetPotion", 
                    Amount = NumberRange.new(1, 1)
                }] = 6.5, 
                [{
                    Item = "ChristmasPresetPotion", 
                    Amount = NumberRange.new(1, 1)
                }] = 6
            }, 
            WinterCountdownGuiTag = "WinterCountdownGui", 
            PresentSpawnedLighting = "WinterPresentSpawned", 
            WeatherEvent = "WinterPresent", 
            FlySpeed = {
                Present = 0, 
                Idle = 0
            }, 
            PresentAirTime = 0, 
            GroupsPerWeatherEvent = 0, 
            PresentsPerGroup = 0, 
            TimeBetweenGroups = 0, 
            DropsPerPresent = NumberRange.new(0, 0), 
            WeatherEventDuration = 0, 
            WeatherEventsPerDay = 0, 
            ForceOn = false, 
            ForceOnPresentRestockFrequency = 0
        }, 
        ItemDataBoosts = {
            GetBoostStack = function(v16) --[[ Line: 100 ]] --[[ Name: GetBoostStack ]]
                return v16.EventData.Boosts.WinterEggCosmeticBoost.Value;
            end, 
            Elements = {
                GetModifiedRate = function(v17, v18, v19) --[[ Line: 104 ]] --[[ Name: GetModifiedRate ]]
                    -- upvalues: v15 (ref)
                    return v19 + ((table.find({
                        "Icicle", 
                        "Starlight", 
                        "Ribbon"
                    }, v18) and v15.ItemDataBoosts.NewRates or v15.ItemDataBoosts.OldRates)[v17] or 0);
                end
            }, 
            CosmeticTraits = {
                GetModifiedRate = function(v20, v21, v22) --[[ Line: 111 ]] --[[ Name: GetModifiedRate ]]
                    -- upvalues: v15 (ref)
                    if v21 == "[Error:Cosmetic]" then
                        return math.clamp(v20, 1, #v15.ItemDataBoosts.NewRates) == v20 and 0.1 + v20 * 0.1 or v22;
                    else
                        return v22 + ((table.find({
                            "Blizzard", 
                            "Guiding Star", 
                            "Chilly", 
                            "Ribbon"
                        }, v21) and v15.ItemDataBoosts.NewRates or v15.ItemDataBoosts.OldRates)[v20] or 0);
                    end;
                end
            }, 
            OldRates = {
                [1] = 1.3, 
                [2] = 2.8, 
                [3] = 4.8, 
                [4] = 7.2, 
                [5] = 10
            }, 
            NewRates = {
                [1] = 1.9, 
                [2] = 3.6, 
                [3] = 5.7, 
                [4] = 8.4, 
                [5] = 12
            }
        }
    };
    local v23 = false;
    l_Configs_0:Observe({
        "WinterEvent", 
        "WinterAirdrop"
    }, function(v24) --[[ Line: 138 ]]
        -- upvalues: v15 (ref), v23 (ref)
        for v25, v26 in v24 do
            v15.WinterPresent[v25] = v26;
        end;
        v23 = true;
    end);
    for v27, _ in v15.WinterPresent.Drops do
        local v29 = v27.Item or v27.Dragon;
        if not v8.GetObjectFromName(v29) then
            if v1 then
                warn("Invalid WinterPresent Drop:", v29);
            end;
            v15.WinterPresent.Drops[v27] = nil;
        end;
    end;
    v15.CanOpenWinterPresent = function(v30, v31) --[[ Line: 157 ]] --[[ Name: CanOpenWinterPresent ]]
        if not v30 or not v30.WinterPresentJoinTime then
            return false;
        elseif not v31.SpawnTime or v30.WinterPresentJoinTime >= v31.SpawnTime then
            return false;
        else
            return true;
        end;
    end;
    v15.GetNextWinterAirdropTime = function() --[[ Line: 189 ]] --[[ Name: GetNextWinterAirdropTime ]]
        -- upvalues: v23 (ref), v15 (ref), v4 (copy), v14 (ref)
        if not v23 then
            repeat
                task.wait();
            until v23;
        end;
        if v15.WinterPresent.ForceOn then
            return v4.Get() - 1, 0;
        else
            local v32 = v14.GetReleaseTime("EventChristmas");
            local v33 = math.max(1, v15.WinterPresent.WeatherEventsPerDay);
            local v34 = math.max(1, (math.floor(v4.Cycles.Day / v33)));
            local v35 = v32 + v4.Cycles.Minute * 30;
            local v36 = v4.Get();
            if v36 <= v35 then
                return v35, 0;
            else
                local v37 = v36 - v32;
                local v38 = math.max(1, (math.ceil(v37 / v34)));
                local v39 = v32 + v38 * v34;
                if v39 <= v36 then
                    v38 = v38 + 1;
                    v39 = v32 + v38 * v34;
                end;
                if v39 < v35 then
                    v39 = v32 + (v38 + 1) * v34;
                end;
                local _ = nil;
                if v36 <= v35 then
                    return v39, v35;
                else
                    local v41 = math.floor(v37 / v34);
                    if v41 >= 1 then
                        local v42 = v32 + v41 * v34;
                        if v35 <= v42 and v42 <= v36 then
                            return v39, v42;
                        else
                            return v39, v35;
                        end;
                    else
                        return v39, v35;
                    end;
                end;
            end;
        end;
    end;
    v15.CurrencyBoostIfNeeded = function(v43, v44, v45, v46) --[[ Line: 253 ]] --[[ Name: CurrencyBoostIfNeeded ]]
        -- upvalues: v15 (ref), v10 (copy)
        if v44 ~= v15.CurrencyName then
            return v45;
        elseif not (v46 and table.find({
            "TreasureChest", 
            "Fishing", 
            "EventSpinnerWheel", 
            "DailyMissions", 
            "Snowglobe", 
            "WinterPresent", 
            "LargeNode_BOOST", 
            "Minigame_BOOST"
        }, v46)) then
            if v10 then
                v10.ReportResourceEvent(v43.Player, "Source", "Currency", v44, v46, v45);
            end;
            return v45;
        else
            if v15.IsDoubleCurrencyTime() then
                v45 = v45 * 2;
            end;
            local v47 = 0;
            for _, v49 in v43.EventData.Boosts:GetChildren() do
                if tonumber(v49.Name) then
                    v47 = v47 + tonumber(v49.Name) * v49.Value;
                end;
            end;
            v45 = math.ceil(v45 + v45 * (v47 * 0.01));
            if v10 then
                v10.ReportResourceEvent(v43.Player, "Source", "Currency", v44, v46, v45);
            end;
            return v45;
        end;
    end;
    v15.IsDoubleCurrencyTime = function() --[[ Line: 299 ]] --[[ Name: IsDoubleCurrencyTime ]]
        -- upvalues: v15 (ref), v4 (copy), v14 (ref)
        local l_DoubleCurrencyStartTime_0 = v15.DoubleCurrencyStartTime;
        local l_DoubleCurrencyEndTime_0 = v15.DoubleCurrencyEndTime;
        local v52 = v4.Get();
        return l_DoubleCurrencyStartTime_0 <= v52 and v52 < l_DoubleCurrencyEndTime_0 or v14.IsWeek("EventChristmas", 4);
    end;
    v15.GetEventDamageForDragon = function(v53) --[[ Line: 306 ]] --[[ Name: GetEventDamageForDragon ]]
        -- upvalues: v12 (copy), v7 (copy)
        local v54 = v12[v53];
        local v55 = 1;
        if v54 then
            v55 = v54.BreathAttack.Damage;
        end;
        return v7.round(v55);
    end;
    local function v72(v56) --[[ Line: 315 ]] --[[ Name: trackPlayerEggsHatched ]]
        -- upvalues: v9 (copy), v15 (ref), v8 (copy), v10 (copy), l_Sonar_0 (copy), v5 (copy)
        local v57 = v9.getWrapperFromPlayer(v56);
        if not v57 then
            return;
        else
            local v58 = {};
            for _, v60 in v15.EventEggs do
                local v61 = v8.GetItemFromCategory(v60, "Eggs");
                table.insert(v58, v61.EggValueName or v61.Name);
            end;
            v57.Maid:GiveTask(v57.EggHatchedSignal:Connect(function(v62, v63) --[[ Line: 326 ]]
                -- upvalues: v58 (copy), v57 (copy), v10 (ref), v56 (copy), l_Sonar_0 (ref)
                if not table.find(v58, v62) then
                    return;
                else
                    local l_Value_0 = v63.Genetics.Cosmetic.Value;
                    local l_Value_1 = v63.Type.Value;
                    local l_Value_2 = v63.Value;
                    local l_Value_3 = v57.EventData.Boosts.WinterEggCosmeticBoost.Value;
                    v10.GamebeastPlayerMarker(v56, "ChristmasEggHatched", {
                        {
                            Key = "EggType", 
                            Value = v62
                        }, 
                        {
                            Key = "Species", 
                            Value = l_Value_2
                        }, 
                        {
                            Key = "BoostValue", 
                            Value = l_Value_3
                        }, 
                        {
                            Key = "CosmeticTrait", 
                            Value = l_Value_0
                        }, 
                        {
                            Key = "Element", 
                            Value = l_Value_1
                        }
                    });
                    l_Sonar_0("DailyMissionsService").MissionTaskCompleted(v57, "HatchWinterDragons", 1);
                    return;
                end;
            end));
            if v5.GetWorldName() == v15.EventWorld then
                v57.Maid:GiveTask(v57.QuestsWrapper.EventSignal:Connect(function(v68, v69) --[[ Line: 349 ]]
                    -- upvalues: v8 (ref), v10 (ref), v57 (copy)
                    if string.sub(v68, 1, 5) ~= "Fish_" then
                        return;
                    else
                        local v70 = string.sub(v68, 6);
                        local v71 = v8.GetObjectFromName(v70);
                        if v71 then
                            v10.ReportResourceEvent(v57.Player, "Source", v71.ItemType, v71.Name, "ChristmasFishing", v69);
                        end;
                        return;
                    end;
                end));
            end;
            return;
        end;
    end;
    v15.Init = function(v73) --[[ Line: 362 ]]
        -- upvalues: v14 (ref), v4 (copy), v1 (copy), l_Sonar_0 (copy), v10 (copy), v9 (copy), v72 (copy), v11 (copy), v5 (copy), v15 (ref)
        v14 = v73;
        local _ = math.max(0, v73.GetReleaseTime("EventChristmas") - v4.Get());
        if v1 then
            l_Sonar_0("MarketplaceService").AddProductHandler("EventBoosts", function(v75, v76) --[[ Line: 367 ]]
                -- upvalues: v10 (ref)
                local v77 = v76.MaxBoost or 1;
                local v78 = v75.EventData.Boosts[v76.BoostValueName];
                v78.Value = math.min(v78.Value + 1, v77);
                v10.GamebeastPlayerMarker(v75.Player, "ChristmasBoostPurchased", {
                    {
                        Key = "Boost", 
                        Value = v76.BoostValueName
                    }, 
                    {
                        Key = "Stack", 
                        Value = v78.Value
                    }
                });
                return {
                    ItemType = v76.BoostName, 
                    ItemId = v78.Value
                };
            end);
            v9.bindToPlayers(v72);
            v11.TreasureChestOpenedSignal:Connect(function(v79, v80, v81) --[[ Line: 382 ]]
                -- upvalues: v10 (ref)
                if v80.Name ~= "WinterChest" then
                    return;
                else
                    local v82 = {};
                    for _, v84 in v81 do
                        table.insert(v82, {
                            Key = v84.Name, 
                            Value = v84.Amount
                        });
                    end;
                    v10.GamebeastPlayerMarker(v79.Player, "ChristmasChestOpened", v82);
                    return;
                end;
            end);
            return;
        else
            if not v73.IsEnded("EventChristmas") then
                local v85 = l_Sonar_0("PlayerWrapper").GetClient();
                local l_HUDGui_0 = v85.PlayerGui:WaitForChild("HUDGui");
                for _, v88 in {
                    "Other", 
                    "Mobile"
                } do
                    local l_FirstChild_0 = l_HUDGui_0:WaitForChild("MenuFrame"):WaitForChild(v88):FindFirstChild("EventButton", true);
                    if l_FirstChild_0 then
                        local function v90() --[[ Line: 400 ]] --[[ Name: update ]]
                            -- upvalues: l_FirstChild_0 (copy), v14 (ref)
                            l_FirstChild_0.Visible = v14.CanShowGuiElement("EventChristmas");
                        end;
                        task.defer(v90);
                        v14.EventStateSignal:Connect(v90);
                        local v91 = l_Sonar_0("Button");
                        v91.new(l_FirstChild_0);
                        v91:RegisterClick(l_FirstChild_0, function() --[[ Line: 408 ]]
                            -- upvalues: l_Sonar_0 (ref)
                            l_Sonar_0("PremiumShopGui").CoinPrompt(nil, "Featured");
                        end);
                    end;
                end;
                if v5.GetWorldName() == v15.EventWorld then
                    local l_EventHelpButton_0 = v85.PlayerGui:WaitForChild("PremiumShopGui"):WaitForChild("EventContainerFrame"):WaitForChild("EventHelpButton");
                    local v93 = l_Sonar_0("Button3D");
                    v93.new(l_EventHelpButton_0);
                    v93:RegisterClick(l_EventHelpButton_0, function() --[[ Line: 418 ]]
                        -- upvalues: l_Sonar_0 (ref)
                        l_Sonar_0("OnboardingGui").Open("ChristmasOnboardingGui");
                    end);
                    l_EventHelpButton_0.Visible = true;
                end;
            end;
            return;
        end;
    end;
    return v15;
end;