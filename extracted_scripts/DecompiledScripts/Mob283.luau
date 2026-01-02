local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("CombatService");
local v4 = l_Sonar_0("DragonClass");
local v5 = l_Sonar_0("EventService");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("MathUtils");
local v8 = l_Sonar_0("PlayerWrapper");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("Table");
local _ = l_Sonar_0("TutorialService");
local v12 = l_Sonar_0("LevelUtils");
local v13 = l_Sonar_0("MobStateEffects");
local v14 = l_Sonar_0("Constants");
local v15 = {
    AllMobs = {}
};
local l_PlayerOctree_0 = v8.PlayerOctree;
local l_DragonsOctree_0 = v4.DragonsOctree;
local v18 = l_RunService_0:IsServer();
local l_WORLD_MOB_TYPES_0 = l_Sonar_0(v9.Get("Mobs")).WORLD_MOB_TYPES;
local l_MobRoots_0 = v14.MobRoots;
local v21 = nil;
local v22 = 0;
local function _(v23, v24) --[[ Line: 44 ]] --[[ Name: taskLoop ]]
    -- upvalues: l_RunService_0 (copy)
    v24 = v24 or 0;
    local v25 = tick();
    return (l_RunService_0.Heartbeat:Connect(function() --[[ Line: 59 ]]
        -- upvalues: v25 (ref), v24 (ref), v23 (copy)
        local v26 = tick();
        if v25 < v26 then
            v25 = v26 + v24;
            v23();
        end;
    end));
end;
if l_RunService_0:IsServer() then
    v21 = Instance.new("Folder");
    v21.Name = "MobFolder";
    v21.Parent = workspace;
    local function v38() --[[ Line: 76 ]]
        -- upvalues: v15 (copy), v14 (copy), l_PlayerOctree_0 (copy)
        for v28, v29 in v15.AllMobs do
            if not v29.Dead then
                local l_Position_0 = v28.Position;
                local l_Y_0 = l_Position_0.Y;
                local v32 = v29.initPos.Y - 300;
                local l_MIN_WORLD_Y_0 = v14.MIN_WORLD_Y;
                local v34 = false;
                if v29.MobData.TeleportToSpawnDistance then
                    v34 = (l_Position_0 - v29.initPos).Magnitude >= v29.MobData.TeleportToSpawnDistance;
                end;
                if v34 or l_Y_0 <= v32 or l_Y_0 <= l_MIN_WORLD_Y_0 then
                    v29:_teleport();
                    l_Position_0 = v28.Position;
                end;
                if v29.awake then
                    local v35 = l_PlayerOctree_0:RadiusSearch(l_Position_0, v29.MobData.AwakeMaxRange);
                    if not next(v35) and math.abs(v28.Velocity.Y) < 5 then
                        v29:sleep();
                    end;
                    v29.nearby = v35;
                elseif v29.AutoDespawnTime and v29._sleepStartTime and tick() - v29._sleepStartTime >= v29.AutoDespawnTime then
                    v29:Destroy();
                    continue;
                else
                    local v36 = l_PlayerOctree_0:RadiusSearch(l_Position_0, v29.MobData.AsleepMinRange);
                    if next(v36) then
                        v29._stuckFrames = 0;
                        v29:wake();
                    elseif math.abs(l_Y_0 - v29.initPos.Y) > 55 then
                        if (l_Position_0 - v29._lastPosition).Magnitude < 15 then
                            v29._stuckFrames = v29._stuckFrames + 1;
                        else
                            v29._stuckFrames = 0;
                        end;
                        local v37 = not v29:get("TamingId") or workspace:GetServerTimeNow() >= (v29:get("TamingTimerEnd") or 10);
                        if v29._stuckFrames > 10 and v37 then
                            v29:_teleport();
                        end;
                    end;
                end;
                v29._lastPosition = l_Position_0;
            end;
        end;
    end;
    local v39 = 2 or 0;
    local v40 = tick();
    local l_v38_0 = v38 --[[ copy: 24 -> 28 ]];
    do
        local l_v39_0, l_v40_0 = v39, v40;
        local _ = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 59 ]]
            -- upvalues: l_v40_0 (ref), l_v39_0 (ref), l_v38_0 (copy)
            local v44 = tick();
            if l_v40_0 < v44 then
                l_v40_0 = v44 + l_v39_0;
                l_v38_0();
            end;
        end);
    end;
    pcall(function() --[[ Line: 146 ]]
        game:GetService("PhysicsService"):RegisterCollisionGroup("Mobs");
        game:GetService("PhysicsService"):RegisterCollisionGroup("MobBlocker");
        game:GetService("PhysicsService"):CollisionGroupSetCollidable("Mobs", "Mobs", false);
        game:GetService("PhysicsService"):CollisionGroupSetCollidable("Mobs", "Players", false);
        game:GetService("PhysicsService"):CollisionGroupSetCollidable("Mobs", "Dragons", false);
        game:GetService("PhysicsService"):CollisionGroupSetCollidable("MobBlocker", "Players", false);
        game:GetService("PhysicsService"):CollisionGroupSetCollidable("MobBlocker", "Dragons", false);
    end);
