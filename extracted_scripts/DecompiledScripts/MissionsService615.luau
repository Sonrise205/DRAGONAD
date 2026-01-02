local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("MarketplaceService");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("Signal");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("TimeSeedClass");
local v13 = l_Sonar_0("TimeUtils");
local v14 = l_Sonar_0("WeightedProbability");
local v15 = l_Sonar_0("WorldMissionsService");
local v16 = l_Sonar_0("WorldService");
local v17 = l_RunService_0:IsServer();
local v18 = l_Sonar_0(v11.Get("ChallengeSeason"));
local l_Seasons_0 = v18.Seasons;
local l_RequiredPoints_0 = v18.RequiredPoints;
local v21 = l_Sonar_0("Constants");
local l_PlayerWrappers_0 = v21.PlayerWrappers;
local l_Cycles_0 = v13.Cycles;
local v24 = l_Sonar_0(v11.Get("Missions"));
local l_DifficultyPresets_0 = v24.DifficultyPresets;
local l_AllTiers_0 = v24.AllTiers;
local l_PresetAmountsByCategory_0 = v21.PresetAmountsByCategory;
local v28 = l_Sonar_0(v11.Get("TaskMissions"));
local v29 = {};
for _, v31 in pairs(v28) do
    v29[v31.LayoutOrder] = v31;
