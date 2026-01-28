local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("AchievementsService");
local v5 = l_Sonar_0("DataUtils");
local v6 = l_Sonar_0("DragonService");
local v7 = l_Sonar_0("DragonflightsService");
local v8 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LevelUtils");
local v10 = l_Sonar_0("MarketplaceService");
local v11 = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0("Signal");
local _ = l_Sonar_0("StorageUtils");
local v14 = l_Sonar_0("TimeUtils");
local v15 = l_Sonar_0("TreasureChestsService");
local v16 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("Constants");
local v18 = v16.GetWorldName();
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v20 = v11.GetRemoteFunction("LaunchDragonflightRemote");
local v21 = v11.GetRemoteFunction("ClaimDragonflightRemote");
local v22 = v11.GetRemoteEvent("RecieveRewardsDragonflightRemote");
local v23 = v11.GetRemoteFunction("IncreaseCapacityDragonflightRemote");
local v24 = v11.GetRemoteFunction("SetSkipDragonflightRemote");
local v25 = {};
v0.new = function(v26) --[[ Line: 41 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), l_LocalPlayer_0 (copy), v7 (copy), v18 (copy), v16 (copy), v12 (copy), v25 (copy)
    local v27 = setmetatable({}, v0);
    v27.Maid = v26.Maid;
    v27.Player = v26.Player;
    v27.PlayerWrapper = v26;
    if l_LocalPlayer_0 and v27.Player ~= l_LocalPlayer_0 then
        return v27;
    else
        v27.PlayerData = v27.PlayerWrapper.PlayerData;
        v27.DragonflightsData = v27.PlayerData:WaitForChild("Dragonflights");
        v27.PurchasedSlotsValue = v27.DragonflightsData:WaitForChild("PurchasedSlots");
        v27.AcceptedDragonflights = v27.DragonflightsData:WaitForChild("AcceptedDragonflights");
        v27.DragonsflightsWorldData = v7.Dragonflights[v18];
        v27.CurrentWorldDragonflightsData = v27.DragonsflightsWorldData and v27.DragonflightsData:WaitForChild("AvailableDragonflights"):WaitForChild(v18);
        v27.CurrentWorldData = v16.GetCurrentWorld();
        v27.DragonflightTokens = v27.PlayerWrapper:_getCurrencyValue(v7.DragonflightTokenData.Name);
        v27.DragonflightClaimedSignal = v12.new();
        v27.Maid:GiveTask(v27.DragonflightClaimedSignal);
        v27.Rewards = {};
        v27:Init();
        v27.PlayerWrapper.DragonflightsWrapper = v27;
        v25[v27.Player] = v27;
        return v27;
    end;
end;
v0.Destroy = function(v28) --[[ Line: 79 ]] --[[ Name: Destroy ]]
    -- upvalues: v25 (copy)
    v25[v28.Player] = nil;
    setmetatable(v28, nil);
end;
v0.IncreaseCapacity = function(v29) --[[ Line: 84 ]] --[[ Name: IncreaseCapacity ]]
    -- upvalues: v7 (copy), v2 (copy), v23 (copy)
    if v7.MaxPurchasableSlots - v29.PurchasedSlotsValue.Value <= 0 then
        return false;
    else
        local v30 = v7.GetIncreasePrice(v29);
        if v29.DragonflightTokens.Value < v30 then
            return false;
        elseif v2 then
            local l_DragonflightTokens_0 = v29.DragonflightTokens;
            l_DragonflightTokens_0.Value = l_DragonflightTokens_0.Value - v30;
            l_DragonflightTokens_0 = v29.PurchasedSlotsValue;
            l_DragonflightTokens_0.Value = l_DragonflightTokens_0.Value + 1;
            return true;
        else
            return v23:InvokeServer();
        end;
    end;
end;
v0.RecieveRewards = function(v32, v33) --[[ Line: 104 ]] --[[ Name: RecieveRewards ]]
    -- upvalues: v2 (copy), v8 (copy), v15 (copy), v22 (copy)
    if v2 then
        if not v33 or not v32.Rewards[v33] then
            for _, v35 in v32.Rewards do
                for _, v37 in v35 do
                    local v38 = v8.GetObjectFromName(v37.Item);
                    v32.PlayerWrapper:GiveItem(v38.ItemType, v38.Name, v37.Amount, "Dragonflight");
                end;
            end;
            table.clear(v32.Rewards);
            return;
        else
            local v39 = {};
            for _, v41 in v32.Rewards[v33] do
                if v41.TreasureChest then
                    local v42 = v15.GetTreasureChestDataFromName(v41.Item);
                    if v42 then
                        v15.GetDropsFromChestData(v42, v39);
                    end;
                else
                    local v43 = v8.GetObjectFromName(v41.Item);
                    table.insert(v39, {
                        Amount = v41.Amount, 
                        ItemType = v43.ItemType, 
                        Name = v41.Item
                    });
                end;
            end;
            for _, v45 in ipairs(v39) do
                if v8.GetObjectFromName(v45.Name) then
                    if v45.ItemType == "AlchemyBottles" or v45.ItemType == "AlchemyElixir" then
                        v32.PlayerWrapper:GiveItem(v45.ItemType, v45.Amount, "Dragonflight");
                    else
                        v32.PlayerWrapper:GiveItem(v45.ItemType, v45.Name, v45.Amount, "Dragonflight");
                    end;
                end;
            end;
            v32.Rewards[v33] = nil;
            return;
        end;
    else
        v22:FireServer(v33);
        return;
    end;
end;
v0.Claim = function(v46, v47) --[[ Line: 156 ]] --[[ Name: Claim ]]
    -- upvalues: v18 (copy), v7 (copy), v2 (copy), v15 (copy), v4 (copy), v21 (copy)
    if v47.Parent ~= v46.AcceptedDragonflights then
        return false;
    elseif v47.World.Value ~= v18 then
        return false;
    elseif v7.GetRemainingTime(v47) > 0 then
        return false;
    else
        local l_v46_DragonflightData_0 = v46:GetDragonflightData(v47.Value);
        local l_FirstChild_0 = v46.PlayerWrapper.DragonData:FindFirstChild(v47.Dragon.Value);
        if v2 then
            local _ = v7.GetSuccessChance(l_v46_DragonflightData_0, l_FirstChild_0);
            local v51, v52 = v7.WillSucceed(v47.Seed.Value, l_v46_DragonflightData_0, l_FirstChild_0);
            local v53 = Random.new();
            local v54 = {};
            local l_Value_0 = v47.CoinsReward.Value;
            local v56 = v7.Rewards[v47.World.Value] or v7.Rewards.Grassland;
            if not v51 then
                l_Value_0 = l_Value_0 * v56.FailureMultiplier;
            end;
            if v51 and l_v46_DragonflightData_0.Rare then
                for _ = 1, v53:NextInteger(l_v46_DragonflightData_0.BonusRewards.NumberOfItems.Min, l_v46_DragonflightData_0.BonusRewards.NumberOfItems.Max) do
                    local v58 = l_v46_DragonflightData_0.BonusRewards.WeightedTable[v53:NextInteger(1, #l_v46_DragonflightData_0.BonusRewards.WeightedTable)];
                    local v59 = l_v46_DragonflightData_0.BonusRewards.Items[v58];
                    local v60 = typeof(v59.Amount) == "NumberRange" and v53:NextInteger(v59.Amount.Min, v59.Amount.Max) or v59.Amount;
                    if v60 > 0 then
                        table.insert(v54, {
                            Item = v59.Item, 
                            Amount = v60, 
                            IsBonus = true
                        });
                    end;
                end;
            else
                table.insert(v54, {
                    Item = "Coins", 
                    Amount = math.ceil(l_Value_0)
                });
            end;
            if l_v46_DragonflightData_0.Rare and v51 then
                table.insert(v54, {
                    Item = v7.DragonflightTokenData.Name, 
                    Amount = 1, 
                    IsBonus = true
                });
            end;
            if v52 then
                if l_v46_DragonflightData_0.BonusRewards then
                    for _ = 1, v53:NextInteger(l_v46_DragonflightData_0.BonusRewards.NumberOfItems.Min, l_v46_DragonflightData_0.BonusRewards.NumberOfItems.Max) do
                        local v62 = l_v46_DragonflightData_0.BonusRewards.WeightedTable[v53:NextInteger(1, #l_v46_DragonflightData_0.BonusRewards.WeightedTable)];
                        local v63 = l_v46_DragonflightData_0.BonusRewards.Items[v62];
                        local v64 = typeof(v63.Amount) == "NumberRange" and v53:NextInteger(v63.Amount.Min, v63.Amount.Max) or v63.Amount;
                        if v64 > 0 then
                            table.insert(v54, {
                                Item = v63.Item, 
                                Amount = v64, 
                                IsBonus = true
                            });
                        end;
                    end;
                else
                    local l_WeightedTreasureChests_0 = v15.WeightedTreasureChests;
                    local v66 = v53:NextInteger(1, #l_WeightedTreasureChests_0);
                    table.insert(v54, {
                        Item = v15.Chests[l_WeightedTreasureChests_0[v66]].Name, 
                        Amount = 1, 
                        IsBonus = true, 
                        TreasureChest = true
                    });
                end;
            end;
            if v51 then
                local l_NumberCompleted_0 = v46.CurrentWorldDragonflightsData.NumberCompleted;
                l_NumberCompleted_0.Value = l_NumberCompleted_0.Value + 1;
                v4.IncrementProgress(v46.PlayerWrapper.Player, {
                    Stat = "DragonflightsCompleted", 
                    Amount = 1
                });
                if l_v46_DragonflightData_0.Rare then
                    v4.IncrementProgress(v46.PlayerWrapper.Player, {
                        Stat = "DragonflightsRareCompleted", 
                        Amount = 1
                    });
                end;
            else
                l_FirstChild_0.Health.Value = 0;
            end;
            v46.PlayerWrapper.Analytics:AddProgressionEvent({
                status = v51 and "Complete" or "Fail", 
                progression1 = "Dragonflight", 
                progression2 = v18 .. "_" .. (l_v46_DragonflightData_0.Rare and "Rare" or "Normal"), 
                progression3 = l_v46_DragonflightData_0.Name
            });
            local v68 = #v46.Rewards + 1;
            v46.Rewards[v68] = v54;
            v46.DragonflightClaimedSignal:Fire(l_v46_DragonflightData_0, l_FirstChild_0, v51, v54);
            v46:ResetDragonflightFromCompletion(v47.Value);
            v47:Destroy();
            return true, v51, v54, v68;
        else
            local v69, v70, v71, v72 = v21:InvokeServer(v47);
            if v69 then
                v46.DragonflightClaimedSignal:Fire(l_v46_DragonflightData_0, l_FirstChild_0, v70, v71, v72);
            end;
            return v69;
        end;
    end;
end;
v0.HasOtherDragonsToUse = function(v73, v74) --[[ Line: 298 ]] --[[ Name: HasOtherDragonsToUse ]]
    -- upvalues: v7 (copy), v6 (copy)
    local _ = {};
    for _, v77 in v73.PlayerWrapper.DragonData:GetChildren() do
        if v77 ~= v74 and not v7.IsDragonOnDragonflight(v77) and not v77.Storage.Value and v77.Quest.Value == "" and not v6.IsDragonInYouth(v6.GetAge(v77.Age.Value)) then
            return true;
        end;
    end;
    return false;
end;
v0.SetSkipValue = function(v78, v79) --[[ Line: 321 ]] --[[ Name: SetSkipValue ]]
    -- upvalues: v2 (copy), v8 (copy), v24 (copy), v10 (copy), v7 (copy)
    if v79.Parent ~= v78.AcceptedDragonflights then
        return false;
    else
        v78.SkippingActiveDragonflightValue = v79;
        if v2 then
            if v8.IsTestGame() then
                v78.SkippingActiveDragonflightValue.StartTime.Value = 1;
                v78.SkippingActiveDragonflightValue = nil;
            end;
        else
            v24:InvokeServer(v79);
            if not v8.IsTestGame() then
                v10.PromptPurchase(v78.Player, v7.SkipProductId, "Product");
            end;
        end;
        return true;
    end;
end;
v0.LaunchDragonflight = function(v80, v81, v82) --[[ Line: 344 ]] --[[ Name: LaunchDragonflight ]]
    -- upvalues: v7 (copy), v2 (copy), v5 (copy), v14 (copy), v18 (copy), v20 (copy)
    local l_FirstChild_1 = v80.CurrentWorldDragonflightsData.AvailableDragonflights:FindFirstChild(v81);
    local l_FirstChild_2 = v80.PlayerData.Dragons:FindFirstChild(v82);
    if not l_FirstChild_1 or not l_FirstChild_2 then
        return false;
    elseif not v80:HasOtherDragonsToUse(l_FirstChild_2) then
        return false;
    elseif l_FirstChild_1.Accepted.Value then
        return;
    elseif v80:GetAvailableSlotsCapacity() - #v80.AcceptedDragonflights:GetChildren() <= 0 then
        return false;
    elseif not v7.CanSelectDragon(l_FirstChild_2) then
        return false;
    else
        local l_v80_DragonflightData_0 = v80:GetDragonflightData(l_FirstChild_1.Value);
        if v7.GetSuccessChance(l_v80_DragonflightData_0, l_FirstChild_2) <= 0 then
            return false;
        elseif v2 then
            local v86 = v5.CreateDataValueFromType("AcceptedDragonflights");
            v86.Name = l_v80_DragonflightData_0.Key;
            v86.Value = l_v80_DragonflightData_0.Key;
            v86.Length.Value = l_FirstChild_1.Length.Value;
            v86.CoinsReward.Value = l_FirstChild_1.CoinsReward.Value;
            v86.Rare.Value = l_v80_DragonflightData_0.Rare;
            v86.Seed.Value = Random.new():NextInteger(0, 5000);
            v86.StartTime.Value = v14.Get();
            v86.Dragon.Value = v82;
            v86.World.Value = v18;
            v86.Parent = v80.AcceptedDragonflights;
            l_FirstChild_1.Accepted.Value = true;
            if l_v80_DragonflightData_0.Rare then
                v80.CurrentWorldDragonflightsData.NumberCompleted.Value = 0;
            end;
            v80.PlayerWrapper.Analytics:AddProgressionEvent({
                status = "Start", 
                progression1 = "Dragonflight", 
                progression2 = v18 .. "_" .. (l_v80_DragonflightData_0.Rare and "Rare" or "Normal"), 
                progression3 = l_v80_DragonflightData_0.Name
            });
            v80.PlayerWrapper.DragonWrapper:_unequipFromValue(l_FirstChild_2);
            return true;
        else
            return v20:InvokeServer(v81, v82);
        end;
    end;
end;
v0.GetDragonflightData = function(_, v88) --[[ Line: 409 ]] --[[ Name: GetDragonflightData ]]
    -- upvalues: v7 (copy)
    return v7.AllDragonflightsByKey[v88];
end;
v0.GetUniqueDragonflight = function(v89) --[[ Line: 413 ]] --[[ Name: GetUniqueDragonflight ]]
    -- upvalues: v7 (copy)
    local v90 = Random.new(v89:GetCurrentSeed());
    local v91 = true;
    local v92 = nil;
    local v93 = false;
    local v94 = v90:NextInteger(v7.NumberOfCompletedForRare.Min, v7.NumberOfCompletedForRare.Max);
    for _, v96 in v89.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
        local l_v89_DragonflightData_0 = v89:GetDragonflightData(v96.Value);
        if l_v89_DragonflightData_0 and l_v89_DragonflightData_0.Rare then
            v93 = true;
        end;
    end;
    repeat
        v92 = if not (v94 <= v89.CurrentWorldDragonflightsData.NumberCompleted.Value) or v93 then v89:GetRandom(v90, v89.DragonsflightsWorldData.Normal) else v89:GetRandom(v90, v89.DragonsflightsWorldData.Rare);
        v91 = false;
        for _, v99 in v89.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
            if v99.Value == v92.Key then
                v91 = true;
                break;
            end;
        end;
    until v91 == false;
    return v92;
end;
v0.ResetDragonflightFromCompletion = function(v100, v101) --[[ Line: 459 ]] --[[ Name: ResetDragonflightFromCompletion ]]
    -- upvalues: v14 (copy), v18 (copy)
    local v102 = nil;
    if typeof(v101) == "string" then
        for _, v104 in v100.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
            if v104.Value == v101 then
                v102 = v104;
                break;
            end;
        end;
    else
        v102 = v101;
    end;
    if not v102 then
        return;
    else
        local v105 = Random.new();
        local v106 = nil;
        v106 = v100:GetUniqueDragonflight();
        v102.Value = v106.Key;
        v102.Length.Value = v14.Cycles.Hour * v100:GetRandomTimeRangeBetween(v105, v106.LengthRange);
        v102.CoinsReward.Value = v100:GetCoinsReward(v18, v106.Rating, v106.Rare);
        v102.Accepted.Value = false;
        return;
    end;
end;
v0.ResetCurrentWorld = function(v107) --[[ Line: 492 ]] --[[ Name: ResetCurrentWorld ]]
    -- upvalues: v7 (copy)
    v107.CurrentWorldDragonflightsData.Seed.Value = v7.ResetTimer.CurrentSeed;
    for _, v109 in v107.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
        v109.Accepted.Value = false;
    end;
end;
v0.GetAvailableSlotsCapacity = function(v110) --[[ Line: 499 ]] --[[ Name: GetAvailableSlotsCapacity ]]
    -- upvalues: v7 (copy)
    return (math.clamp(v7.DefaultAvailableSlots + v110.PurchasedSlotsValue.Value, v7.DefaultAvailableSlots, v7.DefaultAvailableSlots + v7.MaxPurchasableSlots));
end;
v0.GetCurrentSeed = function(v111) --[[ Line: 507 ]] --[[ Name: GetCurrentSeed ]]
    -- upvalues: v7 (copy)
    return v7.ResetTimer.CurrentSeed + v111.Player.UserId + (v111.CurrentWorldData.Index or 0) * 1000;
end;
v0.GetRandom = function(_, v113, v114) --[[ Line: 513 ]] --[[ Name: GetRandom ]]
    return v114[v113:NextInteger(1, #v114)];
end;
v0.GetRandomTimeRangeBetween = function(_, v116, v117) --[[ Line: 517 ]] --[[ Name: GetRandomTimeRangeBetween ]]
    return v116:NextInteger(v117.Min * 2, v117.Max * 2) / 2;
end;
v0.GetCoinsReward = function(_, v119, v120, v121) --[[ Line: 529 ]] --[[ Name: GetCoinsReward ]]
    -- upvalues: v7 (copy)
    local v122 = v7.Rewards[v119];
    local v123 = v122.Coins[v120];
    if v121 then
        v123 = v123 * v122.RareMultiplier;
    end;
    return v123 + Random.new():NextInteger(v122.CoinsVariance.Min, v122.CoinsVariance.Max);
end;
v0.AssignAvailableMissions = function(v124) --[[ Line: 540 ]] --[[ Name: AssignAvailableMissions ]]
    -- upvalues: v7 (copy), v14 (copy), v18 (copy)
    local v125 = Random.new(v124:GetCurrentSeed());
    for v126 = 1, v7.NumberOfDragonflights do
        local l_v124_UniqueDragonflight_0 = v124:GetUniqueDragonflight(v125);
        v124.CurrentWorldDragonflightsData.AvailableDragonflights[v126].Value = l_v124_UniqueDragonflight_0.Key;
        v124.CurrentWorldDragonflightsData.AvailableDragonflights[v126].Length.Value = v14.Cycles.Hour * v124:GetRandomTimeRangeBetween(v125, l_v124_UniqueDragonflight_0.LengthRange);
        v124.CurrentWorldDragonflightsData.AvailableDragonflights[v126].CoinsReward.Value = v124:GetCoinsReward(v18, l_v124_UniqueDragonflight_0.Rating, l_v124_UniqueDragonflight_0.Rare);
    end;
end;
v0.Init = function(v128) --[[ Line: 555 ]] --[[ Name: Init ]]
    -- upvalues: v2 (copy)
    if v2 then
        v128:InitServer();
        return;
    else
        v128:InitClient();
        return;
    end;
end;
v0.InitServer = function(v129) --[[ Line: 563 ]] --[[ Name: InitServer ]]
    -- upvalues: v7 (copy)
    for _, v131 in v129.AcceptedDragonflights:GetChildren() do
        local v132 = false;
        local v133 = v7.Dragonflights[v131.World.Value];
        for _, v135 in {
            v133.Normal, 
            v133.Rare
        } do
            for _, v137 in v135 do
                if v137.Key == v131.Value then
                    v132 = true;
                    break;
                end;
            end;
            if v132 then
                break;
            end;
        end;
        if not v132 then
            v131.Value = v129:GetRandom(Random.new(v129:GetCurrentSeed()), v131.Rare.Value and v133.Rare or v133.Normal).Key;
        end;
    end;
    if v129.CurrentWorldDragonflightsData then
        local v138 = {};
        for _, v140 in v129.CurrentWorldDragonflightsData.AvailableDragonflights:GetChildren() do
            if v140.Value ~= "" and not v138[v140.Value] then
                v138[v140.Value] = true;
            else
                v129:ResetDragonflightFromCompletion(v140);
            end;
        end;
        v129.Maid:GiveTask(v129.CurrentWorldDragonflightsData.Seed:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 602 ]]
            -- upvalues: v129 (copy)
            v129:AssignAvailableMissions();
        end));
        if v129.CurrentWorldDragonflightsData.Seed.Value ~= v7.ResetTimer.CurrentSeed then
            v129:ResetCurrentWorld();
        end;
        v129.Maid:GiveTask(v7.ResetTimer.SeedChanged:Connect(function() --[[ Line: 610 ]]
            -- upvalues: v129 (copy)
            v129:ResetCurrentWorld();
        end));
        table.insert(v129.PlayerWrapper.OnRemoved, function() --[[ Line: 615 ]]
            -- upvalues: v129 (copy)
            v129:RecieveRewards();
        end);
    end;
end;
v0.InitClient = function(v141) --[[ Line: 621 ]] --[[ Name: InitClient ]]
    -- upvalues: v12 (copy)
    v141.ActiveDragonflightCompletedSignal = v12.new();
    v141.Maid:GiveTask(v141.ActiveDragonflightCompletedSignal);
    for _, v143 in v141.Player.Data.Dragonflights.AcceptedDragonflights:GetChildren() do
        v141:_connectDragonflightCompletion(v143);
    end;
    v141.Player.Data.Dragonflights.AcceptedDragonflights.ChildAdded:Connect(function(v144) --[[ Line: 631 ]]
        -- upvalues: v141 (copy)
        v144:WaitForChild("StartTime");
        v144:WaitForChild("Length");
        v144:WaitForChild("CoinsReward");
        v141:_connectDragonflightCompletion(v144);
    end);
end;
v0._connectDragonflightCompletion = function(v145, v146) --[[ Line: 639 ]] --[[ Name: _connectDragonflightCompletion ]]
    -- upvalues: v7 (copy)
    local v147 = v7.GetRemainingTime(v146);
    if v147 <= 0 then
        return;
    else
        task.delay(v147, function() --[[ Line: 645 ]]
            -- upvalues: v146 (copy), v145 (copy)
            if not v146.Parent then
                return;
            else
                v145.ActiveDragonflightCompletedSignal:Fire(v146);
                return;
            end;
        end);
        return;
    end;
end;
v0.getWrapperFromPlayer = function(v148) --[[ Line: 654 ]] --[[ Name: getWrapperFromPlayer ]]
    -- upvalues: v25 (copy)
    return v25[v148];
end;
if v2 then
    v20.OnServerInvoke = function(v149, v150, v151) --[[ Line: 659 ]]
        -- upvalues: v0 (copy)
        local v152 = v0.getWrapperFromPlayer(v149);
        if not v152 then
            return false;
        else
            return v152:LaunchDragonflight(v150, v151);
        end;
    end;
    v21.OnServerInvoke = function(v153, v154) --[[ Line: 666 ]]
        -- upvalues: v0 (copy)
        local v155 = v0.getWrapperFromPlayer(v153);
        if not v155 then
            return false;
        else
            return v155:Claim(v154);
        end;
    end;
    v22.OnServerEvent:Connect(function(v156, v157) --[[ Line: 673 ]]
        -- upvalues: v0 (copy)
        local v158 = v0.getWrapperFromPlayer(v156);
        if not v158 then
            return false;
        else
            return v158:RecieveRewards(v157);
        end;
    end);
    v23.OnServerInvoke = function(v159, _) --[[ Line: 680 ]]
        -- upvalues: v0 (copy)
        local v161 = v0.getWrapperFromPlayer(v159);
        if not v161 then
            return false;
        else
            return v161:IncreaseCapacity();
        end;
    end;
    v24.OnServerInvoke = function(v162, v163) --[[ Line: 687 ]]
        -- upvalues: v0 (copy)
        local v164 = v0.getWrapperFromPlayer(v162);
        if not v164 then
            return false;
        else
            return v164:SetSkipValue(v163);
        end;
    end;
    v10.AddProductHandler("SkipDragonflight", function(v165, _) --[[ Line: 696 ]]
        local l_DragonflightsWrapper_0 = v165.DragonflightsWrapper;
        if l_DragonflightsWrapper_0 and l_DragonflightsWrapper_0.SkippingActiveDragonflightValue then
            l_DragonflightsWrapper_0.SkippingActiveDragonflightValue.StartTime.Value = 1;
            l_DragonflightsWrapper_0.SkippingActiveDragonflightValue = nil;
        end;
        return {
            ItemType = "SkipDragonflight", 
            ItemId = "SkipDragonflight"
        };
    end);
end;
return v0;