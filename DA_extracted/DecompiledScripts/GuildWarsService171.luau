local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("AchievementsService");
local v5 = l_Sonar_0("DataUtils");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("MathUtils");
local v9 = l_Sonar_0("Signal");
local v10 = l_Sonar_0("StorageUtils");
local v11 = l_Sonar_0("TimeSeedClass");
local v12 = l_Sonar_0("TimeUtils");
v0.GuildWarsRandomEvents = l_Sonar_0(script.GuildWarsRandomEvents);
local v13 = v2 and l_Sonar_0("AnalyticsManager");
local l_Configs_0 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):GetService("Configs");
local l_GuildWars_0 = l_ReplicatedStorage_0:WaitForChild("GuildWars");
local v16 = l_Sonar_0("Constants");
local v17 = nil;
if game:GetService("RunService"):IsServer() then
    v17 = Instance.new("NumberValue");
    v17.Name = "WeightedCoefficient";
    v17.Parent = script;
else
    v17 = script:WaitForChild("WeightedCoefficient");
end;
local l_GuildWarsReleaseTime_0 = l_ReplicatedStorage_0:WaitForChild("GuildWarsReleaseTime");
if l_GuildWarsReleaseTime_0.Value <= 0 then
    l_GuildWarsReleaseTime_0:GetPropertyChangedSignal("Value"):Wait();
end;
local l_Value_0 = l_GuildWarsReleaseTime_0.Value;
local v20 = 7 + 647;
local v21 = game:GetService("RunService"):IsServer();
local l_PlayerWrappers_0 = v16.PlayerWrappers;
local v23 = l_Sonar_0(v10.Get("Guilds"));
local v24 = l_Sonar_0(v10.Get("GuildRewards"));
local v25 = l_Sonar_0(v10.Get("GuildTasks"));
v0.MaxPointsPerAdd = 10000;
local v26 = nil;
local v27 = nil;
local v28 = {
    Start = 0, 
    End = 0
};
if v21 then
    local v29 = {
        1, 
        1.5, 
        1.9
    };
    local l_v29_0 = v29 --[[ copy: 30 -> 64 ]];
    l_Configs_0:Observe({
        "Guild Wars", 
        "Point Multipliers"
    }, function(v31) --[[ Line: 84 ]]
        -- upvalues: v26 (ref), l_v29_0 (copy)
        v26 = {};
        for v32, v33 in l_v29_0 do
            v26[v32] = tonumber(v31[tostring(v32)]) or v33;
        end;
    end);
    task.delay(60, function() --[[ Line: 91 ]]
        -- upvalues: v26 (ref), l_v29_0 (copy)
        if v26 then
            return;
        else
            v26 = l_v29_0;
            return;
        end;
    end);
    l_Configs_0:Observe({
        "Guild Wars", 
        "Prior Winner Point Multiplier"
    }, function(v34) --[[ Line: 99 ]]
        -- upvalues: v27 (ref)
        for v35, v36 in v34 do
            v27 = {
                Guild = v35, 
                Multiplier = tonumber(v36) or 1
            };
            return;
        end;
    end);
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = "DoublePointsValues";
    l_Folder_0.Parent = l_GuildWars_0;
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Name = "Start";
    l_NumberValue_0.Parent = l_Folder_0;
    local l_NumberValue_1 = Instance.new("NumberValue");
    l_NumberValue_1.Name = "End";
    l_NumberValue_1.Parent = l_Folder_0;
    local l_l_NumberValue_0_0 = l_NumberValue_0 --[[ copy: 32 -> 65 ]];
    local l_l_NumberValue_1_0 = l_NumberValue_1 --[[ copy: 33 -> 66 ]];
    l_Configs_0:Observe({
        "Guild Wars", 
        "Double Points"
    }, function(v42) --[[ Line: 121 ]]
        -- upvalues: v28 (ref), l_l_NumberValue_0_0 (copy), l_l_NumberValue_1_0 (copy)
        v28 = {
            Start = v42.Start and tonumber(v42.Start) or 0, 
            End = v42.End and tonumber(v42.End) or 0
        };
        l_l_NumberValue_0_0.Value = v28.Start;
        l_l_NumberValue_1_0.Value = v28.End;
    end);
else
    task.spawn(function() --[[ Line: 130 ]]
        -- upvalues: l_GuildWars_0 (copy), v28 (ref)
        local l_DoublePointsValues_0 = l_GuildWars_0:WaitForChild("DoublePointsValues");
        local l_Start_0 = l_DoublePointsValues_0:WaitForChild("Start");
        local l_End_0 = l_DoublePointsValues_0:WaitForChild("End");
        local function v46() --[[ Line: 134 ]] --[[ Name: updateDoublePointsTimes ]]
            -- upvalues: v28 (ref), l_Start_0 (copy), l_End_0 (copy)
            v28 = {
                Start = l_Start_0.Value, 
                End = l_End_0.Value
            };
        end;
        for _, v48 in {
            l_Start_0, 
            l_End_0
        } do
            v48:GetPropertyChangedSignal("Value"):Connect(v46);
        end;
        v28 = {
            Start = l_Start_0.Value, 
            End = l_End_0.Value
        };
    end);
