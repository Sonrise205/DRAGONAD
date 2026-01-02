local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("FishingService");
local v5 = l_Sonar_0("DataUtils");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("DragonService");
local v8 = l_Sonar_0("EventService");
local v9 = l_Sonar_0("FormatNumber");
local v10 = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("GamepassService");
local v12 = l_Sonar_0("LevelUtils");
local v13 = l_Sonar_0("MarketplaceService");
local v14 = not v2 and l_Sonar_0("NotificationsClient");
local v15 = l_Sonar_0("RemoteUtils");
local v16 = l_Sonar_0("Signal");
local v17 = l_Sonar_0("StorageUtils");
local v18 = l_Sonar_0("TreasureChestsService");
local v19 = l_Sonar_0("Constants");
local l_MaxEquippedDragons_0 = v19.MaxEquippedDragons;
local l_MaxEquippedAccessories_0 = v19.MaxEquippedAccessories;
local l_MaxItems_0 = v19.MaxItems;
local l_MaxCoins_0 = v19.MaxCoins;
local l_MaxBuildings_0 = v19.MaxBuildings;
local l_Eggs_0 = l_Sonar_0(v17.Get("Items")).Eggs;
local v26 = l_Sonar_0(v17.Get("Skills"));
local v27 = v11.GetGamepassIdFromName("BigBackpack");
local v28 = v15.GetRemoteEvent("NotificationRemote");
local function v34(v29, v30, v31, v32) --[[ Line: 44 ]] --[[ Name: promptBackpackGamepassIfNeeded ]]
    -- upvalues: v10 (copy), v28 (copy), v13 (copy), v27 (copy)
    if v29.BackpackGamepassValue.Value then
        return;
    elseif v29.PlayerWrapper.PlayerData.Monetization.PromptedBigBackpack.Value then
        return;
    elseif v30 <= 0 then
        return;
    elseif v30 <= v31 then
        return;
    else
        local v33 = v10.GetObjectFromName(v32);
        if v33 and v33.Rarity and v33.Rarity.Name == "Quest" then
            return;
        else
            v29.PlayerWrapper.PlayerData.Monetization.PromptedBigBackpack.Value = true;
            v28:FireClient(v29.Player, "BackpackPrompt", v32);
            v13.PromptPurchase(v29.PlayerWrapper.Player, v27, "Gamepass");
            return;
        end;
    end;