end;
local v32 = {
    "Dragons", 
    "Accessories"
};
local v33 = {
    Start = os.time() - 1, 
    End = os.time() - 1
};
local v34 = {
    [20] = {
        Coins = 400, 
        Items = {
            GoldenApple = 4
        }
    }, 
    [40] = {
        Coins = 500, 
        Items = {
            DragonHealingSet = 1
        }
    }, 
    [60] = {
        Coins = 600, 
        Items = {
            SeasonPotionSet1 = 1
        }
    }, 
    [80] = {
        Coins = 850, 
        Items = {
            IncubatorToken = 1
        }
    }, 
    [100] = {
        Coins = 1000, 
        Items = {}, 
        TreasureChest = "GoldItemChest"
    }
};
local v96 = {
    EarnCoins = function(v35) --[[ Line: 92 ]] --[[ Name: EarnCoins ]]
        -- upvalues: v7 (copy), v6 (copy), v5 (copy)
        local v36 = v7.GetCurrencyFromName(v35.Object.Value);
        local v37 = v6.splice(v35.TargetAmount.Value);
        local v38 = v5.GetDisplayName(v36.Name, v36);
        return string.format("Earn %s %s", v37, v38);
    end, 
    EggQuest = function(v39) --[[ Line: 100 ]] --[[ Name: EggQuest ]]
        -- upvalues: v16 (copy), v5 (copy), v6 (copy)
        local v40 = v16.GetWorldFromName(v39.World.Value);
        local v41 = v5.GetDisplayName(v40.Name, v40);
        if v39.TargetAmount.Value <= 1 then
            return string.format("Find an egg from the %s World", v41);
        else
            local v42 = v6.splice(v39.TargetAmount.Value);
            return string.format("Find %s eggs from the %s World", v42, v41);
        end;
    end, 
    HatchEgg = function(v43) --[[ Line: 119 ]] --[[ Name: HatchEgg ]]
        -- upvalues: v7 (copy), v5 (copy)
        local v44 = v7.GetItemFromName(v43.Object.Value);
        local v45 = v5.GetDisplayName(v44.Name, v44);
        return string.format("Hatch a %s", v45);
    end, 
    Harvest = function(v46) --[[ Line: 126 ]] --[[ Name: Harvest ]]
        -- upvalues: v7 (copy), v16 (copy), v6 (copy), v5 (copy)
        local v47 = v7.GetItemFromName(v46.Object.Value);
        local v48 = v16.GetWorldFromName(v46.World.Value);
        local v49 = v6.splice(v46.TargetAmount.Value);
        local v50 = v5.GetDisplayName(v47.Name, v47);
        local v51 = v5.GetDisplayName(v48.Name, v48);
        return string.format("Harvest %s %s(s) from %s World", v49, v50, v51);
    end, 
    RidingRing = function(v52) --[[ Line: 136 ]] --[[ Name: RidingRing ]]
        -- upvalues: v6 (copy)
        local v53 = v6.splice(v52.TargetAmount.Value);
        return string.format("Enter %s Riding Rings", v53);
    end, 
    KillMobs = function(v54) --[[ Line: 141 ]] --[[ Name: KillMobs ]]
        -- upvalues: v16 (copy), v6 (copy), v5 (copy)
        local v55 = v16.GetWorldFromName(v54.World.Value);
        local v56 = v6.splice(v54.TargetAmount.Value);
        local v57 = v5.GetDisplayName(v55.Name, v55);
        return string.format("Kill %s Mobs from %s World", v56, v57);
    end, 
    KillMobsWithParty = function(v58) --[[ Line: 148 ]] --[[ Name: KillMobsWithParty ]]
        -- upvalues: v6 (copy)
        local v59 = v6.splice(v58.TargetAmount.Value);
        return string.format("Kill %s Mobs in a party of 2", v59);
    end, 
    CatchFish = function(v60) --[[ Line: 153 ]] --[[ Name: CatchFish ]]
        -- upvalues: v6 (copy)
        local v61 = v6.splice(v60.TargetAmount.Value);
        return string.format("Catch %s fish", v61);
    end, 
    KillBoss = function(v62) --[[ Line: 158 ]] --[[ Name: KillBoss ]]
        -- upvalues: v16 (copy), v5 (copy), v6 (copy)
        if #v62.World.Value > 0 then
            local v63 = v16.GetWorldFromName(v62.World.Value);
            local v64 = v5.GetDisplayName(v63.Name, v63);
            if v62.TargetAmount.Value <= 1 then
                return string.format("Defeat a Boss from %s World", v64);
            else
                local v65 = v6.splice(v62.TargetAmount.Value);
                return string.format("Defeat %s Bosses from %s World", v65, v64);
            end;
        elseif v62.TargetAmount.Value <= 1 then
            return "Defeat a Boss";
        else
            local v66 = v6.splice(v62.TargetAmount.Value);
            return string.format("Defeat %s Bosses", v66);
        end;
    end, 
    KillBossWithParty = function(v67) --[[ Line: 182 ]] --[[ Name: KillBossWithParty ]]
        -- upvalues: v6 (copy)
        local v68 = v6.splice(v67.TargetAmount.Value);
        return string.format("Defeat %s Bosses with 3 other players", v68);
    end, 
    FarmPlants = function(v69) --[[ Line: 187 ]] --[[ Name: FarmPlants ]]
        -- upvalues: v6 (copy)
        local v70 = v6.splice(v69.TargetAmount.Value);
        return string.format("Farm %s plants on your farm", v70);
    end, 
    KillPVP = function(v71) --[[ Line: 192 ]] --[[ Name: KillPVP ]]
        -- upvalues: v16 (copy), v6 (copy), v5 (copy)
        local v72 = v16.GetWorldFromName(v71.World.Value);
        local v73 = v6.splice(v71.TargetAmount.Value);
        local v74 = v5.GetDisplayName(v72.Name, v72);
        return string.format("Beat %s players in %s World", v73, v74);
    end, 
    CoRide = function(v75) --[[ Line: 201 ]] --[[ Name: CoRide ]]
        -- upvalues: v6 (copy)
        local v76 = v6.splice(v75.TargetAmount.Value);
        return string.format("Ride on %s different players' dragons", v76);
    end, 
    CoHatch = function(v77) --[[ Line: 206 ]] --[[ Name: CoHatch ]]
        -- upvalues: v6 (copy)
        local v78 = v6.splice(v77.TargetAmount.Value);
        return string.format("Co-Hatch %s dragons", v78);
    end, 
    RecycleAccessory = function(v79) --[[ Line: 211 ]] --[[ Name: RecycleAccessory ]]
        -- upvalues: v6 (copy)
        local v80 = v6.splice(v79.TargetAmount.Value);
        return string.format("Recycle accessories %s times", v80);
    end, 
    UsePotion = function(v81) --[[ Line: 216 ]] --[[ Name: UsePotion ]]
        -- upvalues: v6 (copy)
        local v82 = v6.splice(v81.TargetAmount.Value);
        return string.format("Use %s potions on your dragons", v82);
    end, 
    SellFarmMerchant = function(v83) --[[ Line: 221 ]] --[[ Name: SellFarmMerchant ]]
        -- upvalues: v6 (copy)
        local v84 = v6.splice(v83.TargetAmount.Value);
        return string.format("Sell %s foods of the day to the Farm Merchant", v84);
    end, 
    AuctionDragon = function(_) --[[ Line: 226 ]] --[[ Name: AuctionDragon ]]
        return "Buy or sell a dragon at the Auction House";
    end, 
    BrewPotion = function(v86) --[[ Line: 230 ]] --[[ Name: BrewPotion ]]
        -- upvalues: v6 (copy)
        if v86.TargetAmount.Value <= 1 then
            return "Brew a potion using Alchemy";
        else
            local v87 = v6.splice(v86.TargetAmount.Value);
            return string.format("Brew %s potions using Alchemy", v87);
        end;
    end, 
    GrowDragon = function(v88) --[[ Line: 241 ]] --[[ Name: GrowDragon ]]
        -- upvalues: v6 (copy)
        if v88.TargetAmount.Value <= 1 then
            return "Grow a dragon to Elder";
        else
            local v89 = v6.splice(v88.TargetAmount.Value);
            return string.format("Grow %s dragons to Elder", v89);
        end;
    end, 
    LevelDragon = function(v90) --[[ Line: 251 ]] --[[ Name: LevelDragon ]]
        -- upvalues: v6 (copy)
        if v90.TargetAmount.Value <= 1 then
            return string.format("Level a dragon up to Level %s", 5);
        else
            local v91 = v6.splice(v90.TargetAmount.Value);
            return string.format("Level %s dragons up to Level %s", v91, 5);
        end;
    end, 
    FinishRace = function(v92) --[[ Line: 262 ]] --[[ Name: FinishRace ]]
        -- upvalues: v6 (copy)
        if v92.TargetAmount.Value <= 1 then
            return "Finish a Tundra world race";
        else
            local v93 = v6.splice(v92.TargetAmount.Value);
            return string.format("Finish %s Tundra world races", v93);
        end;
    end, 
    FinishRaceTop = function() --[[ Line: 272 ]] --[[ Name: FinishRaceTop ]]
        return "Get top 3 in a Tundra world race with atleast 5 people";
    end, 
    TreasureChest = function(v94) --[[ Line: 276 ]] --[[ Name: TreasureChest ]]
        -- upvalues: v6 (copy)
        local v95 = v6.splice(v94.TargetAmount.Value);
        return string.format("Discover %s%s treasure chest%s", v95, v94.Object.Value ~= "" and " " .. v94.Object.Value or "", tonumber(v95) > 1 and "s" or "");
    end
};
local v98 = {
    AlreadyClaimed = function() --[[ Line: 288 ]] --[[ Name: AlreadyClaimed ]]
        return "You have already claimed this reward.";
    end, 
    NotEnoughPoints = function() --[[ Line: 291 ]] --[[ Name: NotEnoughPoints ]]
        return "You don't have enough points, complete missions for points.";
    end, 
    MaxOwned = function(v97) --[[ Line: 294 ]] --[[ Name: MaxOwned ]]
        if v97 == "Dragons" then
            return "You are at max capacity for dragons.";
        elseif v97 == "Accessories" then
            return "You are at max capacity for accessories.";
        else
            return "You are at max capacity for buildings.";
        end;
    end
};
local l_SeedValues_0 = l_ReplicatedStorage_0:WaitForChild("SeedValues");
if v17 then
    for v100, _ in pairs(l_DifficultyPresets_0) do
        local l_StringValue_0 = Instance.new("StringValue");
        l_StringValue_0.Name = "Missions_" .. v100;
        l_StringValue_0.Parent = l_SeedValues_0;
    end;
    local l_StringValue_1 = Instance.new("StringValue");
    l_StringValue_1.Name = "Missions_Season";
    l_StringValue_1.Parent = l_SeedValues_0;