end;
local v50 = {
    CantAfford = function() --[[ Line: 148 ]] --[[ Name: CantAfford ]]
        return "You cannot afford to join a guild!";
    end, 
    TooLarge = function() --[[ Line: 151 ]] --[[ Name: TooLarge ]]
        return "This guild has too many players, consider joining another!";
    end, 
    ResultsSync = function() --[[ Line: 154 ]] --[[ Name: ResultsSync ]]
        return "You cannot join a guild while results are syncing!";
    end, 
    AlreadySwitched = function() --[[ Line: 157 ]] --[[ Name: AlreadySwitched ]]
        return "You have already switched guilds this season";
    end, 
    Error = function(v49) --[[ Line: 160 ]] --[[ Name: Error ]]
        return "Something went wrong. [" .. v49 .. "]";
    end
};
local v75 = {
    DailyMission = function(_) --[[ Line: 166 ]] --[[ Name: DailyMission ]]
        return "Complete a Daily Mission";
    end, 
    WeeklyMission = function(_) --[[ Line: 169 ]] --[[ Name: WeeklyMission ]]
        return "Complete a Weekly Mission";
    end, 
    HatchEgg = function(_) --[[ Line: 173 ]] --[[ Name: HatchEgg ]]
        return "Hatch an Egg";
    end, 
    CoHatch = function(_) --[[ Line: 176 ]] --[[ Name: CoHatch ]]
        return "Co-Hatch a Dragon with a player";
    end, 
    PlayTime1 = function(_) --[[ Line: 180 ]] --[[ Name: PlayTime1 ]]
        return "Play for 15 Consecutive Minutes";
    end, 
    PlayTime2 = function(_) --[[ Line: 183 ]] --[[ Name: PlayTime2 ]]
        return "Play for 30 Consecutive Minutes";
    end, 
    PlayTime3 = function(_) --[[ Line: 186 ]] --[[ Name: PlayTime3 ]]
        return "Play for a Consecutive Hour";
    end, 
    KillMobs = function(v58) --[[ Line: 190 ]] --[[ Name: KillMobs ]]
        -- upvalues: v6 (copy)
        local v59 = v6.splice(v58.Target);
        return string.format("Kill %s Mobs", v59);
    end, 
    KillBoss = function(_) --[[ Line: 194 ]] --[[ Name: KillBoss ]]
        return "Defeat a World Boss";
    end, 
    BondDragon = function(_) --[[ Line: 198 ]] --[[ Name: BondDragon ]]
        return "Bond with your Dragon";
    end, 
    LevelDragon = function(_) --[[ Line: 201 ]] --[[ Name: LevelDragon ]]
        return "Level up your Dragon";
    end, 
    BreedDragon = function(_) --[[ Line: 204 ]] --[[ Name: BreedDragon ]]
        return "Breed two of your Dragons";
    end, 
    BuyAccessory = function() --[[ Line: 208 ]] --[[ Name: BuyAccessory ]]
        return "Buy an Accessory";
    end, 
    RecycleAccessory = function(_) --[[ Line: 211 ]] --[[ Name: RecycleAccessory ]]
        return "Recycle an Accessory";
    end, 
    WinDuel = function() --[[ Line: 215 ]] --[[ Name: WinDuel ]]
        return "Win a Duel Against an Enemy Guild player";
    end, 
    GoldTribute = function(v65) --[[ Line: 219 ]] --[[ Name: GoldTribute ]]
        -- upvalues: v6 (copy)
        local v66 = v6.splice(v65.Target);
        return string.format("Earn %s Points at the Undercity Gem Vault", v66);
    end, 
    AlchemyElixir = function(v67) --[[ Line: 224 ]] --[[ Name: AlchemyElixir ]]
        -- upvalues: v6 (copy)
        local v68 = v6.splice(v67.Target);
        return string.format("Create %s Elixir in the Alchemy factory", v68);
    end, 
    Harvest = function(v69) --[[ Line: 228 ]] --[[ Name: Harvest ]]
        -- upvalues: v6 (copy)
        local v70 = v6.splice(v69.Target);
        return string.format("Harvest %s Food & Resource World Deposits", v70);
    end, 
    FarmPlants = function(v71) --[[ Line: 232 ]] --[[ Name: FarmPlants ]]
        -- upvalues: v6 (copy)
        local v72 = v6.splice(v71.Target);
        return string.format("Gather %s Food from your Farm Plot", v72);
    end, 
    TreasureChest = function(v73) --[[ Line: 237 ]] --[[ Name: TreasureChest ]]
        -- upvalues: v6 (copy)
        local v74 = v6.splice(v73.Target);
        return string.format("Open %s Treasure Chests", v74);
    end
};
local v76 = {
    MaxGuildPoints = 1000000, 
    BaseAmountOfCoins = 10, 
    XpSqrCurve = 2.8, 
    CoinsPerPoint = 10
};
local v77 = {};
local v78 = false;
local l_Winners_0 = l_GuildWars_0:WaitForChild("Winners");
local v80 = v9.new();
local v81 = v9.new();
local v82 = v9.new();
local v83 = false;
local v84 = false;
local v85 = false;
local v86 = nil;
local function v89(_, v88) --[[ Line: 270 ]] --[[ Name: setStart ]]
    -- upvalues: v83 (ref), v12 (copy), l_Value_0 (copy), v80 (copy)
    if v83 then
        return;
    else
        v83 = v12.Get() >= l_Value_0;
        if v83 and not v88 then
            v80:Fire();
        end;
        return;
    end;