end;
local v158 = {
    Buildings = function(v35, v36, _, v38) --[[ Line: 72 ]] --[[ Name: Buildings ]]
        -- upvalues: v10 (copy), v5 (copy)
        if v10.GetItemFromCategory(v36, "Buildings").IsFarmablePlant then
            return v5.CreateIndexedDataValue(v35.FarmablePlantsData, {
                Value = v36
            }, true);
        else
            if v38 and type(v38) == "string" then
                v35.Analytics:AddBatchedResourceEvent({
                    FlowType = "Source", 
                    VirtualCurrency = "Buildables", 
                    ItemType = v38, 
                    ItemId = v36, 
                    Amount = 1
                });
            end;
            return v5.CreateIndexedDataValue(v35.BuildingsData, {
                Value = v36, 
                Equipped = false
            }, true);
        end;
    end, 
    BuildingRecipes = function(v39, v40) --[[ Line: 95 ]] --[[ Name: BuildingRecipes ]]
        -- upvalues: v5 (copy)
        if v39.BuildingRecipesData:FindFirstChild(v40) then
            return;
        else
            local v41 = v5.CreateDataValueFromType("BuildingRecipes");
            v41.Name = v40;
            v41.Parent = v39.BuildingRecipesData;
            return true;
        end;
    end, 
    Accessories = function(v42, v43, _, v45) --[[ Line: 106 ]] --[[ Name: Accessories ]]
        -- upvalues: v5 (copy), v10 (copy)
        local v46 = v5.CreateIndexedDataValue(v42.AccessoriesData, {
            Value = v43
        }, true);
        local v47 = v10.GetItemFromCategory(v43, "Accessories");
        local v48 = v47 and v47.OverrideDisabledVirtualCurrency;
        if v45 then
            v42.Analytics:AddBatchedResourceEvent({
                FlowType = "Source", 
                VirtualCurrency = "Accessories", 
                ItemType = v45, 
                ItemId = v43, 
                Amount = 1, 
                OverrideDisabledVirtualCurrency = v48
            });
        end;
        v46:ClearAllChildren();
        return v46;
    end, 
    Resources = function(v49, v50, v51, v52, _, v54) --[[ Line: 128 ]] --[[ Name: Resources ]]
        -- upvalues: v10 (copy), v34 (copy)
        local v55 = v49:_getResourceValue(v50);
        if not v55 then
            return;
        else
            local v56 = v10.GetCategoryNameFromItem(v50);
            if not v54 then
                local v57 = math.min(v49:GetResourceLimit(v50) - v55.Value, v51);
                v34(v49, v51, v57, v50);
                v51 = v57;
            end;
            if v51 > 0 then
                v55.Value = v55.Value + v51;
                if v52 and type(v52) == "string" then
                    v49.Analytics:AddBatchedResourceEvent({
                        FlowType = "Source", 
                        VirtualCurrency = v56, 
                        ItemType = v52, 
                        ItemId = v50, 
                        Amount = v51
                    });
                end;
            end;
            return true;
        end;
    end, 
    Eggs = function(v58, v59, v60, v61, _, v63) --[[ Line: 157 ]] --[[ Name: Eggs ]]
        -- upvalues: l_Eggs_0 (copy), v34 (copy), v8 (copy)
        local v64 = l_Eggs_0[v59];
        local v65 = v64 and v64.EggValueName or v59;
        local l_FirstChild_0 = v58.EggsData:FindFirstChild(v65);
        if not l_FirstChild_0 then
            return;
        else
            if not v63 then
                local v67 = math.min(v58:GetResourceLimit(v65, "Eggs") - l_FirstChild_0.Value, v60);
                v34(v58, v60, v67, v65);
                v60 = v67;
            end;
            if v60 > 0 then
                l_FirstChild_0.Value = l_FirstChild_0.Value + v60;
                v8.EventWorldEggFound(v58.PlayerWrapper, v64 and v64.VariantOf or v65, v60, v61);
                if v61 and type(v61) == "string" then
                    v58.Analytics:AddBatchedResourceEvent({
                        FlowType = "Source", 
                        VirtualCurrency = "Eggs", 
                        ItemType = v61, 
                        ItemId = v65, 
                        Amount = v60
                    });
                end;
                v58.EggAwardedSignal:Fire(v65, v60, v61);
            end;
            return true;
        end;
    end, 
    Currency = function(v68, v69, v70, v71, v72, _) --[[ Line: 197 ]] --[[ Name: Currency ]]
        -- upvalues: v10 (copy), v8 (copy), l_MaxCoins_0 (copy)
        local v74 = v68:_getCurrencyValue(v69);
        if not v74 then
            return;
        else
            if typeof(v70) == "NumberRange" then
                v70 = Random.new():NextInteger(v70.Min, v70.Max);
            end;
            local v75 = v10.GetCurrencyFromName(v69);
            v70 = v8.CurrencyBoostIfNeeded(v68.PlayerWrapper, v69, v70, v71);
            v70 = math.min((v75 and v75.Limit or l_MaxCoins_0) - v74.Value, v70);
            if v70 > 0 then
                v74.Value = v74.Value + v70;
                if v71 and type(v71) == "string" then
                    v68.Analytics:AddBatchedResourceEvent({
                        FlowType = "Source", 
                        VirtualCurrency = v69, 
                        ItemType = v71, 
                        ItemId = v72 or v71, 
                        Amount = v70
                    });
                end;
            end;
            return true;
        end;
    end, 
    Experience = function(v76, v77, v78, v79) --[[ Line: 229 ]] --[[ Name: Experience ]]
        -- upvalues: v26 (copy), v12 (copy)
        if v77 == "Experience" then
            warn("Main Level experience was added, but not through a skill level up. We need to remove the source", v79);
            return;
        else
            local v80 = type(v77) == "table" and v77 or {
                Skill = v77, 
                Amount = v78, 
                Source = v79, 
                AllowOverflow = false
            };
            if not v80.DragonValue and not v80.DragonId then
                v80.DragonValue = v80.DragonValue or v76.PlayerWrapper.CurrentDragon and v76.PlayerWrapper.CurrentDragon.DragonValue;
            end;
            if v80.DragonValue then
                if v80.Skill ~= nil and not v26[v80.Skill] then
                    return;
                else
                    v12.GiveSkillExperience(v76.PlayerWrapper, v80);
                    v76.ExperienceAwardedSignal:Fire(v80);
                    v76.Analytics:AddResourceEvent({
                        FlowType = "Source", 
                        VirtualCurrency = v80.Source, 
                        ItemType = "SkillExperience", 
                        ItemId = v80.Skill, 
                        Amount = v80.Amount
                    });
                    return true;
                end;
            else
                return false;
            end;
        end;
    end, 
    AlchemyBottles = function(v81, v82, v83, v84) --[[ Line: 278 ]] --[[ Name: AlchemyBottles ]]
        local l_Bottles_0 = v81.AlchemyData.Bottles;
        l_Bottles_0.Value = l_Bottles_0.Value + v82;
        if v83 then
            v81.Analytics:AddBatchedResourceEvent({
                FlowType = "Source", 
                VirtualCurrency = "AlchemyBottles", 
                ItemType = v83, 
                ItemId = v84 or v83, 
                Amount = v82
            });
        end;
        return true;
    end, 
    AlchemyElixir = function(v86, v87, v88, v89) --[[ Line: 292 ]] --[[ Name: AlchemyElixir ]]
        local l_Elixir_0 = v86.AlchemyData.Elixir;
        l_Elixir_0.Value = l_Elixir_0.Value + v87;
        if v88 then
            v86.Analytics:AddBatchedResourceEvent({
                FlowType = "Source", 
                VirtualCurrency = "AlchemyElixir", 
                ItemType = v88, 
                ItemId = v89 or v88, 
                Amount = v87
            });
        end;
        return true;
    end, 
    SpinTokens = function(v91, v92, v93, v94) --[[ Line: 307 ]] --[[ Name: SpinTokens ]]
        local l_FirstChild_1 = v91.CurrencyData:FindFirstChild(v92);
        if not l_FirstChild_1 then
            return;
        else
            l_FirstChild_1.Value = l_FirstChild_1.Value + v93;
            if v94 then
                v91.Analytics:AddBatchedResourceEvent({
                    FlowType = "Source", 
                    VirtualCurrency = "SpinTokens", 
                    ItemType = v94, 
                    ItemId = v92, 
                    Amount = v93
                });
            end;
            return true;
        end;
    end, 
    Tokens = function(v96, v97, v98, v99) --[[ Line: 328 ]] --[[ Name: Tokens ]]
        -- upvalues: v10 (copy), l_MaxCoins_0 (copy)
        local l_FirstChild_2 = v96.CurrencyData:FindFirstChild(v97);
        if not l_FirstChild_2 then
            return;
        else
            local v101 = v10.GetCurrencyFromName(v97);
            v98 = math.min((v101 and v101.Limit or l_MaxCoins_0) - l_FirstChild_2.Value, v98);
            if v98 > 0 then
                l_FirstChild_2.Value = l_FirstChild_2.Value + v98;
                if v99 and type(v99) == "string" then
                    v96.Analytics:AddBatchedResourceEvent({
                        FlowType = "Source", 
                        VirtualCurrency = "Tokens", 
                        ItemType = v99, 
                        ItemId = v97, 
                        Amount = v98
                    });
                end;
            end;
            return true;
        end;
    end, 
    Boosts = function(v102, v103, v104) --[[ Line: 356 ]] --[[ Name: Boosts ]]
        local l_FirstChild_3 = v102.BoostsData:FindFirstChild(v103);
        if not l_FirstChild_3 then
            return;
        else
            l_FirstChild_3.Value = l_FirstChild_3.Value + v104;
            return true;
        end;
    end, 
    PlotThemes = function(v106, v107, _, v109) --[[ Line: 366 ]] --[[ Name: PlotThemes ]]
        -- upvalues: v5 (copy)
        if v106.PlotThemesData:FindFirstChild(v107) then
            return;
        else
            local v110 = v5.CreateDataValueFromType("PlotThemes");
            v110.Name = v107;
            v110.Parent = v106.PlotThemesData;
            if v109 then
                v106.Analytics:AddBatchedResourceEvent({
                    FlowType = "Source", 
                    VirtualCurrency = "Cosmetics", 
                    ItemType = v109, 
                    ItemId = v107, 
                    Amount = 1
                });
            end;
            return true;
        end;
    end, 
    Cosmetics = function(v111, v112, _, v114) --[[ Line: 388 ]] --[[ Name: Cosmetics ]]
        -- upvalues: v5 (copy)
        if v111.CosmeticsData:FindFirstChild(v112) then
            return;
        else
            local v115 = v5.CreateDataValueFromType("Cosmetics");
            v115.Name = v112;
            v115.Parent = v111.CosmeticsData;
            if v114 then
                v111.Analytics:AddBatchedResourceEvent({
                    FlowType = "Source", 
                    VirtualCurrency = "Cosmetics", 
                    ItemType = v114, 
                    ItemId = v112, 
                    Amount = 1
                });
            end;
            return true;
        end;
    end, 
    Flairs = function(v116, v117, _, v119) --[[ Line: 409 ]] --[[ Name: Flairs ]]
        -- upvalues: v5 (copy)
        if v116.FlairsData:FindFirstChild(v117) then
            return;
        else
            local v120 = v5.CreateDataValueFromType("Flairs");
            v120.Name = v117;
            v120.Parent = v116.FlairsData;
            if v119 then
                v116.Analytics:AddBatchedResourceEvent({
                    FlowType = "Source", 
                    VirtualCurrency = "Cosmetics", 
                    ItemType = v119, 
                    ItemId = v117, 
                    Amount = 1
                });
            end;
            return true;
        end;
    end, 
    Dragons = function(v121, _, v123) --[[ Line: 431 ]] --[[ Name: Dragons ]]
        -- upvalues: v5 (copy)
        if v123 then
            local v124 = type(v123) == "table" and v123 or v5.GetValuesFromDataValue(v123);
            return v5.CreateIndexedDataValue(v121.DragonData, v124, true);
        else
            return false;
        end;
    end, 
    TaskItem = function(v125, v126, v127) --[[ Line: 441 ]] --[[ Name: TaskItem ]]
        v127 = v127 or 1;
        local v128 = v125.TaskValues[v126];
        if not v128 then
            return;
        else
            if v128.Max then
                v128.DataValue.Value = math.min(v128.DataValue.Value + 1, v128.Max);
            else
                local l_DataValue_0 = v128.DataValue;
                l_DataValue_0.Value = l_DataValue_0.Value + v127;
            end;
            return true;
        end;
    end, 
    ItemSet = function(v130, v131, v132, v133) --[[ Line: 458 ]] --[[ Name: ItemSet ]]
        -- upvalues: v10 (copy)
        local v134 = v10.GetObjectFromName(v131);
        if not v134 then
            return;
        else
            for _, v136 in v134.Items do
                local v137 = v10.GetItemFromName(v136);
                v130.PlayerWrapper:GiveItem(v137.ItemType, v136, v132, v133);
            end;
            return true;
        end;
    end, 
    AccessorySet = function(v138, v139, _, v141) --[[ Line: 472 ]] --[[ Name: AccessorySet ]]
        -- upvalues: v10 (copy)
        local v142 = v10.GetObjectFromName(v139);
        if not v142 then
            return;
        else
            for _, v144 in v142.Accessories do
                v138.PlayerWrapper:GiveItem("Accessories", v144, 1, v141);
            end;
            return true;
        end;
    end, 
    Tools = function(v145, v146, v147, v148) --[[ Line: 485 ]] --[[ Name: Tools ]]
        -- upvalues: v5 (copy)
        v147 = v145:GetAmountToPurchaseOfTool(v146, v147 or 1);
        if v147 <= 0 then
            return;
        else
            local v149 = v145:_getItemIntValue(v146);
            if not v149 then
                v149 = v5.CreateDataValueFromType("Tools");
                v149.Name = v146;
                v149.Parent = v145.ToolsData;
            end;
            v149.Value = v149.Value + v147;
            v145.Analytics:AddBatchedResourceEvent({
                FlowType = "Source", 
                VirtualCurrency = "Tools", 
                ItemType = v148, 
                ItemId = v146, 
                Amount = v147
            });
            return v149;
        end;
    end, 
    TreasureChest = function(v150, v151, _, v153) --[[ Line: 512 ]] --[[ Name: TreasureChest ]]
        -- upvalues: v18 (copy)
        local v154 = {};
        local v155 = v18.GetTreasureChestDataFromName(v151);
        v18.GetDropsFromChestData(v155, v154);
        for _, v157 in v154 do
            if table.find({
                "AlchemyBottles", 
                "AlchemyElixir"
            }, v157.Name) then
                v150.PlayerWrapper:GiveItem(v157.Name, v157.Amount, v153);
            else
                v150.PlayerWrapper:GiveItem(v157.ItemType, v157.Name, v157.Amount, v153);
            end;
        end;
        return true;
    end
};
v0.new = function(v159) --[[ Line: 529 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v4 (copy), v7 (copy), v11 (copy), v2 (copy), l_MaxEquippedDragons_0 (copy), l_MaxEquippedAccessories_0 (copy), v16 (copy)
    local v160 = setmetatable({}, v0);
    v160.Maid = v159.Maid;
    v160.PlayerWrapper = v159;
    v160.PlayerData = v159.PlayerData;
    v160.Player = v159.Player;
    v160.Analytics = v159.Analytics;
    v160.DragonData = v160.PlayerData:WaitForChild("Dragons");
    v160.ResourcesData = v160.PlayerData:WaitForChild("Resources");
    v160.EggsData = v160.PlayerData:WaitForChild("Eggs");
    v160.FarmablePlantsData = v160.PlayerData:WaitForChild("FarmablePlants");
    v160.AccessoriesData = v160.PlayerData:WaitForChild("Accessories");
    v160.BuildingsData = v160.PlayerData:WaitForChild("Buildings");
    v160.BoostsData = v160.PlayerData:WaitForChild("Boosts");
    v160.CosmeticsData = v160.PlayerData:WaitForChild("Cosmetics");
    v160.FlairsData = v160.PlayerData:WaitForChild("Flairs");
    v160.BuildingRecipesData = v160.PlayerData:WaitForChild("BuildingRecipes");
    v160.PlayerMarketData = v160.PlayerData:WaitForChild("PlayerMarket");
    v160.ToolsData = v160.PlayerData:WaitForChild("Tools");
    v159.DragonsData = v160.DragonData;
    v159.AccessoriesData = v160.AccessoriesData;
    v159.BoostsData = v160.BoostsData;
    v159.EggsData = v160.EggsData;
    v159.ResourcesData = v160.ResourcesData;
    v159.FarmablePlantsData = v160.FarmablePlantsData;
    v159.BuildingRecipesData = v160.BuildingRecipesData;
    v159.ToolsData = v160.ToolsData;
    v159.CoHatchEggValue = v160.EggsData:WaitForChild("CoBreed");
    v159.FlairValue = v159.PlayerData:WaitForChild("Flair");
    v160.AlchemyData = v160.PlayerData:WaitForChild("Alchemy");
    v160.EventDragonsData = v160.PlayerData:WaitForChild("EventDragons");
    v160.PlotThemesData = v160.PlayerData:WaitForChild("PlotThemes");
    v159.BuildingsData = v160.BuildingsData;
    v159.AlchemyData = v160.AlchemyData;
    if v8.IsActiveEvent("EventGalaxy") then
        v159.EventData = v160.PlayerData:WaitForChild("GalaxyEvent2025");
        v159.MiningBoostsData = v159.EventData:WaitForChild("MiningBoosts");
        v160.CrystalShardsValue = v159.EventData:WaitForChild("CrystalShards");
        v159.EventCurrencyValue = v160.CrystalShardsValue;
    end;
    if v8.IsActiveEvent("EventSolstice") then
        v159.EventData = v160.PlayerData:WaitForChild("SolsticeEvent2025");
        v160.SunGoldValue = v159.EventData:WaitForChild("SunGold");
        v159.EventCurrencyValue = v160.SunGoldValue;
    end;
    if v8.IsActiveEvent("EventHalloween") then
        v159.EventData = v160.PlayerData:WaitForChild("HalloweenEvent2025");
        v160.CandyValue = v159.EventData:WaitForChild("HalloweenCandy");
        v159.EventCurrencyValue = v160.CandyValue;
    end;
    if v8.IsActiveEvent("EventChristmas") then
        v159.EventData = v160.PlayerData:WaitForChild("ChristmasEvent2025");
        v159.AdventTreeData = v159.EventData:WaitForChild("AdventTree");
        v160.SnowflakesValue = v159.EventData:WaitForChild("Snowflakes");
        v160.SnowGlobeValue = v159.EventData:WaitForChild("SnowGlobe");
        v159.EventCurrencyValue = v160.SnowflakesValue;
        v159.SnowGlobeValue = v160.SnowGlobeValue;
    end;
    if v4.IsFishingFrenzy() then
        v159.EventData = v160.PlayerData:WaitForChild("FishingFrenzy2025");
        v159.FishingBoostsData = v159.EventData:WaitForChild("FishingBoosts");
    end;
    v160.CurrencyData = v160.PlayerData:WaitForChild("Currency");
    v160.CoinsValue = v160.CurrencyData:WaitForChild("Coins");
    v160.PVPTokenValue = v160.CurrencyData:WaitForChild("PVPToken");
    v160.UGCStampsValue = v160.CurrencyData:WaitForChild("UGCStamps");
    v160.CurrencyValues = {
        Coins = v160.CoinsValue, 
        GuildCoins = v160.CurrencyData.GuildCoins, 
        PVPToken = v160.PVPTokenValue, 
        UGCStamps = v160.UGCStampsValue, 
        FoodSacrificePoints = v160.PlayerData.FoodSacrificer.SacrificePoints, 
        CloverCoins = v8.IsActiveEvent("EventStPatricks") and v159.EventData:WaitForChild("CloverCoins"), 
        HoneyPots = v8.IsActiveEvent("EventEaster") and v159.EventData:WaitForChild("HoneyPots"), 
        CrystalShards = v8.IsActiveEvent("EventGalaxy") and v159.EventData:WaitForChild("CrystalShards"), 
        CrystalOre = v8.IsActiveEvent("EventGalaxy") and v159.EventData:WaitForChild("CrystalOre"), 
        SuperchargedEgg = v8.IsActiveEvent("EventGalaxy") and v160:_getItemIntValue("SuperchargedEgg"), 
        SunGold = v8.IsActiveEvent("EventSolstice") and v160.SunGoldValue, 
        WaterEssence = v8.IsActiveEvent("EventSolstice") and v159.EventData:WaitForChild("WaterEssence"), 
        SunChaosEgg = v8.IsActiveEvent("EventSolstice") and v160:_getItemIntValue("SunChaosEgg"), 
        BlackHoleEgg = v8.IsActiveEvent("EventSolstice") and v160:_getItemIntValue("BlackHoleEgg"), 
        HalloweenCandy = v8.IsActiveEvent("EventHalloween") and v160.CandyValue, 
        HalloweenLanterns = v8.IsActiveEvent("EventHalloween") and v159.EventData:WaitForChild("HalloweenLanterns"), 
        BalefireEgg = v8.IsActiveEvent("EventHalloween") and v160:_getItemIntValue("BalefireEgg"), 
        Snowflakes = v8.IsActiveEvent("EventChristmas") and v160.SnowflakesValue, 
        WonderlandEgg = v8.IsActiveEvent("EventChristmas") and v160:_getItemIntValue("WonderlandEgg")
    };
    v159.CoinsValue = v160.CoinsValue;
    v159.PVPTokenValue = v160.PVPTokenValue;
    v159.UGCStampsValue = v160.UGCStampsValue;
    v159.CurrencyValues = v160.CurrencyValues;
    v159.CurrencyData = v160.CurrencyData;
    v160.LimitValues = {};
    v159.LimitValues = v160.LimitValues;
    v160:_addLimitValue("Dragons", v160.CurrencyData:WaitForChild("DragonCap"), v160.DragonData, function() --[[ Line: 668 ]]
        -- upvalues: v160 (copy), v7 (ref)
        local v161 = {};
        for _, v163 in v160.DragonData:GetChildren() do
            if v7.CanDragonInteract(v163) and not v163:WaitForChild("Storage", 1).Value then
                v161[#v161 + 1] = v163;
            end;
        end;
        return v161;
    end, function() --[[ Line: 683 ]]
        -- upvalues: v160 (copy)
        return v160.PlayerWrapper.LoyaltyWrapper:_getCapacityIncrease("Dragons");
    end, v160.PlayerWrapper.LoyaltyWrapper.LoyaltyActiveChangedSignal);
    v160:_addLimitValue("Stables", v160.CurrencyData:WaitForChild("DragonCap"), v160.DragonData, function() --[[ Line: 687 ]]
        -- upvalues: v160 (copy), v7 (ref)
        local v164 = {};
        for _, v166 in v160.DragonData:GetChildren() do
            if not v7.CanDragonInteract(v166) then
                v164[#v164 + 1] = v166;
            end;
        end;
        return v164;
    end, function() --[[ Line: 698 ]]
        -- upvalues: v160 (copy)
        return v160.PlayerWrapper.LoyaltyWrapper:_getCapacityIncrease("Stables");
    end, v160.PlayerWrapper.LoyaltyWrapper.LoyaltyActiveChangedSignal);
    v160:_addLimitValue("Accessories", v160.CurrencyData:WaitForChild("AccessoryCap"), v160.AccessoriesData);
    v159.LimitValues = v160.LimitValues;
    v160.AdvancedGamepassValue = v11.GetGamepassFromName(v160.Player, "AdvancedBuilder");
    v160.Maid:GiveTask(v160.AdvancedGamepassValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 708 ]]
        -- upvalues: v160 (copy)
        v160.LimitValues.Buildings = v160:_getBuildingsLimit();
    end));
    v160:_addLimitValue("Buildings", v160:_getBuildingsLimit(), v160.BuildingsData);
    v160.SingleValues = {};
    v160:_addSingleValue("Flairs", v160.FlairsData, {
        [v159.FlairValue] = true
    });
    v160:_addSingleValue("Cosmetics", v160.CosmeticsData, {
        [v160.PlayerData:WaitForChild("Backpack")] = "DefaultBackpack", 
        [v160.PlayerData:WaitForChild("FishingRod")] = "DefaultFishingRod"
    });
    v160:_addSingleValue("PlotThemes", v160.PlotThemesData, {
        [v160.PlotThemesData:WaitForChild("PlotTheme")] = true
    });
    v160.VIPGamepassValue = v11.GetGamepassFromName(v160.Player, "VIP");
    v160.DragonEquipLimitValue = v2 and Instance.new("IntValue") or v159.SettingsFolder:WaitForChild("DragonEquipLimit");
    v160.DragonEquipLimitValue.Name = "DragonEquipLimit";
    v160.DragonEquipLimitValue.Parent = v159.SettingsFolder;
    v159.DragonEquipLimitValue = v160.DragonEquipLimitValue;
    v160.Maid:GiveTask(v160.VIPGamepassValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 735 ]]
        -- upvalues: v160 (copy), l_MaxEquippedDragons_0 (ref)
        v160:_setEquipLimit(v160.DragonEquipLimitValue, v160.VIPGamepassValue, l_MaxEquippedDragons_0);
    end));
    v160:_setEquipLimit(v160.DragonEquipLimitValue, v160.VIPGamepassValue, l_MaxEquippedDragons_0);
    v160.AccessoryGamepassValue = v11.GetGamepassFromName(v160.Player, "MultiAccessory");
    v160.AccessoryEquipLimitValue = v2 and Instance.new("IntValue") or v159.SettingsFolder:WaitForChild("AccessoryEquipLimit");
    v160.AccessoryEquipLimitValue.Name = "AccessoryEquipLimit";
    v160.AccessoryEquipLimitValue.Parent = v159.SettingsFolder;
    v159.AccessoryEquipLimitValue = v160.AccessoryEquipLimitValue;
    v160.Maid:GiveTask(v160.AccessoryGamepassValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 747 ]]
        -- upvalues: v160 (copy), l_MaxEquippedAccessories_0 (ref)
        v160:_setEquipLimit(v160.AccessoryEquipLimitValue, v160.AccessoryGamepassValue, l_MaxEquippedAccessories_0);
    end));
    v160:_setEquipLimit(v160.AccessoryEquipLimitValue, v160.AccessoryGamepassValue, l_MaxEquippedAccessories_0);
    v160.BankData = v160.PlayerData:WaitForChild("Bank");
    v159.BankData = v160.BankData;
    v160:_addLimitValue("Bank", v160.BankData:WaitForChild("BankCap"));
    v160.BackpackLimitChangedSignal = v16.new();
    v159.BackpackLimitChangedSignal = v160.BackpackLimitChangedSignal;
    v160.Maid:GiveTask(v160.BackpackLimitChangedSignal);
    v160.BackpackGamepassValue = v11.GetGamepassFromName(v160.Player, "BigBackpack");
    for _, v168 in pairs({
        v160.BackpackGamepassValue:GetPropertyChangedSignal("Value"), 
        v160.PlayerMarketData.ChildAdded, 
        v160.PlayerMarketData.ChildRemoved
    }) do
        v160.Maid:GiveTask(v168:Connect(function() --[[ Line: 768 ]]
            -- upvalues: v160 (copy)
            v160:_setResourceLimits();
        end));
    end;
    v160:_setResourceLimits();
    v160.WorldUnlockedSignal = v16.new();
    v159.WorldUnlockedSignal = v160.WorldUnlockedSignal;
    v160.Maid:GiveTask(v160.WorldUnlockedSignal);
    for _, v170 in v160.PlayerData.Worlds:GetChildren() do
        v160.Maid:GiveTask(v170:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 779 ]]
            -- upvalues: v160 (copy)
            v160.WorldUnlockedSignal:Fire();
        end));
    end;
    v160.EggAwardedSignal = v16.new();
    v159.EggAwardedSignal = v160.EggAwardedSignal;
    v160.Maid:GiveTask(v160.EggAwardedSignal);
    v160.ExperienceAwardedSignal = v16.new();
    v159.ExperienceAwardedSignal = v160.ExperienceAwardedSignal;
    v160.Maid:GiveTask(v160.ExperienceAwardedSignal);
    for v171, v172 in v0 do
        if type(v172) == "function" and not v159[v171] then
            v159[v171] = function(_, ...) --[[ Line: 802 ]]
                -- upvalues: v172 (copy), v160 (copy)
                return v172(v160, ...);
            end;
        end;
    end;
    table.insert(v159.OnRemoved, function() --[[ Line: 807 ]]
        -- upvalues: v160 (copy)
        v160.Removed = true;
    end);
    return v160;
