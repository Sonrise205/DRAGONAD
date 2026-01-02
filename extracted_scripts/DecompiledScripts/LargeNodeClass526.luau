local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Terrain_0 = workspace.Terrain;
local v5 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Binder");
local v8 = v5 and l_Sonar_0("DestructiblesClass");
local v9 = not v5 and l_Sonar_0("DestructiblesClassClient");
local v10 = l_Sonar_0("DestructiblesService");
local v11 = l_Sonar_0("EventService");
local v12 = l_Sonar_0("GameUtils");
local v13 = l_Sonar_0("GuildWarsService");
local v14 = not v5 and l_Sonar_0("ItemDropClass");
local v15 = v5 and l_Sonar_0("LargeNodeServerManager");
local v16 = l_Sonar_0("Maid");
local v17 = l_Sonar_0("MissionsService");
local v18 = l_Sonar_0("PlayerWrapper");
local v19 = l_Sonar_0("RemoteUtils");
local v20 = l_Sonar_0("StorageUtils");
local v21 = l_Sonar_0("TreasureChestsService");
local v22 = l_Sonar_0("WeightedProbability");
local v23 = l_Sonar_0("WorldService");
local v24 = v5 and l_Sonar_0("WorldDropRewardsManager");
local v25 = l_Sonar_0("Signal");
local v26 = l_Sonar_0("Constants");
local v27 = {
    l_Terrain_0, 
    workspace:WaitForChild("Environment"), 
    workspace:WaitForChild("Interactions"):WaitForChild("Nodes"):FindFirstChild("Eggs")
};
local v28 = l_Sonar_0(v20.Get("Nodes"));
local v29 = v23.GetWorldName();
local v30 = TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
local v31 = {
    LargeFoodNode = {
        Health = 900, 
        RespawnTimeRange = {
            Min = 120, 
            Max = 240
        }, 
        ItemsPerPhase = {
            Min = 2, 
            Max = 3
        }, 
        Items = {
            {
                Name = "WorldFood1", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }, 
            {
                Name = "WorldFood2", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }, 
            {
                Name = "WorldFood3", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }
        }
    }, 
    LargeResourceNode = {
        Health = 900, 
        RespawnTimeRange = {
            Min = 120, 
            Max = 240
        }, 
        ItemsPerPhase = {
            Min = 2, 
            Max = 3
        }, 
        Items = {
            {
                Name = "WorldResource1", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }, 
            {
                Name = "WorldResource2", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }, 
            {
                Name = "WorldResource3", 
                Amount = {
                    Min = 2, 
                    Max = 4
                }, 
                P = 1
            }
        }
    }, 
    BoneMealNode = {
        Health = 900, 
        RespawnTimeRange = {
            Min = 60, 
            Max = 240
        }, 
        ItemsPerPhase = {
            Min = 2, 
            Max = 3
        }, 
        Items = {
            {
                Name = "BoneMeal", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 3
            }, 
            {
                Name = "BoneMeal", 
                Amount = {
                    Min = 2, 
                    Max = 3
                }, 
                P = 2
            }, 
            {
                Name = "BoneMeal", 
                Amount = {
                    Min = 3, 
                    Max = 4
                }, 
                P = 1
            }
        }
    }, 
    LargeNodePresents = {
        SpawnAllOnStart = false, 
        Health = 250, 
        RespawnTimeRange = {
            Min = 900, 
            Max = 900
        }, 
        ItemsPerPhase = {
            Min = 1, 
            Max = 1
        }, 
        DamagePercentage = 2.5, 
        Items = {
            {
                Name = "Snowflakes", 
                Amount = {
                    Min = 1, 
                    Max = 2
                }, 
                P = 53.9
            }, 
            {
                Name = "Snowflakes", 
                Amount = {
                    Min = 2, 
                    Max = 5
                }, 
                P = 40
            }, 
            {
                Name = "HollyPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "BlizzardPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "HotCocoaPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "EggnogPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "CandyCanePresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "ChristmasPresetPotion", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }, 
            {
                Name = "WinterEgg", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 0.1
            }
        }
    }, 
    FrozenCandyCaneTreeNode = {
        SpawnAllOnStart = false, 
        Health = 6000, 
        RespawnTimeRange = {
            Min = 420, 
            Max = 900
        }, 
        ItemsPerPhase = {
            Min = 1, 
            Max = 1
        }, 
        Items = {
            {
                Name = "Snowflakes", 
                Amount = {
                    Min = 15, 
                    Max = 30
                }, 
                P = 100
            }
        }, 
        EndDropMaxPlayers = 5, 
        EndDropItems = {
            {
                Name = "PotentCandyCaneTreeSeed", 
                Amount = {
                    Min = 2, 
                    Max = 2
                }, 
                P = 100
            }
        }
    }, 
    CloverCoinsNode = {
        Health = 300, 
        RespawnTimeRange = {
            Min = 60, 
            Max = 240
        }, 
        ItemsPerPhase = {
            Min = 1, 
            Max = 3
        }, 
        Items = {
            {
                Name = "CloverCoins", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 1
            }
        }
    }, 
    AncientSakuraTree = {
        Health = 6000, 
        ItemsPerPhase = {
            Min = 1, 
            Max = 1
        }, 
        Items = {
            {
                Name = "KajiFruit", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 100
            }
        }, 
        EndDropMaxPlayers = 5, 
        EndDropItems = {
            {
                Name = "PotentSakuraTreeSeed", 
                Amount = {
                    Min = 1, 
                    Max = 1
                }, 
                P = 100
            }
        }
    }
};
for v32, v33 in pairs(v31) do
    v33.Name = v32;
    v33.RespawnTime = -1;
    v33.InteractViewDistance = 150;
    v33.NoDestroyEffect = true;
    v33.CameraShake = nil;
    v33.CanShake = false;
    v33.AlwaysOnTop = true;
    v33.DamagePercentage = (v33.DamagePercentage or 5) / 100;
    v33.EndDropOnly = v33.EndDropOnly or false;
    v33.EndDropItemsPerPhase = v33.EndDropItemsPerPhase or {
        Min = 1, 
        Max = 1
    };
    v10.AddDestructibleData(v32, v33);
end;
local v34 = v19.GetRemoteEvent("LargeNodeDropsRemote");
local v35 = {};
v0.new = function(v36) --[[ Line: 262 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v16 (copy), v31 (copy), v25 (copy), v5 (copy), v35 (copy)
    local v37 = setmetatable({}, v0);
    v37.Maid = v16.new();
    v37.PrimaryPart = v36;
    v37.Model = v37.PrimaryPart.Parent;
    v37.NodeData = v31[v37.Model.Name];
    v37.NodeType = v37.Model.Parent.Name;
    v37.NodeCompletedSignal = v25.new();
    v37.Maid:GiveTask(v37.NodeCompletedSignal);
    if v5 then
        v37:InitServer();
    else
        v37:InitClient();
    end;
    v35[v37.PrimaryPart] = v37;
    return v37;
end;
v0.Destroy = function(v38) --[[ Line: 285 ]] --[[ Name: Destroy ]]
    -- upvalues: v35 (copy)
    v35[v38.PrimaryPart] = nil;
    v38.Maid:Destroy();
    setmetatable(v38, nil);
end;
v0.InitServer = function(v39) --[[ Line: 294 ]] --[[ Name: InitServer ]]
    -- upvalues: v15 (copy), l_CollectionService_0 (copy), v26 (copy)
    if v39.Model.ModelStreamingMode ~= Enum.ModelStreamingMode.Persistent then
        v39.Model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic;
    end;
    v39.NumberOfPhases = 0;
    for _, v41 in ipairs(v39.Model:GetChildren()) do
        if v41.ClassName == "Model" and tonumber(v41.Name) then
            v39.NumberOfPhases = v39.NumberOfPhases + 1;
        end;
    end;
    v39.SeedValue = Instance.new("IntValue");
    v39.SeedValue.Name = "Seed";
    v39.SeedValue.Value = Random.new():NextInteger(0, 99999);
    v39.SeedValue.Parent = v39.PrimaryPart;
    v39.Maid:GiveTask(v39.SeedValue);
    v39.PhaseValue = Instance.new("IntValue");
    v39.PhaseValue.Name = "Phase";
    v39.PhaseValue.Value = 0;
    v39.PhaseValue.Parent = v39.PrimaryPart;
    v39.Maid:GiveTask(v39.PhaseValue);
    v39.MissionCountedPlayers = {};
    v39.Rewards = {};
    v39.PlayerDamageAmounts = {};
    v15.LargeNodeAdded(v39);
    l_CollectionService_0:AddTag(v39.PrimaryPart, v26.DestructibleTag);
    v39:_getDestructible();
    v39:_connectToHealth();
end;
v0._getDestructible = function(v42) --[[ Line: 337 ]] --[[ Name: _getDestructible ]]
    -- upvalues: v5 (copy), v8 (copy), v9 (copy)
    v42.DeadValue = v42.PrimaryPart:WaitForChild("Dead");
    v42.HealthValue = v42.PrimaryPart:WaitForChild("Health");
    if v5 then
        v42.Destructible = v8.GetDestructible(v42.PrimaryPart);
        if v42.Destructible then
            local l_Damage_0 = v42.Destructible.Damage;
            v42.Destructible.Damage = function(v44, v45, v46, v47) --[[ Line: 348 ]]
                -- upvalues: v42 (copy), l_Damage_0 (copy)
                if v47 then
                    v42:TrackPlayerDamage(v47, v45);
                end;
                return l_Damage_0(v44, v45, v46, v47);
            end;
            return;
        end;
    else
        repeat
            v42.Destructible = v9.getComponentFromModel(v42.Model);
            if not v42.Destructible then
                task.wait();
            end;
        until v42.Destructible;
    end;
end;
v0.TrackPlayerDamage = function(v48, v49, v50) --[[ Line: 367 ]] --[[ Name: TrackPlayerDamage ]]
    if not v48.PlayerDamageAmounts[v49] then
        v48.PlayerDamageAmounts[v49] = 0;
    end;
    v48.PlayerDamageAmounts[v49] = v48.PlayerDamageAmounts[v49] + v50;
end;
v0.GetHighestDamagePlayers = function(v51) --[[ Line: 376 ]] --[[ Name: GetHighestDamagePlayers ]]
    local v52 = {};
    for v53, v54 in pairs(v51.PlayerDamageAmounts) do
        table.insert(v52, {
            Player = v53, 
            DamageAmount = v54
        });
    end;
    table.sort(v52, function(v55, v56) --[[ Line: 385 ]]
        return v55.DamageAmount > v56.DamageAmount;
    end);
    local v57 = {};
    for v58 = 1, math.min(v51.NodeData.EndDropMaxPlayers or 1, #v52) do
        table.insert(v57, v52[v58].Player);
    end;
    return v57;
end;
v0._connectToHealth = function(v59) --[[ Line: 400 ]] --[[ Name: _connectToHealth ]]
    if v59.PrimaryPart:GetAttribute("DeadOnInit") then
        v59.DeadValue.Value = true;
        v59.HealthValue.Value = 0;
    end;
    v59.Maid:GiveTask(v59.HealthValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 406 ]]
        -- upvalues: v59 (copy)
        v59:_healthChanged();
    end));
    v59:_healthChanged(true);
end;
v0._healthChanged = function(v60) --[[ Line: 415 ]] --[[ Name: _healthChanged ]]
    -- upvalues: v15 (copy)
    local l_NumberOfPhases_0 = v60.NumberOfPhases;
    local v62 = v60.NodeData.Health / l_NumberOfPhases_0;
    local l_Value_0 = v60.HealthValue.Value;
    local v64 = l_NumberOfPhases_0 - math.ceil(l_Value_0 / v62);
    v64 = if l_Value_0 <= 0 then l_NumberOfPhases_0 else math.max(0, (math.min(v64, l_NumberOfPhases_0 - 1)));
    if v60.PhaseValue.Value == v64 then
        return;
    else
        local v65 = v64 - v60.PhaseValue.Value;
        if v65 > 0 then
            v15.LargeNodePhaseChanged(v60, v65);
        end;
        v60.Destructible.PlayersWhoDamaged = {};
        v60.PhaseValue.Value = v64;
        if v60.PhaseValue.Value == l_NumberOfPhases_0 then
            v60:_destroyed();
        end;
        return;
    end;
end;
v0._destroyed = function(v66) --[[ Line: 451 ]] --[[ Name: _destroyed ]]
    if v66.NodeData.EndDropOnly then
        local l_v66_HighestDamagePlayers_0 = v66:GetHighestDamagePlayers();
        if next(l_v66_HighestDamagePlayers_0) then
            v66:_createDropsForPlayer(l_v66_HighestDamagePlayers_0, v66.NumberOfPhases);
        end;
    end;
    v66:_createEndDropForHighestDamagePlayers();
    if v66.NodeData.RespawnTimeRange then
        local v68 = Random.new():NextNumber(v66.NodeData.RespawnTimeRange.Min, v66.NodeData.RespawnTimeRange.Max);
        task.delay(v68, function() --[[ Line: 466 ]]
            -- upvalues: v66 (copy)
            v66.MissionCountedPlayers = {};
            v66.PlayerDamageAmounts = {};
            v66.HealthValue.Value = v66.NodeData.Health;
            v66.DeadValue.Value = false;
        end);
        return;
    else
        v66.NodeCompletedSignal:Fire();
        task.delay(60, function() --[[ Line: 477 ]]
            -- upvalues: v66 (copy)
            v66:Destroy();
        end);
        return;
    end;
end;
v0._createDropsForPlayer = function(v69, v70, v71) --[[ Line: 485 ]] --[[ Name: _createDropsForPlayer ]]
    -- upvalues: v18 (copy), v12 (copy), v11 (copy), v24 (copy), v34 (copy), v13 (copy), v23 (copy), l_Sonar_0 (copy)
    if v69.NodeData.EndDropOnly then
        if v71 < v69.NumberOfPhases then
            return;
        else
            local l_v69_HighestDamagePlayers_0 = v69:GetHighestDamagePlayers();
            if not table.find(l_v69_HighestDamagePlayers_0, v70) then
                return;
            end;
        end;
    end;
    if not v69.Rewards[v70] then
        v69.Rewards[v70] = {};
    end;
    if not v69.Rewards[v70][v71] then
        v69.Rewards[v70][v71] = {};
    end;
    local l_ItemWeightedDrops_0 = v69.NodeData.ItemWeightedDrops;
    local v74 = Random.new();
    local v75 = v74:NextInteger(v69.NodeData.ItemsPerPhase.Min, v69.NodeData.ItemsPerPhase.Max);
    local v76 = v18.getWrapperFromPlayer(v70);
    for _ = 1, v75 do
        local v78 = v69.NodeData.Items[l_ItemWeightedDrops_0[v74:NextInteger(1, #l_ItemWeightedDrops_0)]];
        local l_Name_0 = v78.Name;
        local v80 = v12.GetObjectFromName(l_Name_0);
        local v81 = v74:NextInteger(v78.Amount.Min, v78.Amount.Max);
        if v11.IsActiveEvent("EventChristmas") and l_Name_0 == v11.GetEventCurrency("EventChristmas") and v11.InWorld("EventChristmas") and v76 then
            v81 = v11.CurrencyBoostIfNeeded(v76, l_Name_0, v81, "LargeNode_BOOST");
        end;
        v69.Rewards[v70][v71][#v69.Rewards[v70][v71] + 1] = {
            ItemType = v78.ItemType or v80.ItemType, 
            Name = l_Name_0, 
            Amount = v81
        };
    end;
    if v76 then
        v69.Rewards[v70][v71] = v24.AdjustDrops(v76, v69.Rewards[v70][v71], "Resources");
    end;
    v34:FireClient(v70, v69.PrimaryPart, v71, v69.Rewards[v70][v71]);
    if v69.MissionCountedPlayers[v70] then
        return;
    else
        v69.MissionCountedPlayers[v70] = true;
        v13.IncrementProgress(v70, {
            Type = "Harvest", 
            Amount = 1
        });
        if v11.IsActiveEvent("EventChristmas") and v11.GetService("EventChristmas").EventWorld == v23.GetWorldName() then
            local v82 = l_Sonar_0("DailyMissionsService");
            local v83 = v76.getWrapperFromPlayer(v70);
            if v69.NodeData.Name == "LargeNodePresents" and v83 then
                v82.MissionTaskCompleted(v83, "HarvestPresent");
            end;
        end;
        return;
    end;
end;
v0._createEndDropForHighestDamagePlayers = function(v84) --[[ Line: 563 ]] --[[ Name: _createEndDropForHighestDamagePlayers ]]
    -- upvalues: v12 (copy), v18 (copy), v24 (copy), v34 (copy)
    if not v84.NodeData.EndDropItems then
        return;
    else
        local l_v84_HighestDamagePlayers_0 = v84:GetHighestDamagePlayers();
        warn("HighestDamagePlayers", l_v84_HighestDamagePlayers_0);
        for v86, v87 in l_v84_HighestDamagePlayers_0 do
            print(v86, v87);
        end;
        if not next(l_v84_HighestDamagePlayers_0) then
            return;
        else
            local l_NumberOfPhases_1 = v84.NumberOfPhases;
            for _, v90 in l_v84_HighestDamagePlayers_0 do
                if not v84.Rewards[v90] then
                    v84.Rewards[v90] = {};
                end;
                if not v84.Rewards[v90][l_NumberOfPhases_1] then
                    v84.Rewards[v90][l_NumberOfPhases_1] = {};
                end;
                local l_EndDropItemWeightedDrops_0 = v84.NodeData.EndDropItemWeightedDrops;
                local v92 = Random.new();
                for _ = 1, v92:NextInteger(v84.NodeData.EndDropItemsPerPhase.Min, v84.NodeData.EndDropItemsPerPhase.Max) do
                    local v94 = v84.NodeData.EndDropItems[l_EndDropItemWeightedDrops_0[v92:NextInteger(1, #l_EndDropItemWeightedDrops_0)]];
                    local l_Name_1 = v94.Name;
                    local v96 = v12.GetObjectFromName(l_Name_1);
                    local v97 = v92:NextInteger(v94.Amount.Min, v94.Amount.Max);
                    v84.Rewards[v90][l_NumberOfPhases_1][#v84.Rewards[v90][l_NumberOfPhases_1] + 1] = {
                        ItemType = v94.ItemType or v96.ItemType, 
                        Name = l_Name_1, 
                        Amount = v97
                    };
                end;
                local v98 = v18.getWrapperFromPlayer(v90);
                if v98 then
                    v84.Rewards[v90][l_NumberOfPhases_1] = v24.AdjustDrops(v98, v84.Rewards[v90][l_NumberOfPhases_1], "Resources");
                end;
                v34:FireClient(v90, v84.PrimaryPart, l_NumberOfPhases_1, v84.Rewards[v90][l_NumberOfPhases_1]);
                print("Told", v90);
            end;
            return;
        end;
    end;
end;
v0.InitClient = function(v99) --[[ Line: 617 ]] --[[ Name: InitClient ]]
    v99.PhaseModels = {};
    for _, v101 in ipairs(v99.Model:GetChildren()) do
        if v101.ClassName == "Model" then
            local v102 = tonumber(v101.Name);
            if v102 then
                if v99.PhaseModels[v102] then
                    warn("Duplicate PhaseModel found", v101:GetFullName());
                else
                    local v103 = {};
                    for _, v105 in ipairs(v101:GetChildren()) do
                        if v105:IsA("BasePart") then
                            table.insert(v103, {
                                Part = v105, 
                                OriginalTransparency = v105.Transparency, 
                                OriginalCanCollide = v105.CanCollide, 
                                OriginalCanQuery = v105.CanQuery, 
                                OriginalCanTouch = v105.CanTouch
                            });
                        end;
                    end;
                    v99.PhaseModels[v102] = {
                        Phase = v102, 
                        Model = v101, 
                        Parts = v103, 
                        Active = true, 
                        Hitbox = v99:_createHitbox(v101)
                    };
                end;
            end;
        end;
    end;
    v99.DropPositions = {};
    v99.ParticleEmitters = {};
    for _, v107 in ipairs(v99.PrimaryPart:GetDescendants()) do
        if v107.ClassName == "ParticleEmitter" then
            table.insert(v99.ParticleEmitters, v107);
        end;
    end;
    v99.SeedValue = v99.PrimaryPart:WaitForChild("Seed");
    v99.Maid:GiveTask(v99.SeedValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 661 ]]
        -- upvalues: v99 (copy)
        v99.Seed = v99.SeedValue.Value;
    end));
    v99.Seed = v99.SeedValue.Value;
    v99.PhaseValue = v99.PrimaryPart:WaitForChild("Phase");
    v99:_connectToPhase();
    v99:_getDestructible();
    v99.Destructible._getTargetPosition = function() --[[ Line: 670 ]]
        -- upvalues: v99 (copy)
        return v99.PhaseModels[v99.PhaseValue.Value + 1] and v99.PhaseModels[v99.PhaseValue.Value + 1].Hitbox.Position or v99.PrimaryPart.Position;
    end;
end;
v0._createHitbox = function(v108, v109) --[[ Line: 679 ]] --[[ Name: _createHitbox ]]
    local l_v109_BoundingBox_0, v111 = v109:GetBoundingBox();
    local l_Part_0 = Instance.new("Part");
    l_Part_0.CanCollide = false;
    l_Part_0.Transparency = 1;
    l_Part_0.Anchored = true;
    l_Part_0.CFrame = l_v109_BoundingBox_0;
    l_Part_0.Size = v111 * 0.65;
    l_Part_0.Name = "Hitbox";
    l_Part_0.Parent = v108.Model;
    v108.Maid:GiveTask(l_Part_0);
    return l_Part_0;
end;
v0._getPositionForPhase = function(v113, v114) --[[ Line: 695 ]] --[[ Name: _getPositionForPhase ]]
    -- upvalues: v27 (copy)
    local v115 = Random.new(v113.Seed + v114.Phase);
    local l_Model_0 = v114.Model;
    l_Model_0.PrimaryPart = l_Model_0.PrimaryPart or l_Model_0:FindFirstChildWhichIsA("BasePart");
    local v117 = 6.283185307179586 * v115:NextNumber();
    local v118 = math.sin(v117) * math.random(20, 35);
    local v119 = math.cos(v117) * math.random(20, 35);
    local l_Position_0 = l_Model_0.PrimaryPart.Position;
    local v121 = l_Position_0 + Vector3.new(v118, 5, v119);
    local v122 = v121 + Vector3.new(0, 1, 0, 0);
    local v123 = RaycastParams.new();
    v123.FilterDescendantsInstances = v27;
    v123.FilterType = Enum.RaycastFilterType.Include;
    local v124 = workspace:Raycast(v122, Vector3.new(0, -100, 0, 0), v123);
    local v125 = (v124 and v124.Position or v121) + Vector3.new(0, l_Model_0:GetExtentsSize().Y / 4, 0);
    local v126 = math.sqrt(v118 ^ 2 + v119 ^ 2);
    return l_Position_0, l_Position_0:lerp(v125, 0.5) + Vector3.new(0, v126, 0), v125;
end;
v0._connectToPhase = function(v127) --[[ Line: 723 ]] --[[ Name: _connectToPhase ]]
    v127.Maid:GiveTask(v127.PhaseValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 724 ]]
        -- upvalues: v127 (copy)
        v127:_updatePhase();
    end));
    v127:_updatePhase(true);
end;
v0._updatePhase = function(v128, v129) --[[ Line: 732 ]] --[[ Name: _updatePhase ]]
    for v130, v131 in ipairs(v128.PhaseModels) do
        v128:_setPhaseEntryActive(v131, v128.PhaseValue.Value < v130, v129);
    end;
    for _, v133 in ipairs(v128.ParticleEmitters) do
        v133.Enabled = v128.PhaseValue.Value < #v128.PhaseModels;
    end;
end;
v0._setPhaseEntryActive = function(v134, v135, v136, v137) --[[ Line: 745 ]] --[[ Name: _setPhaseEntryActive ]]
    if v135.Active == v136 then
        return;
    else
        v135.Active = v136;
        if v136 == false and not v137 then
            task.spawn(function() --[[ Line: 752 ]]
                -- upvalues: v134 (copy), v135 (copy)
                v134:_dropPhaseModel(v135);
            end);
        end;
        for _, v139 in ipairs(v135.Parts) do
            v139.Part.Transparency = v136 and v139.OriginalTransparency or 1;
            v139.Part.CanCollide = v136 and v139.OriginalCanCollide or false;
            v139.Part.CanQuery = v136 and v139.OriginalCanQuery or false;
            v139.Part.CanTouch = v136 and v139.OriginalCanTouch or false;
        end;
        v135.Hitbox.CanTouch = v136;
        v135.Hitbox.CanQuery = v136;
        if v136 then
            v134.DropPositions[v135.Phase] = nil;
        end;
        return;
    end;
end;
v0._dropPhaseModel = function(v140, v141) --[[ Line: 773 ]] --[[ Name: _dropPhaseModel ]]
    -- upvalues: l_Terrain_0 (copy), l_ReplicatedStorage_0 (copy), v14 (copy), l_TweenService_0 (copy), v30 (copy)
    local v142, v143, v144 = v140:_getPositionForPhase(v141);
    local v145 = v141.Model:Clone();
    v145.Parent = workspace.CurrentCamera;
    v145.PrimaryPart = v145.PrimaryPart or v145:FindFirstChildWhichIsA("BasePart");
    for _, v147 in ipairs(v145:GetChildren()) do
        v147.Anchored = true;
        v147.CanCollide = false;
        v147.CanQuery = false;
        v147.CanTouch = false;
    end;
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Name = "ParticleAttachment";
    l_Attachment_0.WorldPosition = v144;
    l_Attachment_0.Parent = l_Terrain_0;
    for _, v150 in pairs(l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("LargeNodeClassEffects"):GetChildren()) do
        v150:Clone().Parent = l_Attachment_0;
    end;
    l_Attachment_0.HarvestSound:Play();
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = 0;
    v140.Maid:GiveTask(l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 804 ]]
        -- upvalues: v145 (copy), v14 (ref), l_NumberValue_0 (ref), v142 (copy), v143 (copy), v144 (copy)
        local v152 = v145:GetPrimaryPartCFrame() - v145:GetPrimaryPartCFrame().p;
        v145:PivotTo(CFrame.new(v14.quadBezier(l_NumberValue_0.Value, v142, v143, v144)) * v152);
    end));
    local v153 = l_TweenService_0:Create(l_NumberValue_0, v30, {
        Value = 1
    });
    v153:Play();
    v153.Completed:Connect(function() --[[ Line: 813 ]]
        -- upvalues: l_NumberValue_0 (ref), l_Attachment_0 (copy), v140 (copy), v141 (copy), v144 (copy), v145 (copy)
        l_NumberValue_0:Destroy();
        l_NumberValue_0 = nil;
        task.wait(0);
        l_Attachment_0.BubbleParticle:Emit(1);
        l_Attachment_0.RaysParticle:Emit(3);
        l_Attachment_0.SparklesParticle:Emit(8);
        v140.DropPositions[v141.Phase] = v144;
        v145:Destroy();
    end);