end;
local function v92(_, v91) --[[ Line: 281 ]] --[[ Name: setEnd ]]
    -- upvalues: v84 (ref), v12 (copy), v80 (copy)
    if v84 then
        return;
    else
        v84 = v12.Get() >= 1766178000;
        if v84 and not v91 then
            v80:Fire();
        end;
        return;
    end;
end;
local function v97() --[[ Line: 292 ]] --[[ Name: setTotalPlayers ]]
    -- upvalues: v0 (copy), v85 (ref), v23 (copy), v81 (copy)
    local v93 = v0.GetTotalPlayers();
    local v94 = v0.GetTotalWeightedPlayers();
    v85 = v93 >= 5000;
    for _, v96 in pairs(v23) do
        v96.BasePercentage = math.max(0, v0.GetTotalWeightedPlayersInGuild(v96) / v94 * 100);
        v96.BasePlayerPercentage = math.max(0, v0.GetTotalPlayersInGuild(v96) / v93 * 100);
    end;
    v81:Fire();
end;
local function v102() --[[ Line: 308 ]] --[[ Name: setCurrentRanking ]]
    -- upvalues: v0 (copy), v86 (ref), v82 (copy)
    local v98 = v0.GetGuildsByPoints();
    if not v86 then
        v86 = v98;
        return;
    else
        local v99 = false;
        for v100, v101 in pairs(v98) do
            if v101.Name ~= v86[v100].Name then
                v99 = true;
            end;
        end;
        v86 = v98;
        if v99 then
            v82:Fire();
        end;
        return;
    end;
end;
v0.GetGuildFromName = function(v103) --[[ Line: 329 ]] --[[ Name: GetGuildFromName ]]
    -- upvalues: v23 (copy)
    return v23[v103];
end;
v0.GetDescriptionForTask = function(v104) --[[ Line: 334 ]] --[[ Name: GetDescriptionForTask ]]
    -- upvalues: v75 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 335 ]]
        -- upvalues: v75 (ref), v104 (copy)
        local v105 = v75[v104.Name];
        return v105 and v105(v104) or "";
    end);
    return l_status_0 and l_result_0 or "";
end;
v0.IncrementProgress = function(v108, v109) --[[ Line: 343 ]] --[[ Name: IncrementProgress ]]
    -- upvalues: l_PlayerWrappers_0 (copy), v20 (ref), v0 (copy)
    local v110 = l_PlayerWrappers_0[v108];
    if not v110 then
        return;
    elseif not v110.GuildWarsWrapper then
        return;
    elseif v110.GuildWarsWrapper.GuildValue.LastSwitch.Value ~= v20 then
        return;
    else
        task.spawn(function() --[[ Line: 355 ]]
            -- upvalues: v110 (copy), v109 (copy), v0 (ref)
            v110.GuildWarsWrapper:_incrementProgress(v109);
            v0.GuildWarsRandomEvents.TaskCompleted(v109, v110);
        end);
        return;
    end;
end;
v0.GetPointsForTask = function(v111, v112) --[[ Line: 362 ]] --[[ Name: GetPointsForTask ]]
    -- upvalues: v25 (copy)
    local v113 = v25[v111];
    if not v113 then
        warn("No data for task can be found for", v111);
        return;
    else
        local v114 = 1;
        local v115 = v112 and v112.PlayerData.Boosts:FindFirstChild("VictoryBoost");
        if v115 and v115.Value > 0 then
            v114 = v114 * 2;
        end;
        return v113.Points * v114;
    end;
end;
_getTotalWeightedPlayers = function() --[[ Line: 379 ]] --[[ Name: _getTotalWeightedPlayers ]]
    -- upvalues: v23 (copy), v0 (copy)
    local v116 = 0;
    for v117 in pairs(v23) do
        local v118 = v0.GetGuildFromName(v117);
        v116 = v116 + (v118.WeightedPlayersValue.Value + v118.QueuedWeightedPlayersValue.Value);
    end;
    return v116;
end;
local function _(v119) --[[ Line: 389 ]] --[[ Name: GetMultiplierBasePercentage ]]
    -- upvalues: v27 (ref)
    if not v27 then
        return 1;
    else
        return v119 == v27.Guild and v27.Multiplier or 1;
    end;