end;
v0._addLimitValue = function(v174, v175, v176, v177, v178, v179, v180) --[[ Line: 815 ]] --[[ Name: _addLimitValue ]]
    v174.LimitValues[v175] = {
        LimitValue = v176, 
        ItemFolder = v177, 
        GetValues = v178, 
        GetExtraLimit = v179, 
        ExtraLimitChangedSignal = v180
    };
    v174[v175 .. "LimitValue"] = v176;
end;
v0._addSingleValue = function(v181, v182, v183, v184) --[[ Line: 837 ]] --[[ Name: _addSingleValue ]]
    -- upvalues: v2 (copy)
    v181.SingleValues[v182] = v183;
    if v184 and v2 then
        for v185, v186 in v184 do
            v181.Maid:GiveTask(v183.ChildRemoved:Connect(function(v187) --[[ Line: 842 ]]
                -- upvalues: v181 (copy), v185 (copy), v186 (copy)
                if v181.Removed then
                    return;
                elseif v185.Value ~= v187.Name then
                    return;
                else
                    v185.Value = type(v186) == "string" and v186 or "";
                    return;
                end;
            end));
        end;
    end;
end;
v0._getBuildingsLimit = function(v188) --[[ Line: 858 ]] --[[ Name: _getBuildingsLimit ]]
    -- upvalues: l_MaxBuildings_0 (copy)
    return v188.AdvancedGamepassValue.Value and l_MaxBuildings_0.Gamepass.Crafting or l_MaxBuildings_0.NoGamepass.Crafting;
