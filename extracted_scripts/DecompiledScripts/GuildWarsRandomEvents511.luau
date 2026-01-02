local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = l_RunService_0:IsServer();
local v4 = l_RunService_0:IsStudio();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = v3 and l_Sonar_0("ChatService");
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("GameUtils");
local v9 = not v3 and l_Sonar_0("ItemStreamFrame");
local v10 = l_Sonar_0("MathUtils");
local v11 = v3 and l_Sonar_0("MemoryStoreClass");
local v12 = v3 and l_Sonar_0("MessagingService");
local v13 = not v3 and l_Sonar_0("NotificationsClient");
local v14 = l_Sonar_0("PlayerWrapper");
local v15 = l_Sonar_0("Signal");
local v16 = l_Sonar_0("StorageUtils");
local v17 = l_Sonar_0("TimeSeedClass");
local v18 = l_Sonar_0("TimeUtils");
local v19 = l_Sonar_0("WeightedProbability");
local v20 = l_Sonar_0("WorldService");
local v21 = nil;
local v22 = l_Sonar_0("Constants");
local v23 = v8.IsLiveTestGame() and false;
local v24 = not v4 and v22.IsLiveTestGame and "/test" or "/live";
local v25 = l_Sonar_0(v16.Get("Worlds"));
local v26 = v20.GetWorldName();
local v27 = l_Sonar_0(v16.Get("Dragons"));
local l_Fishing_0 = l_Sonar_0(v16.Get("Nodes")).Fishing;
local l_Cycles_0 = v18.Cycles;
local v30 = {
    "Grassland", 
    "Jungle", 
    "Volcano", 
    "Tundra", 
    "Ocean", 
    "Desert", 
    "Fantasy", 
    "Toxic", 
    "Prehistoric"
};
local v69 = {
    ["Fishing Expedition"] = {
        ScorePerGem = 40, 
        GemScorePerItem = 1, 
        TaskNames = {
            "CatchFish"
        }, 
        Image = "rbxassetid://7122268795", 
        TipText = function(v31) --[[ Line: 57 ]] --[[ Name: TipText ]]
            -- upvalues: v25 (copy), v7 (copy)
            local v32 = v25[v31];
            local v33 = v32 and v7.GetDisplayName(v32.Name, v32) or v31;
            return string.format("Catch wild fish in %s world to score points for your guild!", v33);
        end, 
        TrackedScores = function(v34) --[[ Line: 62 ]] --[[ Name: TrackedScores ]]
            -- upvalues: v25 (copy), l_Fishing_0 (copy), v8 (copy)
            local _ = v25[v34];
            local v36 = {
                Potions = {
                    Score = 98, 
                    Image = "rbxthumb://type=Asset&id=12107430039&w=150&h=150"
                }
            };
            local v37 = l_Fishing_0.Drops[v34];
            if v37 then
                for _, v39 in ipairs(v37) do
                    local v40 = v8.GetObjectFromName(v39);
                    v36[v39] = {
                        Score = 100 - v40.Rarity.Fishing.DropChance, 
                        Image = v40.Image
                    };
                end;
                return v36;
            else
                warn("GuildWarsRandomEvents Unable to get FishingNode for", v34);
                return v36;
            end;
        end
    }, 
    ["Fill The Ranks"] = {
        ScorePerGem = 10, 
        GemScorePerItem = 1, 
        CompleteFromAnyWorld = true, 
        TaskNames = {
            "HatchEgg"
        }, 
        Image = "rbxassetid://7122231387", 
        TipText = function(v41) --[[ Line: 97 ]] --[[ Name: TipText ]]
            -- upvalues: v25 (copy), v7 (copy), v8 (copy)
            local v42 = v25[v41];
            local v43 = v42 and v7.GetDisplayName(v42.Name, v42) or v41;
            local v44 = v42 and v42.WorldEggName;
            local v45 = v44 and v8.GetItemFromName(v44);
            if v45 then
                v44 = v7.GetDisplayName(v45.Name, v45);
            end;
            return string.format("Hatch dragons from %s to score points for your guild!", v44 and v44 .. "s" or v43 .. " Eggs");
        end, 
        TrackedScores = function(v46) --[[ Line: 110 ]] --[[ Name: TrackedScores ]]
            -- upvalues: v25 (copy), v8 (copy), v22 (copy), v27 (copy)
            local v47 = v25[v46];
            local v48 = v8.GetObjectFromName(v47.WorldEggName);
            local v49 = {};
            local v50 = 0;
            for _, v52 in pairs(v48.Dragons) do
                v50 = v50 + v52.P;
            end;
            for v53, v54 in pairs(v48.Dragons) do
                v49[v53] = {
                    Score = v54.P > 0 and v50 / v54.P or 0, 
                    Image = string.format(v22.AssetString, v27[v53].Image)
                };
            end;
            return v49;
        end
    }, 
    ["Monster Hunting"] = {
        ScorePerGem = 100, 
        TaskNames = {
            "KillMobs", 
            "KillBoss"
        }, 
        Image = "rbxassetid://7921565194", 
        TipText = function(v55) --[[ Line: 139 ]] --[[ Name: TipText ]]
            -- upvalues: v25 (copy), v7 (copy)
            local v56 = v25[v55];
            local v57 = v56 and v7.GetDisplayName(v56.Name, v56) or v55;
            return string.format("Defeat mobs and bosses in %s world to score points for your guild!", v57);
        end, 
        TrackedScores = function(v58) --[[ Line: 144 ]] --[[ Name: TrackedScores ]]
            -- upvalues: v25 (copy)
            local _ = v25[v58];
            return {
                Mob = {
                    Score = 1, 
                    Image = "rbxassetid://17194063295"
                }, 
                Boss = {
                    Score = 50, 
                    Image = "rbxassetid://17175099545"
                }
            };
        end, 
        EligibleWorlds = {
            "Grassland", 
            "Jungle", 
            "Volcano", 
            "Tundra", 
            "Ocean", 
            "Fantasy", 
            "Toxic", 
            "Prehistoric", 
            "Shinrin"
        }
    }, 
    ["Coin Grab"] = {
        ScorePerGem = 50, 
        TaskNames = {
            "CoinGrab"
        }, 
        Image = "rbxassetid://17194187677", 
        TipText = function() --[[ Line: 168 ]] --[[ Name: TipText ]]
            return "Collect spawned Guild Tokens in all worlds to earn points for your guild!";
        end, 
        TrackedScores = function(_) --[[ Line: 171 ]] --[[ Name: TrackedScores ]]
            return {
                GuildCoin = {
                    Score = 1, 
                    Image = "rbxassetid://17194187677"
                }
            };
        end, 
        AnyWorld = true
    }, 
    ["Egg Hunting"] = {
        ScorePerGem = 10, 
        TaskNames = {
            "HarvestEgg"
        }, 
        Image = "rbxassetid://7122285048", 
        TipText = function(v61) --[[ Line: 189 ]] --[[ Name: TipText ]]
            -- upvalues: v25 (copy), v7 (copy)
            local v62 = v25[v61];
            local v63 = v62 and v7.GetDisplayName(v62.Name, v62) or v61;
            return string.format("Hunt down dragon eggs in %s world to score points for your guild!", v63);
        end, 
        TrackedScores = function(v64) --[[ Line: 194 ]] --[[ Name: TrackedScores ]]
            -- upvalues: v25 (copy), v8 (copy)
            local v65 = v25[v64];
            local v66 = v8.GetObjectFromName(v65.WorldEggName);
            return {
                [v66.Name] = {
                    Score = 1, 
                    Image = v66.Image
                }
            };
        end
    }, 
    ["Loot Pursuit"] = {
        ScorePerGem = 100, 
        GemScorePerItem = 5, 
        TaskNames = {
            "TreasureChest"
        }, 
        Image = "rbxassetid://17194313772", 
        TipText = function() --[[ Line: 216 ]] --[[ Name: TipText ]]
            return "Loot treasure chests in all worlds to score points for your guild!";
        end, 
        TrackedScores = function(v67) --[[ Line: 219 ]] --[[ Name: TrackedScores ]]
            -- upvalues: v25 (copy), v22 (copy)
            local _ = v25[v67];
            return {
                BronzeChest = {
                    Score = 33, 
                    Image = string.format(v22.AssetString, 17194159498)
                }, 
                SilverChest = {
                    Score = 69, 
                    Image = string.format(v22.AssetString, 17194152831)
                }, 
                GoldChest = {
                    Score = 98, 
                    Image = string.format(v22.AssetString, 17194156019)
                }
            };
        end, 
        AnyWorld = true
    }
};
local v70 = v23 and l_Cycles_0.Hour / 2 or l_Cycles_0.Day;
local v71 = v23 and 600 or l_Cycles_0.Day;
local _ = l_Cycles_0.Minute * 5;
local v73 = {
    [1] = 3000000, 
    [2] = 2000000, 
    [3] = 1000000
};
local v74 = {
    [1] = 1, 
    [2] = 1
};
local v75 = {
    {
        Gems = {
            Min = 1, 
            Max = 2
        }, 
        NumberOfRewards = {
            Min = 1, 
            Max = 1
        }, 
        Items = {
            {
                P = 1, 
                Item = "MutationPotion", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet1", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet2", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "Coins", 
                Amount = 5000
            }, 
            {
                P = 1, 
                Item = "AlchemyElixir", 
                Amount = 10
            }
        }
    }, 
    {
        Gems = {
            Min = 3, 
            Max = 4
        }, 
        NumberOfRewards = {
            Min = 2, 
            Max = 2
        }, 
        Items = {
            {
                P = 1, 
                Item = "MutationPotion", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet1", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet2", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "Coins", 
                Amount = 7500
            }, 
            {
                P = 1, 
                Item = "AlchemyElixir", 
                Amount = 20
            }
        }
    }, 
    {
        Gems = {
            Min = 5, 
            Max = 5
        }, 
        NumberOfRewards = {
            Min = 3, 
            Max = 3
        }, 
        Items = {
            {
                P = 1, 
                Item = "MutationPotion", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet1", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "SeasonPotionSet2", 
                Amount = 1
            }, 
            {
                P = 1, 
                Item = "Coins", 
                Amount = 10000
            }, 
            {
                P = 1, 
                Item = "AlchemyElixir", 
                Amount = 30
            }
        }
    }
};
local v76 = {
    [1] = {
        "Fishing Expedition", 
        "Fill The Ranks", 
        "Loot Pursuit"
    }, 
    [2] = {
        "Coin Grab", 
        "Monster Hunting", 
        "Egg Hunting"
    }
};
for _, v78 in ipairs(v75) do
    v78.WeightedItemTable = v19.getWeightedItems(v78.Items);