end;
local v104 = 0;
for v105 in v34 do
    if v105 >= v104 then
        v104 = v105;
    end;
end;
local v106 = {};
local _ = l_ReplicatedStorage_0:WaitForChild("Missions"):WaitForChild("SeasonEnd");
local l_Season_0 = l_ReplicatedStorage_0.Missions:WaitForChild("Season");
local v109 = nil;
local function v113() --[[ Line: 339 ]] --[[ Name: setDoublePointsState ]]
    -- upvalues: v13 (copy), v33 (copy), v109 (ref), v0 (copy)
    local v110 = v13.Get();
    local v111 = false;
    if v33.Start <= v110 then
        v111 = v110 < v33.End;
    end;
    local v112 = v109 ~= v111;
    v109 = v111;
    if v112 then
        v0.DoublePointsStateSignal:Fire();
    end;
end;
local function v122(v114, v115) --[[ Line: 352 ]] --[[ Name: setRewardsForMissions ]]
    -- upvalues: l_DifficultyPresets_0 (copy), v14 (copy), l_AllTiers_0 (copy), l_SeedValues_0 (copy), l_HttpService_0 (copy), v106 (copy)
    local v116 = {};
    local v117 = l_DifficultyPresets_0[v114];
    for v118, v119 in pairs(v117) do
        v116[v118] = {};
        for v120, v121 in pairs(v119) do
            v116[v118][v120] = v14.getRandomFromTable(v121.Rewards, v115 + table.find(l_AllTiers_0, v118) + (v120 == 3 and v120 or 0));
        end;
    end;
    l_SeedValues_0["Missions_" .. v114].Value = l_HttpService_0:JSONEncode(v116);
    v106[v114].Rewards = v116;