end;
v0.YieldForNode = function(v154) --[[ Line: 829 ]] --[[ Name: YieldForNode ]]
    -- upvalues: v35 (copy)
    local v155 = nil;
    repeat
        task.wait();
        v155 = v35[v154];
    until v155 ~= nil;
    return v155;
end;
for v156, v157 in pairs(v31) do
    v157.Name = v156;
    for _, v159 in ipairs(v157.Items) do
        local v160 = string.sub(v159.Name, 1, 9) == "WorldFood" and v28.Food or string.sub(v159.Name, 1, 13) == "WorldResource" and v28.Resources;
        if v160 and v160.Drops[v29] then
            local v161 = tonumber((string.sub(v159.Name, (string.len(v159.Name)))));
            v159.Name = v160.Drops[v29][v161];
        end;
    end;
    v21.setItemTypes(v157.Items);
    v157.ItemWeightedDrops = v22.getWeightedItems(v157.Items);
    if v157.EndDropItems then
        for _, v163 in ipairs(v157.EndDropItems) do
            local v164 = string.sub(v163.Name, 1, 9) == "WorldFood" and v28.Food or string.sub(v163.Name, 1, 13) == "WorldResource" and v28.Resources;
            if v164 and v164.Drops[v29] then
                local v165 = tonumber((string.sub(v163.Name, (string.len(v163.Name)))));
                v163.Name = v164.Drops[v29][v165];
            end;
        end;
        v21.setItemTypes(v157.EndDropItems);
        v157.EndDropItemWeightedDrops = v22.getWeightedItems(v157.EndDropItems);
    end;
