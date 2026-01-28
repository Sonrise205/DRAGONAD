local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("Octree");
local v6 = l_Sonar_0("EventUtils");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("DragonControlsClient");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("MathUtils");
local v11 = l_Sonar_0("spr");
local v12 = l_Sonar_0("Binder");
local v13 = l_Sonar_0("FoVTracker");
local _ = l_Sonar_0("TutorialService");
local v15 = l_Sonar_0("SettingsUtils");
local v16 = l_Sonar_0("Signal");
local v17 = l_Sonar_0("Constants");
local v18 = v17.RidingRingCooldown + 5;
local l_RidingRingTouchEffects_0 = v17.RidingRingTouchEffects;
local v20 = v7.GetWorkspaceInteraction("RidingRings", 0);
local v21 = {
    Flying = v5.new("Flying-RidingRing", 4, 512), 
    Ground = v5.new("Ground-RidingRing", 4, 512)
};
local v22 = l_Sonar_0("PlayerWrapper").GetClient();
local l_Folder_0 = Instance.new("Folder");
l_Folder_0.Name = "CreatedRings";
l_Folder_0.Parent = v20;
local v24 = v9.GetRemoteEvent("RidingRingTouchedRemote");
local v25 = v15.GetSettingValue(v22.Player, "DynamicCameraFOV");
local v26 = nil;
local v27 = nil;
local v28 = tick();
local v29 = 0;
local v30 = 0;
local v31 = 0;
local function _() --[[ Line: 62 ]] --[[ Name: getMovementType ]]
    -- upvalues: v8 (copy)
    local v32 = v8.GetEntityToControl();
    if not v32 then
        return;
    elseif not v32.CanFly then
        return "Ground";
    else
        return "Flying";
    end;
end;
v0._init = function(v34) --[[ Line: 74 ]] --[[ Name: _init ]]
    -- upvalues: v4 (copy), v16 (copy), l_ReplicatedStorage_0 (copy), l_Folder_0 (copy), v21 (copy)
    v34.Maid = v4.new();
    v34.MovementType = v34.MovementType or v34.PositionPart.Parent.Name;
    v34.SpawnedChangedSignal = v16.new();
    v34.Maid:GiveTask(v34.SpawnedChangedSignal);
    v34.Spawned = false;
    if v34:_isMovementType() then
        v34:_setRendered();
    end;
    v34.Model = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Models"):WaitForChild("RidingRing"):Clone();
    v34.Model.Name = v34.PositionPart.Name;
    if v34.MovementType == "Flying" then
        v34.Model.Size = Vector3.new(v34.Model.Size.X, v34.Model.Size.Y * 1.5, v34.Model.Size.Z * 1.5);
    end;
    v34.OriginalSize = v34.Model.Size;
    v34.OriginalTransparency = v34.Model.Transparency;
    v34.OriginalColor = v34.Model.Color;
    v34.Model.Transparency = 1;
    v34.Model.CFrame = v34.PositionPart.CFrame;
    v34.Maid:GiveTask(v34.Model.Touched:Connect(function(v35) --[[ Line: 97 ]]
        -- upvalues: v34 (copy)
        v34:_ringTouched(v35);
    end));
    v34.Model.Parent = l_Folder_0;
    v34.Maid:GiveTask(v34.Model);
    v34.Position = v34.Model.Position;
    v34.Maid:GiveTask(v34.PositionPart:GetAttributeChangedSignal("Corrupted"):Connect(function() --[[ Line: 106 ]]
        -- upvalues: v34 (copy)
        v34:_checkCorrupted();
    end));
    v34:_checkCorrupted();
    v21[v34.MovementType]:Add(v34, v34.Model.Position);
    v34.Maid:GiveTask(function() --[[ Line: 112 ]]
        -- upvalues: v21 (ref), v34 (copy)
        v21[v34.MovementType]:Remove(v34);
    end);
    if v34.Rendered then
        v34:_spawn();
        return;
    else
        v34:_despawn();
        return;
    end;