end;
if v3 then
    task.spawn(v12.Subscribe, "GuildWarsBrawlsFinished", function() --[[ Line: 315 ]] --[[ Name: GotBrawlFinishedMessage ]]
        -- upvalues: v0 (copy)
        v0.GotBrawlFinishedMessage = true;
        task.wait(300);
        v0.GotBrawlFinishedMessage = false;
    end);
end;
v0.Initialized = false;
local v79 = false;
local v80 = {};
local v81 = v15.new();
v0.ActiveEventsChanged = v15.new();
v0.ActiveEventsIntermissionEnded = v15.new();
local l_GuildWarsRandomEventsData_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("GuildWarsRandomEventsData");
local _ = {};
local v84 = false;
local v85 = {};
local v86 = false;
local v87 = {};
local v88 = {};
local function _(v89, v90) --[[ Line: 343 ]] --[[ Name: getEventId ]]
    return v89 .. "_" .. v90;
end;
v0.ShouldOverrideScores = function(v92, v93) --[[ Line: 347 ]] --[[ Name: ShouldOverrideScores ]]
    -- upvalues: v80 (ref)
    local v94 = v80[v93];
    if not v94 then
        return;
    else
        local v95 = v92.PlayerData.Guild.RandomEvents["Event" .. v93];
        if v95.LastEventId.Value == v94.EventId then
            return;
        elseif v95.LastEventId.Value == "" then
            return;
        else
            local v96 = tonumber(string.split(v95.LastEventId.Value, "_")[1]);
            local v97 = v94.Seed < v96;
            if v96 < v94.Seed and v95.EarnedGems.Value <= 0 then
                v97 = true;
            end;
            return v97;
        end;
    end;