end;
local v67 = {
    idle = function(v46, v47) --[[ Line: 161 ]] --[[ Name: idle ]]
        -- upvalues: l_RunService_0 (copy)
        local v48 = false;
        if v46.MobData.DormantIdle and tick() - (v46.LastDormantTime or 0) > v46.MobData.DormantIdle then
            v48 = true;
        end;
        if v48 then
            v46:enterState("dormant");
            return false;
        else
            v47:GiveTask(task.spawn(function() --[[ Line: 175 ]]
                -- upvalues: v46 (copy)
                local v49 = Random.new();
                local l_MaxWanderDistance_0 = v46.MaxWanderDistance;
                local v51 = v46.initPos + Vector3.new(v49:NextNumber(-l_MaxWanderDistance_0, l_MaxWanderDistance_0), v46.CanFly and v49:NextNumber(10, 35) or 0, v49:NextNumber(-l_MaxWanderDistance_0, l_MaxWanderDistance_0));
                local _ = v46:walkToPosition(v51, v46.MobData.MoveSpeed * 0.6, 4);
                task.wait(math.random(5, 10));
                v46:enterState("idle");
            end));
            local v53 = nil;
            local function v58() --[[ Line: 203 ]]
                -- upvalues: v53 (ref), v46 (copy), v47 (copy)
                if v53 then
                    return;
                else
                    if v46.Maid.stateMaid ~= v47 then
                        warn("Late call; this shouldnt happen");
                    end;
                    if v46._destroyed then
                        return;
                    else
                        local l_Position_1 = v46.adornee.Position;
                        local l_v46_Nearby_0 = v46:GetNearby(l_Position_1);
                        if next(l_v46_Nearby_0) then
                            for _, v57 in l_v46_Nearby_0 do
                                if v57.PrimaryPart then
                                    v46:enterState("aggro", v57);
                                    return;
                                end;
                            end;
                        end;
                        return;
                    end;
                end;
            end;
            local v59 = 0.2 or 0;
            local v60 = tick();
            local v61;
            do
                local l_v59_0, l_v60_0 = v59, v60;
                v61 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 59 ]]
                    -- upvalues: l_v60_0 (ref), l_v59_0 (ref), v58 (copy)
                    local v64 = tick();
                    if l_v60_0 < v64 then
                        l_v60_0 = v64 + l_v59_0;
                        v58();
                    end;
                end);
            end;
            v47:GiveTask(v61);
            v47:GiveTask(function() --[[ Line: 227 ]]
                -- upvalues: v53 (ref)
                v53 = true;
            end);
            return;
        end;
    end, 
    dormant = function(v65, v66) --[[ Line: 232 ]] --[[ Name: dormant ]]
        v66:GiveTask(task.spawn(function() --[[ Line: 233 ]]
            -- upvalues: v65 (copy)
            task.wait(math.random(5, 10));
            v65:enterState("idle");
        end));
    end
};
local function _(v68, v69) --[[ Line: 239 ]] --[[ Name: ragdoll ]]
    if v68.MobData.Ragdolls then
        local v70 = v68.adornee.Position - v69.PrimaryPart.Position;
        if not v69.Humanoid:HasTag("Ragdoll") and v70.Magnitude <= 27.5 then
            v68:set("Bucking", true);
            task.wait(0.5);
            v68:set("Bucking", nil);
        end;
    end;
