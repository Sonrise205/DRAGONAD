local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Log");
local v5 = l_Sonar_0("PlayerUtils");
local v6 = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0("TimeSeedClass");
local _ = l_Sonar_0("LoreStoneTypes");
local _ = l_Sonar_0("Maid");
local v10 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Types");
local v12 = l_Sonar_0(v10.Get("LoreStones"));
local l_WeeklyRollout_0 = v12.WeeklyRollout;
local l_Release_0 = v12.Release;
local l_Week_0 = v6.Cycles.Week;
local v16 = v7.new({
    Duration = l_Week_0, 
    Start = l_Release_0
});
local v23 = {
    WeeklyTimer = v16, 
    GetAvailableStones = function(v17) --[[ Line: 43 ]] --[[ Name: GetAvailableStones ]]
        -- upvalues: l_WeeklyRollout_0 (copy)
        local v18 = {};
        for v19 = 1, v17 do
            local v20 = l_WeeklyRollout_0[v19];
            if v20 then
                for _, v22 in v20.StoneIds do
                    table.insert(v18, v22);
                end;
            end;
        end;
        return v18;
    end
};
v23.IsStoneAvailable = function(v24, v25) --[[ Line: 58 ]] --[[ Name: IsStoneAvailable ]]
    -- upvalues: v23 (copy)
    for _, v27 in (v23.GetAvailableStones(v25 or 10)) do
        if v27 == v24 then
            return true;
        end;
    end;
    return false;
end;
v23.ValidateMilestone = function(v28, v29) --[[ Line: 71 ]] --[[ Name: ValidateMilestone ]]
    local l_StonesFound_0 = v28.PlayerData.LoreStones.StonesFound;
    if not l_StonesFound_0 then
        return false;
    else
        local v31 = v29 * 8;
        if v29 == 7 then
            v31 = 50;
        end;
        return v31 <= (l_StonesFound_0.Value or 0);
    end;
end;
v23.GetStonesForWeek = function(v32) --[[ Line: 86 ]] --[[ Name: GetStonesForWeek ]]
    -- upvalues: l_WeeklyRollout_0 (copy)
    for _, v34 in l_WeeklyRollout_0 do
        if v34.Week == v32 then
            return v34.StoneIds;
        end;
    end;
    return {};
end;
v23.GetStoneReleaseWeek = function(v35) --[[ Line: 97 ]] --[[ Name: GetStoneReleaseWeek ]]
    -- upvalues: l_WeeklyRollout_0 (copy)
    for _, v37 in l_WeeklyRollout_0 do
        for _, v39 in v37.StoneIds do
            if v39 == v35 then
                return v37.Week;
            end;
        end;
    end;
    return 999;
end;
v23.GetStonesForWorld = function(v40) --[[ Line: 110 ]] --[[ Name: GetStonesForWorld ]]
    -- upvalues: v12 (copy)
    local v41 = {};
    for v42, v43 in v12.Stones do
        if v43.WorldName == v40 then
            v41[v42] = v43;
        end;
    end;
    return v41;
end;
v23.GetCurrentContentWeek = function() --[[ Line: 122 ]] --[[ Name: GetCurrentContentWeek ]]
    -- upvalues: v16 (copy)
    return (math.clamp(v16.CurrentSeed, 1, 10));
end;
v23.IsStoneCollected = function(v44, v45) --[[ Line: 128 ]] --[[ Name: IsStoneCollected ]]
    -- upvalues: l_HttpService_0 (copy)
    local l_CompletedStones_0 = v44.PlayerData.LoreStones.CompletedStones;
    if not l_CompletedStones_0 or not l_CompletedStones_0.Value then
        return false;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 135 ]]
            -- upvalues: l_HttpService_0 (ref), l_CompletedStones_0 (copy)
            return l_HttpService_0:JSONDecode(l_CompletedStones_0.Value);
        end);
        if l_status_0 and type(l_result_0) == "table" then
            for _, v50 in l_result_0 do
                if v50 == v45 then
                    return true;
                end;
            end;
        end;
        return false;
    end;
end;
v23.HandleStoneCollection = function(v51, v52) --[[ Line: 151 ]] --[[ Name: HandleStoneCollection ]]
    -- upvalues: v4 (copy), v23 (copy), v5 (copy), v12 (copy)
    v4.Debug((("Giving player %* lore stone %*"):format(v51.Player.Name, v52)));
    if v23.IsStoneCollected(v51, v52) then
        return false;
    else
        local l_LoreStones_0 = v51.PlayerData.LoreStones;
        local l_Value_0 = l_LoreStones_0.StonesFound.Value;
        if l_LoreStones_0.CompletedStones.Value == "" then
            l_LoreStones_0.CompletedStones.Value = "{}";
        end;
        local v56 = v5.UpdateJsonValue(l_LoreStones_0.CompletedStones, function(v55) --[[ Line: 171 ]]
            -- upvalues: v52 (copy)
            table.insert(v55, v52);
            return v55;
        end) or {};
        l_LoreStones_0.StonesFound.Value = #v56;
        if v12.Config.InitialQuestStones <= l_Value_0 then
            local l_CoinRewardPerStone_0 = v12.Config.CoinRewardPerStone;
            v51:GiveItem("Currency", "Coins", l_CoinRewardPerStone_0, "LoreStone");
            if v51.Analytics then
                v51.Analytics:AddProgressionEvent({
                    status = "Complete", 
                    progression1 = "LoreStone", 
                    progression2 = v52, 
                    progression3 = "", 
                    score = 1
                });
            end;
            v4.Debug((("Awarded %* coins to %* for collecting lore stone %*"):format(l_CoinRewardPerStone_0, v51.Player.Name, v52)));
        end;
        return true;
    end;
end;
v23.GetCollectionCount = function(v58) --[[ Line: 201 ]] --[[ Name: GetCollectionCount ]]
    local l_StonesFound_1 = v58.PlayerData.LoreStones.StonesFound;
    return l_StonesFound_1 and l_StonesFound_1.Value or 0;
end;
v23.GetTotalPossibleCoins = function() --[[ Line: 206 ]] --[[ Name: GetTotalPossibleCoins ]]
    -- upvalues: v12 (copy)
    return v12.Config.InitialQuestReward + (v12.Config.TotalStones - v12.Config.InitialQuestStones) * v12.Config.CoinRewardPerStone;
end;
v23.GetCoinsEarned = function(v60) --[[ Line: 213 ]] --[[ Name: GetCoinsEarned ]]
    -- upvalues: v23 (copy), v12 (copy)
    local v61 = v23.GetCollectionCount(v60);
    if v61 < v12.Config.InitialQuestStones then
        return 0;
    else
        return v12.Config.InitialQuestReward + (v61 - v12.Config.InitialQuestStones) * v12.Config.CoinRewardPerStone;
    end;
end;
return v23;