local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local _ = l_Sonar_0(v4.Get("Bundles"));
return {
    ["Playtime Streak"] = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "PlaytimeT1", 
                Name = "Play for 1 Hour Straight", 
                Requirement = "PlayTime", 
                RequirementAmount = 3600, 
                AchievementPoints = 10, 
                Title = "Serious Grinder"
            }, 
            {
                Key = "PlaytimeT2", 
                Name = "Play for 3 Hours Straight", 
                Requirement = "PlayTime", 
                RequirementAmount = 10800, 
                AchievementPoints = 20, 
                Title = "No Lifer"
            }, 
            {
                Key = "PlaytimeT3", 
                Name = "Play for 5 Hours Straight", 
                Requirement = "PlayTime", 
                RequirementAmount = 18000, 
                AchievementPoints = 30
            }
        }
    }, 
    Missions = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "Missions_Novice", 
                Name = "Complete all Novice Season Missions", 
                Requirement = "Missions_Novice", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Novice Missionista"
            }, 
            {
                Key = "Missions_Amateur", 
                Name = "Complete all Amateur Season Missions", 
                Requirement = "Missions_Amateur", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Amateur Missionista"
            }, 
            {
                Key = "Missions_Journeyman", 
                Name = "Complete all Journeyman Season Missions", 
                Requirement = "Missions_Journeyman", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Journeyman Missionista"
            }, 
            {
                Key = "Missions_Expert", 
                Name = "Complete all Expert Season Missions", 
                Requirement = "Missions_Expert", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Expert Missionista"
            }, 
            {
                Key = "Missions_Master", 
                Name = "Complete all Master Season Missions", 
                Requirement = "Missions_Master", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Master Missionista"
            }, 
            {
                Key = "Missions_Timekeeper", 
                Name = "Master the art of timekeeping", 
                Requirement = "Missions_Timekeeper", 
                RequirementAmount = 1, 
                AchievementPoints = 10, 
                Title = "Timekeeper"
            }
        }
    }, 
    ["Total Playtime"] = {
        LayoutOrder = 3, 
        Achievements = {
            {
                Key = "TotalPlaytimeT1", 
                Name = "Play for 5 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 18000, 
                AchievementPoints = 10
            }, 
            {
                Key = "TotalPlaytimeT2", 
                Name = "Play for 24 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 86400, 
                AchievementPoints = 20
            }, 
            {
                Key = "TotalPlaytimeT3", 
                Name = "Play for 48 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 172800, 
                AchievementPoints = 30
            }, 
            {
                Key = "TotalPlaytimeT4", 
                Name = "Play for 100 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 360000, 
                AchievementPoints = 30
            }, 
            {
                Key = "TotalPlaytimeT5", 
                Name = "Play for 250 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 900000, 
                AchievementPoints = 50
            }, 
            {
                Key = "TotalPlaytimeT6", 
                Name = "Play for 500 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 1800000, 
                AchievementPoints = 60
            }, 
            {
                Key = "TotalPlaytimeT7", 
                Name = "Play for 1000 Hours", 
                Requirement = "TimePlayed", 
                Stat = true, 
                RequirementAmount = 3600000, 
                AchievementPoints = 75, 
                Title = "\240\159\146\175\240\159\146\175\240\159\148\165"
            }
        }
    }, 
    ["Login Streak"] = {
        LayoutOrder = 4, 
        Achievements = {
            {
                Key = "LoginStreakT1", 
                Name = function(v7) --[[ Line: 163 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v7.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 2, 
                AchievementPoints = 10
            }, 
            {
                Key = "LoginStreakT2", 
                Name = function(v8) --[[ Line: 173 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v8.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 15
            }, 
            {
                Key = "LoginStreakT3", 
                Name = function(v9) --[[ Line: 183 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v9.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 30, 
                AchievementPoints = 20, 
                Title = "Login Streaker"
            }, 
            {
                Key = "LoginStreakT4", 
                Name = function(v10) --[[ Line: 194 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v10.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 90, 
                AchievementPoints = 30, 
                Title = "Daily Dose Of Dragons"
            }, 
            {
                Key = "LoginStreakT5", 
                Name = function(v11) --[[ Line: 205 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v11.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 180, 
                AchievementPoints = 35
            }, 
            {
                Key = "LoginStreakT6", 
                Name = function(v12) --[[ Line: 215 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v12.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 275, 
                AchievementPoints = 40
            }, 
            {
                Key = "LoginStreakT7", 
                Name = function(v13) --[[ Line: 225 ]] --[[ Name: Name ]]
                    return string.format("Achieve a Login Streak of %s Days", v13.RequirementAmount);
                end, 
                Requirement = "LoginStreak", 
                Stat = true, 
                RequirementAmount = 365, 
                AchievementPoints = 50, 
                Title = "Touch Grass"
            }
        }
    }, 
    Dragonflights = {
        LayoutOrder = 5, 
        Achievements = {
            {
                Key = "Dragonflights_T1", 
                Name = function(v14) --[[ Line: 241 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v14.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 2, 
                AchievementPoints = 5
            }, 
            {
                Key = "Dragonflights_T2", 
                Name = function(v15) --[[ Line: 251 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v15.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 10, 
                Title = "Helping Hand"
            }, 
            {
                Key = "Dragonflights_T3", 
                Name = function(v16) --[[ Line: 262 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v16.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 20, 
                AchievementPoints = 15
            }, 
            {
                Key = "Dragonflights_T4", 
                Name = function(v17) --[[ Line: 272 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v17.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 20, 
                Title = "Field Trip"
            }, 
            {
                Key = "Dragonflights_T5", 
                Name = function(v18) --[[ Line: 283 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v18.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 25
            }, 
            {
                Key = "Dragonflights_T6", 
                Name = function(v19) --[[ Line: 293 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v19.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 30, 
                Title = "Dragon Patrol"
            }, 
            {
                Key = "Dragonflights_T7", 
                Name = function(v20) --[[ Line: 304 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v20.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 35
            }, 
            {
                Key = "Dragonflights_T8", 
                Name = function(v21) --[[ Line: 314 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v21.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 40, 
                Title = "Worldly"
            }, 
            {
                Key = "Dragonflights_T9", 
                Name = function(v22) --[[ Line: 325 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v22.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 2500, 
                AchievementPoints = 45
            }, 
            {
                Key = "Dragonflights_T10", 
                Name = function(v23) --[[ Line: 335 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Dragonflights", v23.RequirementAmount);
                end, 
                Requirement = "DragonflightsCompleted", 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 50, 
                Title = "World Saviour"
            }, 
            {
                Key = "DragonflightsRare_T1", 
                Name = function(v24) --[[ Line: 346 ]] --[[ Name: Name ]]
                    return string.format("Complete %s Priority Dragonflights", v24.RequirementAmount);
                end, 
                Requirement = "DragonflightsRareCompleted", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 40
            }
        }
    }
};