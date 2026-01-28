local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("StorageUtils");
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LegacyUtils");
local v5 = game:GetService("RunService"):IsServer();
local v6 = l_Sonar_0(script:WaitForChild("GemPresets"));
local v7 = {
    Seasons = {
        [1] = {
            LegacyRewards = true, 
            RequiredPoints = {
                100, 
                250, 
                500, 
                1000, 
                1500
            }, 
            Rewards = {
                [1] = {
                    [1] = "HelmOfChampions", 
                    [2] = {
                        Name = "BattlePotion", 
                        Amount = 3
                    }, 
                    [3] = {
                        Name = "MutationPotion", 
                        Amount = 5
                    }, 
                    [4] = {
                        Name = "LegendaryPupilPotion", 
                        Amount = 2
                    }, 
                    [5] = "Moixaura"
                }, 
                [2] = {
                    [1] = {
                        Name = "CommonToken", 
                        Amount = 15
                    }, 
                    [2] = "HelmOfChampions", 
                    [3] = {
                        Name = "BattlePotion", 
                        Amount = 2
                    }, 
                    [4] = {
                        Name = "MutationPotion", 
                        Amount = 3
                    }, 
                    [5] = "LegendaryPupilPotion"
                }, 
                [3] = {
                    [1] = {
                        Name = "Coins", 
                        Amount = 40000
                    }, 
                    [2] = {
                        Name = "CommonToken", 
                        Amount = 10
                    }, 
                    [3] = "HelmOfChampions", 
                    [4] = "BattlePotion", 
                    [5] = {
                        Name = "MutationPotion", 
                        Amount = 2
                    }
                }
            }
        }, 
        [2] = {
            RequiredPoints = {
                30, 
                75, 
                150, 
                250, 
                350, 
                500, 
                600, 
                700, 
                800, 
                900, 
                1000, 
                1100, 
                1200, 
                1300, 
                1500, 
                1700, 
                1900, 
                2100, 
                2300, 
                2500
            }, 
            Rewards = v6
        }, 
        [3] = {
            RequiredPoints = {
                50, 
                100, 
                150, 
                200, 
                350, 
                500, 
                650, 
                800, 
                1000, 
                1100, 
                1200, 
                1300, 
                1400, 
                1600, 
                1800, 
                2000, 
                2200, 
                2400, 
                2700, 
                3000
            }, 
            Rewards = v6
        }, 
        [4] = {
            RequiredPoints = {
                50, 
                70, 
                90, 
                115, 
                150, 
                200, 
                260, 
                345, 
                455, 
                600, 
                965, 
                1330, 
                1695, 
                2060, 
                2425, 
                2790, 
                3155, 
                3520, 
                3885, 
                4250
            }, 
            Rewards = v6
        }, 
        [5] = {
            RequiredPoints = {
                50, 
                70, 
                90, 
                115, 
                150, 
                200, 
                260, 
                345, 
                455, 
                600, 
                965, 
                1330, 
                1695, 
                2060, 
                2425, 
                2790, 
                3155, 
                3520, 
                3885, 
                4250
            }, 
            Rewards = v6
        }, 
        [6] = {
            RequiredPoints = {
                50, 
                70, 
                90, 
                115, 
                150, 
                200, 
                260, 
                345, 
                455, 
                600, 
                900, 
                1200, 
                1400, 
                1700, 
                1800, 
                1900, 
                2000, 
                2250, 
                2500, 
                2750
            }, 
            Rewards = v6
        }, 
        [7] = {
            RequiredPoints = {
                50, 
                70, 
                90, 
                115, 
                150, 
                200, 
                260, 
                345, 
                455, 
                600, 
                900, 
                1200, 
                1400, 
                1700, 
                1800, 
                1900, 
                2000, 
                2250, 
                2500, 
                2750
            }, 
            Rewards = v6
        }
    }
};
for v8, v9 in pairs(v7.Seasons) do
    v9.Id = v8;
    v9.RankFolder = script.PreviousRanks:FindFirstChild((tostring(v8)));
    for v10, v11 in pairs(v9.Rewards) do
        for v12, v13 in pairs(v11) do
            if type(v13) == "string" then
                local v14 = v3.GetObjectFromName(v13);
                if not v3.VerifyItem(v14) then
                    v11[v12] = nil;
                    warn("Item removed from Guild Rewards", v13, v10);
                end;
            else
                local v15 = v3.GetObjectNameFromData(v13);
                local v16 = v3.GetObjectFromName(v15);
                if not v3.VerifyItem(v16) then
                    v13[v12] = nil;
                    warn("Item removed from Guild Rewards", v15, v10);
                elseif type(v13) == "table" then
                    v13.Rarity = v3.GetObjectRarity(v13, v16);
                end;
            end;
        end;
    end;
end;
local v17 = #v7.Seasons;
local v18 = v7.Seasons[v17];
v7.CurrentRewards = v18.Rewards;
v7.RequiredPoints = v18.RequiredPoints;
if v5 then

end;
return v7;