end;
v0._setEquipLimit = function(_, v190, v191, v192) --[[ Line: 863 ]] --[[ Name: _setEquipLimit ]]
    v190.Value = v191.Value and v192.Gamepass or v192.NoGamepass;
end;
v0._getLimitValue = function(v193, v194) --[[ Line: 868 ]] --[[ Name: _getLimitValue ]]
    return v193.LimitValues[v194].LimitValue;
end;
v0._getIndexedItemFolder = function(v195, v196) --[[ Line: 873 ]] --[[ Name: _getIndexedItemFolder ]]
    return v195.LimitValues[v196].ItemFolder;
end;
v0._setResourceLimits = function(v197) --[[ Line: 878 ]] --[[ Name: _setResourceLimits ]]
    -- upvalues: l_MaxItems_0 (copy)
    local v198 = v197.BackpackGamepassValue.Value and l_MaxItems_0.Gamepass or l_MaxItems_0.NoGamepass;
    for v199, v200 in v198 do
        v197[v199 .. "Limit"] = v200;
    end;
    v197.BackpackLimitChangedSignal:Fire();
end;
v0._getCurrencyValue = function(v201, v202) --[[ Line: 888 ]] --[[ Name: _getCurrencyValue ]]
    return v202 and v201.CurrencyValues[v202] or v201.CurrencyData:FindFirstChild(v202);
