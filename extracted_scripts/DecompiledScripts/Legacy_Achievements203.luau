local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("Constants");
return {
    ["Accessory World Minigames"] = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "Competitive Natured", 
                Name = "Place 1st, 2nd, or 3rd in 50 Accessory Island minigames", 
                Mystery = true, 
                Requirement = "MinigamesTop", 
                Stat = true, 
                RequirementAmount = 50, 
                AchievementPoints = 0, 
                Title = "Competitive Natured"
            }
        }
    }, 
    ["Prehistoric Zinthros Altar"] = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "Team Player", 
                Name = "Donate 50000 Prehistoric Hearts to the Prehistoric Altar", 
                Mystery = true, 
                Requirement = "VolcanoInput", 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 0, 
                Title = "Team Player"
            }, 
            {
                Key = "MVP", 
                Name = "Donate 500000 Prehistoric Hearts to the Prehistoric Altar", 
                Mystery = true, 
                Requirement = "VolcanoInput", 
                Stat = true, 
                RequirementAmount = 500000, 
                AchievementPoints = 0, 
                Title = "MVP"
            }
        }
    }
};