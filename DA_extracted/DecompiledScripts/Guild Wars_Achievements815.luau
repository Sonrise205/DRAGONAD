local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("Constants");
local v5 = {
    Royal = {
        "Royal Noble", 
        "Royal Lord", 
        "Royal Hero", 
        "Royal Legend"
    }, 
    Iron = {
        "Iron Warrior", 
        "Iron Beserker", 
        "Iron Captain", 
        "Iron Tyrant"
    }, 
    Mystic = {
        "Mystic Druid", 
        "Mystic Mage", 
        "Mystic Grandmaster", 
        "Mystic Dragonmaster"
    }
};
local v6 = {
    "MoixauraEgg", 
    "ConstelloEgg", 
    "GuilmorosEgg", 
    "UheailesEgg", 
    "XellatruceEgg", 
    "EryndiornEgg", 
    "TerruakEgg", 
    "GuildWarsEgg"
};
local v7 = {
    {
        Item = "MoixauraEgg", 
        Amount = 1
    }, 
    {
        Item = "ConstelloEgg", 
        Amount = 1
    }, 
    {
        Item = "GuilmorosEgg", 
        Amount = 1
    }
};
local v9 = {
    ["Royal Guild"] = {
        LayoutOrder = 1, 
        Achievements = {}
    }, 
    ["Iron Guild"] = {
        LayoutOrder = 2, 
        Achievements = {}
    }, 
    ["Mystic Guild"] = {
        LayoutOrder = 3, 
        Achievements = {}
    }, 
    Gems = {
        LayoutOrder = 4, 
        Achievements = {
            {
                Key = "GuildGemsT1", 
                Name = function(v8) --[[ Line: 55 ]] --[[ Name: Name ]]
                    return string.format("Own %s Guild Gems", v8.RequirementAmount);
                end, 
                Requirement = "GuildGemsAcquired", 
                Stat = true, 
                RequirementAmount = 250, 
                AchievementPoints = 20
            }, 
            {
                Key = "Own5GuildWarsEggs", 
                Name = "Own 5 Guild Wars Eggs", 
                Requirement = "OwnTotalOfItems", 
                RequiredItems = v6, 
                RequirementAmount = 5, 
                AchievementPoints = 30
            }, 
            {
                Key = "OwnGuildWarsEggs1", 
                Name = "Own a Moixaura, Constello & Guilmoros Egg", 
                Requirement = "OwnItems", 
                RequiredItems = v7, 
                AchievementPoints = 30
            }
        }
    }
};
for v10, v11 in v9 do
    if v10 ~= "Gems" then
        local v12 = string.split(v10, " ")[1];
        for _, v21 in ipairs({
            {
                Key = v12 .. " Member", 
                Name = "Become a member", 
                Requirement = "OwnTitle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                CanBeLost = true, 
                Title = string.format("%s Member", v12), 
                EquipTitleOnRecieve = true
            }, 
            {
                Key = v12 .. "_StandardBackpack", 
                Name = string.format("Own the %s Guild Standard Backpack", v12), 
                Requirement = "OwnItems", 
                RequiredItems = {
                    {
                        Item = v12 .. "GuildStandard"
                    }
                }, 
                AchievementPoints = 30
            }, 
            {
                Key = v10 .. "_EarnPointsT1", 
                Name = function(v13) --[[ Line: 103 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v13.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 500, 
                AchievementPoints = 10
            }, 
            {
                Key = v10 .. "_EarnPointsT2", 
                Name = function(v14) --[[ Line: 113 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v14.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 1000, 
                AchievementPoints = 20, 
                Title = v5[v12][1]
            }, 
            {
                Key = v10 .. "_EarnPointsT3", 
                Name = function(v15) --[[ Line: 124 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v15.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 3000, 
                AchievementPoints = 30, 
                Title = v5[v12][2]
            }, 
            {
                Key = v10 .. "_EarnPointsT4", 
                Name = function(v16) --[[ Line: 135 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v16.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 5000, 
                AchievementPoints = 40
            }, 
            {
                Key = v10 .. "_EarnPointsT5", 
                Name = function(v17) --[[ Line: 145 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v17.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 10000, 
                AchievementPoints = 50, 
                Title = v5[v12][3]
            }, 
            {
                Key = v10 .. "_EarnPointsT6", 
                Name = function(v18) --[[ Line: 156 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v18.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 25000, 
                AchievementPoints = 60
            }, 
            {
                Key = v10 .. "_EarnPointsT7", 
                Name = function(v19) --[[ Line: 166 ]] --[[ Name: Name ]]
                    -- upvalues: v12 (copy)
                    return string.format("Earn %s points for the %s Guild", v19.RequirementAmount, v12);
                end, 
                Requirement = string.format("%sPointsEarned", v12), 
                Stat = true, 
                RequirementAmount = 50000, 
                AchievementPoints = 70, 
                Title = v5[v12][4]
            }
        }) do
            table.insert(v11.Achievements, v21);
        end;
    end;
end;
return v9;