end;
v0._getResourceValue = function(v203, v204) --[[ Line: 893 ]] --[[ Name: _getResourceValue ]]
    return v203.ResourcesData:FindFirstChild(v204);
end;
v0._getItemIntValue = function(v205, v206) --[[ Line: 898 ]] --[[ Name: _getItemIntValue ]]
    -- upvalues: l_Eggs_0 (copy)
    local v207 = l_Eggs_0[v206];
    if v207 then
        return v205.EggsData:FindFirstChild(v207.EggValueName or v206);
    else
        return v205.ResourcesData:FindFirstChild(v206) or v205.ToolsData:FindFirstChild(v206);
    end;
end;
v0._getIndexedItemValue = function(v208, v209, v210) --[[ Line: 908 ]] --[[ Name: _getIndexedItemValue ]]
    return v208.LimitValues[v210].ItemFolder:FindFirstChild(v209);
end;
v0._getSingleItemValue = function(v211, v212, v213) --[[ Line: 913 ]] --[[ Name: _getSingleItemValue ]]
    return v211.SingleValues[v213]:FindFirstChild(v212);
end;
v0._getResourcesInMarket = function(v214, v215, v216) --[[ Line: 918 ]] --[[ Name: _getResourcesInMarket ]]
    local v217 = 0;
    for _, v219 in v214.PlayerMarketData:GetChildren() do
        if v219 ~= v216 and v219.Value == v215 then
            v217 = v217 + v219:WaitForChild("Amount").Value;
        end;
    end;
    return v217;
