local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local v3 = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Constants");
local v6 = l_Sonar_0(v4.Get("Bundles"));
local v7 = l_Sonar_0(v4.Get("Items"));
local l_Potions_0 = v7.Potions;
local v9 = {};
local v10 = {};
local v11 = {};
for v12, v13 in l_Potions_0 do
    if not v13.NoDataValue then
        table.insert(v9, {
            Item = v12, 
            Amount = 1
        });
        if v13.Element then
            table.insert(v10, {
                Item = v12, 
                Amount = 1
            });
        end;
        if v13.ColorPreset then
            table.insert(v11, v12);
        end;
    end;
end;
local v14 = {};
local v15 = {};
local v16 = {};
local v17 = {};
for v18, v19 in v7.Cosmetics do
    if v19.CosmeticValueName == "Backpack" then
        table.insert(v14, v18);
        if v19.Buy then
            table.insert(v15, {
                Item = v18
            });
        end;
    else
        table.insert(v16, v18);
        if v19.Buy then
            table.insert(v17, {
                Item = v18
            });
        end;
    end;
end;
local function _(v20) --[[ Line: 54 ]] --[[ Name: getBundleDisplayName ]]
    -- upvalues: v6 (copy), v3 (copy)
    local v21 = v6[v20];
    return (string.gsub(v3.GetDisplayName(v20, v21), "Bundle", "Pack"));