end;
local function v124() --[[ Line: 372 ]] --[[ Name: setRewardsForSeason ]]
    -- upvalues: v0 (copy), l_SeedValues_0 (copy), v106 (copy), l_HttpService_0 (copy)
    if not v0.GetCurrentSeason() then
        l_SeedValues_0.Missions_Season.Value = "";
        v106.Season.Rewards = nil;
        return;
    else
        local v123 = v0.GetRewardsForSeason();
        l_SeedValues_0.Missions_Season.Value = l_HttpService_0:JSONEncode(v123);
        v106.Season.Rewards = v123;
        return;
    end;
end;
v0.GetRewardsForSeason = function(v125) --[[ Line: 388 ]] --[[ Name: GetRewardsForSeason ]]
    -- upvalues: v0 (copy), v14 (copy), l_Season_0 (copy)
    local v126 = v0.GetCurrentSeason(v125 and tonumber(v125));
    if not v126 then
        return;
    else
        local v127 = {};
        for v128, v129 in v126 do
            if type(v129) == "table" then
                v127[v128] = {};
                for v130, v131 in v129 do
                    if type(v131) == "string" then
                        v127[v128][tostring(v130)] = v131;
                    else
                        v127[v128][tostring(v130)] = v14.getRandomFromTable(v131, (tonumber(l_Season_0.Value)));
                    end;
                end;
            end;
        end;
        return v127;
    end;