end;
v0._getActualResourceAmount = function(v220, v221) --[[ Line: 937 ]] --[[ Name: _getActualResourceAmount ]]
    return v220:_getItemIntValue(v221).Value + v220:_getResourcesInMarket(v221);
end;
v0.GetActualResourceLimit = function(v222, v223, v224) --[[ Line: 944 ]] --[[ Name: GetActualResourceLimit ]]
    -- upvalues: v10 (copy)
    local v225 = nil;
    local v226 = nil;
    if not v224 then
        local v227, v228 = v10.GetCategoryNameFromItem(v223);
        v224 = v227;
        v226 = v228;
    else
        v226 = if v224 == "Currency" then v10.GetCurrencyFromName(v223) else v10.GetItemFromCategory(v223, v224);
    end;
    if v226 then
        v225 = v226.MaxOwned or v226.Limit;
    end;
    return v225 or v222[v224 .. "Limit"] or v222.ResourcesLimit;
end;
v0.GetResourceLimit = function(v229, v230, v231, ...) --[[ Line: 962 ]] --[[ Name: GetResourceLimit ]]
    return (math.max(0, v229:GetActualResourceLimit(v230, v231, ...) - v229:_getResourcesInMarket(v230, ...)));
end;
v0.CanGiveValueItem = function(v232, v233, v234, ...) --[[ Line: 975 ]] --[[ Name: CanGiveValueItem ]]
    return v233.Value < v232:GetResourceLimit(v233.Name, v234, ...);
