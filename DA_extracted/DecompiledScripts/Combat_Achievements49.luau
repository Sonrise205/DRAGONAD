local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local _ = l_Sonar_0(v4.Get("Bundles"));
return {
    ["Defeat Bosses"] = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "DefeatBossesT1", 
                Name = function(v7) --[[ Line: 20 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Boss", v7.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "DefeatBossesT2", 
                Name = function(v8) --[[ Line: 30 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v8.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10
            }, 
            {
                Key = "DefeatBossesT3", 
                Name = function(v9) --[[ Line: 40 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v9.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 20, 
                Title = "Pest Controller"
            }, 
            {
                Key = "DefeatBossesT4", 
                Name = function(v10) --[[ Line: 51 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v10.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 25
            }, 
            {
                Key = "DefeatBossesT5", 
                Name = function(v11) --[[ Line: 61 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v11.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 350, 
                AchievementPoints = 30, 
                Title = "Boss Vanquisher"
            }, 
            {
                Key = "DefeatBossesT6", 
                Name = function(v12) --[[ Line: 72 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v12.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 35
            }, 
            {
                Key = "DefeatBossesT7", 
                Name = function(v13) --[[ Line: 82 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v13.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 40, 
                Title = "Hero Of Dragons"
            }, 
            {
                Key = "DefeatBossesT8", 
                Name = function(v14) --[[ Line: 93 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Bosses", v14.RequirementAmount);
                end, 
                Requirement = "BossKills", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 50
            }
        }
    }, 
    ["Defeat Mobs"] = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "DefeatMobsT1", 
                Name = function(v15) --[[ Line: 108 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v15.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = "DefeatMobsT2", 
                Name = function(v16) --[[ Line: 118 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v16.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 10
            }, 
            {
                Key = "DefeatMobsT3", 
                Name = function(v17) --[[ Line: 128 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v17.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 15
            }, 
            {
                Key = "DefeatMobsT4", 
                Name = function(v18) --[[ Line: 138 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v18.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 20
            }, 
            {
                Key = "DefeatMobsT5", 
                Name = function(v19) --[[ Line: 148 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v19.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 750, 
                AchievementPoints = 25
            }, 
            {
                Key = "DefeatMobsT6", 
                Name = function(v20) --[[ Line: 158 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v20.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 1250, 
                AchievementPoints = 30
            }, 
            {
                Key = "DefeatMobsT7", 
                Name = function(v21) --[[ Line: 168 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v21.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 35
            }, 
            {
                Key = "DefeatMobsT8", 
                Name = function(v22) --[[ Line: 178 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v22.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 40
            }, 
            {
                Key = "DefeatMobsT9", 
                Name = function(v23) --[[ Line: 188 ]] --[[ Name: Name ]]
                    return string.format("Defeat %s Mobs", v23.RequirementAmount);
                end, 
                Requirement = "KillMobs", 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 45
            }
        }
    }, 
    ["Duels Won"] = {
        LayoutOrder = 3, 
        Achievements = {
            {
                Key = "WinDuelsT1", 
                Name = function(v24) --[[ Line: 203 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v24.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 5, 
                AchievementPoints = 5
            }, 
            {
                Key = "WinDuelsT2", 
                Name = function(v25) --[[ Line: 213 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v25.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 10, 
                Title = "Novice Warrior"
            }, 
            {
                Key = "WinDuelsT3", 
                Name = function(v26) --[[ Line: 224 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v26.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 80, 
                AchievementPoints = 15, 
                Title = "Skilled Fighter"
            }, 
            {
                Key = "WinDuelsT4", 
                Name = function(v27) --[[ Line: 235 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v27.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 200, 
                AchievementPoints = 20, 
                Title = "Epic Duelist"
            }, 
            {
                Key = "WinDuelsT5", 
                Name = function(v28) --[[ Line: 246 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v28.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 25, 
                Title = "Champion"
            }, 
            {
                Key = "WinDuelsT6", 
                Name = function(v29) --[[ Line: 257 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v29.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 30, 
                Title = "Gladiator"
            }, 
            {
                Key = "WinDuelsT7", 
                Name = function(v30) --[[ Line: 268 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v30.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 40
            }, 
            {
                Key = "WinDuelsT8", 
                Name = function(v31) --[[ Line: 278 ]] --[[ Name: Name ]]
                    return string.format("Win %s Duels", v31.RequirementAmount);
                end, 
                Requirement = "DuelWins", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 50
            }
        }
    }
};