end;
v0.GetPointsForQueue = function(v121, v122, v123, v124) --[[ Line: 397 ]] --[[ Name: GetPointsForQueue ]]
    -- upvalues: v17 (ref), v26 (ref), v0 (copy), v27 (ref), v8 (copy)
    if v17.Value == 0 then
        repeat
            task.wait();
        until v17.Value ~= 0;
    end;
    if not v26 then
        repeat
            task.wait();
        until v26;
    end;
    local v125 = _getTotalWeightedPlayers();
    local v126 = v122.WeightedPlayersValue.Value + v122.QueuedWeightedPlayersValue.Value;
    if v123 and not v0.IsPlayerWeighted(v123) then
        v126 = v126 + 1;
        v125 = v125 + 1;
    end;
    local v127 = v124 and 1 or v26[v0.GetCurrentGuildRank(v122.Name)] or 1;
    local v128 = v121 * 100 / (100 * (v126 / v125)) ^ v17.Value;
    local v129 = v123 and v123.PlayerData.Boosts:FindFirstChild("VictoryBoost");
    if v129 and v129.Value > 0 then
        v127 = v127 * 2;
    end;
    if v124 then
        if v128 > 1000 then
            warn("Attempting to increase Brawl Points by", v128);
        end;
        v128 = math.clamp(v128, 0, 1000);
    end;
    v128 = v128 * v127;
    if not v124 then
        local l_Name_0 = v122.Name;
        v128 = v128 * (not v27 and 1 or l_Name_0 == v27.Guild and v27.Multiplier or 1);
    end;
    return math.clamp(v8.round(v128), 1, v124 and 1000 or 10000), v121;
end;
v0.PointsLoaded = function() --[[ Line: 446 ]] --[[ Name: PointsLoaded ]]
    -- upvalues: v78 (ref), v77 (copy), v0 (copy)
    if v78 then
        return;
    else
        v78 = true;
        for _, v132 in v77 do
            if v132.PlayerWrapper and v132.PlayerWrapper.Destroy then
                v0.AddPoints(v132.PlayerWrapper, v132.TaskName, v132.Repeated, v132.customPoints);
            end;
        end;
        return;
    end;
end;
v0.AddPoints = function(v133, v134, v135, v136) --[[ Line: 463 ]] --[[ Name: AddPoints ]]
    -- upvalues: v78 (ref), v77 (copy), v0 (copy), v13 (copy)
    if not v78 then
        table.insert(v77, {
            PlayerWrapper = v133, 
            TaskName = v134, 
            Repeated = v135, 
            customPoints = v136
        });
        return;
    else
        v135 = v135 or 1;
        local v137 = v0.GetPlayersGuild(v133);
        if not v137 then
            return;
        else
            local v138 = v0.GetGuildFromName(v137);
            if not v138 then
                return;
            else
                local v139 = v136 or v0.GetPointsForTask(v134, v133);
                if not v139 then
                    return;
                else
                    v139 = v139 * v135;
                    local v140, v141 = v0.GetPointsForQueue(v139, v138, v133);
                    if not v140 then
                        return;
                    else
                        v0.AddWeightedPlayer(v133, v138);
                        if not v0.IsSyncing() then
                            local l_Value_1 = v138.QueuedPointsValue.Value;
                            local v143 = l_Value_1 + v140;
                            v138.QueuedPointsValue.Value = v143;
                            if v138.QueuedPointsValue.Value ~= v143 then
                                v138.QueuedPointsValue.Value = l_Value_1;
                            end;
                            v13.ReportResourceEvent(v133.Player, "Source", "GuildWarsPoints", v137, v134, v140);
                            v13.ReportResourceEvent(v133.Player, "Source", "GuildWarsPointsRaw", v137, v134, v141);
                            print("Guild Wars -", v133.Player, "queued", v140, "points (" .. v134 .. ") to", v137, v138);
                        end;
                        return v139;
                    end;
                end;
            end;
        end;
    end;
end;
v0.AddPlayer = function(v144, v145, v146) --[[ Line: 526 ]] --[[ Name: AddPlayer ]]
    -- upvalues: v20 (ref)
    v144.GuildValue.Value = v145.Name;
    v144.GuildValue.LastSwitch.Value = v20;
    if not v146 then
        v144.GuildWarsWrapper.PointsEarnedValue.Value = 0;
    end;
    v144.ActiveInGuildValue.Value = v20;
    local l_QueuedPlayersValue_0 = v145.QueuedPlayersValue;
    l_QueuedPlayersValue_0.Value = l_QueuedPlayersValue_0.Value + 1;
    v144.GuildWarsWrapper:_runResets();
    print("Guild Wars - Setting", v144.Player, "guild to", v145.Name);
    return true;
end;
v0.KeepPlayer = function(v148, v149) --[[ Line: 547 ]] --[[ Name: KeepPlayer ]]
    -- upvalues: v20 (ref), v0 (copy)
    v149 = type(v149) == "table" and v149.Name or v149;
    v148.GuildValue.Value = v149;
    v148.ActiveInGuildValue.Value = v20;
    local v150 = v0.GetGuildFromName(v149);
    if v150 then
        local l_QueuedPlayersValue_1 = v150.QueuedPlayersValue;
        l_QueuedPlayersValue_1.Value = l_QueuedPlayersValue_1.Value + 1;
    end;
    v148.GuildWarsWrapper:_runResets();
    print("Guild Wars - ", v148.Player, "kept same guild", v149);
    return true;