end;
v67.attack = function(v72, v73, v74) --[[ Line: 250 ]] --[[ Name: attack ]]
    -- upvalues: v10 (copy)
    if not v72.nearby or not next(v72.nearby) then
        v72:enterState("idle");
        return;
    else
        local l_v72_Nearby_0 = v72:GetNearby(v72.adornee.Position);
        if not next(l_v72_Nearby_0) then
            if v74 then
                v72:enterState("aggro", v74);
                return;
            else
                v72:enterState("idle");
                return;
            end;
        else
            local l_Far_0 = v72.MobData.Attacks.Far;
            local v77 = l_v72_Nearby_0[math.random(1, #l_v72_Nearby_0)];
            if v72.MobData.Attacks.Close then
                local v78 = {};
                local l_Magnitude_0 = (v77.PrimaryPart.Position - v72.adornee.Position).Magnitude;
                for _, v81 in v72.MobData.Attacks.Close do
                    if l_Magnitude_0 <= (v72.MobData.AttacksData[v81].Range or 1e999) then
                        table.insert(v78, v81);
                    end;
                end;
                if next(v78) then
                    l_Far_0 = v78;
                end;
            end;
            l_Far_0 = v10.DeepCopy(l_Far_0);
            for v82 = 1, #l_Far_0 do
                local v83 = #l_Far_0 - v82 + 1;
                local v84 = l_Far_0[v83];
                local v85 = v72.MobData.AttacksData[v84];
                if v85.Range and (v77.PrimaryPart.Position - v72.adornee.Position).Magnitude > v85.Range then
                    table.remove(l_Far_0, v83);
                end;
            end;
            if not next(l_Far_0) then
                v72:enterState("idle");
                return;
            else
                local v86 = l_Far_0[math.random(1, #l_Far_0)];
                v72:lookAtPosition(v77.PrimaryPart.Position);
                v72.TargetValue.Value = v77 and v77.DragonModel;
                v72:set("Attacking", v86);
                local v87 = v72.MobData.AttacksData[v86];
                if v87.Cooldown then
                    v72.AttackCooldown = tick() + v87.Cooldown;
                end;
                v73:GiveTask(task.spawn(function() --[[ Line: 317 ]]
                    -- upvalues: v87 (copy), v72 (copy)
                    task.wait(v87.AnimationLength or 1);
                    v72:enterState("idle");
                end));
                v73:GiveTask(function() --[[ Line: 343 ]]
                    -- upvalues: v72 (copy)
                    v72:set("Attacking", nil);
                end);
                return;
            end;
        end;
    end;
end;
v67.aggro = function(v88, v89, v90) --[[ Line: 348 ]] --[[ Name: aggro ]]
    v88.LastDormantTime = tick();
    v88:set("Aggroing", true);
    v89:GiveTask(task.spawn(function() --[[ Line: 352 ]]
        -- upvalues: v90 (copy), v88 (copy)
        local l_PrimaryPart_0 = v90.PrimaryPart;
        if not l_PrimaryPart_0 then
            v88:enterState("idle");
            return;
        else
            local v92 = v88.MobData.MoveSpeed * 1;
            local l_Magnitude_1 = (v88.adornee.Position - l_PrimaryPart_0.Position).Magnitude;
            local v94 = false;
            local v95 = if v88.CanFly then Vector3.new(0, 15, 0, 0) else Vector3.new(0, 0, 0, 0);
            if v88.MobData.AttackDistance < l_Magnitude_1 then
                local v96 = (CFrame.lookAt(v88.adornee.Position, l_PrimaryPart_0.Position) * CFrame.new(0, 0, -(l_Magnitude_1 - v88.MobData.AttackDistance * 0.75))).Position + v95;
                v94 = v88:walkToPosition(v96, v92, 3);
            else
                v94 = v88:walkToPosition(v88.adornee.Position, v92, 3);
                v88:lookAtPosition(l_PrimaryPart_0.Position);
            end;
            if v94 then
                v88:enterState("attack");
                return;
            elseif v90 and v90.PrimaryPart and v88:_canAttackTarget(v90) then
                v88:enterState("aggro", v90);
                return;
            else
                v88:enterState("idle");
                return;
            end;
        end;
    end));
    v89:GiveTask(function() --[[ Line: 394 ]]
        -- upvalues: v88 (copy)
        v88:set("Aggroing", nil);
    end);
end;
v15.new = function(v97, v98, v99) --[[ Line: 402 ]] --[[ Name: new ]]
    -- upvalues: v15 (copy), v6 (copy), v10 (copy), l_WORLD_MOB_TYPES_0 (copy), v22 (ref), v21 (ref), v13 (copy), l_MobRoots_0 (copy)
    local v100 = setmetatable(v99, {
        __index = v15
    });
    v100.Maid = v6.new();
    v100.adornee = v97;
    v100.PrimaryPart = v100.adornee;
    v100.Model = v97.Parent;
    v100.SpawnData = v99 or {};
    v100.MobType = v98;
    v100.MobData = v10.DeepCopy(l_WORLD_MOB_TYPES_0.Mobs[v98]);
    v100.MaxWanderDistance = v99.Spawner and v99.Spawner.WanderOverrideValue and v99.Spawner.MaxWanderDistance or v99.MaxWanderDistance or v100.MobData.MaxWanderDistance;
    v100.CanFly = v100.MobData.CanFly;
    v100.initPos = v97.Position;
    v100.AutoDespawnTime = v99.AutoDespawnTime or v100.MobData.AutoDespawnTime;
    v100._sleepStartTime = nil;
    if v100.ModifyMobDataCallback then
        v100.MobData = v100.ModifyMobDataCallback(v100.MobData);
    end;
    v100.PercentageDamageTo = v100.PercentageDamageTo or v100.MobData.PercentageDamageTo;
    v100.PercentageDamage = v100.PercentageDamage or v100.MobData.PercentageDamage;
    v100.Scale = 1;
    v100.Level = v99.Level or v100.MobData.Level or 1;
    if typeof(v100.Level) == "NumberRange" then
        v100.Level = Random.new():NextInteger(v100.Level.Min, v100.Level.Max);
    end;
    v100.LevelValue = Instance.new("IntValue");
    v100.LevelValue.Name = "Level";
    v100.LevelValue.Value = v100.Level;
    v100.LevelValue.Parent = v100.adornee;
    v100.HealthValue = Instance.new("IntValue");
    v100.HealthValue.Name = "Health";
    v100.HealthValue.Parent = v100.adornee;
    v100.MaxHealthValue = Instance.new("IntValue");
    v100.MaxHealthValue.Value = v100:_getHealth();
    v100.MaxHealthValue.Name = "MaxHealth";
    v100.MaxHealthValue.Parent = v100.HealthValue;
    v100.HealthValue.Value = v100.MaxHealthValue.Value;
    v100.DeadValue = Instance.new("BoolValue");
    v100.DeadValue.Name = "Dead";
    v100.DeadValue.Parent = v100.adornee;
    v100.TargetValue = Instance.new("ObjectValue");
    v100.TargetValue.Name = "Target";
    v100.TargetValue.Parent = v100.adornee;
    v100.Maid:GiveTask(v100.DeadValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 466 ]]
        -- upvalues: v100 (copy)
        if not v100.DeadValue.Value then
            return;
        else
            if v100.Spawner then
                v100.Spawner.OnDeathSignal:Fire({
                    MobType = v100.MobType, 
                    MobIndex = v100.Model, 
                    Level = v100.Level, 
                    Experience = v100.MobData.Experience, 
                    Player = v100.LastPlayerWhoHit, 
                    Dragon = v100.LastDragonWhoHit and v100.LastDragonWhoHit.DragonValue, 
                    DamageTrackers = v100.DamageTrackers:GetChildren(), 
                    Elite = v100.MobData.Elite, 
                    HitWithBreath = v100.HitWithBreath or false, 
                    SpecialAttackHits = v100.SpecialAttackHits
                });
            end;
            if v100.OnDeath then
                task.spawn(v100.OnDeath);
            end;
            task.delay(5, function() --[[ Line: 493 ]]
                -- upvalues: v100 (ref)
                if not v100.Destroy then
                    return;
                else
                    v100:Destroy();
                    return;
                end;
            end);
            return;
        end;
    end));
    v100:createPhysicsRig();
    v100.state = "idle";
    v100.stateParams = {};
    v100:wake();
    v22 = v22 + 1;
    v100:set("Health", v100.MaxHealthValue.Value);
    v15.AllMobs[v97] = v100;
    v100.Model.Parent = v21;
    v97.Anchored = false;
    v97:SetNetworkOwner(nil);
    v100._lastPosition = v100.initPos;
    v100._stuckFrames = 0;
    v100._lastTeleport = tick();
    v100.Maid:GiveTask(v97.AncestryChanged:Connect(function() --[[ Line: 521 ]]
        -- upvalues: v100 (copy)
        if not v100._destroyed then
            v100.DeadValue.Value = true;
        end;
    end));
    v100.Maid:GiveTask(v97);
    v100.Maid:GiveTask(v13.new(v100));
    l_MobRoots_0[v100.adornee] = v100;
    return v100;
end;
v15.Destroy = function(v101) --[[ Line: 536 ]] --[[ Name: Destroy ]]
    -- upvalues: v15 (copy), l_MobRoots_0 (copy)
    v101._destroyed = true;
    v15.AllMobs[v101.adornee] = nil;
    l_MobRoots_0[v101.adornee] = nil;
    v101.Maid:Destroy();
end;
v15._getHealth = function(v102) --[[ Line: 543 ]] --[[ Name: _getHealth ]]
    -- upvalues: v14 (copy)
    local v103 = v102.MobData.Elite and v14.MobEliteMultipliers.Health or 1;
    return v14.CalculateMobHealth(v102.Level) * v103;
end;
v15._canAttackTarget = function(v104, v105, v106) --[[ Line: 551 ]] --[[ Name: _canAttackTarget ]]
    v106 = v106 or 1;
    if v104.LastDragonWhoHit and v104.LastDragonWhoHit.DragonValue then
        local _ = tick() - v104.TimeHitAt;
        if v105.DragonValue and v105.DragonValue == v104.LastDragonWhoHit.DragonValue then
            v106 = 1.5;
        end;
    end;
    if v105.IsYoung then
        return false;
    elseif not v105.PrimaryPart then
        return false;
    elseif v105.DeadValue and v105.DeadValue.Value then
        return false;
    elseif (v105.PrimaryPart.Position - v104.adornee.Position).Magnitude > v104.MobData.AggroDistance * v106 then
        return false;
    elseif (v105.PrimaryPart.Position - v104.initPos).Magnitude > (v104.MaxWanderDistance + v104.MobData.AttackDistance) * v106 then
        return false;
    else
        return true;
    end;
end;
v15._checkNearbyDragons = function(v108, v109, v110) --[[ Line: 586 ]] --[[ Name: _checkNearbyDragons ]]
    local v111 = {};
    for _, v113 in ipairs(v109) do
        if v108:_canAttackTarget(v113, v110) then
            table.insert(v111, v113);
        end;
    end;
    return v111;
end;
v15.GetNearby = function(v114, v115, v116) --[[ Line: 597 ]] --[[ Name: GetNearby ]]
    -- upvalues: l_DragonsOctree_0 (copy)
    local v117 = {};
    if v114.AttackCooldown and v114.AttackCooldown > tick() then
        return v117;
    elseif v114.MobData.OnlyAttackWhenDamaged and v114.HealthValue.Value == v114.MaxHealthValue.Value then
        return v117;
    else
        if v114.GetPlayers then
            for _, v119 in ipairs(v114.GetPlayers()) do
                if v119.Dragons then
                    for _, v121 in v119.Dragons do
                        if v114:_canAttackTarget(v121, v116) then
                            table.insert(v117, v121);
                        end;
                    end;
                end;
            end;
        else
            v117 = v114:_checkNearbyDragons(l_DragonsOctree_0:RadiusSearch(v115, v114.MobData.AggroDistance), v116);
        end;
        for _, v123 in ipairs(v117) do
            v123.MOB_SORT = Random.new():NextNumber();
        end;
        table.sort(v117, function(v124, v125) --[[ Line: 631 ]]
            return v124.MOB_SORT < v125.MOB_SORT;
        end);
        return v117;
    end;
end;
v15._teleport = function(v126) --[[ Line: 638 ]] --[[ Name: _teleport ]]
    v126.adornee.Velocity = Vector3.new(0, 0, 0, 0);
    v126.BodyVelocity.Velocity = Vector3.new(0, 0, 0, 0);
    local l_Anchored_0 = v126.adornee.Anchored;
    v126.adornee.Anchored = true;
    v126._stuckFrames = 0;
    v126._lastTeleport = tick();
    v126.adornee:PivotTo(CFrame.new(v126.initPos));
    task.defer(function() --[[ Line: 647 ]]
        -- upvalues: v126 (copy), l_Anchored_0 (copy)
        v126.adornee.Anchored = l_Anchored_0;
    end);
end;
v15.enterState = function(v128, v129, ...) --[[ Line: 653 ]] --[[ Name: enterState ]]
    -- upvalues: v6 (copy), v67 (copy)
    if v128._destroyed then
        return;
    elseif v128.DeadValue.Value and v129 ~= "Dead" then
        return;
    elseif v128.state == "Attacking" then
        return;
    else
        v128.state = v129;
        v128.stateParams = {
            ...
        };
        local v130 = v6.new();
        v128.Maid.stateMaid = v130;
        if v67[v129](v128, v130, ...) == false then
            return false;
        else
            v128:set("State", v129);
            return true;
        end;
    end;
end;
v15.wake = function(v131) --[[ Line: 683 ]] --[[ Name: wake ]]
    if v131.DeadValue.Value then
        return;
    else
        if v131.state and v131.stateParams then
            task.spawn(function() --[[ Line: 688 ]]
                -- upvalues: v131 (copy)
                v131:enterState(v131.state, unpack(v131.stateParams));
            end);
        end;
        v131.awake = true;
        v131:set("Awake", true);
        v131.adornee.Anchored = false;
        if v131.adornee:IsDescendantOf(workspace) then
            v131.adornee:SetNetworkOwner(nil);
        end;
        v131._sleepStartTime = nil;
        return;
    end;
end;
v15.sleep = function(v132) --[[ Line: 704 ]] --[[ Name: sleep ]]
    v132.Maid.stateMaid = nil;
    v132.awake = false;
    v132:set("Awake", false);
    v132.adornee.Anchored = true;
    if v132.AutoDespawnTime then
        v132._sleepStartTime = tick();
    end;
end;
v15.set = function(v133, v134, v135) --[[ Line: 716 ]] --[[ Name: set ]]
    v133.adornee:SetAttribute(v134, v135);
end;
v15.get = function(v136, v137) --[[ Line: 720 ]] --[[ Name: get ]]
    return v136.adornee:GetAttribute(v137);
end;
v15.createPhysicsRig = function(v138) --[[ Line: 726 ]] --[[ Name: createPhysicsRig ]]
    local l_adornee_0 = v138.adornee;
    l_adornee_0.CustomPhysicalProperties = PhysicalProperties.new(1, 0.1, 0, 100, 100);
    local l_AssemblyMass_0 = l_adornee_0.AssemblyMass;
    local l_BodyVelocity_0 = Instance.new("BodyVelocity");
    l_BodyVelocity_0.MaxForce = l_AssemblyMass_0 * workspace.Gravity * Vector3.new(1.1, v138.CanFly and 1.1 or 0, 1.1);
    l_BodyVelocity_0.Parent = l_adornee_0;
    v138.BodyVelocity = l_BodyVelocity_0;
    local l_BodyGyro_0 = Instance.new("BodyGyro");
    l_BodyGyro_0.MaxTorque = Vector3.new(8999999488, 8999999488, 8999999488, 0);
    l_BodyGyro_0.D = 350;
    l_BodyGyro_0.P = 3000;
    l_BodyGyro_0.Parent = l_adornee_0;
    v138.BodyGyro = l_BodyGyro_0;
    local l_Motor6D_0 = Instance.new("Motor6D");
    l_Motor6D_0.Name = "Motor";
    l_Motor6D_0.Part0 = l_adornee_0;
    l_Motor6D_0.Parent = l_adornee_0;
    l_adornee_0.CollisionGroup = "Mobs";
end;
v15.walkToPosition = function(v144, v145, v146, v147) --[[ Line: 756 ]] --[[ Name: walkToPosition ]]
    -- upvalues: v6 (copy), l_RunService_0 (copy)
    if v144.SpawnData.DisableMovement then
        return true;
    else
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        v146 = v146 or 10;
        local v149 = v6.new();
        v144.Maid.physMaid = v149;
        v149:GiveTask(function() --[[ Line: 770 ]]
            -- upvalues: l_BindableEvent_0 (copy)
            l_BindableEvent_0:Fire(false);
        end);
        if v147 then
            v149:GiveTask(task.delay(v147, function() --[[ Line: 775 ]]
                -- upvalues: l_BindableEvent_0 (copy)
                l_BindableEvent_0:Fire(false);
            end));
        end;
        local function v154() --[[ Line: 780 ]] --[[ Name: update ]]
            -- upvalues: v144 (copy), v145 (copy), l_BindableEvent_0 (copy), v146 (ref)
            if v144._destroyed then
                return;
            else
                local l_Position_2 = v144.adornee.Position;
                local v151 = (v145 - l_Position_2) * Vector3.new(1, v144.CanFly and 1 or 0, 1);
                local l_Magnitude_2 = v151.Magnitude;
                local l_Unit_0 = v151.Unit;
                if l_Magnitude_2 < 4 then
                    v144.BodyVelocity.Velocity = Vector3.new(0, 0, 0, 0);
                    l_BindableEvent_0:Fire(true);
                    return;
                else
                    if not v144:get("Attacking") then
                        v144.BodyGyro.CFrame = CFrame.new(Vector3.new(), l_Unit_0);
                    end;
                    v144.BodyVelocity.Velocity = l_Unit_0 * v146;
                    return;
                end;
            end;
        end;
        local v155 = 0.2 or 0;
        local v156 = tick();
        local v157;
        do
            local l_v155_0, l_v156_0 = v155, v156;
            v157 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 59 ]]
                -- upvalues: l_v156_0 (ref), l_v155_0 (ref), v154 (copy)
                local v160 = tick();
                if l_v156_0 < v160 then
                    l_v156_0 = v160 + l_v155_0;
                    v154();
                end;
            end);
        end;
        v149:GiveTask(v157);
        local v161 = l_BindableEvent_0.Event:Wait();
        l_BindableEvent_0:Destroy();
        if v144.Maid.physMaid == v149 then
            v144.Maid.physMaid = nil;
        end;
        return v161;
    end;