end;
local function v108(v98, v99, v100) --[[ Line: 373 ]] --[[ Name: increaseEarnedScore ]]
    -- upvalues: v80 (ref), v0 (copy), v69 (copy)
    local v101 = v80[v99];
    if not v101 then
        return;
    else
        local v102 = v98.PlayerData.Guild.RandomEvents["Event" .. v99];
        if v102.LastEventId.Value ~= v101.EventId and v102.LastEventId.Value ~= "" then
            if v0.ShouldOverrideScores(v98, v99) then
                v102.LastEventId.Value = "";
                v102.EarnedScore.Value = 0;
            else
                return;
            end;
        end;
        if not (v102.EarnedGems.Value < 5) then
            return;
        else
            v102.LastEventId.Value = v101.EventId;
            local v103 = v69[v101.Event];
            local v104 = v103.TrackedScores(v101.World);
            local v105 = (v103.GemScorePerItem or v104[v100.ScoreItem] and v104[v100.ScoreItem].Score or 1) * v100.Amount;
            local l_EarnedScore_0 = v102.EarnedScore;
            l_EarnedScore_0.Value = l_EarnedScore_0.Value + v105;
            while true do
                l_EarnedScore_0 = v103.ScorePerGem;
                if v102.EarnedScore.Value >= l_EarnedScore_0 then
                    v102.EarnedGems.Value = math.clamp(v102.EarnedGems.Value + 1, 0, 5);
                    local l_EarnedScore_1 = v102.EarnedScore;
                    l_EarnedScore_1.Value = l_EarnedScore_1.Value - l_EarnedScore_0;
                else
                    break;
                end;
            end;
            return;
        end;
    end;
end;
local function _(v109, v110) --[[ Line: 416 ]] --[[ Name: setEventSyncingState ]]
    v109.Syncing = v110;
    v109.EventFolder:SetAttribute("SYNCING", v110);
end;
local function v118(v112, v113) --[[ Line: 422 ]] --[[ Name: createTrackedScores ]]
    for _, v115 in ipairs(v112:GetChildren()) do
        for v116 in pairs(v113) do
            local l_IntValue_0 = Instance.new("IntValue");
            l_IntValue_0.Name = v116;
            l_IntValue_0.Parent = v115;
        end;
    end;
end;
local _ = function(v119) --[[ Line: 433 ]] --[[ Name: destroyMemoryStore ]]
    -- upvalues: v3 (copy), v85 (copy), v80 (ref)
    if not v3 then
        return;
    elseif not v85[v119] then
        return;
    else
        local _ = v80[v119];
        v85[v119]:Destroy();
        v85[v119] = nil;
        return;
    end;
end;
local function v128(v122, v123) --[[ Line: 446 ]] --[[ Name: updateValue ]]
    -- upvalues: v80 (ref)
    local v124 = v80[v122];
    local v125 = string.split(v123.key, "_");
    local l_FirstChild_0 = v124.EventFolder.Scores:FindFirstChild(v125[1]);
    if not l_FirstChild_0 then
        warn("GuildWarsRandomEvents unable to update", v123.key);
        return;
    elseif v125[2] == "Score" then
        l_FirstChild_0.Value = v123.value;
        return;
    else
        local l_l_FirstChild_0_FirstChild_0 = l_FirstChild_0:FindFirstChild(v125[2]);
        if not l_l_FirstChild_0_FirstChild_0 then
            warn("GuildWarsRandomEvents unable to update", v123.key);
            return;
        else
            l_l_FirstChild_0_FirstChild_0.Value = v123.value;
            return;
        end;
    end;
end;
local function v148(v129) --[[ Line: 469 ]] --[[ Name: updateActiveEvent ]]
    -- upvalues: v21 (ref), v80 (ref), v85 (copy), v128 (copy)
    if v21.HasEnded() then
        return;
    else
        local v130 = v80[v129];
        local v131 = v85[v129];
        if not v130 or not v131 then
            return;
        else
            local v132 = 0;
            local v133 = 0;
            for _, v135 in ipairs(v130.EventFolder.QueuedScores:GetChildren()) do
                for _, v137 in ipairs(v135:GetChildren()) do
                    v133 = v133 + 1;
                    if v137.Value ~= 0 then
                        if v137.Value < 0 then
                            warn("Tried to add a negative number: ", v137.Value);
                        elseif v135.Value > 100000 then
                            warn("Tried to add a huge number: ", v135.Value);
                        else
                            local v138 = v135.Name .. "_" .. v137.Name;
                            local v139, v140 = v131:Update(v138, v137.Value);
                            if v139 then
                                v137.Value = 0;
                                v132 = v132 + 1;
                                v128(v129, {
                                    key = v138, 
                                    value = v140
                                });
                            end;
                        end;
                    end;
                end;
                v133 = v133 + 1;
                if v135.Value ~= 0 then
                    if v135.Value < 0 then
                        warn("Tried to add a negative number: ", v135.Value);
                    elseif v135.Value > 100000 then
                        warn("Tried to add a huge number: ", v135.Value);
                    else
                        local v141 = v135.Name .. "_Score";
                        local v142, v143 = v131:Update(v141, v135.Value);
                        if v142 then
                            v135.Value = 0;
                            v132 = v132 + 1;
                            v128(v129, {
                                key = v141, 
                                value = v143
                            });
                        end;
                    end;
                end;
            end;
            if v132 ~= v133 then
                local l_v131_Range_0, v145 = v131:GetRange(Enum.SortDirection.Ascending, v133);
                if l_v131_Range_0 then
                    for _, v147 in ipairs(v145) do
                        v128(v129, v147);
                    end;
                    if v130 then
                        v130.Syncing = false;
                        v130.EventFolder:SetAttribute("SYNCING", false);
                    end;
                end;
            end;
            return;
        end;
    end;