end;
v0.RemovePlayer = function(v152, v153) --[[ Line: 568 ]] --[[ Name: RemovePlayer ]]
    local l_QueuedPlayersValue_2 = v153.QueuedPlayersValue;
    l_QueuedPlayersValue_2.Value = l_QueuedPlayersValue_2.Value - 1;
    print("Guild Wars - Removing", v152.Player, "from guild", v153.Name);
    return true;
end;
v0.SwitchPlayer = function(v155, v156) --[[ Line: 575 ]] --[[ Name: SwitchPlayer ]]
    -- upvalues: v0 (copy)
    local v157 = v0.GetPlayersGuild(v155);
    local v158 = v0.GetGuildFromName(v157);
    if not v158 then
        return;
    else
        v0.RemovePlayer(v155, v158);
        return v0.AddPlayer(v155, v156);
    end;
end;
v0.AddWeightedPlayer = function(v159, v160) --[[ Line: 590 ]] --[[ Name: AddWeightedPlayer ]]
    -- upvalues: v0 (copy), v20 (ref)
    if v0.IsPlayerWeighted(v159) then
        return;
    else
        v159.WeightedInGuildValue.Value = v20;
        local l_QueuedWeightedPlayersValue_0 = v160.QueuedWeightedPlayersValue;
        l_QueuedWeightedPlayersValue_0.Value = l_QueuedWeightedPlayersValue_0.Value + 1;
        print("Guild Wars - Weighting", v159.Player, "to", v160.Name);
        return true;
    end;
end;
v0.CanKeepGuild = function(v162, v163) --[[ Line: 605 ]] --[[ Name: CanKeepGuild ]]
    -- upvalues: v0 (copy)
    local v164 = v0.GetGuildFromName(v163);
    if not v164 then
        return;
    elseif v0.GetPlayersGuild(v162) ~= v163 then
        return "NotInThisGuild";
    elseif v0.IsPlayerActive(v162) then
        return "InGuild";
    else
        return true, v164;
    end;
end;
v0.CanJoinGuild = function(v165, v166) --[[ Line: 624 ]] --[[ Name: CanJoinGuild ]]
    -- upvalues: v0 (copy), v20 (ref)
    local v167 = v0.GetGuildFromName(v166);
    if not v167 then
        return;
    elseif not v165:CanAffordItem(v0.JoinPrice, "Coins") then
        return "CantAfford";
    elseif v0.IsGuildTooLarge(v167) then
        return "TooLarge";
    else
        if v0.GetPlayersGuild(v165) then

        end;
        if v165.GuildValue.LastSwitch.Value == v20 then
            return "AlreadySwitched";
        else
            return true, v167;
        end;
    end;
end;
v0.CanSwitchGuild = function(v168, v169) --[[ Line: 652 ]] --[[ Name: CanSwitchGuild ]]
    -- upvalues: v0 (copy), v20 (ref)
    local v170 = v0.GetGuildFromName(v169);
    if not v170 then
        return "NoGuildData";
    elseif not v168:CanAffordItem(v0.JoinPrice, "Coins") then
        return "CantAfford";
    elseif v0.IsGuildTooLarge(v170) then
        return "TooLarge";
    elseif v0.GetPlayersGuild(v168) == v169 then
        return "InThisGuild";
    elseif not v0.GetPlayersGuild(v168) then
        return "NotInGuild";
    else
        if v0.IsPlayerActive(v168) then

        end;
        if v168.GuildValue.LastSwitch.Value == v20 then
            return "AlreadySwitched";
        else
            return true, v170;
        end;
    end;
end;
v0.IsGuildTooLarge = function(v171) --[[ Line: 692 ]] --[[ Name: IsGuildTooLarge ]]
    -- upvalues: v85 (ref)
    if not v85 then
        return;
    else
        return v171.BasePlayerPercentage >= 40;
    end;
end;
v0.IsPlayerActive = function(v172) --[[ Line: 701 ]] --[[ Name: IsPlayerActive ]]
    -- upvalues: v20 (ref)
    return v172.ActiveInGuildValue.Value == v20;
end;
v0.IsPlayerWeighted = function(v173) --[[ Line: 706 ]] --[[ Name: IsPlayerWeighted ]]
    -- upvalues: v20 (ref)
    return v173.WeightedInGuildValue.Value == v20;
end;
v0.GetPlayersGuild = function(v174) --[[ Line: 711 ]] --[[ Name: GetPlayersGuild ]]
    if #v174.GuildValue.Value <= 0 then
        return;
    else
        return v174.GuildValue.Value;
    end;
end;
v0.IsSyncing = function(v175) --[[ Line: 719 ]] --[[ Name: IsSyncing ]]
    -- upvalues: v12 (copy)
    return 1766178000 - v12.Get() <= 300 * (v175 or 1);
end;
v0.HasStarted = function() --[[ Line: 725 ]] --[[ Name: HasStarted ]]
    -- upvalues: v83 (ref)
    return v83;
end;
v0.HasEnded = function() --[[ Line: 730 ]] --[[ Name: HasEnded ]]
    -- upvalues: v84 (ref)
    return v84;