end;
v15.lookAtPosition = function(v162, v163) --[[ Line: 811 ]] --[[ Name: lookAtPosition ]]
    local v164 = (v163 - v162.adornee.Position) * Vector3.new(1, v162.CanFly and 1 or 0, 1);
    local _ = v164.Magnitude;
    local l_Unit_1 = v164.Unit;
    v162.BodyGyro.CFrame = CFrame.new(Vector3.new(), l_Unit_1);
end;
v15.walkAwayFromObject = function(v167, v168, v169, v170, v171, v172) --[[ Line: 819 ]] --[[ Name: walkAwayFromObject ]]
    -- upvalues: v6 (copy), l_RunService_0 (copy)
    local l_BindableEvent_1 = Instance.new("BindableEvent");
    v170 = v170 or 10;
    v169 = v169 or 20;
    local v174 = v6.new();
    v167.Maid.physMaid = v174;
    v174:GiveTask(function() --[[ Line: 826 ]]
        -- upvalues: l_BindableEvent_1 (copy)
        l_BindableEvent_1:Fire(false);
    end);
    v174:GiveTask(v168.Destroying:Connect(function() --[[ Line: 830 ]]
        -- upvalues: l_BindableEvent_1 (copy)
        l_BindableEvent_1:Fire(true);
    end));
    if v171 then
        v174:GiveTask(task.delay(v171, function() --[[ Line: 835 ]]
            -- upvalues: l_BindableEvent_1 (copy)
            l_BindableEvent_1:Fire(false);
        end));
    end;
    local v175 = math.random() * 1000;
    local function v184() --[[ Line: 842 ]] --[[ Name: update ]]
        -- upvalues: v167 (copy), v168 (copy), v169 (ref), l_BindableEvent_1 (copy), v172 (copy), v175 (copy), v170 (ref)
        if v167._destroyed then
            return;
        else
            local l_Position_3 = v167.adornee.Position;
            local v177 = v168.Position - l_Position_3;
            local l_Magnitude_4 = v177.Magnitude;
            local v179 = -v177.Unit;
            if v169 < l_Magnitude_4 then
                v167.BodyVelocity.Velocity = Vector3.new(0, 0, 0, 0);
                l_BindableEvent_1:Fire(true);
                return;
            else
                if v172 then
                    local v180 = l_Position_3.X / 30;
                    local v181 = l_Position_3.Z / 30;
                    local v182 = math.clamp(math.noise(v180, v181, v175), -1, 1);
                    local v183 = math.atan2(v179.Z, v179.X) + v182 * v172;
                    v179 = Vector3.new(math.cos(v183), 0, (math.sin(v183)));
                end;
                v167.BodyGyro.CFrame = CFrame.new(Vector3.new(), v179);
                v167.BodyVelocity.Velocity = v179 * v170;
                return;
            end;
        end;
    end;
    local v185 = 0.2 or 0;
    local v186 = tick();
    local v187;
    do
        local l_v185_0, l_v186_0 = v185, v186;
        v187 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 59 ]]
            -- upvalues: l_v186_0 (ref), l_v185_0 (ref), v184 (copy)
            local v190 = tick();
            if l_v186_0 < v190 then
                l_v186_0 = v190 + l_v185_0;
                v184();
            end;
        end);
    end;
    v174:GiveTask(v187);
    local v191 = l_BindableEvent_1.Event:Wait();
    l_BindableEvent_1:Destroy();
    if v167.Maid.physMaid == v174 then
        v167.Maid.physMaid = nil;
    end;
    return v191;
