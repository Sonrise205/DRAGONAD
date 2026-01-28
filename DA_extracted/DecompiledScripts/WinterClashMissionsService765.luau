local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DailyMissionsService");
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("Signal");
local v6 = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0("EventService");
local v8 = {
    Item = v7.GetService("EventChristmas").CurrencyName, 
    Amount = 450
};
local l_MissionDescriptions_0 = v3.MissionDescriptions;
local v10 = {
    [1] = {
        Type = "CompleteMinigame_Bakery", 
        Amount = 1
    }, 
    [2] = {
        Type = "CompleteMinigame_DeliveryPresent", 
        Amount = 1
    }, 
    [3] = {
        Type = "CompleteMinigame_SnowmanShowdown", 
        Amount = 1
    }, 
    [4] = {
        Type = "CompleteMinigame_Nutcracker", 
        Amount = 1
    }, 
    [5] = {
        Type = "CompleteMinigame_Snowdown", 
        Amount = 1
    }
};
local v11 = v4.IsTestGame() and 0 or v7.GetWeekStart("EventChristmas", 4);
local v12 = {};
for v13, v14 in ipairs(v10) do
    if not v12[v14.Type] then
        v12[v14.Type] = {};
    end;
    table.insert(v12[v14.Type], v13);
    v14.Description = l_MissionDescriptions_0[v14.Type](v14.Amount);
end;
local v15 = v5.new();
local v16 = false;
v0.HasStarted = function() --[[ Line: 47 ]] --[[ Name: HasStarted ]]
    -- upvalues: v6 (copy), v11 (copy)
    return v6.Get() >= v11;
end;
local function v19(_, v18) --[[ Line: 52 ]] --[[ Name: setStart ]]
    -- upvalues: v16 (ref), v6 (copy), v11 (copy), v15 (copy)
    if v16 then
        return;
    else
        v16 = v6.Get() >= v11;
        if v16 and not v18 then
            v15:Fire();
        end;
        return;
    end;
end;
v0.IsClaimable = function(v20) --[[ Line: 63 ]] --[[ Name: IsClaimable ]]
    -- upvalues: v0 (copy), v10 (copy)
    if not v0.HasStarted() then
        return false;
    elseif v0.IsClaimed(v20) then
        return false;
    else
        for v21 in ipairs(v10) do
            if not v0.IsMissionComplete(v20, v21) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.GetClaimedValue = function(v22) --[[ Line: 81 ]] --[[ Name: GetClaimedValue ]]
    return v22.EventData.WinterClashMissions;
end;
v0.IsClaimed = function(v23) --[[ Line: 86 ]] --[[ Name: IsClaimed ]]
    -- upvalues: v0 (copy)
    return v0.GetClaimedValue(v23).Value;
end;
v0.GetMissionValue = function(v24, v25) --[[ Line: 91 ]] --[[ Name: GetMissionValue ]]
    return v24.EventData.WinterClashMissions[v25];
end;
v0.IsMissionComplete = function(v26, v27) --[[ Line: 96 ]] --[[ Name: IsMissionComplete ]]
    -- upvalues: v0 (copy), v10 (copy)
    if v26.EventData.WinterClashMissions.Value then
        return true;
    else
        v27 = tonumber(v27);
        local v28 = v0.GetMissionValue(v26, v27);
        if v28.Value then
            return true;
        elseif v28.Progress.Value >= v10[v27].Amount then
            return true;
        else
            return false;
        end;
    end;
end;
for _, v30 in pairs({
    v19
}) do
    v6.OnTimeChanged:Connect(v30);
    v30(true);
end;
v0.Reward = v8;
v0.MissionDescriptions = l_MissionDescriptions_0;
v0.Missions = v10;
v0.MissionsByType = v12;
v0.StartTime = v11;
v0.StateSignal = v15;
return v0;