end;
return {
    Premium = {
        LayoutOrder = 3, 
        Achievements = {
            {
                Key = "SplicerBundle", 
                Name = function(v23) --[[ Line: 66 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_0 = string.format;
                    local v25 = "Purchase %s";
                    local l_Bundle_0 = v23.Bundle;
                    local v27 = v6[l_Bundle_0];
                    return l_format_0(v25, (string.gsub(v3.GetDisplayName(l_Bundle_0, v27), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "SplicerBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Dragon Splicer"
            }, 
            {
                Key = "CustomiserBundle", 
                Name = function(v28) --[[ Line: 77 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_1 = string.format;
                    local v30 = "Purchase %s";
                    local l_Bundle_1 = v28.Bundle;
                    local v32 = v6[l_Bundle_1];
                    return l_format_1(v30, (string.gsub(v3.GetDisplayName(l_Bundle_1, v32), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "CustomiserBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Dragon Customiser"
            }, 
            {
                Key = "PuristBundle", 
                Name = function(v33) --[[ Line: 88 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_2 = string.format;
                    local v35 = "Purchase %s";
                    local l_Bundle_2 = v33.Bundle;
                    local v37 = v6[l_Bundle_2];
                    return l_format_2(v35, (string.gsub(v3.GetDisplayName(l_Bundle_2, v37), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "PuristBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Dragon Purist"
            }, 
            {
                Key = "WarriorBundle", 
                Name = function(v38) --[[ Line: 99 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_3 = string.format;
                    local v40 = "Purchase %s";
                    local l_Bundle_3 = v38.Bundle;
                    local v42 = v6[l_Bundle_3];
                    return l_format_3(v40, (string.gsub(v3.GetDisplayName(l_Bundle_3, v42), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "WarriorBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Warrior"
            }, 
            {
                Key = "DruidBundle", 
                Name = function(v43) --[[ Line: 110 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_4 = string.format;
                    local v45 = "Purchase %s";
                    local l_Bundle_4 = v43.Bundle;
                    local v47 = v6[l_Bundle_4];
                    return l_format_4(v45, (string.gsub(v3.GetDisplayName(l_Bundle_4, v47), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "DruidBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Druid"
            }, 
            {
                Key = "RoyaltyBundle", 
                Name = function(v48) --[[ Line: 121 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_5 = string.format;
                    local v50 = "Purchase %s";
                    local l_Bundle_5 = v48.Bundle;
                    local v52 = v6[l_Bundle_5];
                    return l_format_5(v50, (string.gsub(v3.GetDisplayName(l_Bundle_5, v52), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "RoyaltyBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Royalty"
            }, 
            {
                Key = "VIP", 
                Name = "Purchase the VIP Gamepass", 
                Requirement = "OwnGamepass", 
                Bundle = "VIP", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "VIP"
            }, 
            {
                Key = "BeginnerBundle", 
                Name = function(v53) --[[ Line: 141 ]] --[[ Name: Name ]]
                    -- upvalues: v6 (copy), v3 (copy)
                    local l_format_6 = string.format;
                    local v55 = "Purchase %s";
                    local l_Bundle_6 = v53.Bundle;
                    local v57 = v6[l_Bundle_6];
                    return l_format_6(v55, (string.gsub(v3.GetDisplayName(l_Bundle_6, v57), "Bundle", "Pack")));
                end, 
                Requirement = "OwnTitle", 
                Bundle = "BeginnerBundle", 
                RequirementAmount = 1, 
                AchievementPoints = 5, 
                Title = "Beginner Adventurer"
            }
        }
    }, 
    Items = {
        LayoutOrder = 1, 
        Achievements = {
            {
                Key = "Own10UniquePotions", 
                Name = "Own 10 unique Potions", 
                Requirement = "OwnItems", 
                RequiredItems = v9, 
                RequirementAmount = 10, 
                AchievementPoints = 5
            }, 
            {
                Key = "Own50UniquePotions", 
                Name = "Own 50 unique Potions", 
                Requirement = "OwnItems", 
                RequiredItems = v9, 
                RequirementAmount = 50, 
                AchievementPoints = 10
            }, 
            {
                Key = "Own100UniquePotions", 
                Name = "Own 100 unique Potions", 
                Requirement = "OwnItems", 
                RequiredItems = v9, 
                RequirementAmount = 100, 
                AchievementPoints = 15
            }, 
            {
                Key = "Own25UniqueElementPotions", 
                Name = "Own 25 Unique Element Potions", 
                Requirement = "OwnItems", 
                RequiredItems = v10, 
                RequirementAmount = 25, 
                AchievementPoints = 20
            }, 
            {
                Key = "OwnLegendaryColorPotion", 
                Name = "Own a Legendary Color Potion", 
                Requirement = "OwnItems", 
                RequiredItems = {
                    {
                        Item = "LegendaryColorPotion", 
                        Amount = 1
                    }
                }, 
                AchievementPoints = 15
            }, 
            {
                Key = "OwnLegendaryPupilPotion", 
                Name = "Own a Legendary Pupil Potion", 
                Requirement = "OwnItems", 
                RequiredItems = {
                    {
                        Item = "LegendaryPupilPotion", 
                        Amount = 1
                    }
                }, 
                AchievementPoints = 15
            }, 
            {
                Key = "Own15FishingRods", 
                Name = "Own 15 unique Fishing Rods", 
                Requirement = "OwnTotalOfItems", 
                RequiredItems = v16, 
                RequirementAmount = 15, 
                AchievementPoints = 25
            }, 
            {
                Key = "OwnEveryWorldShopFishingRod", 
                Name = "Own every World Shop Fishing Rod", 
                Requirement = "OwnItems", 
                RequiredItems = v17, 
                AchievementPoints = 10
            }, 
            {
                Key = "Own25Backpacks", 
                Name = "Own 25 unique Backpacks", 
                Requirement = "OwnTotalOfItems", 
                RequiredItems = v14, 
                RequirementAmount = 25, 
                AchievementPoints = 25
            }, 
            {
                Key = "OwnEveryWorldShopBackpack", 
                Name = "Own every World Shop Backpack", 
                Requirement = "OwnItems", 
                RequiredItems = v15, 
                AchievementPoints = 10
            }
        }
    }, 
    Season = {
        LayoutOrder = 2, 
        Achievements = {
            {
                Key = "FinishSeasonT1", 
                Name = "Finish 1 Dragon Season", 
                Requirement = "FinishedSeasons", 
                Stat = true, 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "FinishSeasonT2", 
                Name = "Finish 3 Dragon Seasons", 
                Requirement = "FinishedSeasons", 
                Stat = true, 
                RequirementAmount = 3, 
                AchievementPoints = 15
            }, 
            {
                Key = "FinishSeasonT3", 
                Name = "Finish 6 Dragon Seasons", 
                Requirement = "FinishedSeasons", 
                Stat = true, 
                RequirementAmount = 6, 
                AchievementPoints = 25
            }, 
            {
                Key = "FinishSeasonT4", 
                Name = "Finish 10 Dragon Seasons", 
                Requirement = "FinishedSeasons", 
                Stat = true, 
                RequirementAmount = 10, 
                AchievementPoints = 50
            }
        }
    }, 
    Special = {
        LayoutOrder = 4, 
        Achievements = {
            {
                Key = "MeetDeveloper", 
                Name = "Meet a Developer of Dragon Adventures!", 
                Requirement = "MeetDeveloper", 
                RequirementAmount = 1, 
                AchievementPoints = 5
            }, 
            {
                Key = "Own1000PresetPotions", 
                Name = "Own 1000 Preset Potions", 
                Requirement = "OwnTotalOfItems", 
                RequiredItems = v11, 
                RequirementAmount = 1000, 
                AchievementPoints = 40
            }, 
            {
                Key = "OwnAllElementPotions", 
                Name = "Own 1 of every Element Potion", 
                Requirement = "OwnItems", 
                RequiredItems = v10, 
                AchievementPoints = 50, 
                Title = "Elemental"
            }
        }
    }
};