end;
v0.IsOngoing = function() --[[ Line: 735 ]] --[[ Name: IsOngoing ]]
    -- upvalues: v0 (copy)
    if v0.HasEnded() then
        return;
    else
        return v0.HasStarted();
    end;
end;
v0.CanShowGuiElement = function() --[[ Line: 743 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v0 (copy)
    return v0.IsOngoing();
end;
v0.GetGuildsByPoints = function() --[[ Line: 748 ]] --[[ Name: GetGuildsByPoints ]]
    -- upvalues: v23 (copy)
    local v176 = {};
    for v177, v178 in pairs(v23) do
        local v179 = #v176 + 1;
        v176[v179] = {
            Failed = v178.PointsValue.Value <= 0, 
            Points = v178.PointsValue.Value + v178.QueuedPointsValue.Value, 
            Name = v177
        };
        if v176[v179].Points < 0 then
            v176[v179].NegativeError = true;
        end;
    end;
    table.sort(v176, function(v180, v181) --[[ Line: 762 ]]
        return v180.Points > v181.Points;
    end);
    return v176;
end;
v0.GetTotalPlayers = function() --[[ Line: 770 ]] --[[ Name: GetTotalPlayers ]]
    -- upvalues: v23 (copy), v0 (copy)
    local v182 = 0;
    for _, v184 in pairs(v23) do
        v182 = v182 + v0.GetTotalPlayersInGuild(v184);
    end;
    return v182;
end;
v0.GetTotalPlayersInGuild = function(v185) --[[ Line: 779 ]] --[[ Name: GetTotalPlayersInGuild ]]
    return (math.max(0, v185.QueuedPlayersValue.Value + v185.PlayersValue.Value));
end;
v0.GetTotalWeightedPlayers = function() --[[ Line: 784 ]] --[[ Name: GetTotalWeightedPlayers ]]
    -- upvalues: v23 (copy), v0 (copy)
    local v186 = 0;
    for _, v188 in pairs(v23) do
        v186 = v186 + v0.GetTotalWeightedPlayersInGuild(v188);
    end;
    return v186;
end;
v0.GetTotalWeightedPlayersInGuild = function(v189) --[[ Line: 793 ]] --[[ Name: GetTotalWeightedPlayersInGuild ]]
    return (math.max(0, v189.QueuedWeightedPlayersValue.Value + v189.WeightedPlayersValue.Value));
end;
v0.GetTimeTillEnd = function() --[[ Line: 798 ]] --[[ Name: GetTimeTillEnd ]]
    -- upvalues: v12 (copy)
    return 1766178000 - v12.Get();
end;
v0.GetTimeTillStart = function() --[[ Line: 803 ]] --[[ Name: GetTimeTillStart ]]
    -- upvalues: l_Value_0 (copy), v12 (copy)
    return l_Value_0 - v12.Get();
end;
v0.GetRankChangedSignal = function(v190) --[[ Line: 808 ]] --[[ Name: GetRankChangedSignal ]]
    -- upvalues: l_Winners_0 (copy)
    return l_Winners_0[tostring(v190)]:GetPropertyChangedSignal("Value");
end;
v0.GetGuildAtRank = function(v191) --[[ Line: 813 ]] --[[ Name: GetGuildAtRank ]]
    -- upvalues: l_Winners_0 (copy)
    local l_Value_2 = l_Winners_0[tostring(v191)].Value;
    if #l_Value_2 <= 0 then
        return;
    else
        return l_Value_2;
    end;
end;
v0.GetCurrentGuildRank = function(v193) --[[ Line: 822 ]] --[[ Name: GetCurrentGuildRank ]]
    -- upvalues: v86 (ref)
    for v194, v195 in pairs(v86) do
        if v195.Name == v193 then
            return v194;
        end;
    end;
end;
v0.GetRequiredPointsTier = function(v196, v197) --[[ Line: 832 ]] --[[ Name: GetRequiredPointsTier ]]
    -- upvalues: v0 (copy)
    v197 = v197 or v0.GetSeason();
    local v198 = v196 == "Max" and #v197.RequiredPoints or v196;
    return v197.RequiredPoints[v198];
end;
v0.GetPointsForNextTier = function(v199, v200) --[[ Line: 839 ]] --[[ Name: GetPointsForNextTier ]]
    -- upvalues: v0 (copy)
    v200 = v200 or v0.GetSeason();
    for v201, v202 in pairs(v200.RequiredPoints) do
        if v199.GuildValue.PointsEarned.Value < v202 then
            return v202, v201;
        end;
    end;
    return v0.GetRequiredPointsTier("Max", v200), #v200.RequiredPoints;
end;
v0.GetIssueFromReason = function(v203) --[[ Line: 852 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v50 (copy)
    if v50[v203] then
        return v50[v203]();
    else
        return v50.Error(v203);
    end;
end;
v0.GetPlayersRewardSeason = function(v204) --[[ Line: 860 ]] --[[ Name: GetPlayersRewardSeason ]]
    return v204.GuildValue.ClaimRewards.Value;
end;
v0.GetSeason = function() --[[ Line: 865 ]] --[[ Name: GetSeason ]]
    -- upvalues: v24 (copy), v20 (ref)
    return v24.Seasons[v20];
end;
v0.GetRewardSeasonForPlayer = function(v205) --[[ Line: 870 ]] --[[ Name: GetRewardSeasonForPlayer ]]
    -- upvalues: v0 (copy), v24 (copy)
    local v206 = v0.GetPlayersRewardSeason(v205);
    return v24.Seasons[v206];
end;
v0.GetGuildRank = function(v207, v208) --[[ Line: 876 ]] --[[ Name: GetGuildRank ]]
    -- upvalues: l_Winners_0 (copy)
    local v209 = v208 and v208.RankFolder or l_Winners_0;
    for _, v211 in pairs(v209:GetChildren()) do
        if v211.Value == v207 then
            return (tonumber(v211.Name));
        end;
    end;
end;
v0.GetCurrentRewardTier = function(v212, v213) --[[ Line: 887 ]] --[[ Name: GetCurrentRewardTier ]]
    -- upvalues: v0 (copy)
    local v214 = v213 and v212.GuildValue.ClaimRewards.PointsEarned or v212.GuildValue.PointsEarned;
    local v215 = v213 and v0.GetRewardSeasonForPlayer(v212) or v0.GetSeason();
    for v216, v217 in pairs(v215.RequiredPoints) do
        if v217 > v214.Value then
            return v216 - 1;
        end;
    end;
    return #v215.RequiredPoints;
end;
v0.GetRewardsForPlayer = function(v218) --[[ Line: 907 ]] --[[ Name: GetRewardsForPlayer ]]
    -- upvalues: v0 (copy)
    local v219 = v0.GetCurrentRewardTier(v218, true);
    local v220 = {};
    local v221 = v0.GetRewardSeasonForPlayer(v218);
    if not v221 then
        return v220;
    else
        local v222 = v0.GetPlayersRewardGuild(v218);
        if v222 then
            local _ = v0.GetGuildRank(v222, v221);
        end;
        for v224, _ in pairs(v221.Rewards[1]) do
            local l_FirstChild_0 = v218.GuildValue.ClaimRewards.Tiers:FindFirstChild((tostring(v224)));
            if l_FirstChild_0 and (v221.LegacyRewards or v224 <= 1) and not l_FirstChild_0.Value and v224 <= v219 then
                table.insert(v220, l_FirstChild_0);
            end;
        end;
        return v220;
    end;
end;
v0.GetPlayersRewardGuild = function(v227) --[[ Line: 959 ]] --[[ Name: GetPlayersRewardGuild ]]
    if #v227.GuildValue.ClaimRewards.Guild.Value <= 0 then
        return;
    else
        return v227.GuildValue.ClaimRewards.Guild.Value;
    end;
end;
v0.CanClaimReward = function(v228, v229) --[[ Line: 967 ]] --[[ Name: CanClaimReward ]]
    -- upvalues: v0 (copy), v20 (ref)
    if not tonumber(v229) then
        return;
    elseif v228.GuildValue.ClaimRewards.Value <= 0 then
        return;
    elseif v0.HasEnded() or v228.GuildValue.ClaimRewards.Value < v20 then
        if v229 then
            local v230 = v0.GetRewardSeasonForPlayer(v228);
            if not v230.LegacyRewards and tonumber(v229) > 1 then
                return;
            elseif v0.GetRequiredPointsTier(v229, v230) > v228.GuildValue.ClaimRewards.PointsEarned.Value then
                return;
            else
                local v231 = v228.GuildValue.ClaimRewards.Tiers[tostring(v229)];
                if v231.Value then
                    return;
                else
                    return v231, v230;
                end;
            end;
        else
            return true;
        end;
    else
        return;
    end;
end;
v0.HasRewardsToClaim = function(v232) --[[ Line: 1004 ]] --[[ Name: HasRewardsToClaim ]]
    -- upvalues: v0 (copy), v20 (ref)
    if not v0.GetPlayersRewardGuild(v232) then
        return;
    elseif v232.GuildValue.ClaimRewards.Value <= 0 then
        return;
    elseif v0.HasEnded() or v232.GuildValue.ClaimRewards.Value < v20 then
        if not next(v0.GetRewardsForPlayer(v232)) then
            return;
        else
            return true;
        end;
    else
        return;
    end;
end;
v0.GetRewardFromGuild = function(v233, v234, v235, v236) --[[ Line: 1025 ]] --[[ Name: GetRewardFromGuild ]]
    -- upvalues: v0 (copy)
    local v237 = v0.GetGuildRank(v235, v234);
    if not v237 then
        return;
    elseif v234.LegacyRewards then
        return v234.Rewards[v237][v236];
    else
        local v238 = v0.GetCurrentRewardTier(v233, true);
        return v234.Rewards[v237][v238];
    end;
end;
v0.GetGemVaultCoinRequirementForTier = function(v239) --[[ Line: 1042 ]] --[[ Name: GetGemVaultCoinRequirementForTier ]]
    -- upvalues: v76 (copy)
    return (math.round((v76.BaseAmountOfCoins * v239) ^ v76.XpSqrCurve));
end;
v0.GetGuildPointsForInsertedCoins = function(v240, v241) --[[ Line: 1047 ]] --[[ Name: GetGuildPointsForInsertedCoins ]]
    -- upvalues: v76 (copy)
    local l_MaxGuildPoints_0 = v76.MaxGuildPoints;
    local v243 = math.clamp(l_MaxGuildPoints_0 - v240.GuildValue.GemVault.EarnedPoints.Value, 0, l_MaxGuildPoints_0);
    if v243 <= 0 then
        return 0, true;
    else
        return math.min(v243, (math.floor(v241 / v76.CoinsPerPoint))), false;
    end;
end;
v0.IsDoublePointsActive = function() --[[ Line: 1059 ]] --[[ Name: IsDoublePointsActive ]]
    -- upvalues: v12 (copy), v28 (ref)
    local v244 = false;
    if v12.Get() >= v28.Start then
        v244 = v12.Get() < v28.End;
    end;
    return v244;
end;
local function v246() --[[ Line: 1064 ]] --[[ Name: updateDoublePointsActive ]]
    -- upvalues: v0 (copy)
    local v245 = v0.IsDoublePointsActive();
    if v245 == v0.DoublePointsActive then
        return;
    else
        v0.DoublePointsActive = v245;
        v0.DoublePointsActiveSignal:Fire();
        return;
    end;
end;
v0.TaskTimer = v11.new({
    Duration = v12.Cycles.Week, 
    Start = l_Value_0
});
v0.SyncDuration = 300;
v0.PositionsChangedSignal = v82;
v0.PlayersChangedSignal = v81;
v0.WarStateSignal = v80;
v0.RanksChangedSignal = v9.new();
v0.AllGuilds = v23;
v0.DoublePointsActiveSignal = v9.new();
v12.AttachToTime(v246);
local v247 = v0.IsDoublePointsActive();
if v247 ~= v0.DoublePointsActive then
    v0.DoublePointsActive = v247;
    v0.DoublePointsActiveSignal:Fire();
end;
for _, v249 in pairs(l_Winners_0:GetChildren()) do
    v249:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 1094 ]]
        -- upvalues: v0 (copy)
        v0.RanksChangedSignal:Fire();
    end);
end;
for v250, v251 in pairs(v23) do
    local v252 = l_GuildWars_0:WaitForChild(v250);
    v251.Values = v252;
    for _, v254 in pairs({
        "Points", 
        "Players", 
        "WeightedPlayers"
    }) do
        v251[v254 .. "Value"] = v252:WaitForChild(v254);
        v251["Queued" .. v254 .. "Value"] = v252:WaitForChild("Queued" .. v254);
    end;
    v251.PointsValue:GetPropertyChangedSignal("Value"):Connect(v102);
    v251.QueuedPointsValue:GetPropertyChangedSignal("Value"):Connect(v102);
    v251.PlayersValue:GetPropertyChangedSignal("Value"):Connect(v97);
    v251.QueuedPlayersValue:GetPropertyChangedSignal("Value"):Connect(v97);
    v251.QueuedWeightedPlayersValue:GetPropertyChangedSignal("Value"):Connect(v97);
    v251.WeightedPlayersValue:GetPropertyChangedSignal("Value"):Connect(v97);
end;
v102();
v97();
if v5.DataTemplate then
    v247 = v5.DataTemplate.Guild.PointTasks;
    for v255, _ in pairs(v25) do
        if not v247:FindFirstChild(v255) then
            local v257 = v5.CreateDataValueFromType("PointTasks");
            v257.Name = v255;
            v257.Parent = v247;
        end;
    end;
end;
v0.SeasonSeed = v20;
v0.JoinPrice = 1000;
v0.StartTime = l_Value_0;
v0.EndTime = 1766178000;
for v258, v259 in pairs(v23) do
    for v260, v261 in pairs(v259.ItemsOnJoin) do
        if v260 == "AchievementKey" then
            if not v4.GetAchievementFromKey(v261) then
                warn("No Achievement data not found for", v261, v258);
                v259.ItemsOnJoin[v260] = nil;
            end;
        else
            for _, v263 in pairs(v261) do
                if not v7.GetObjectFromName(v263) then
                    warn("No Item data can be found for", v263, v258);
                    v261[v263] = nil;
                end;
            end;
        end;
    end;
end;
v247 = if v21 then {} else {};
for v264, v265 in pairs(v24.Seasons) do
    if v264 <= 647 then
        local v266 = v264 + 647;
        v265.Id = v266;
        v247[v266] = v265;
    end;
end;
v24.Seasons = v247;
for _, v268 in pairs({
    v89, 
    v92
}) do
    v12.OnTimeChanged:Connect(v268);
    v268(true);
end;
v0.WeightedCoefficientValue = v17;
v0.GemVaultData = v76;
task.spawn(function() --[[ Line: 1188 ]]
    -- upvalues: v0 (copy)
    v0.GuildWarsRandomEvents.Init(v0);
end);
return v0;