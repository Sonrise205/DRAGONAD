local v0 = {};
local _ = game:GetService("RunService"):IsServer();
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DailyMissionsService");
local v5 = l_Sonar_0("EventService");
local v6 = l_Sonar_0("TimeUtils");
local v7 = {
    Item = v5.GetService("EventChristmas").CurrencyName, 
    Amount = 450
};
local l_MissionDescriptions_0 = v4.MissionDescriptions;
local v9 = {
    [1] = {
        Type = "CompleteMinigame_Any", 
        Amount = 6
    }, 
    [2] = {
        Type = "HarvestPresent", 
        Amount = 10
    }, 
    [3] = {
        Type = "CatchFish", 
        Amount = 15
    }, 
    [4] = {
        Type = "FirePenguinCannon", 
        Amount = 3
    }, 
    [5] = {
        Type = "Win_Snowdown", 
        Amount = 1
    }
};
local v10 = {};
for v11, v12 in ipairs(v9) do
    if not v10[v12.Type] then
        v10[v12.Type] = {};
    end;
    table.insert(v10[v12.Type], v11);
    v12.Description = l_MissionDescriptions_0[v12.Type](v12.Amount);
end;
v0.GetCooldownRemaining = function(v13) --[[ Line: 43 ]] --[[ Name: GetCooldownRemaining ]]
    -- upvalues: v6 (copy)
    return (math.max(0, v13.EventData.MissionLastCompletedTimes.WinterMissions.Value + 72000 - v6.Get()));
end;
v0.IsOnCooldown = function(v14) --[[ Line: 49 ]] --[[ Name: IsOnCooldown ]]
    -- upvalues: v6 (copy)
    return v14.EventData.MissionLastCompletedTimes.WinterMissions.Value + 72000 > v6.Get();
end;
v0.IsClaimable = function(v15) --[[ Line: 55 ]] --[[ Name: IsClaimable ]]
    -- upvalues: v0 (copy), v9 (copy)
    if v0.IsOnCooldown(v15) then
        return false;
    else
        for v16 in ipairs(v9) do
            if not v0.IsMissionComplete(v15, v16) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.GetMissionValue = function(v17, v18) --[[ Line: 70 ]] --[[ Name: GetMissionValue ]]
    return v17.EventData.WinterMissions[v18];
end;
v0.IsMissionComplete = function(v19, v20) --[[ Line: 75 ]] --[[ Name: IsMissionComplete ]]
    -- upvalues: v0 (copy), v9 (copy)
    v20 = tonumber(v20);
    local v21 = v0.GetMissionValue(v19, v20);
    if v21.Value then
        return true;
    elseif v21.Progress.Value >= v9[v20].Amount then
        return true;
    else
        return false;
    end;
end;
v0.Reward = v7;
v0.MissionDescriptions = l_MissionDescriptions_0;
v0.Missions = v9;
v0.MissionsByType = v10;
v0.CooldownAfterClaim = 72000;
return v0;