end;
v0.GetIndexedLimit = function(v235, v236) --[[ Line: 980 ]] --[[ Name: GetIndexedLimit ]]
    local v237 = v235.LimitValues[v236];
    assert(v237, "Limit Value not found for type " .. v236);
    return type(v237.LimitValue) == "number" and v237.LimitValue or v237.LimitValue.Value, v237.GetExtraLimit and v237.GetExtraLimit();
end;
v0.CanGiveIndexedItem = function(v238, v239) --[[ Line: 988 ]] --[[ Name: CanGiveIndexedItem ]]
    assert(v238.LimitValues[v239], "Limit Value not found for type " .. v239);
    local l_v238_IndexedLimit_0, v241 = v238:GetIndexedLimit(v239);
    return #v238:GetIndexedValues(v239) < l_v238_IndexedLimit_0 + (v241 or 0);
end;
v0.GetIndexedValues = function(v242, v243, v244) --[[ Line: 996 ]] --[[ Name: GetIndexedValues ]]
    local v245 = v242.LimitValues[v243];
    assert(v245, "Limit Value not found for type " .. v243);
    local v246 = v245.GetValues and v245.GetValues() or v245.ItemFolder:GetChildren();
    if v244 and v243 == "Buildings" then
        local v247 = {};
        for _, v249 in v246 do
            if v249.Value == v244 then
                table.insert(v247, v249);
            end;
        end;
        return v247;
    else
        return v246;
    end;