end;
v15.standStill = function(v192) --[[ Line: 883 ]] --[[ Name: standStill ]]
    v192.Maid.physMaid = nil;
    v192.BodyVelocity.Velocity = Vector3.new(0, 0, 0, 0);
end;
v15._getDamageToMob = function(v193, v194, v195) --[[ Line: 889 ]] --[[ Name: _getDamageToMob ]]
    -- upvalues: v14 (copy), v7 (copy)
    v194 = if v193.PercentageDamageTo then v193.MaxHealthValue.Value * v193.PercentageDamageTo else v14.CalculateMobDamageReceivedDampener(v194, v193.Level, v195 and v195.CombatLevelValue.Value or 1);
    v194 = v14.CalculateDamageDeviation(v194);
    return (v7.round(v194));
end;
v15._getDamageToEntity = function(v196, v197, v198) --[[ Line: 903 ]] --[[ Name: _getDamageToEntity ]]
    -- upvalues: v12 (copy)
    if v196.PercentageDamage then
        return v197.MaxHealthValue.Value * v196.PercentageDamage;
    else
        if v197.DragonValue then
            v198 = v198 * v12.GetStat(v197.DragonValue, v197.SpeciesData, "DamageTaken");
        end;
        return v198;
    end;
end;
v15._getExperienceFromHit = function(v199, v200) --[[ Line: 916 ]] --[[ Name: _getExperienceFromHit ]]
    -- upvalues: v14 (copy)
    if v199.Level < v200.Level.Value then
        return v14.ExperienceSources.Mob.LowerLevel;
    elseif v199.Level == v200.Level.Value then
        return v14.ExperienceSources.Mob.SameLevel;
    elseif v199.Level >= v200.Level.Value + 3 then
        return v14.ExperienceSources.Mob.HigherLevel;
    elseif v199.Level >= v200.Level.Value + 6 then
        return v14.ExperienceSources.Mob.AboveLevel;
    else
        return v14.ExperienceSources.Mob.LowerLevel;
    end;
