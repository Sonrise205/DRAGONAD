local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local _ = l_Sonar_0(v4.Get("Bundles"));
return {
    All = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "Developer", 
                Name = "Be a Developer!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Developer", 
                CanBeLost = true
            }, 
            {
                Key = "Tester", 
                Name = "Be a Tester!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Tester", 
                CanBeLost = true
            }, 
            {
                Key = "Translator", 
                Name = "Be a Translator!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Translator", 
                CanBeLost = true
            }, 
            {
                Key = "Admin", 
                Name = "Be an Admin!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Admin", 
                CanBeLost = true
            }, 
            {
                Key = "Moderator", 
                Name = "Be a Moderator!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Moderator", 
                CanBeLost = true
            }, 
            {
                Key = "Content Creator", 
                Name = "Be a Content Creator!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Content Creator", 
                CanBeLost = true
            }, 
            {
                Key = "Dragon Lorekeeper", 
                Name = "Contribute to the Dragonpedia dragon entries!", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 0, 
                Title = "Dragon Lorekeeper"
            }
        }
    }
};