end;
v0.new = function(v36, v37) --[[ Line: 123 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v38 = setmetatable(v37 or {}, v0);
    v38.PositionPart = v36;
    v38:_init();
    return v38;
end;
v0.Destroy = function(v39) --[[ Line: 133 ]] --[[ Name: Destroy ]]
    v39.Maid:Destroy();
end;
v0._isMovementType = function(v40) --[[ Line: 137 ]] --[[ Name: _isMovementType ]]
    -- upvalues: v8 (copy)
    local l_MovementType_0 = v40.MovementType;
    local v42 = v8.GetEntityToControl();
    return l_MovementType_0 == if not v42 then nil else v42.CanFly and "Flying" or "Ground";
end;
v0._getTransparencyFromDistance = function(v43, v44) --[[ Line: 141 ]] --[[ Name: _getTransparencyFromDistance ]]
    -- upvalues: v10 (copy)
    local v45 = v44 or v43.DistanceFrom;
    return v10.map(v45, 330, 550, v43.OriginalTransparency, 0.9);
end;
v0._checkCorrupted = function(v46) --[[ Line: 146 ]] --[[ Name: _checkCorrupted ]]
    if v46.CorruptedMaid then
        v46.CorruptedMaid:Destroy();
        v46.CorruptedMaid = nil;
    end;
    if v46.PositionPart:GetAttribute("Corrupted") then
        v46:_corrupted();
    end;
end;
v0._corrupted = function(v47) --[[ Line: 156 ]] --[[ Name: _corrupted ]]
    -- upvalues: v4 (copy), l_ReplicatedStorage_0 (copy)
    v47.CorruptedMaid = v4.new();
    v47.Maid:GiveTask(v47.CorruptedMaid);
    local v48 = l_ReplicatedStorage_0.Assets.Particles.CorruptedRidingRing:Clone();
    v48.Enabled = v47.Spawned;
    v48.Parent = v47.Model;
    v47.CorruptedMaid:GiveTask(v47.SpawnedChangedSignal:Connect(function() --[[ Line: 164 ]]
        -- upvalues: v47 (copy), v48 (copy)
        v47.Model.Color = Color3.fromRGB(255, 0, 255);
        v48.Enabled = v47.Spawned;
    end));
    v47.Model.Color = Color3.fromRGB(255, 0, 255);
    v47.CorruptedMaid:GiveTask(v48);
    v47.CorruptedMaid:GiveTask(function() --[[ Line: 171 ]]
        -- upvalues: v47 (copy)
        v47.Model.Color = v47.OriginalColor;
    end);
end;
v0._setRendered = function(v49) --[[ Line: 176 ]] --[[ Name: _setRendered ]]
    -- upvalues: v22 (copy), v17 (copy)
    local v50 = v49:_isMovementType() and v22:IsInRange(v49.PositionPart.Position, v17.RidingRingRenderDistance);
    local v51 = v50 and not (v17.Minigame or v17.CameraMode or v17.CustomiseDragon) and true;
    if v17.InTutorial and not v49.IsLocal or v17.InCutscene then
        v51 = false;
    end;
    v49.Rendered = v51;
    v49.DistanceFrom = v50;
    return v49.Rendered;
end;
v0._canSpawn = function(v52) --[[ Line: 187 ]] --[[ Name: _canSpawn ]]
    if not v52.Rendered then
        return;
    elseif v52.Spawned then
        return;
    elseif v52.NextRingTouch and tick() < v52.NextRingTouch then
        return;
    else
        return true;
    end;
end;
v0._ringTouched = function(v53, v54) --[[ Line: 203 ]] --[[ Name: _ringTouched ]]
    -- upvalues: v22 (copy), v8 (copy), v18 (copy), v28 (ref), v24 (copy), v29 (ref), l_RidingRingTouchEffects_0 (copy), v30 (ref), v31 (ref), v17 (copy), l_ReplicatedStorage_0 (copy), v11 (copy)
    if not v53.Rendered then
        return;
    elseif v53.NextRingTouch and tick() < v53.NextRingTouch then
        return;
    elseif not v53:_isMovementType() then
        return;
    elseif v54.Parent == v22.Character then
        return;
    elseif not v8.GetEntityToControl() then
        return;
    elseif not v22:IsLocalPlayerFromTouched(v54, true) then
        return;
    else
        v53.Spawned = false;
        v53.SpawnedChangedSignal:Fire();
        v53.NextRingTouch = tick() + v18;
        local l_v28_0 = v28;
        v28 = tick();
        v24:FireServer(v53.ServerId or v53.PositionPart);
        v22.RidingRingCollectedSignal:Fire(v53.ServerId or v53.PositionPart);
        v29 = math.min(v29 + l_RidingRingTouchEffects_0.SpeedBoost.MaxMultiplier * l_RidingRingTouchEffects_0.SpeedBoost.PerRing, l_RidingRingTouchEffects_0.SpeedBoost.MaxMultiplier);
        v30 = math.min(v30 + l_RidingRingTouchEffects_0.FoV.MaxModifier * l_RidingRingTouchEffects_0.FoV.PerRing, l_RidingRingTouchEffects_0.FoV.MaxModifier);
        if not v31 then
            v31 = 0;
        elseif tick() - l_v28_0 > 3 then
            v31 = 0;
        else
            v31 = v31 + 1;
        end;
        if v17.OnRidingRingTouched then
            v17.OnRidingRingTouched();
        end;
        if v31 > 14 then
            v31 = 0;
        end;
        for _, v57 in l_ReplicatedStorage_0.Assets.Audio.RidingRings:GetChildren() do
            local v58 = v57:Clone();
            if v58.Name == "IncrementSound" then
                v58.Pitch = math.min(v31 * 0.1, 1) + 1 + Random.new():NextNumber(-0.03333333333333333, 0.03333333333333333);
            end;
            v58.SoundId = v57:GetAttribute("SoundId") or "";
            v58.Parent = v53.PositionPart;
            do
                local l_v58_0 = v58;
                l_v58_0.Ended:Once(function() --[[ Line: 269 ]]
                    -- upvalues: l_v58_0 (ref)
                    l_v58_0:Destroy();
                    l_v58_0 = nil;
                end);
                l_v58_0:Play();
            end;
        end;
        v11.target(v53.Model, 1, 3.5, {
            Color = Color3.fromRGB(30, 223, 30)
        });
        v11.target(v53.Model, 1, 3, {
            Transparency = 1
        });
        v11.target(v53.Model, 1, 2.5, {
            Size = v53.OriginalSize * 2
        });
        if v53.DestroyAfterTouch then
            task.delay(5, function() --[[ Line: 281 ]]
                -- upvalues: v53 (copy)
                v53:Destroy();
            end);
        end;
        return;
    end;
end;
v0._spawn = function(v60) --[[ Line: 287 ]] --[[ Name: _spawn ]]
    -- upvalues: v11 (copy)
    if v60.Spawned then
        return;
    else
        v60.Spawned = true;
        v60.Model.Size = v60.OriginalSize * 2;
        v60.Model.Color = v60.OriginalColor;
        v60.SpawnedChangedSignal:Fire();
        v11.target(v60.Model, 1, 3, {
            Transparency = 0.9
        });
        v11.target(v60.Model, 0.45, 1.3, {
            Size = v60.OriginalSize
        });
        return;
    end;
end;
v0._despawn = function(v61) --[[ Line: 302 ]] --[[ Name: _despawn ]]
    -- upvalues: v11 (copy)
    if not v61.Spawned then
        return;
    else
        v61.Spawned = false;
        v61.SpawnedChangedSignal:Fire();
        v11.target(v61.Model, 1, 0.9, {
            Transparency = 1
        });
        return;
    end;
end;
v0._setDistanceEffect = function(v62) --[[ Line: 311 ]] --[[ Name: _setDistanceEffect ]]
    if not v62.Spawned then
        return;
    else
        v62.Model.Transparency = v62:_getTransparencyFromDistance();
        return;
    end;
end;
v0.GetNodes = function(v63) --[[ Line: 319 ]] --[[ Name: GetNodes ]]
    -- upvalues: v21 (copy)
    return v21[v63]:GetAllNodes();
end;
v0.GetClosest = function(v64, v65) --[[ Line: 323 ]] --[[ Name: GetClosest ]]
    -- upvalues: v0 (copy), v22 (copy)
    local v66 = v0.GetNodes(v64);
    if not v66 then
        return;
    elseif not v22.PrimaryPart then
        return;
    else
        local v67 = nil;
        local v68 = 9000000000;
        for _, v70 in pairs(v66) do
            v70 = v70._object;
            if v70.Destroy and v70.Model and (not v65 or v70.IsLocal) and (not v70.NextRingTouch or tick() >= v70.NextRingTouch) then
                local l_Magnitude_0 = (v22.PrimaryPart.Position - v70.Position).Magnitude;
                if l_Magnitude_0 < v68 then
                    v67 = v70;
                    v68 = l_Magnitude_0;
                end;
            end;
        end;
        return v67;
    end;
end;
local v72 = false;
v0.ResetBoost = function() --[[ Line: 360 ]] --[[ Name: ResetBoost ]]
    -- upvalues: v72 (ref)
    v72 = true;
end;
v0.Init = function(_) --[[ Line: 364 ]] --[[ Name: Init ]]
    -- upvalues: l_RunService_0 (copy), v26 (ref), v22 (copy), v72 (ref), v29 (ref), v30 (ref), v8 (copy), v13 (copy), v25 (copy), l_RidingRingTouchEffects_0 (copy), v17 (copy), v6 (copy), v21 (copy), v27 (ref), v12 (copy), v0 (copy)
    l_RunService_0.Heartbeat:Connect(function(_) --[[ Line: 366 ]]
        -- upvalues: v26 (ref)
        if not v26 then
            return;
        else
            for _, v76 in pairs(v26) do
                v76:_setRendered();
                if v76.Rendered then
                    if v76:_canSpawn() then
                        v76:_spawn();
                    end;
                    v76:_setDistanceEffect();
                else
                    v76:_despawn();
                end;
            end;
            return;
        end;
    end);
    l_RunService_0.Heartbeat:Connect(function(v77) --[[ Line: 388 ]]
        -- upvalues: v22 (ref), v72 (ref), v29 (ref), v30 (ref), v8 (ref), v13 (ref), v25 (ref), l_RidingRingTouchEffects_0 (ref), v17 (ref)
        local v78 = (v22.PrimaryPart and v22.PrimaryPart.Velocity.Magnitude or 0) > 5;
        if v72 then
            v29 = 0;
            v30 = 0;
            local v79 = v8.GetEntityToControl();
            if v79 then
                v79.MoverClass:SetBoost(1);
            end;
            v13.setModifierValue("RidingRing", 0, v25.Value);
            v72 = false;
        end;
        if v29 > 0 then
            local v80 = v78 and l_RidingRingTouchEffects_0.SpeedBoost.DecayRate or l_RidingRingTouchEffects_0.SpeedBoost.DecayRateNotMoving;
            v29 = math.max(0, v29 - l_RidingRingTouchEffects_0.SpeedBoost.MaxMultiplier * v80 * v77);
            local v81 = v8.GetEntityToControl();
            if v81 then
                v81.MoverClass:SetBoost(1 + v29 * (v17.BoostSpeedInTutorial and 1.2 or 1));
            end;
        end;
        if v30 > 0 then
            local v82 = v78 and l_RidingRingTouchEffects_0.FoV.DecayRate or l_RidingRingTouchEffects_0.FoV.DecayRateNotMoving;
            v30 = math.max(0, v30 - l_RidingRingTouchEffects_0.FoV.MaxModifier * v82 * v77);
            v13.setModifierValue("RidingRing", v30, v25.Value);
        end;
    end);
    v6.spawnLoopWithoutYielding(function() --[[ Line: 422 ]]
        -- upvalues: v22 (ref), v8 (ref), v21 (ref), v27 (ref), v26 (ref)
        if not v22.PrimaryPart then
            return;
        else
            local v83 = v8.GetEntityToControl();
            local v84 = if not v83 then nil else v83.CanFly and "Flying" or "Ground";
            v83 = v84 and v21[v84];
            if v27 ~= v83 then
                if v26 then
                    for _, v86 in pairs(v26) do
                        v86:_despawn();
                    end;
                end;
                v26 = nil;
            end;
            if v83 then
                local v87 = v83:RadiusSearch(v22.PrimaryPart.Position, 750);
                for _, v89 in pairs(v87) do
                    if v26 and not table.find(v26, v89) then
                        v89:_despawn();
                    end;
                end;
                v26 = v87;
            end;
            v27 = v83;
            return;
        end;
    end, 0.5);
    v12.new("RidingRing", v0):Init();
end;
v25:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 458 ]]
    -- upvalues: v13 (copy), v30 (ref), v25 (copy)
    v13.setModifierValue("RidingRing", v30, v25.Value);
end);
v0:Init();
return v0;