end;
v15.Damage = function(v201, v202, v203, v204, v205, v206) --[[ Line: 933 ]] --[[ Name: Damage ]]
    -- upvalues: v8 (copy), v3 (copy)
    if not v206 then
        v202 = v201:_getDamageToMob(v202, v205);
    end;
    if v203 ~= "Critical" then
        v201.HitWithBreath = true;
    end;
    if v201.HealthValue.Value - v202 <= 0 then
        v202 = v201.HealthValue.Value;
    end;
    if not v201.DamageTrackers then
        v201.DamageTrackers = Instance.new("Folder");
        v201.DamageTrackers.Name = "DamageTrackers";
        v201.DamageTrackers.Parent = v201.adornee;
    end;
    v201.LastDormantTime = tick();
    if v204 then
        local l_FirstChild_0 = v201.DamageTrackers:FindFirstChild((tostring(v204.UserId)));
        if not l_FirstChild_0 then
            l_FirstChild_0 = Instance.new("IntValue");
            l_FirstChild_0.Name = tostring(v204.UserId);
            l_FirstChild_0.Parent = v201.DamageTrackers;
        end;
        l_FirstChild_0.Value = l_FirstChild_0.Value + v202;
        if not table.find({
            "aggro", 
            "attack"
        }, v201.state) then
            local v208 = v8.getWrapperFromPlayer(v204);
            if v208 and v208.CurrentDragon then
                v201:enterState("aggro", v208.CurrentDragon);
            end;
        end;
    end;
    v201.LastPlayerWhoHit = v204;
    v201.LastDragonWhoHit = v205;
    v201.TimeHitAt = tick();
    v201.HealthValue.Value = math.max(0, v201.HealthValue.Value - v202);
    v201.DeadValue.Value = v201.HealthValue.Value == 0;
    v3.ReplicateDamage("Mobs", {
        Index = v201.PrimaryPart, 
        DamageType = v203, 
        Amount = v202, 
        Player = v204
    }, v201.PrimaryPart.Position);
    local v209 = v205 and v201:_getExperienceFromHit(v205.DragonValue);
    if v201.OnDamage then
        v201.OnDamage(v204, v202);
    end;
    if v201.DeadValue.Value then
        if not v201._destroyed then
            v201.adornee.CanQuery = false;
            v201._destroyed = true;
            v201:standStill();
            v201:sleep();
        end;
    elseif not v201.awake then
        v201:wake();
    end;
    return true, v209;
