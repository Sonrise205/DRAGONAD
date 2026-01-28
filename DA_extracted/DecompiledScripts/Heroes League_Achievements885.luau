local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("WorldService");
local _ = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("DynamicNPCService");
local v5 = l_Sonar_0("DisplayUtils");
local _ = l_Sonar_0("Constants");
local v7 = {};
local v8 = {};
for v9, v10 in v4.GetAll() do
    if v10.HeroesLeague then
        table.insert(v8, v9);
    end;
end;
table.sort(v8, function(v11, v12) --[[ Line: 21 ]]
    return #v11 < #v12;
end);
for v13, v14 in v8 do
    local v15 = v4.GetByName(v14);
    if not v15.Hidden then
        local v16 = v5.GetDisplayName(v14, v15);
        local v17 = {};
        for v18, v19 in v4.IndexedStandings do
            if v4.Standings[v19] ~= 0 then
                table.insert(v17, {
                    Key = v14 .. "_Bond" .. v18, 
                    Name = string.format("Reach %s standing with %s", v19, v16), 
                    Requirement = "DynamicNPCBonding_" .. v14, 
                    RequirementAmount = v4.Standings[v19], 
                    AchievementPoints = 10 * (v18 - 1), 
                    GetProgressValue = function(v20) --[[ Line: 39 ]] --[[ Name: GetProgressValue ]]
                        -- upvalues: v14 (copy)
                        return v20.PlayerWrapper.PlayerData.DynamicNPCs[v14].Bond;
                    end, 
                    DisplayPercentage = true
                });
            end;
        end;
        table.insert(v17, {
            Key = v14 .. "_CollectTreasureEgg1", 
            Name = function(v21) --[[ Line: 49 ]] --[[ Name: Name ]]
                -- upvalues: v15 (copy)
                return string.format("Use and follow %s %s", v21.RequirementAmount, v15.TreasureMapDisplayName);
            end, 
            Requirement = "HarvestEgg_" .. v15.TreasureMapEgg, 
            Stat = true, 
            RequirementAmount = 10, 
            AchievementPoints = 10, 
            GetProgressValue = nil
        });
        table.insert(v17, {
            Key = v14 .. "_CollectTreasureEgg2", 
            Name = function(v22) --[[ Line: 58 ]] --[[ Name: Name ]]
                -- upvalues: v15 (copy)
                return string.format("Use and follow %s %s", v22.RequirementAmount, v15.TreasureMapDisplayName);
            end, 
            Requirement = "HarvestEgg_" .. v15.TreasureMapEgg, 
            Stat = true, 
            RequirementAmount = 25, 
            AchievementPoints = 25, 
            GetProgressValue = nil
        });
        table.insert(v17, {
            Key = v14 .. "_CollectTreasureEgg3", 
            Name = function(v23) --[[ Line: 67 ]] --[[ Name: Name ]]
                -- upvalues: v15 (copy)
                return string.format("Use and follow %s %s", v23.RequirementAmount, v15.TreasureMapDisplayName);
            end, 
            Requirement = "HarvestEgg_" .. v15.TreasureMapEgg, 
            Stat = true, 
            RequirementAmount = 50, 
            AchievementPoints = 50, 
            GetProgressValue = nil
        });
        v7[v14] = {
            LayoutOrder = v13, 
            Achievements = v17
        };
    end;
end;
return v7;