end;
local function v153(v149) --[[ Line: 544 ]] --[[ Name: createMemoryStore ]]
    -- upvalues: v3 (copy), v80 (ref), v85 (copy), v11 (copy), v24 (copy), v70 (copy), v148 (copy)
    if not v3 then
        return;
    else
        local v150 = v80[v149];
        v85[v149] = v11.new(v150.EventId .. v24, {
            Expiration = v70 * 4, 
            _update = function(v151, v152) --[[ Line: 551 ]] --[[ Name: _update ]]
                return (v151 or 0) + v152;
            end
        });
        v148(v149);
        return;
    end;
end;
local function _() --[[ Line: 595 ]] --[[ Name: canPlayNotification ]]
    -- upvalues: v3 (copy), v14 (copy)
    if v3 then
        return true;
    else
        return v14.GetClient().PlayerData.Guild.Value ~= "";
    end;
end;
local function v156(v155) --[[ Line: 604 ]] --[[ Name: NotifyEnd ]]
    -- upvalues: v0 (copy), v3 (copy), v14 (copy), v6 (copy), v80 (ref), v13 (copy)
    v0.ActiveEventsChanged:Fire();
    if not (v3 and true or v14.GetClient().PlayerData.Guild.Value ~= "") then
        return;
    elseif v3 then
        v6:BroadcastMessage("A Guild Wars Brawl has ended!", "GuildWars");
        v0.SaveScoresForEvent(v80[v155]);
        return;
    else
        v13.Notify({
            Message = "A Guild Wars Brawl has ended!", 
            Type = "GuildWarsRandomEventEnd", 
            Preset = "Purple"
        });
        return;
    end;
end;
local function v158(v157) --[[ Line: 622 ]] --[[ Name: NotifyStart ]]
    -- upvalues: v3 (copy), v14 (copy), v6 (copy), v13 (copy), v70 (copy), v71 (copy), v156 (copy), v0 (copy)
    if not (v3 and true or v14.GetClient().PlayerData.Guild.Value ~= "") then
        return;
    else
        if v3 then
            v6:BroadcastMessage("A new Guild Wars Brawl has started!", "GuildWars");
        else
            v13.Notify({
                Message = "A new Guild Wars Brawl has started!", 
                Type = "GuildWarsRandomEventStart", 
                Preset = "Purple"
            });
        end;
        task.delay(v70 * 4 - v71, function() --[[ Line: 635 ]]
            -- upvalues: v156 (ref), v157 (copy), v0 (ref)
            v156(v157);
            v0.ActiveEventsChanged:Fire();
        end);
        v0.ActiveEventsIntermissionEnded:Fire();
        return;
    end;
end;
local function _(v159) --[[ Line: 643 ]] --[[ Name: getCurrentSeed ]]
    -- upvalues: v0 (copy)
    return v0["EventTimeSeed" .. v159].CurrentSeed + v159 * 1000000;
