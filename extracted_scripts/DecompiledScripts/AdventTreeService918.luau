local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("StorageUtils");
local v4 = l_Sonar_0("TimeSeedClass");
local v5 = l_Sonar_0("TimeUtils");
local v6 = l_Sonar_0(v3.Get("AdventTreeRewards"));
local v7 = l_Sonar_0("Constants");
local l_Cycles_0 = v5.Cycles;
local v9 = #v6;
local l_PresetAmountsByCategory_0 = v7.PresetAmountsByCategory;
v0.GetRewardClaimDay = function(v11) --[[ Line: 27 ]] --[[ Name: GetRewardClaimDay ]]
    -- upvalues: v0 (copy), v9 (copy)
    for v12 = 1, math.clamp(v0.AdventTimer.CurrentSeed, 1, v9) do
        if not v11.AdventTreeData[v12].Value then
            return v12;
        end;
    end;
    return v0.AdventTimer.CurrentSeed;
end;
v0.CanClaimReward = function(v13, v14) --[[ Line: 39 ]] --[[ Name: CanClaimReward ]]
    -- upvalues: v0 (copy)
    if not v0.GetRewardFromIndex(v14) then
        return "NoAdvent";
    elseif tonumber(v14) > v0.AdventTimer.CurrentSeed then
        return;
    elseif v13.AdventTreeData[v14].Value then
        return "AlreadyClaimed";
    elseif v13.AdventTreeData.Value < 3 then
        return "UncompletedMission";
    else
        return true;
    end;
end;
v0.GetRewardFromIndex = function(v15) --[[ Line: 60 ]] --[[ Name: GetRewardFromIndex ]]
    -- upvalues: v6 (copy)
    return v6[tonumber(v15)];
end;
v0.HasClaimedAllRewards = function(v16) --[[ Line: 65 ]] --[[ Name: HasClaimedAllRewards ]]
    for _, v18 in pairs(v16.AdventTreeData:GetChildren()) do
        if not v18.Value then
            return false;
        end;
    end;
    return true;
end;
v0.GetRewardAmountForItem = function(v19, v20) --[[ Line: 76 ]] --[[ Name: GetRewardAmountForItem ]]
    -- upvalues: l_PresetAmountsByCategory_0 (copy)
    if type(v19) == "table" and v19.Amount then
        return v19.Amount;
    else
        return v20 and l_PresetAmountsByCategory_0[v20.Category] or 1;
    end;
end;
v0.TotalDays = v9;
v0.TotalMissionsToComplete = 3;
v0.AdventTimer = v4.new({
    Duration = l_Cycles_0.Day, 
    Start = 1764604800
});
return v0;