end;
if v5 then
    local v166 = v12.GetWorkspaceInteraction("Nodes");
    if v166 then
        local l_Resources_0 = v166:FindFirstChild("Resources");
        local l_Food_0 = v166:FindFirstChild("Food");
        local l_BoneMeal_0 = v166:FindFirstChild("BoneMeal");
        local l_CloverCoins_0 = v166:FindFirstChild("CloverCoins");
        if l_CloverCoins_0 and v11.IsActiveEvent("EventStPatricks") then
            l_CloverCoins_0:Destroy();
            l_CloverCoins_0 = nil;
        end;
        if l_Resources_0 or l_Food_0 or l_BoneMeal_0 or l_CloverCoins_0 then
            for _, v172 in {
                l_Resources_0, 
                l_Food_0, 
                l_BoneMeal_0, 
                l_CloverCoins_0
            } do
                local l_v172_Children_0 = v172:GetChildren();
                local v174 = math.clamp(math.floor(#l_v172_Children_0 / 2), 1, 9999);
                local v175 = {};
                do
                    local l_v175_0 = v175;
                    table.sort(l_v172_Children_0, function(v177, v178) --[[ Line: 895 ]]
                        -- upvalues: l_v175_0 (ref)
                        if not l_v175_0[v177] then
                            l_v175_0[v177] = math.random(0, 1000);
                        end;
                        if not l_v175_0[v178] then
                            l_v175_0[v178] = math.random(0, 1000);
                        end;
                        return l_v175_0[v177] < l_v175_0[v178];
                    end);
                    l_v175_0 = nil;
                    for v179, v180 in ipairs(l_v172_Children_0) do
                        if v180.ClassName == "Model" and v180.PrimaryPart then
                            if v174 < v179 then
                                v180.PrimaryPart:SetAttribute("DeadOnInit", true);
                            end;
                            l_CollectionService_0:AddTag(v180.PrimaryPart, v26.LargeNodeTag);
                        end;
                    end;
                end;
            end;
        end;
    end;
    v34.OnServerEvent:Connect(function(v181, v182, v183, v184) --[[ Line: 925 ]]
        -- upvalues: v18 (copy), v35 (copy), v29 (copy), l_Sonar_0 (copy), v12 (copy), v17 (copy)
        if not v182 or typeof(v182) ~= "Instance" then
            return;
        elseif not v183 or typeof(v183) ~= "number" then
            return;
        elseif not v184 or typeof(v184) ~= "number" then
            return;
        else
            local v185 = v18.getWrapperFromPlayer(v181);
            if not v185 then
                return;
            else
                local v186 = v35[v182];
                if not v186 then
                    return;
                else
                    local v187 = v186.Rewards[v181] and v186.Rewards[v181][v183];
                    if not v187 then
                        return;
                    elseif not v187[v184] then
                        return;
                    else
                        local v188 = v187[v184];
                        if v188.ItemType == "Currency" and v188.Name == "Snowflakes" and v29 == "Christmas2025" then
                            l_Sonar_0("SnowGlobeManager").SnowflakesGiven(v185, v188.Amount, "LargeNode");
                        end;
                        v185:GiveItem(v188.ItemType, v188.Name, v188.Amount, "LargeNode");
                        v185.QuestsWrapper.EventSignal:Fire("HarvestPickUp_" .. v188.Name, v188.Amount);
                        v185.QuestsWrapper.EventSignal:Fire("HarvestFoodOrResourceInWorld_" .. v29, v188.Amount);
                        local v189 = v12.GetObjectFromName(v188.Name);
                        if table.find({
                            "Food", 
                            "Resources"
                        }, v189.Category) then
                            v17.IncrementProgress(v181, {
                                Type = ("Harvest%*"):format(v189.Category), 
                                Object = v188.Name, 
                                Amount = v188.Amount
                            });
                        end;
                        v17.IncrementProgress(v181, {
                            Type = "Harvest", 
                            Object = v188.Name, 
                            Amount = v188.Amount
                        });
                        v187[v184] = nil;
                        if not next(v187) then
                            v186.Rewards[v181][v183] = nil;
                        end;
                        return;
                    end;
                end;
            end;
        end;
    end);
else
    v34.OnClientEvent:Connect(function(v190, v191, v192) --[[ Line: 987 ]]
        -- upvalues: v35 (copy), v14 (copy), v34 (copy)
        local v193 = nil;
        if v190 then
            local v194 = v35[v190];
            if v194 then
                local v195 = tick();
                while true do
                    v193 = v194.DropPositions[v191];
                    if not v193 and tick() - v195 <= 4 then
                        task.wait();
                    else
                        break;
                    end;
                end;
            end;
        end;
        v193 = v193 or game.Players.LocalPlayer.Character.PrimaryPart.Position;
        for v196, v197 in pairs(v192) do
            v14.new(v197, v193, function() --[[ Line: 1009 ]]
                -- upvalues: v34 (ref), v190 (copy), v191 (copy), v196 (copy)
                v34:FireServer(v190, v191, v196);
            end, nil, nil);
        end;
    end);
end;
v7.new(v26.LargeNodeTag, v0):Init();
return v0;