end;
local function v178(v161) --[[ Line: 649 ]] --[[ Name: getRandomEvent ]]
    -- upvalues: v76 (copy), v0 (copy), v69 (copy), v30 (copy), l_GuildWarsRandomEventsData_0 (copy), v3 (copy), v118 (copy), v79 (ref), v158 (copy), v156 (copy)
    local v162 = v76[v161];
    local v163 = v0["EventTimeSeed" .. v161].CurrentSeed + v161 * 1000000;
    local v164 = #v162 * math.floor(v163 / #v162);
    local v165 = (v164 == v163 and #v162 or v163 - v164) + (v161 - 1);
    if #v162 < v165 then
        v165 = v165 - #v162;
    end;
    local v166 = Random.new(v163);
    local v167 = v162[v165];
    local v168 = v69[v167];
    local v169 = v168.EligibleWorlds or v30;
    local v170 = not v168.AnyWorld and v169[v166:NextInteger(1, #v169)];
    local v171 = v163 .. "_" .. v161;
    local l_l_GuildWarsRandomEventsData_0_FirstChild_0 = l_GuildWarsRandomEventsData_0:FindFirstChild(v171);
    if l_l_GuildWarsRandomEventsData_0_FirstChild_0 and not v3 and l_l_GuildWarsRandomEventsData_0_FirstChild_0:GetAttribute("Announced") == nil then
        l_l_GuildWarsRandomEventsData_0_FirstChild_0 = nil;
    end;
    if not l_l_GuildWarsRandomEventsData_0_FirstChild_0 then
        if v3 then
            l_l_GuildWarsRandomEventsData_0_FirstChild_0 = l_GuildWarsRandomEventsData_0.Default:Clone();
            l_l_GuildWarsRandomEventsData_0_FirstChild_0.Name = v171;
            local v173 = v168.TrackedScores(v170);
            v118(l_l_GuildWarsRandomEventsData_0_FirstChild_0.QueuedScores, v173);
            v118(l_l_GuildWarsRandomEventsData_0_FirstChild_0.Scores, v173);
            local v174 = v163 .. "_" .. v161;
            local v175 = v0.GetSavedWinnerFromEventId(v174);
            l_l_GuildWarsRandomEventsData_0_FirstChild_0.PriorWinner.Value = v175 or "";
            l_l_GuildWarsRandomEventsData_0_FirstChild_0.Parent = l_GuildWarsRandomEventsData_0;
        else
            l_l_GuildWarsRandomEventsData_0_FirstChild_0 = l_GuildWarsRandomEventsData_0:WaitForChild(v171, 9000000000);
            l_l_GuildWarsRandomEventsData_0_FirstChild_0:SetAttribute("Announced", true);
        end;
        if v79 then
            v158(v161);
        else
            local v176, v177 = v0.IsEventInIntermission(v161);
            if not v176 then
                task.delay(v177, v156, v161);
            end;
        end;
    end;
    return {
        Event = v167, 
        World = v170, 
        EventId = v171, 
        EventFolder = l_l_GuildWarsRandomEventsData_0_FirstChild_0, 
        EventIndex = v161, 
        Syncing = true, 
        Seed = v163
    };
end;
v0.UpdateCurrentEvents = function() --[[ Line: 717 ]] --[[ Name: UpdateCurrentEvents ]]
    -- upvalues: v0 (copy), v80 (ref)
    if not v0.Initialized then
        return;
    else
        for _, _ in pairs(v80) do
            print();
        end;
        return;
    end;
end;
v0.SetActiveEvents = function(v181) --[[ Line: 727 ]] --[[ Name: SetActiveEvents ]]
    -- upvalues: v0 (copy), v21 (ref), v80 (ref), v3 (copy), v85 (copy), v178 (copy), v153 (copy)
    if not v0.Initialized then
        return;
    else
        if v21.HasEnded() then
            v80 = {};
        elseif v181 then
            if v80[v181] then
                if v80[v181].EventFolder and v80[v181].EventFolder.Parent then
                    v80[v181].EventFolder:Destroy();
                end;
                v80[v181] = nil;
            end;
            if v3 and v85[v181] then
                local _ = v80[v181];
                v85[v181]:Destroy();
                v85[v181] = nil;
            end;
            if v0["EventTimeSeed" .. v181] then
                v80[v181] = v178(v181);
                v153(v181);
            end;
        else
            for _, v184 in pairs(v80) do
                if v184.EventFolder and v184.EventFolder.Parent then
                    v184.EventFolder:Destroy();
                end;
            end;
            if v3 and v85[v181] then
                local _ = v80[v181];
                v85[v181]:Destroy();
                v85[v181] = nil;
            end;
            v80 = {};
            if v0["EventTimeSeed" .. 1] then
                v80[1] = v178(1);
                v153(1);
            end;
            if v0["EventTimeSeed" .. 2] then
                v80[2] = v178(2);
                v153(2);
            end;
        end;
        v0.ActiveEventsChanged:Fire();
        return;
    end;
end;
v0.GetActiveEvents = function() --[[ Line: 769 ]] --[[ Name: GetActiveEvents ]]
    -- upvalues: v80 (ref)
    return v80;
end;
local function v190(v186, v187, v188) --[[ Line: 774 ]] --[[ Name: createTimeClass ]]
    -- upvalues: v0 (copy), v17 (copy)
    v0["EventTimeSeed" .. v186] = v17.new({
        Start = v187, 
        Duration = v188, 
        OnSeedChanged = function(_) --[[ Line: 778 ]] --[[ Name: OnSeedChanged ]]
            -- upvalues: v0 (ref), v186 (copy)
            v0.SetActiveEvents(v186);
        end
    });
    v0.SetActiveEvents(v186);
end;
v0.GetGuildScore = function(v191, v192, v193) --[[ Line: 786 ]] --[[ Name: GetGuildScore ]]
    -- upvalues: v80 (ref)
    local v194 = v193 or v80[v191];
    if not v194 or not v194.EventFolder then
        return 0;
    else
        return v194.EventFolder:WaitForChild("Scores", 9000000000):WaitForChild(v192, 9000000000).Value + 1000;
    end;
end;
v0.SaveScoresForEvent = function(v195) --[[ Line: 814 ]] --[[ Name: SaveScoresForEvent ]]
    -- upvalues: v3 (copy), v0 (copy), v87 (copy), v11 (copy), v24 (copy), l_Cycles_0 (copy), v12 (copy)
    if not v3 then
        return;
    elseif v195.Syncing then
        return;
    else
        v195.Syncing = true;
        v195.EventFolder:SetAttribute("SYNCING", true);
        local v196 = {};
        for _, v198 in ipairs({
            "Mystic", 
            "Royal", 
            "Iron"
        }) do
            local v199 = v0.GetGuildScore(nil, v198, v195) or 0;
            if v199 > 1001 or v199 ~= v199 then
                table.insert(v196, {
                    GuildName = v198, 
                    Score = v199
                });
            end;
        end;
        table.sort(v196, function(v200, v201) --[[ Line: 830 ]]
            return v200.Score > v201.Score;
        end);
        local v202 = v196[1] and v196[1].GuildName or "";
        local v203 = v196[2] and v196[2].GuildName or "";
        local v204 = v196[3] and v196[3].GuildName or "";
        v87[v195.EventId] = {
            v202, 
            v203, 
            v204
        };
        v195.EventFolder.PriorWinner.Value = v202;
        task.delay(Random.new():NextNumber(0, 5), function() --[[ Line: 842 ]]
            -- upvalues: v0 (ref), v11 (ref), v195 (copy), v24 (ref), l_Cycles_0 (ref), v202 (copy), v203 (copy), v204 (copy), v12 (ref)
            if v0.GotBrawlFinishedMessage then
                return;
            else
                local v205 = false;
                local v208 = v11.new(v195.EventId .. "_Saved" .. v24, {
                    Expiration = l_Cycles_0.Day * 45, 
                    _update = function(v206, v207) --[[ Line: 849 ]] --[[ Name: _update ]]
                        -- upvalues: v205 (ref)
                        if not v206 then
                            v205 = true;
                        end;
                        return v206 or v207;
                    end
                });
                local v209, _ = v208:Update("Winner", v202 .. "_" .. v203 .. "_" .. v204);
                v208:Destroy();
                if v209 and v205 then
                    task.spawn(function() --[[ Line: 862 ]]
                        -- upvalues: v12 (ref)
                        v12.Publish("GuildWarsBrawlsFinished", "1");
                    end);
                end;
                local l_v195_0 = v195;
                l_v195_0.Syncing = false;
                l_v195_0.EventFolder:SetAttribute("SYNCING", false);
                return;
            end;
        end);
        return;
    end;
end;
v0.RewardWinningGuild = function(v212) --[[ Line: 873 ]] --[[ Name: RewardWinningGuild ]]
    -- upvalues: v3 (copy), v21 (ref), v0 (copy), v73 (copy)
    if not v3 then
        return;
    elseif v21.IsSyncing() then
        return;
    else
        local v213, v214, v215 = v0.GetSavedWinnerFromEventId(v212.EventId);
        local v216 = v21.GetGuildFromName(v213);
        local v217 = v21.GetGuildFromName(v214);
        local v218 = v21.GetGuildFromName(v215);
        if v216 then
            local v219 = v73[1];
            local l_QueuedPointsValue_0 = v216.QueuedPointsValue;
            l_QueuedPointsValue_0.Value = l_QueuedPointsValue_0.Value + v219;
        end;
        if v217 then
            local v221 = v73[2];
            local l_QueuedPointsValue_1 = v217.QueuedPointsValue;
            l_QueuedPointsValue_1.Value = l_QueuedPointsValue_1.Value + v221;
        end;
        if v218 then
            local v223 = v73[3];
            local l_QueuedPointsValue_2 = v218.QueuedPointsValue;
            l_QueuedPointsValue_2.Value = l_QueuedPointsValue_2.Value + v223;
        end;
        return;
    end;
end;
v0.GetSavedWinnerFromEventId = function(v225) --[[ Line: 900 ]] --[[ Name: GetSavedWinnerFromEventId ]]
    -- upvalues: v88 (copy), v87 (copy), v3 (copy), v11 (copy), v24 (copy), v70 (copy)
    if v88[v225] then
        repeat
            task.wait();
        until v87[v225];
    end;
    if v87[v225] then
        return v87[v225][1], v87[v225][2], v87[v225][3];
    else
        v88[v225] = true;
        local v226 = "";
        local v227 = "";
        local v228 = "";
        local v229 = false;
        if v3 then
            local v231 = v11.new(v225 .. "_Saved" .. v24, {
                Expiration = v70 * 4, 
                _update = function(v230) --[[ Line: 922 ]] --[[ Name: _update ]]
                    return v230;
                end
            });
            local v232 = 2;
            while true do
                local v233, v234 = v231:Get("Winner");
                v229 = v233;
                if v233 and v234 then
                    local v235 = string.split(v234, "_");
                    v226 = v235[1];
                    v227 = v235[2];
                    v228 = v235[3];
                    break;
                else
                    v232 = v232 - 1;
                    if v232 > 0 then
                        task.wait(2);
                    else
                        break;
                    end;
                end;
            end;
            v231:Destroy();
        else
            repeat
                local v236, v237, v238, v239 = script:WaitForChild("GetSavedWinnerFromEventIdRemote"):InvokeServer(v225);
                v226 = v236;
                v227 = v237;
                v228 = v238;
                v229 = v239;
                if not v226 then
                    task.wait(5);
                end;
            until v226;
        end;
        if v229 then
            v87[v225] = {
                v226, 
                v227, 
                v228
            };
        end;
        v88[v225] = nil;
        return v226, v227, v228, v229;
    end;
end;
v0.GetSecondEventStartTime = function() --[[ Line: 966 ]] --[[ Name: GetSecondEventStartTime ]]
    -- upvalues: v21 (ref), v70 (copy)
    if not v21 then
        return v21.StartTime;
    else
        return v21.StartTime + v70 * 4 / 2;
    end;
end;
v0.Init = function(v240) --[[ Line: 974 ]] --[[ Name: Init ]]
    -- upvalues: v21 (ref), v70 (copy), v0 (copy), v18 (copy), v190 (copy), v81 (copy), v79 (ref)
    v21 = v240;
    local v241 = v70 * 4;
    for v242 = 1, 2 do
        local v243 = v242 == 1 and v21.StartTime or v0.GetSecondEventStartTime();
        local v244 = v243 - v18.Get();
        if v244 > 0 then
            task.delay(v244, function() --[[ Line: 985 ]]
                -- upvalues: v190 (ref), v242 (copy), v243 (copy), v241 (copy)
                v190(v242, v243, v241);
            end);
        else
            v190(v242, v243, v241);
        end;
    end;
    v0.Initialized = true;
    v0.SetActiveEvents();
    v81:Fire();
    v79 = true;
end;
v0.OnInitialized = function(v245) --[[ Line: 999 ]] --[[ Name: OnInitialized ]]
    -- upvalues: v0 (copy), v81 (copy)
    if v0.Initialized then
        v245();
        return;
    else
        v81:Once(function() --[[ Line: 1003 ]]
            -- upvalues: v245 (copy)
            v245();
        end);
        return;
    end;
end;
v0.IsEventInIntermission = function(v246) --[[ Line: 1010 ]] --[[ Name: IsEventInIntermission ]]
    -- upvalues: v21 (ref), v0 (copy), v18 (copy), v70 (copy), v71 (copy)
    if v21.HasEnded() then
        return true, 0, false;
    else
        local v247 = v0["EventTimeSeed" .. v246];
        local v248 = v18.Get();
        local v249 = true;
        local v250 = 0;
        if not v247 then
            v249 = true;
            v250 = if v246 == 1 then v21.GetTimeTillStart() else v0.GetSecondEventStartTime() - v248;
        else
            local v251 = v247.StartTime + v247.Duration * (v247.CurrentSeed - 1) + (v70 * 4 - v71);
            if v21.EndTime <= v251 then
                return true, -1, false;
            else
                v249 = v251 <= v248;
                v250 = if v249 then v71 - (v248 - v251) else v251 - v248;
            end;
        end;
        return v249, v250, v247 and v21.IsOngoing();
    end;
end;
v0.TaskCompleted = function(v252, v253) --[[ Line: 1059 ]] --[[ Name: TaskCompleted ]]
    -- upvalues: v21 (ref), v80 (ref), v0 (copy), v69 (copy), v26 (copy), v108 (copy)
    if not v21.IsOngoing() then
        return false;
    elseif not v252.ScoreItem then
        return false;
    elseif not v253.GuildWarsWrapper then
        return false;
    elseif v253.GuildWarsWrapper.GuildValue.LastSwitch.Value ~= v21.SeasonSeed then
        return;
    else
        local l_Value_0 = v253.GuildWarsWrapper.GuildValue.Value;
        if l_Value_0 == "" then
            return false;
        else
            local v255 = false;
            for v256, v257 in ipairs(v80) do
                if not v0.IsEventInIntermission(v256) then
                    local v258 = v69[v257.Event];
                    if (not v257.World or v258.CompleteFromAnyWorld or v26 == v257.World) and table.find(v258.TaskNames, v252.Type) and v257.EventFolder then
                        local l_FirstChild_1 = v257.EventFolder.QueuedScores[l_Value_0]:FindFirstChild(v252.ScoreItem);
                        if l_FirstChild_1 then
                            l_FirstChild_1.Value = l_FirstChild_1.Value + (v252.Amount or 1);
                            v108(v253, v256, v252);
                            task.spawn(v0.AddScore, v256, v252, l_Value_0);
                            v255 = true;
                        end;
                    end;
                end;
            end;
            if v255 then
                v0.GuildWarsBrawlContributedRemote:FireClient(v253.Player);
            end;
            return v255;
        end;
    end;
end;
v0.AddScore = function(v260, v261, v262) --[[ Line: 1118 ]] --[[ Name: AddScore ]]
    -- upvalues: v80 (ref), v21 (ref), v0 (copy), v69 (copy), v74 (copy), v10 (copy)
    local v263 = v80[v260];
    if not v263 then
        return;
    elseif v263.Syncing then
        return;
    else
        local v264 = v21.GetGuildFromName(v262);
        if not v264 then
            return;
        else
            local v265 = v263.EventFolder.QueuedScores:WaitForChild(v262);
            local v266 = {
                [1] = v0.GetSavedWinnerFromEventId(v0["EventTimeSeed" .. v260].CurrentSeed + v260 * 1000000 - 1 .. "_" .. v260) or "", 
                [2] = v0.GetSavedWinnerFromEventId(v0["EventTimeSeed" .. v260].CurrentSeed + v260 * 1000000 - 2 .. "_" .. v260) or ""
            };
            if v263.Syncing then
                return;
            else
                local v267, v268 = v0.IsEventInIntermission(v260);
                if v267 then
                    return;
                elseif v268 < 500 then
                    return;
                else
                    local v269 = v69[v263.Event].TrackedScores(v263.World);
                    local v270 = v269[v261.ScoreItem] and v269[v261.ScoreItem].Score or 0;
                    local v271 = v21.GetPointsForQueue(v270 * (v261.Amount or 1), v264, nil, true);
                    if v266[1] == v262 then
                        v271 = v271 * v74[1];
                    elseif v266[2] == v262 then
                        v271 = v271 * v74[2];
                    end;
                    if v271 < 0 then
                        return;
                    else
                        v271 = v10.round(v271);
                        v265.Value = v265.Value + v271;
                        return;
                    end;
                end;
            end;
        end;
    end;
end;
v0.HasRewardToClaim = function(v272) --[[ Line: 1172 ]] --[[ Name: HasRewardToClaim ]]
    -- upvalues: v80 (ref), v0 (copy), v3 (copy)
    local v273 = 0;
    local v274 = 0;
    local v275 = {};
    for v276 = 1, 2 do
        local l_FirstChild_2 = v272.PlayerData.Guild.RandomEvents:FindFirstChild("Event" .. v276);
        if l_FirstChild_2 and l_FirstChild_2.LastEventId.Value ~= "" then
            local v278 = v80[v276];
            if v278 then
                local v279 = v0.IsEventInIntermission(v278.EventIndex);
                if (l_FirstChild_2.LastEventId.Value ~= v278.EventId or v279) and (not v3 or not v278.Syncing) and (not v278.EventFolder or not v278.EventFolder:GetAttribute("SYNCING")) and l_FirstChild_2.EarnedGems.Value ~= 0 then
                    local l_Value_1 = l_FirstChild_2.EarnedGems.Value;
                    v274 = v274 + l_Value_1;
                    local v281 = v0.GetSavedWinnerFromEventId(l_FirstChild_2.LastEventId.Value);
                    if v281 and v281 == v272.PlayerData.Guild.Value then
                        l_Value_1 = l_Value_1 * 1.5;
                    end;
                    v273 = v273 + l_Value_1;
                    table.insert(v275, l_FirstChild_2);
                end;
            end;
        end;
    end;
    return math.ceil(v273), v275, v274;
end;
local function v285(v282) --[[ Line: 1221 ]] --[[ Name: getBrawlRewardTierFromGems ]]
    -- upvalues: v75 (copy)
    if v282 < 1 then
        return v75[1];
    elseif v75[#v75].Gems.Max < v282 then
        return v75[#v75];
    else
        for _, v284 in ipairs(v75) do
            if v282 <= v284.Gems.Max and v284.Gems.Min <= v282 then
                return v284;
            end;
        end;
        return;
    end;
end;
v0.ClaimReward = function(v286) --[[ Line: 1237 ]] --[[ Name: ClaimReward ]]
    -- upvalues: v86 (ref), v14 (copy), v3 (copy), v0 (copy), v285 (copy), v8 (copy)
    if v86 then
        return nil;
    else
        local v287 = v14.getWrapperFromPlayer(v286);
        if not v287 then
            return nil;
        elseif v3 then
            local v288, v289, v290 = v0.HasRewardToClaim(v287);
            if #v289 > 0 then
                for _, v292 in ipairs(v289) do
                    v292.LastEventId.Value = "";
                    v292.EarnedScore.Value = 0;
                    v292.EarnedGems.Value = 0;
                end;
                local v293 = v285(v290);
                local v294 = {
                    {
                        Item = "GuildCoins", 
                        Amount = v288, 
                        ItemType = "Currency"
                    }
                };
                local v295 = Random.new();
                for _ = v293.NumberOfRewards.Min, v293.NumberOfRewards.Max do
                    local v297 = v293.WeightedItemTable[v295:NextInteger(1, #v293.WeightedItemTable)];
                    local v298 = v293.Items[v297];
                    local v299 = nil;
                    for _, v301 in ipairs(v294) do
                        if v301.Item == v298.Item then
                            v299 = v301;
                            break;
                        end;
                    end;
                    if v299 then
                        v299.Amount = v299.Amount + v298.Amount;
                    else
                        table.insert(v294, {
                            Item = v298.Item, 
                            Amount = v298.Amount, 
                            ItemType = v298.ItemType
                        });
                    end;
                end;
                for _, v303 in ipairs(v294) do
                    local l_ItemType_0 = v303.ItemType;
                    if not l_ItemType_0 then
                        local v305 = v8.GetObjectFromName(v303.Item);
                        l_ItemType_0 = v305 and v305.ItemType;
                    end;
                    if not l_ItemType_0 then
                        warn("Unable to give brawl reward", v303);
                    elseif l_ItemType_0 == "AlchemyElixir" then
                        v287:GiveItem(l_ItemType_0, v303.Amount, "GuildWarsBrawl");
                    else
                        v287:GiveItem(l_ItemType_0, v303.Item, v303.Amount, "GuildWarsBrawl");
                    end;
                end;
                return v294;
            else
                return nil;
            end;
        else
            v86 = true;
            local v306 = script:WaitForChild("ClaimRewardRemote"):InvokeServer();
            v86 = false;
            return v306;
        end;
    end;
end;
v0.ViewedMissions = function(v307) --[[ Line: 1319 ]] --[[ Name: ViewedMissions ]]
    -- upvalues: v3 (copy), v14 (copy), v80 (ref)
    if v3 then
        local v308 = v14.getWrapperFromPlayer(v307);
        if not v308 then
            return false;
        else
            local v309 = v80[1];
            if v309 then
                v308.PlayerData.Guild.RandomEvents["Event" .. 1].ViewedBrawlPage.Value = v309.EventId;
            end;
            v309 = v80[2];
            if v309 then
                v308.PlayerData.Guild.RandomEvents["Event" .. 2].ViewedBrawlPage.Value = v309.EventId;
            end;
            return true;
        end;
    else
        return script:WaitForChild("ViewedMissionsRemote"):InvokeServer();
    end;
end;
if v3 then
    v0.ClaimRewardRemote = Instance.new("RemoteFunction", script);
    v0.ClaimRewardRemote.Name = "ClaimRewardRemote";
    v0.ClaimRewardRemote.OnServerInvoke = v0.ClaimReward;
    v0.ViewedMissionsRemote = Instance.new("RemoteFunction", script);
    v0.ViewedMissionsRemote.Name = "ViewedMissionsRemote";
    v0.ViewedMissionsRemote.OnServerInvoke = v0.ViewedMissions;
    v0.GetSavedWinnerFromEventIdRemote = Instance.new("RemoteFunction", script);
    v0.GetSavedWinnerFromEventIdRemote.Name = "GetSavedWinnerFromEventIdRemote";
    v0.GetSavedWinnerFromEventIdRemote.OnServerInvoke = function(_, v311) --[[ Line: 1355 ]]
        -- upvalues: v0 (copy)
        if typeof(v311) ~= "string" then
            return "";
        else
            return v0.GetSavedWinnerFromEventId(v311);
        end;
    end;
    v0.GuildWarsBrawlContributedRemote = Instance.new("UnreliableRemoteEvent", script);
    v0.GuildWarsBrawlContributedRemote.Name = "GuildWarsBrawlContributedRemote";
    game:BindToClose(function() --[[ Line: 1365 ]]
        -- upvalues: v84 (ref), v80 (ref), v148 (copy)
        v84 = true;
        for v312, _ in pairs(v80) do
            task.spawn(function() --[[ Line: 1368 ]]
                -- upvalues: v148 (ref), v312 (copy)
                v148(v312);
            end);
        end;
    end);
    task.spawn(function() --[[ Line: 1374 ]]
        -- upvalues: v0 (copy), v84 (ref), v148 (copy)
        while true do
            if task.wait() then
                if not v0.Initialized then
                    return;
                else
                    for v314 = 1, 2 do
                        if not v84 then
                            pcall(function() --[[ Line: 1383 ]]
                                -- upvalues: v148 (ref), v314 (copy)
                                v148(v314);
                            end);
                            task.wait(120);
                        end;
                    end;
                end;
            else
                return;
            end;
        end;
    end);
else
    task.spawn(function() --[[ Line: 1391 ]]
        -- upvalues: v14 (copy), v21 (ref), v9 (copy)
        local v315 = v14.GetClient();
        script:WaitForChild("GuildWarsBrawlContributedRemote").OnClientEvent:Connect(function() --[[ Line: 1394 ]]
            -- upvalues: v21 (ref), v315 (copy), v9 (ref)
            local v316 = v21.GetGuildFromName(v315.PlayerData.Guild.Value);
            v9.Stream({
                Name = "BrawlPoints", 
                Category = "Event", 
                UseSound = "Epic"
            }, 1, "CustomImage", v316 and v316.Image or "");
        end);
    end);
end;
v0.RandomEvents = v69;
v0.IntermissionTime = v71;
v0.NumberOfActiveEvents = 2;
v0.GemsPerBrawl = 5;
return v0;