end;
v15.GetMobFromHitbox = function(v210) --[[ Line: 1042 ]] --[[ Name: GetMobFromHitbox ]]
    -- upvalues: v15 (copy)
    return v15.AllMobs[v210];
end;
v15.Init = function(_) --[[ Line: 1046 ]] --[[ Name: Init ]]
    -- upvalues: v18 (copy), l_Sonar_0 (copy), v8 (copy), v14 (copy), v15 (copy)
    if v18 then
        l_Sonar_0("RemoteUtils").GetRemoteEvent("MobDamageRemote").OnServerEvent:Connect(function(v212, v213, v214, v215) --[[ Line: 1049 ]]
            -- upvalues: v8 (ref), v14 (ref), v15 (ref)
            if v214 < 0 then
                return;
            else
                local v216 = v8.getWrapperFromPlayer(v212);
                if not v216 or not v216.DragonsFolder then
                    return;
                elseif not v213 or v213.Parent ~= v216.DragonData then
                    return;
                else
                    local l_FirstChild_1 = v216.DragonsFolder:FindFirstChild(v213.Name);
                    if not l_FirstChild_1 or not l_FirstChild_1.PrimaryPart then
                        return;
                    else
                        local v218 = v14.Dragons[l_FirstChild_1.PrimaryPart];
                        if not v218 then
                            return;
                        else
                            if v215 then
                                local v219 = v15.AllMobs[v215];
                                if v219 then
                                    if not v219:CanGetDamaged(v216) then
                                        return;
                                    elseif v219.DoDamageTo then
                                        v219.DoDamageTo(v218, v219:_getDamageToEntity(v218, v214));
                                        return;
                                    else
                                        v214 = v219:_getDamageToEntity(v218, v214);
                                    end;
                                end;
                            end;
                            v218:Damage(v214, "Hit");
                            return;
                        end;
                    end;
                end;
            end;
        end);
    end;
end;
v15.CanGetDamaged = function(v220, v221) --[[ Line: 1089 ]] --[[ Name: CanGetDamaged ]]
    -- upvalues: v5 (copy)
    if v220.DeadValue.Value then
        return;
    elseif v220.SpawnData.EasterDay and v5.InWorld("EventEaster") and not v5.GetService("EventEaster").HasDoorOpen(v221, v220.SpawnData.EasterDay) then
        return false;
    else
        return true;
    end;
end;
v15.GetDamageAfterResistance = function(v222, v223, v224) --[[ Line: 1109 ]] --[[ Name: GetDamageAfterResistance ]]
    -- upvalues: v7 (copy)
    local v225 = v222.MobData.IgnoreLevelMultiplier or 0;
    return v7.map(v225, 0, 1, v223, v224);
end;
v15:Init();
if v18 and l_WORLD_MOB_TYPES_0.NewMobWorld then
    v3.SetEntityFunction("Mobs", "Get", v15.GetMobFromHitbox);
end;
return v15;