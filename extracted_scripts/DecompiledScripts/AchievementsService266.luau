local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("StorageUtils");
local l_PlayerWrappers_0 = l_Sonar_0("Constants").PlayerWrappers;
local v6 = l_Sonar_0(v4.Get("Achievements"));
local v7 = l_Sonar_0(v4.Get("Titles"));
local v8 = {
    "Dragons", 
    "Exploration", 
    "Professions", 
    "Collectibles", 
    "Combat", 
    "Gameplay", 
    "Guild Wars", 
    "Heroes League", 
    "Event", 
    "Legendary", 
    "Legacy", 
    "Custom"
};
local v9 = {};
local v10 = {};
local v11 = {};
local v12 = {};
local v13 = 0;
local v14 = 0;
local v15 = 0;
local v16 = {};
for v17, v18 in v6 do
    v12[v17] = {};
    for _, v20 in v18 do
        for _, v22 in v20.Achievements do
            if v9[v22.KEY] then
                error("MULTIPLE ACHIEVEMENTS SHARE THE SAME KEY " .. v22.KEY);
            end;
            v9[v22.KEY] = v22;
            v13 = v13 + 1;
            v14 = v14 + (v22.AchievementPoints or 0);
            if not table.find({
                "Event", 
                "Legendary"
            }, v17) then
                v15 = v15 + (v22.AchievementPoints or 0);
            end;
            if not v10[v22.Requirement] then
                v10[v22.Requirement] = {};
            end;
            table.insert(v10[v22.Requirement], v22.KEY);
            if v22.Title then
                if v11[v22.Title] then
                    error("MULTIPLE ACHIEVEMENTS SHARE THE SAME TITLE " .. v22.Title);
                end;
                v11[v22.Title] = v22.KEY;
            end;
            table.insert(v12[v17], v22.KEY);
        end;
    end;
end;
for _, v24 in v7 do
    if not v11[v24.Name] then
        table.insert(v16, v24.Name);
    end;
end;
if next(v16) and v2 then
    warn("TitlesMissingFromAchievements:", v16);
end;
v0.IncrementProgress = function(v25, v26) --[[ Line: 91 ]] --[[ Name: IncrementProgress ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v27 = l_PlayerWrappers_0[v25];
    if not v27 then
        return;
    elseif not v27.AchievementsWrapper then
        return;
    elseif v26.Stat then
        v27.AchievementsWrapper:_incrementStat(v26);
        return;
    else
        v27.AchievementsWrapper:_incrementTask(v26);
        return;
    end;
end;
v0.GetAchievementFromKey = function(v28) --[[ Line: 109 ]] --[[ Name: GetAchievementFromKey ]]
    -- upvalues: v9 (copy)
    return v9[v28];
end;
v0.Order = v8;
v0.TotalAchievements = v13;
v0.TotalAchievementPoints = v14;
v0.AchievementsByKey = v9;
v0.AchievementsByRequirement = v10;
v0.AchievementsByTitle = v11;
v0.AchievementsByCategory = v12;
return v0;