end;
v0.CanGiveSingleValue = function(v250, v251, v252) --[[ Line: 1018 ]] --[[ Name: CanGiveSingleValue ]]
    local v253 = v250.SingleValues[v252];
    assert(v253, "Single Value not found for type " .. v252);
    return not v253:FindFirstChild(v251);
end;
v0.CanAffordItem = function(v254, v255, v256) --[[ Line: 1025 ]] --[[ Name: CanAffordItem ]]
    local v257 = v254:_getCurrencyValue(v256);
    assert(v257, (("Currency %* Value doesn't exist."):format(v256)));
    return v255 <= v257.Value;
end;
v0.SpendCurrency = function(v258, v259, v260) --[[ Line: 1032 ]] --[[ Name: SpendCurrency ]]
    local v261 = v258:_getCurrencyValue(v259);
    assert(v261, (("Currency %* doesn't exist."):format(v259)));
    v261.Value = v261.Value - (v260 or 1);
end;
v0.ClampAmountToCurrency = function(v262, v263, v264, v265) --[[ Line: 1039 ]] --[[ Name: ClampAmountToCurrency ]]
    -- upvalues: v9 (copy)
    local v266 = v262:_getCurrencyValue(v263);
    assert(v266, "Currency Value doesn't exist.");
    v264 = math.min(v9.SanitizeInput(v264), v266.Value);
    if v265 then
        v264 = math.max(v264, v265);
    end;
    return v264;
end;
v0.HasBuildingRecipe = function(v267, v268) --[[ Line: 1053 ]] --[[ Name: HasBuildingRecipe ]]
    return v267.BuildingRecipesData:FindFirstChild(v268);
end;
v0.GiveItem = function(v269, v270, ...) --[[ Line: 1059 ]] --[[ Name: GiveItem ]]
    -- upvalues: v158 (copy)
    local v271 = v158[v270];
    assert(v271, "Item Type not supported " .. v270);
    return v271(v269, ...);
end;
v0.GetAmountToPurchase = function(v272, v273, v274, ...) --[[ Line: 1066 ]] --[[ Name: GetAmountToPurchase ]]
    -- upvalues: v9 (copy)
    v274 = v9.SanitizeInput(v274);
    if not v273 then
        return v274;
    elseif not v272:CanGiveValueItem(v273, nil, ...) then
        return 0;
    else
        local l_v272_ResourceLimit_0 = v272:GetResourceLimit(v273.Name, nil, ...);
        if l_v272_ResourceLimit_0 < v273.Value + v274 then
            return l_v272_ResourceLimit_0 - v273.Value;
        else
            return v274;
        end;
    end;
end;
v0.GetAmountToPurchaseOfTool = function(v276, v277, v278) --[[ Line: 1088 ]] --[[ Name: GetAmountToPurchaseOfTool ]]
    -- upvalues: v9 (copy)
    v278 = v9.SanitizeInput(v278);
    local l_v276_ResourceLimit_0 = v276:GetResourceLimit(v277, "Tools");
    local v280 = v276:_getItemIntValue(v277);
    return (math.min(l_v276_ResourceLimit_0 - (v280 and v280.Value or 0), v278));
end;
v0.GetAmountToUse = function(_, v282, v283) --[[ Line: 1101 ]] --[[ Name: GetAmountToUse ]]
    -- upvalues: v9 (copy)
    if not v282 then
        return 0;
    elseif v282.Value <= 0 then
        return 0;
    else
        v283 = v9.SanitizeInput(v283);
        return (math.min(v282.Value, v283));
    end;
end;
if not v2 then
    v14.AddNotificationCallback("BackpackPrompt", function(v284) --[[ Line: 1115 ]]
        -- upvalues: v10 (copy), v6 (copy)
        local v285 = v10.GetObjectFromName(v284);
        local v286 = v285 and v6.GetDisplayName(v284, v285);
        return string.format("You are out of inventory space to hold %s!", v286 or "this");
    end);
end;
return v0;