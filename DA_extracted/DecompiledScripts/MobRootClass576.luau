local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_PathfindingService_0 = game:GetService("PathfindingService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("GameUtils");
if not v6.GetWorkspaceInteraction("Nodes"):FindFirstChild("Mobs") then
    return v0;
else
    local v7 = l_Sonar_0("CombatService");
    local v8 = l_Sonar_0("EventUtils");
    local v9 = l_Sonar_0("LevelUtils");
    local v10 = l_Sonar_0("Maid");
    local v11 = l_Sonar_0("MathUtils");
    local v12 = l_Sonar_0("PlayerUtils");
    local v13 = l_Sonar_0("Signal");
    local v14 = l_Sonar_0("StorageUtils");
    local v15 = l_Sonar_0("TutorialService");
    local v16 = l_Sonar_0("WorldService");
    local v17 = l_RunService_0:IsServer();
    local v18 = l_Sonar_0("Constants");
    local v19 = l_Sonar_0(v14.Get("Mobs"));
    local _ = v16.GetWorldName();
    if v19.WORLD_MOB_TYPES.NewMobWorld then
        return v0;
    else
        local _ = v18.PlayerWrappers;
        local l_MobRoots_0 = v18.MobRoots;
        local v23 = not v17 and l_Sonar_0("PlayerWrapper").GetClient();
        local l_Mobs_0 = v6.GetWorkspaceInteraction("Nodes"):WaitForChild("Mobs");
        local v25 = v17 and Instance.new("Folder") or l_Mobs_0:WaitForChild("ActiveMobs");
        v25.Name = "ActiveMobs";
        v25.Parent = l_Mobs_0;
        local v26 = v17 and Instance.new("Folder") or v25:WaitForChild("Local");
        v26.Name = "Local";
        v26.Parent = v25;
        local v27 = v17 and Instance.new("Folder") or v25:WaitForChild("Global");
        v27.Name = "Global";
        v27.Parent = v25;
        local _ = function(v28) --[[ Line: 69 ]] --[[ Name: getMobFromType ]]
            -- upvalues: v19 (copy)
            local v29 = nil;
            for _, v31 in pairs(v19) do
                v29 = v31.Mobs[v28];
                if v29 then
                    return v29;
                end;
            end;
        end;
        local function v35() --[[ Line: 81 ]] --[[ Name: runLoop ]]
            -- upvalues: l_MobRoots_0 (copy)
            for _, v34 in pairs(l_MobRoots_0) do
                v34.UpdateSignal:Fire();
            end;
        end;
        local function _(v36, v37) --[[ Line: 88 ]] --[[ Name: getPointOnCircle ]]
            return (Vector3.new(math.cos((math.rad(v37))) * v36, 0, math.sin((math.rad(v37))) * v36));
        end;
        v0.new = function(v39) --[[ Line: 92 ]] --[[ Name: new ]]
            -- upvalues: v0 (copy), v10 (copy), v17 (copy), v19 (copy), l_PathfindingService_0 (copy), v26 (copy), v27 (copy), v18 (copy), v13 (copy), l_CollectionService_0 (copy), l_MobRoots_0 (copy)
            local v40 = false;
            local v41 = setmetatable(v39, v0);
            v41.Maid = v10.new();
            assert(v41.NodePart, "No Node Part found for Mob, must be BasePart");
            v41.IsLocal = not v17;
            local l_MobData_0 = v41.MobData;
            if not l_MobData_0 then
                local l_MobType_0 = v41.MobType;
                local v44 = nil;
                for _, v46 in pairs(v19) do
                    v44 = v46.Mobs[l_MobType_0];
                    if v44 then
                        l_MobData_0 = v44;
                        v40 = true;
                    end;
                    if v40 then
                        break;
                    end;
                end;
                if not v40 then
                    l_MobData_0 = nil;
                end;
            end;
            v40 = false;
            v41.MobData = l_MobData_0;
            v41.MobModel = v41.MobData.Model;
            v41.Level = v41.Level or v41.MobData.Level;
            v41.ChaseRange = v41.TargetRange or 35;
            v41.TargetRange = v41.TargetRange or 75;
            v41.PercentageDamageTo = v41.PercentageDamageTo or v41.MobData.PercentageDamageTo;
            v41.PercentageDamage = v41.PercentageDamage or v41.MobData.PercentageDamage;
            v41.NodeSize = (v41.NodePart:IsA("Attachment") and v41.NodePart.Parent or v41.NodePart).Size.Magnitude * 2;
            v41.OriginPosition = v39.Position or v41.NodePart:IsA("Attachment") and v41.NodePart.WorldPosition or v41.NodePart.Position;
            v41.PrimaryPart = v41.MobModel.PrimaryPart:Clone();
            v41.PrimaryPart.Anchored = true;
            v41.PrimaryPart.BrickColor = BrickColor.Red();
            v41.PrimaryPart.Transparency = 1;
            v41.PrimaryPart.Name = v41.MobType;
            v41.PrimaryPart:ClearAllChildren();
            if v41.KeepRendered then
                v41.PrimaryPart:SetAttribute("KeepRendered", true);
            end;
            v41.Extents = v41.MobModel:GetExtentsSize();
            v41.Path = l_PathfindingService_0:CreatePath({
                AgentRadius = math.floor(v41.PrimaryPart.Size.X), 
                AgentHeight = math.floor(v41.PrimaryPart.Size.Y), 
                AgentCanJump = false
            });
            v41.PrimaryPart.Position = v41.OriginPosition;
            v41.PrimaryPart.CFrame = v41.PrimaryPart.CFrame * CFrame.Angles(0, math.rad((math.random(1, 360))), 0);
            v41.PrimaryPart.Parent = v41.IsLocal and v26 or v27;
            v41.Maid:GiveTask(v41.PrimaryPart);
            v41.DeadValue = Instance.new("BoolValue");
            v41.DeadValue.Name = "Dead";
            v41.DeadValue.Parent = v41.PrimaryPart;
            v41.HitWithBreath = false;
            v41.Maid:GiveTask(v41.DeadValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 150 ]]
                -- upvalues: v41 (copy)
                if not v41.DeadValue.Value then
                    return;
                else
                    v41:_dead();
                    return;
                end;
            end));
            v41.LevelValue = Instance.new("IntValue");
            v41.LevelValue.Name = "Level";
            v41.LevelValue.Value = v41.Level;
            v41.LevelValue.Parent = v41.PrimaryPart;
            v41.HealthValue = Instance.new("IntValue");
            v41.HealthValue.Name = "Health";
            v41.HealthValue.Parent = v41.PrimaryPart;
            v41.MaxHealthValue = Instance.new("IntValue");
            v41.MaxHealthValue.Value = v41:_getHealth();
            v41.MaxHealthValue.Name = "MaxHealth";
            v41.MaxHealthValue.Parent = v41.HealthValue;
            v41.HealthValue.Value = v41.MaxHealthValue.Value;
            v41.DamageAmount = v18.CalculateMobDamage(v41.Level);
            v41.AttackValue = Instance.new("IntValue");
            v41.AttackValue.Name = "LastAttack";
            v41.AttackValue.Parent = v41.PrimaryPart;
            v41.TargetValue = Instance.new("ObjectValue");
            v41.TargetValue.Name = "Target";
            v41.TargetValue.Parent = v41.PrimaryPart;
            v41.UpdateSignal = v13.new();
            v41.Maid:GiveTask(v41.UpdateSignal);
            v41.Maid:GiveTask(v41.UpdateSignal:Connect(function() --[[ Line: 188 ]]
                -- upvalues: v41 (copy)
                v41:_update();
            end));
            l_CollectionService_0:AddTag(v41.PrimaryPart, v18.MobTag);
            l_MobRoots_0[v41.PrimaryPart] = v41;
            return v41;
        end;
        v0.Destroy = function(v47) --[[ Line: 214 ]] --[[ Name: Destroy ]]
            -- upvalues: l_MobRoots_0 (copy)
            l_MobRoots_0[v47.PrimaryPart] = nil;
            v47.Maid:Destroy();
            setmetatable(v47, nil);
        end;
        v0._getHealth = function(v48) --[[ Line: 221 ]] --[[ Name: _getHealth ]]
            -- upvalues: v18 (copy)
            local v49 = v48.MobData.Elite and v18.MobEliteMultipliers.Health or 1;
            return v18.CalculateMobHealth(v48.Level) * v49;
        end;
        v0._hasDiedToPlayer = function(v50) --[[ Line: 227 ]] --[[ Name: _hasDiedToPlayer ]]
            return v50.LastDragonWhoHit and v50.LastPlayerWhoHit;
        end;
        v0._dead = function(v51) --[[ Line: 231 ]] --[[ Name: _dead ]]
            -- upvalues: v8 (copy)
            v8.removeAllTags(v51.PrimaryPart);
            if v51.Spawner then
                v51.Spawner.OnDeathSignal:Fire({
                    MobType = v51.MobType, 
                    MobIndex = v51.PrimaryPart, 
                    Level = v51.Level, 
                    Experience = v51.MobData.Experience, 
                    Player = v51.LastPlayerWhoHit, 
                    Dragon = v51.LastDragonWhoHit and v51.LastDragonWhoHit.DragonValue, 
                    HitWithBreath = v51.HitWithBreath
                });
            end;
            if v51.OnDeath then
                task.spawn(v51.OnDeath);
            end;
            task.delay(1, function() --[[ Line: 253 ]]
                -- upvalues: v51 (copy)
                v51.PrimaryPart:Destroy();
                v51:Destroy();
            end);
        end;
        v0.MoveTo = function(v52, v53, v54) --[[ Line: 259 ]] --[[ Name: MoveTo ]]
            if not v54 then
                v52.PrimaryPart.Position = v53 * Vector3.new(1, 1, 1, 0) + Vector3.new(0, v52.PrimaryPart.Size.Y + 0.5, 0);
                return;
            else
                v52.PrimaryPart.Position = v53;
                return;
            end;
        end;
        v0._move = function(v55, v56) --[[ Line: 267 ]] --[[ Name: _move ]]
            -- upvalues: l_RunService_0 (copy)
            local l_Position_0 = v55.PrimaryPart.Position;
            if (l_Position_0 - v56).Magnitude < 0.1 then
                return;
            else
                v55.Moving = true;
                v55.UpdateTicket = tick();
                local v58 = v55.ChaseData and v55.ChaseData.Offset or Vector3.new();
                v55.Path:ComputeAsync(l_Position_0, v56 + v58);
                local l_Waypoints_0 = v55.Path:GetWaypoints();
                wait();
                local v60 = #l_Waypoints_0;
                local l_UpdateTicket_0 = v55.UpdateTicket;
                for v62 = 1, v60 do
                    if v55.MoveTo then
                        if v55.UpdateTicket ~= l_UpdateTicket_0 then
                            return;
                        else
                            v55:MoveTo(l_Waypoints_0[v62].Position, true);
                            for _ = 1, 10 do
                                l_RunService_0.Heartbeat:Wait();
                            end;
                            if v62 == v60 then
                                v55.Moving = false;
                            else
                                wait();
                                v55.Moving = true;
                            end;
                        end;
                    else
                        break;
                    end;
                end;
                wait();
                v55.Moving = false;
                return;
            end;
        end;
        v0._update = function(v64, _) --[[ Line: 313 ]] --[[ Name: _update ]]
            -- upvalues: l_MobRoots_0 (copy)
            if v64.DeadValue.Value then
                return;
            elseif not v64.GetNearestPlayer then
                return;
            else
                local l_Target_0 = v64.Target;
                local l_v64_NearestPlayer_0, v68 = v64:GetNearestPlayer();
                v64.Target = l_v64_NearestPlayer_0;
                local v69 = nil;
                if not v64.AlwaysChase and (l_Target_0 and not l_v64_NearestPlayer_0 or v64.ChaseData and v64.ChaseData.Player == l_v64_NearestPlayer_0 and v64.ChaseData.CloseTimestamp - tick() > 5) then
                    v64.IdlePosition = v64.OriginPosition;
                    v69 = v64.IdlePosition;
                    v64.TargetValue.Value = nil;
                elseif l_v64_NearestPlayer_0 then
                    local v70 = 1;
                    local v71 = 1;
                    local l_PrimaryPart_0 = l_v64_NearestPlayer_0.PrimaryPart;
                    local l_Magnitude_0 = (l_PrimaryPart_0.Size * Vector3.new(1, 0, 1, 0)).Magnitude;
                    local v74 = math.max(l_Magnitude_0 / 22, 0.3);
                    if v64.AlwaysChase or v68 < v64.ChaseRange * v74 then
                        for _, v76 in pairs(l_MobRoots_0) do
                            if v76.ChaseData == v64.ChaseData then
                                v71 = v70;
                            elseif v76.ChaseData and v76.ChaseData.Player == l_v64_NearestPlayer_0 then
                                v70 = v70 + 1;
                            end;
                        end;
                        v64.ChaseData = {
                            CloseTimestamp = tick(), 
                            Player = l_v64_NearestPlayer_0, 
                            Offset = Vector3.new()
                        };
                    end;
                    local v77 = v64.AbsoluteMinDistance or 50;
                    local v78 = math.max(l_Magnitude_0 * 1.25 + v64.Extents.Magnitude / 2.5, v77);
                    local v79 = 360 / v70 * v71;
                    local v80 = Vector3.new(math.cos((math.rad(v79))) * v78, 0, math.sin((math.rad(v79))) * v78);
                    v79 = math.random(1, 2);
                    do
                        local l_v79_0 = v79;
                        if (v68 <= v78 * (1.5 * l_v79_0 ^ 1.5) * v74 or v68 <= v77) and not v64.Moving then
                            v64.LastAttack = v64.LastAttack or 0;
                            if tick() - v64.LastAttack > 1.5 then
                                v64.LastAttack = tick();
                                if v64.Moving then
                                    l_v79_0 = 1;
                                end;
                                v64.AttackValue.Value = l_v79_0;
                                task.delay(0.35 * l_v79_0, function() --[[ Line: 379 ]]
                                    -- upvalues: v64 (copy), l_v79_0 (ref), l_v64_NearestPlayer_0 (copy)
                                    if not v64.DamageTo then
                                        return;
                                    else
                                        v64.AttackValue.Value = -1;
                                        v64.LastAttack = tick();
                                        local v82 = 1;
                                        if l_v79_0 == 2 then
                                            v82 = v82 + 1;
                                        end;
                                        v64:DamageTo(l_v64_NearestPlayer_0, v64.DamageAmount);
                                        return;
                                    end;
                                end);
                            end;
                            v69 = nil;
                        end;
                        if v64.ChaseData then
                            v64.ChaseData.Offset = v80;
                        end;
                        v69 = l_PrimaryPart_0.Position + l_PrimaryPart_0.Velocity * 0.75;
                        v64.TargetValue.Value = l_v64_NearestPlayer_0.PrimaryPart;
                    end;
                else
                    v69 = v64.PrimaryPart.Position;
                    v64.TargetValue.Value = nil;
                end;
                v64:_move(v69);
                return;
            end;
        end;
        v0._getPlayers = function(v83) --[[ Line: 416 ]] --[[ Name: _getPlayers ]]
            -- upvalues: v12 (copy)
            if v83.GetPlayers then
                return v83.GetPlayers();
            else
                return v12.GetAlivePlayersWithWrapper();
            end;
        end;
        v0.CanGetDamaged = function(v84, v85) --[[ Line: 425 ]] --[[ Name: CanGetDamaged ]]
            -- upvalues: v15 (copy)
            if v84.DeadValue.Value then
                return;
            elseif not v15.HasCompletedPrimaryTutorial(v85) then
                return;
            else
                return true;
            end;
        end;
        v0.Heal = function(v86, v87) --[[ Line: 438 ]] --[[ Name: Heal ]]
            -- upvalues: v7 (copy)
            if v86.HealthValue.Value + v87 >= v86.MaxHealthValue.Value then
                v87 = v86.MaxHealthValue.Value - v86.HealthValue.Value;
            end;
            v86.HealthValue.Value = math.min(v86.MaxHealthValue.Value, v86.HealthValue.Value + v87);
            v7.ReplicateDamage("Mobs", {
                Index = v86.PrimaryPart, 
                DamageType = "Heal", 
                Amount = v87, 
                Focus = true
            }, v86.PrimaryPart.Position);
        end;
        v0._getDamageToMob = function(v88, v89, v90) --[[ Line: 454 ]] --[[ Name: _getDamageToMob ]]
            -- upvalues: v18 (copy), v11 (copy)
            v89 = if v88.PercentageDamageTo then v88.MaxHealthValue.Value * v88.PercentageDamageTo else v18.CalculateMobDamageReceivedDampener(v89, v88.Level, v90.CombatLevelValue.Value);
            v89 = v18.CalculateDamageDeviation(v89);
            return (v11.round(v89));
        end;
        v0.GetDamageAfterResistance = function(v91, v92, v93) --[[ Line: 468 ]] --[[ Name: GetDamageAfterResistance ]]
            -- upvalues: v11 (copy)
            local v94 = v91.MobData.IgnoreLevelMultiplier or 0;
            return v11.map(v94, 0, 1, v92, v93);
        end;
        v0._getDamageToEntity = function(v95, v96, v97) --[[ Line: 474 ]] --[[ Name: _getDamageToEntity ]]
            -- upvalues: v9 (copy)
            if v95.PercentageDamage then
                return v96.MaxHealthValue.Value * v95.PercentageDamage;
            else
                if v96.DragonValue then
                    v97 = v97 * v9.GetStat(v96.DragonValue, v96.SpeciesData, "DamageTaken");
                end;
                return v97;
            end;
        end;
        v0.Damage = function(v98, v99, v100, v101, v102) --[[ Line: 492 ]] --[[ Name: Damage ]]
            -- upvalues: v7 (copy)
            v99 = v98:_getDamageToMob(v99, v102);
            if v100 ~= "Critical" then
                v98.HitWithBreath = true;
            end;
            if v98.HealthValue.Value - v99 <= 0 then
                v99 = v98.HealthValue.Value;
            end;
            v98.LastPlayerWhoHit = v101;
            v98.LastDragonWhoHit = v102;
            v98.TimeHitAt = tick();
            v98.HealthValue.Value = math.max(0, v98.HealthValue.Value - v99);
            v98.DeadValue.Value = v98.HealthValue.Value == 0;
            v7.ReplicateDamage("Mobs", {
                Index = v98.PrimaryPart, 
                DamageType = v100, 
                Amount = v99, 
                Player = v101
            }, v98.PrimaryPart.Position);
            if v98.OnDamage then
                v98.OnDamage(v101, v99);
            end;
            return true;
        end;
        v0.DamageTo = function(v103, v104, v105) --[[ Line: 528 ]] --[[ Name: DamageTo ]]
            if not v104 then
                return;
            elseif v103.DeadValue.Value then
                return;
            elseif v103.IsLocal then
                return;
            elseif v103.DoDamageTo then
                v103.DoDamageTo(v104, v103:_getDamageToEntity(v104, v105));
                return;
            elseif not v104.CanGetDamaged then
                return;
            elseif not v104:CanGetDamaged() then
                return;
            else
                v104:Damage(v104.DragonId and v103:_getDamageToEntity(v104, v105), "Hit");
                return;
            end;
        end;
        v0.GetNearestPlayer = function(v106) --[[ Line: 555 ]] --[[ Name: GetNearestPlayer ]]
            -- upvalues: v18 (copy), v23 (copy), v15 (copy)
            local l_TargetRange_0 = v106.TargetRange;
            local v108 = nil;
            local v109 = nil;
            if (v106.PrimaryPart.Position - v106.OriginPosition).Magnitude > v106.NodeSize and not v106.AlwaysChase then
                return nil, nil;
            else
                if v106.LastDragonWhoHit and tick() - v106.TimeHitAt < 10 and not v106.IgnoreLastHits then
                    local l_DragonModel_0 = v106.LastDragonWhoHit.DragonModel;
                    if l_DragonModel_0 and l_DragonModel_0.PrimaryPart then
                        local _ = (l_DragonModel_0.PrimaryPart.Size * Vector3.new(1, 0, 1, 0)).Magnitude / 22 or 1;
                        local l_Magnitude_1 = (l_DragonModel_0.PrimaryPart.Position - v106.PrimaryPart.Position).Magnitude;
                        return v106.LastDragonWhoHit, l_Magnitude_1;
                    end;
                end;
                for _, v114 in pairs(v106:_getPlayers()) do
                    if v114.PrimaryPart and v114:CanGetDamaged() then
                        local l_CurrentDragon_0 = v114.CurrentDragon;
                        if l_CurrentDragon_0 and l_CurrentDragon_0.Destroy and not v106.IsLocal and not l_CurrentDragon_0:CanGetDamaged() then
                            l_CurrentDragon_0 = nil;
                        end;
                        local v116 = l_CurrentDragon_0 and l_CurrentDragon_0.PrimaryPart or v114.PrimaryPart;
                        if v116 then
                            local l_Magnitude_2 = (v116.Size * Vector3.new(1, 0, 1, 0)).Magnitude;
                            local v118 = l_CurrentDragon_0 and l_Magnitude_2 / 22 or 1;
                            local l_Magnitude_3 = (v116.Position - v106.PrimaryPart.Position).Magnitude;
                            if l_Magnitude_3 < l_TargetRange_0 * v118 then
                                v108 = l_CurrentDragon_0 or v114;
                                l_TargetRange_0 = l_Magnitude_3;
                                v109 = l_CurrentDragon_0;
                            end;
                        end;
                    end;
                end;
                if v106.TargetRange <= l_TargetRange_0 then
                    return nil, 75;
                else
                    local v120 = nil;
                    local v121 = 75;
                    if v106.IsLocal then
                        if not v109 then
                            for _, v123 in pairs(v18.Dragons) do
                                if v123.Player == v23.Player and not v123.InYouth and not v123.DeadValue.Value and v15.HasCompletedPrimaryTutorial(v23) then
                                    local v124 = (v123.PrimaryPart.Size * Vector3.new(1, 0, 1, 0)).Magnitude / 22;
                                    local l_Magnitude_4 = (v123.PrimaryPart.Position - v106.PrimaryPart.Position).Magnitude;
                                    if l_Magnitude_4 < v121 * v124 then
                                        v121 = l_Magnitude_4;
                                        v120 = v123;
                                    end;
                                end;
                            end;
                        end;
                    elseif not v109 and v108 and v108.GetGrownDragons then
                        for _, v127 in pairs(v108:GetGrownDragons()) do
                            if not v127 or not v127.Destroy or v127:CanGetDamaged() then
                                local v128 = (v127.PrimaryPart.Size * Vector3.new(1, 0, 1, 0)).Magnitude / 22;
                                local l_Magnitude_5 = (v127.PrimaryPart.Position - v106.PrimaryPart.Position).Magnitude;
                                if l_Magnitude_5 < v121 * v128 then
                                    v121 = l_Magnitude_5;
                                    v120 = v127;
                                end;
                            end;
                        end;
                    end;
                    return v109 or v120, v120 and v121 or l_TargetRange_0;
                end;
            end;
        end;
        v0.getMobRootFromIndex = function(v130) --[[ Line: 661 ]] --[[ Name: getMobRootFromIndex ]]
            -- upvalues: l_MobRoots_0 (copy)
            return l_MobRoots_0[v130];
        end;
        v8.spawnLoop(v35, 1);
        if v17 then
            v7.SetEntityFunction("Mobs", "Get", v0.getMobRootFromIndex);
        end;
        return v0;
    end;
end;