end;
v0.GetIssueFromReason = function(v132, ...) --[[ Line: 418 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v98 (copy)
    return v98[v132](...);
end;
v0.GetCurrentSeason = function(v133) --[[ Line: 423 ]] --[[ Name: GetCurrentSeason ]]
    -- upvalues: l_Season_0 (copy), l_Seasons_0 (copy)
    v133 = v133 or tonumber(l_Season_0.Value);
    for _, v135 in l_Seasons_0 do
        if v133 == v135.Id then
            return v135;
        end;
    end;
end;
v0.GetNextSeason = function() --[[ Line: 436 ]] --[[ Name: GetNextSeason ]]
    -- upvalues: v0 (copy), l_Seasons_0 (copy)
    local v136 = v0.GetCurrentSeason();
    if v136 then
        return l_Seasons_0[table.find(l_Seasons_0, v136) + 1];
    else
        return l_Seasons_0[1];
    end;
end;
v0.GetRewardAmountForItem = function(v137, v138) --[[ Line: 450 ]] --[[ Name: GetRewardAmountForItem ]]
    -- upvalues: l_PresetAmountsByCategory_0 (copy)
    if type(v137) == "table" and v137.Amount then
        return v137.Amount;
    else
        return v138 and l_PresetAmountsByCategory_0[v138.Category] or 1;
    end;
end;
v0.IncrementProgress = function(v139, v140) --[[ Line: 459 ]] --[[ Name: IncrementProgress ]]
    -- upvalues: l_PlayerWrappers_0 (copy), v15 (copy)
    local v141 = l_PlayerWrappers_0[v139];
    if not v141 or not v141.MissionsWrapper then
        return;
    else
        v141.MissionsWrapper:_incrementProgress(v140);
        v15.TaskCompleted(v141, v140.Type or "", v140.Amount or 1);
        return;
    end;
end;
v0.HasReachedTarget = function(v142) --[[ Line: 470 ]] --[[ Name: HasReachedTarget ]]
    return v142.Amount.Value >= v142.TargetAmount.Value;
end;
v0.GetMissionValue = function(v143, v144, v145, v146) --[[ Line: 475 ]] --[[ Name: GetMissionValue ]]
    return v143.PlayerData.Missions[v144][v145][v146];
end;
v0.GiveChallengePoints = function(v147, v148) --[[ Line: 482 ]] --[[ Name: GiveChallengePoints ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v149 = l_PlayerWrappers_0[v147];
    if not v149 then
        return;
    elseif not v149.MissionsWrapper then
        return;
    elseif type(v148) == "string" then
        v149.MissionsWrapper:_giveChallengePointsFromType(v148);
        return;
    else
        v149.MissionsWrapper:_giveChallengePoints(v148);
        return;
    end;
end;
v0.GetDescriptionForMission = function(v150) --[[ Line: 499 ]] --[[ Name: GetDescriptionForMission ]]
    -- upvalues: v96 (copy)
    local l_v150_Attribute_0 = v150:GetAttribute("Description");
    if l_v150_Attribute_0 then
        return l_v150_Attribute_0;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 505 ]]
            -- upvalues: v96 (ref), v150 (copy)
            local v152 = v96[v150.Value];
            return v152 and v152(v150) or "";
        end);
        if not l_status_0 then
            warn("GetDescriptionForMission", v150, l_status_0, l_result_0);
        end;
        return l_status_0 and l_result_0 or "";
    end;
end;
v0.GetRewardsInMission = function(v155) --[[ Line: 516 ]] --[[ Name: GetRewardsInMission ]]
    -- upvalues: v17 (copy), v106 (copy), l_SeedValues_0 (copy), l_HttpService_0 (copy)
    if v17 then
        return v106[v155].Rewards;
    elseif #l_SeedValues_0["Missions_" .. v155].Value <= 0 then
        return;
    else
        return l_HttpService_0:JSONDecode(l_SeedValues_0["Missions_" .. v155].Value);
    end;
end;
v0.GetRewardsCycledSignal = function(v156) --[[ Line: 528 ]] --[[ Name: GetRewardsCycledSignal ]]
    -- upvalues: v106 (copy)
    assert(v106[v156], "Rewards Items do not exist " .. v156);
    return v106[v156].OnItemsCycled;
end;
v0.HasPlayerGotPass = function(v157, v158) --[[ Line: 534 ]] --[[ Name: HasPlayerGotPass ]]
    return v157.Missions.Challenge[v158].Value;
end;
v0.GetTierFromPoints = function(v159) --[[ Line: 539 ]] --[[ Name: GetTierFromPoints ]]
    -- upvalues: l_RequiredPoints_0 (copy)
    local v160 = 0;
    for v161, v162 in pairs(l_RequiredPoints_0) do
        if v162 <= v159.Missions.Challenge.Points.Value then
            v160 = v161;
        end;
    end;
    return (math.min(v160, #l_RequiredPoints_0));
end;
v0.GetTotalUnclaimedSeasonTiers = function(v163, v164) --[[ Line: 550 ]] --[[ Name: GetTotalUnclaimedSeasonTiers ]]
    -- upvalues: v0 (copy)
    if not v164 then
        return 0;
    else
        local v165 = v0.GetTierFromPoints(v163.Parent.Parent);
        local v166 = 0;
        for _, v168 in pairs({
            v163.Standard, 
            v163.Premium
        }) do
            if v168.Value then
                for _, v170 in pairs(v168:GetChildren()) do
                    if v165 >= tonumber(v170.Name) and v164[v168.Name][tostring(v170.Name)] and not v170.Value then
                        v166 = v166 + 1;
                    end;
                end;
            end;
        end;
        return v166;
    end;
end;
v0.CanClaimReward = function(v171, v172) --[[ Line: 580 ]] --[[ Name: CanClaimReward ]]
    -- upvalues: v32 (copy)
    if not table.find(v32, v172.ItemType) then
        return true;
    elseif not v171:CanGiveIndexedItem(v172.ItemType) then
        return "MaxOwned";
    else
        return true;
    end;
end;
v0.CanShowGuiElement = function() --[[ Line: 593 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v18 (copy), l_Season_0 (copy)
    local v173 = v18.Seasons[#v18.Seasons];
    if not v173 then
        return;
    else
        return tonumber(l_Season_0.Value) == v173.Id;
    end;
end;
v0.IsDoublePoints = function() --[[ Line: 602 ]] --[[ Name: IsDoublePoints ]]
    -- upvalues: v109 (ref)
    return v109;
end;
v0.GetValentinesReward = function(v174, v175, v176) --[[ Line: 607 ]] --[[ Name: GetValentinesReward ]]
    -- upvalues: l_DifficultyPresets_0 (copy)
    for _, v178 in l_DifficultyPresets_0[v174][v175] do
        if v178.Type == v176 then
            return v178.Valentines and v178.Valentines.Chocolate .. "_" .. v178.Valentines.Amount;
        end;
    end;
    return nil;
end;
v0.GetTaskForPlayer = function(v179, v180) --[[ Line: 617 ]] --[[ Name: GetTaskForPlayer ]]
    -- upvalues: v28 (copy)
    local v181 = v28[v180];
    if not v181 then
        return;
    else
        return v179.PlayerData.Missions.Tasks.TaskValues:FindFirstChild(v181.Name);
    end;
end;
v0.CanDoTask = function(v182, v183) --[[ Line: 628 ]] --[[ Name: CanDoTask ]]
    -- upvalues: v28 (copy), v29 (copy)
    local v184 = v28[v183];
    if not v184 then
        return false;
    else
        local l_TaskValues_0 = v182.PlayerData.Missions.Tasks.TaskValues;
        if v182.PlayerData.Missions.Tasks.Value then
            return true;
        else
            local l_l_TaskValues_0_FirstChild_0 = l_TaskValues_0:FindFirstChild(v184.Name);
            if not l_l_TaskValues_0_FirstChild_0 then
                return false;
            elseif l_l_TaskValues_0_FirstChild_0.Completed.Value then
                return false;
            else
                local l_LayoutOrder_0 = v184.LayoutOrder;
                if l_LayoutOrder_0 < 10 then
                    local v188 = v29[l_LayoutOrder_0 - 1] and l_TaskValues_0:FindFirstChild(v29[l_LayoutOrder_0 - 1].Name) or nil;
                    if v188 then
                        return v188.Completed.Value;
                    else
                        return true;
                    end;
                else
                    return l_TaskValues_0:FindFirstChild(v29[9].Name).Completed.Value;
                end;
            end;
        end;
    end;
end;
v0.AllTasksByIndex = v29;
v0.TaskMilestones = v34;
v0.TaskMaxMilestone = v104;
for v189, _ in pairs(l_DifficultyPresets_0) do
    v106[v189] = {};
    v106[v189].OnItemsCycled = l_SeedValues_0:WaitForChild("Missions_" .. v189).Changed;
end;
v106.Season = {};
v106.Season.OnItemsCycled = l_SeedValues_0:WaitForChild("Missions_Season").Changed;
v0.OnSeasonChanged = l_Season_0.Changed;
v0.DoublePointsStateSignal = v10.new();
if v17 then
    v0.OnSeasonChanged:Connect(v124);
    if not v0.GetCurrentSeason() then
        l_SeedValues_0.Missions_Season.Value = "";
        v106.Season.Rewards = nil;
    else
        local v191 = v0.GetRewardsForSeason();
        l_SeedValues_0.Missions_Season.Value = l_HttpService_0:JSONEncode(v191);
        v106.Season.Rewards = v191;
    end;
end;
v0.WeeklyTimer = v12.new({
    Duration = l_Cycles_0.Week, 
    OnSeedChanged = function(v192) --[[ Line: 690 ]] --[[ Name: OnSeedChanged ]]
        -- upvalues: v17 (copy), v122 (copy)
        if not v17 then
            return;
        else
            v122("Weekly", v192);
            return;
        end;
    end
});
v0.DailyTimer = v12.new({
    Duration = l_Cycles_0.Day, 
    OnSeedChanged = function(v193) --[[ Line: 701 ]] --[[ Name: OnSeedChanged ]]
        -- upvalues: v17 (copy), v122 (copy)
        if not v17 then
            return;
        else
            v122("Daily", v193);
            return;
        end;
    end
});
v0.RewardsTimer = v12.new({
    Duration = 3
});
v13.AttachToTime(v113);
local v194 = v13.Get();
local v195 = false;
if v33.Start <= v194 then
    v195 = v194 < v33.End;
end;
local v196 = v109 ~= v195;
v109 = v195;
if v196 then
    v0.DoublePointsStateSignal:Fire();
end;
if v17 then
    v8.AddProductHandler("PremiumDragonPass", function(v197, v198) --[[ Line: 717 ]]
        -- upvalues: l_Season_0 (copy)
        v197.PlayerData.Missions.Challenge.Premium.Value = true;
        return {
            ItemType = v198.ProductType, 
            ItemId = l_Season_0.Value
        };
    end);
    v194 = function(v199) --[[ Line: 722 ]] --[[ Name: skip ]]
        -- upvalues: v0 (copy), l_RequiredPoints_0 (copy)
        local v200 = v0.GetTierFromPoints(v199.PlayerData) + 1;
        local v201 = l_RequiredPoints_0[v200] and l_RequiredPoints_0[v200] > 0 and l_RequiredPoints_0[v200] or v199.PlayerData.Missions.Challenge.Points.Value + 150;
        v199.PlayerData.Missions.Challenge.Points.Value = v201;
    end;
    v8.AddProductHandler("SkipSeasonTier", function(v202, v203) --[[ Line: 729 ]]
        -- upvalues: v0 (copy), l_RequiredPoints_0 (copy), l_Season_0 (copy)
        local v204 = v0.GetTierFromPoints(v202.PlayerData) + 1;
        local v205 = l_RequiredPoints_0[v204] and l_RequiredPoints_0[v204] > 0 and l_RequiredPoints_0[v204] or v202.PlayerData.Missions.Challenge.Points.Value + 150;
        v202.PlayerData.Missions.Challenge.Points.Value = v205;
        return {
            ItemType = v203.ProductType, 
            ItemId = l_Season_0.Value
        };
    end);
    v9.GetRemoteEvent("UseSeasonTierSkipTokenRemote").OnServerEvent:Connect(function(v206) --[[ Line: 734 ]]
        -- upvalues: l_PlayerWrappers_0 (copy), v0 (copy), l_RequiredPoints_0 (copy)
        local v207 = l_PlayerWrappers_0[v206];
        if not v207 then
            return;
        else
            local v208 = v207:_getCurrencyValue("SeasonTierSkipToken");
            if not v208 or v208.Value <= 0 then
                return;
            else
                v208.Value = v208.Value - 1;
                local v209 = v0.GetTierFromPoints(v207.PlayerData) + 1;
                local v210 = l_RequiredPoints_0[v209] and l_RequiredPoints_0[v209] > 0 and l_RequiredPoints_0[v209] or v207.PlayerData.Missions.Challenge.Points.Value + 150;
                v207.PlayerData.Missions.Challenge.Points.Value = v210;
                return;
            end;
        end;
    end);
end;
return v0;