local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local v3 = l_Sonar_0("DragonService");
local _ = l_Sonar_0("Constants");
return {
    All = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "Ultimate Dragon Adventurer", 
                Name = "Own 100 Dragon species, with all 5 Mutations unlocked", 
                Requirement = "MutatedDragons", 
                Stat = true, 
                RequirementAmount = 100, 
                AchievementPoints = 100, 
                Title = "Ultimate Dragon Adventurer", 
                CanBeLost = true
            }, 
            {
                Key = "Supreme Dragon Adventurer", 
                Name = "Own every Dragon species in Dragon Adventures, with all 5 Mutations unlocked", 
                Requirement = "MutatedDragons", 
                Stat = true, 
                GetRequirementAmount = function(_) --[[ Line: 31 ]] --[[ Name: GetRequirementAmount ]]
                    -- upvalues: v3 (copy)
                    return v3.TotalDragonpediaEntries;
                end, 
                AchievementPoints = 200, 
                Title = "Supreme Dragon Adventurer", 
                CanBeLost = true
            }, 
            {
                Key = "Shadow Lord", 
                Name = "Finish in the top 10 donators at the Shadow Altar", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 100, 
                Title = "Shadow Lord"
            }, 
            {
                Key = "Super Champion", 
                Name = "Place Number 1 in a Major Dragon Adventures Event", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 100, 
                Title = "Super Champion"
            }, 
            {
                Key = "OwnRelicDragon", 
                Name = "Own a Relic Dragon", 
                Requirement = "OwnDragonOfRarity", 
                Rarity = "Relic", 
                RequirementAmount = 1, 
                AchievementPoints = 50
            }, 
            {
                Key = "OwnLegendaryDragon", 
                Name = "Own a Legendary Dragon", 
                Requirement = "OwnDragonOfRarity", 
                Rarity = "Legendary", 
                RequirementAmount = 1, 
                AchievementPoints = 35
            }
        }
    }
};