local l_Debris_0 = game:GetService("Debris");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Constants");
local v7 = l_Sonar_0("DragonDamageClient");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("PlayerWrapper");
local v11 = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("MobProjectileData"));
local v13 = v10.GetClient();
local v14 = {};
v14.__index = v14;
local v15 = workspace:FindFirstChild("ProjectileFolder") or Instance.new("Folder", workspace);
v15.Name = "ProjectileFolder";
local v16 = {};
local v17 = v8.GetWorkspaceInteraction("Nodes");
local l_Mobs_0 = v17:FindFirstChild("Mobs");
local v19 = l_Mobs_0 and v11.GetRemoteEvent("MobDamageRemote");
local v20 = RaycastParams.new();
v20.FilterDescendantsInstances = {
    workspace.Terrain, 
    workspace.Characters
};
v20.FilterType = Enum.RaycastFilterType.Include;
v20.RespectCanCollide = true;
local v21 = RaycastParams.new();
v21.FilterDescendantsInstances = {
    workspace.Terrain, 
    l_Mobs_0 and workspace.MobFolder or nil, 
    workspace:FindFirstChild("Environment") or nil, 
    workspace:FindFirstChild("Interactions") and workspace:FindFirstChild("Interactions"):FindFirstChild("Nodes") or nil
};
v21.FilterType = Enum.RaycastFilterType.Include;
v21.RespectCanCollide = false;
local v22 = os.clock();
local l_Character_0 = l_Players_0.LocalPlayer.Character;
l_Players_0.LocalPlayer.CharacterAdded:Connect(function(v24) --[[ Line: 51 ]]
    -- upvalues: l_Character_0 (ref)
    l_Character_0 = v24;
end);
local v25 = {};
local function _(v26) --[[ Line: 58 ]] --[[ Name: isSphere ]]
    if v26:IsA("Part") and v26.Shape == Enum.PartType.Ball then
        return true;
    else
        local l_Size_0 = v26.Size;
        local v28 = false;
        if l_Size_0.x == l_Size_0.y then
            v28 = l_Size_0.y == l_Size_0.z;
        end;
        return v28;
    end;
end;
v14._makeSound = function(v30, v31, v32) --[[ Line: 66 ]] --[[ Name: _makeSound ]]
    -- upvalues: v25 (copy)
    if not v25[v30.ProjectileType] then
        v25[v30.ProjectileType] = {};
    end;
    if not v25[v30.ProjectileType][v31] then
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = v30.Data[v31];
        l_Sound_0.Volume = 0.45;
        l_Sound_0:AddTag("EffectsSound");
        if v32 then
            for v34, v35 in v32 do
                l_Sound_0[v34] = v35;
            end;
        end;
        v25[v30.ProjectileType][v31] = l_Sound_0;
    end;
    return v25[v30.ProjectileType][v31];
end;
v14._init = function(v36) --[[ Line: 89 ]] --[[ Name: _init ]]
    -- upvalues: v12 (copy), l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), v15 (copy)
    v36.Data = v12[v36.ProjectileType];
    if not v36.Data then
        error("Invalid projectile " .. v36.ProjectileType, 1);
    end;
    if v36.ModelOverride then
        v36.Model = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("MobProjectileData"):WaitForChild(v36.ModelOverride):Clone();
    else
        v36.Model = v36.Data.Model:Clone();
    end;
    v36.Maid:GiveTask(function() --[[ Line: 102 ]]
        -- upvalues: v36 (copy), l_TweenService_0 (ref)
        local l_Model_0 = v36.Model;
        if v36.OnCleanUp then
            v36.OnCleanUp(v36);
        end;
        for _, v39 in ipairs(l_Model_0:GetDescendants()) do
            if v39.ClassName == "ParticleEmitter" or v39:IsA("Beam") then
                v39.Enabled = false;
            elseif v39:IsA("BasePart") then
                l_TweenService_0:Create(v39, TweenInfo.new(0.25), {
                    Transparency = 1
                }):Play();
            end;
        end;
        l_TweenService_0:Create(l_Model_0, TweenInfo.new(0.25), {
            Transparency = 1
        }):Play();
        task.delay(5, function() --[[ Line: 115 ]]
            -- upvalues: l_Model_0 (copy)
            l_Model_0:Destroy();
        end);
    end);
    task.defer(function() --[[ Line: 119 ]]
        -- upvalues: v36 (copy), v15 (ref)
        v36._parented = true;
        v36.Speed = v36.Speed or v36.Data.Speed;
        v36.Gravity = v36.Gravity or v36.Data.Gravity or 0;
        v36.Lifetime = v36.Lifetime or v36.Data.Lifetime or 1;
        v36.StartTime = os.clock();
        v36.EndTime = v36.StartTime + v36.Lifetime;
        v36.Velocity = v36.Model.CFrame.LookVector.Unit * v36.Speed;
        v36.HitMobs = v36.Data.HitMobs;
        v36.CastParams = v36.CastParams or v36.Data.CastParams;
        local l_v36_0 = v36;
        local v41 = true;
        if v36.DamageDragons ~= nil then
            v41 = v36.DamageDragons;
        end;
        l_v36_0.DamageDragons = v41;
        v36.OnTick = v36.Data.OnTick;
        v36.Size = v36.Model.Size;
        local l_Model_1 = v36.Model;
        local v43;
        if l_Model_1:IsA("Part") and l_Model_1.Shape == Enum.PartType.Ball then
            v43 = true;
        else
            local l_Size_1 = l_Model_1.Size;
            v43 = false;
            if l_Size_1.x == l_Size_1.y then
                v43 = l_Size_1.y == l_Size_1.z;
            end;
        end;
        v36.CastType = v43 and "Sphere" or "Block";
        if v36.Data.SpawnSound then
            v43 = v36:_makeSound("SpawnSound", v36.SpawnSoundProperties or v36.Data.SpawnSoundProperties):Clone();
            v43.TimePosition = v36.Data.SpawnSoundStartTimePosition or 0;
            if v36.Data.SpawnSoundPlaybackSpeed then
                v43.PlaybackSpeed = typeof(v36.Data.SpawnSoundPlaybackSpeed) == "number" and v36.Data.SpawnSoundPlaybackSpeed or Random.new():NextNumber(v36.Data.SpawnSoundPlaybackSpeed.Min, v36.Data.SpawnSoundPlaybackSpeed.Max);
            else
                v43.PlaybackSpeed = 1;
            end;
            v43.Parent = v36.Model;
            task.defer(function() --[[ Line: 153 ]]
                -- upvalues: v43 (copy)
                v43:Play();
            end);
        end;
        if v36.Data.HitSound then
            v36.HitSound = v36:_makeSound("HitSound", v36.HitSoundProperties or v36.Data.HitSoundProperties);
        end;
        v36.Model.Parent = v15;
    end);
end;
v14.new = function(v45) --[[ Line: 166 ]] --[[ Name: new ]]
    -- upvalues: v14 (copy), v9 (copy), v16 (copy)
    local v46 = setmetatable(v45, v14);
    v46.Maid = v9.new();
    v46:_init();
    v16[v46] = v46.Model;
    return v46;
end;
v14._cast = function(v47, v48, v49) --[[ Line: 177 ]] --[[ Name: _cast ]]
    -- upvalues: v20 (copy), v21 (copy)
    local v50 = v47.CastType == "Block";
    local v51 = nil;
    if v47.DamageDragons or v47.HitNonLocalDragons then
        v20.RespectCanCollide = false;
    else
        v20.RespectCanCollide = true;
    end;
    local v52 = nil;
    v52 = if not v47.HitMobs or v47.DamageDragons or v47.HitNonLocalDragons then v20 else v21;
    v51 = if v50 then workspace:Blockcast(v47.Model.CFrame, v47.Model.Size, v49.Unit * v48, v47.CastParams or v47.HitMobs and v21 or v20) else workspace:Spherecast(v47.Model.Position, math.min(v47.Size.X, v47.Size.Y, v47.Size.Z), v49.Unit * v48, v47.CastParams or v47.HitMobs and v21 or v20);
    if v51 then
        return v51.Instance, v51.Position, v51.Normal, v51.Material;
    else
        return nil, v47.Model.Position;
    end;
end;
v14._getDamage = function(v53, v54) --[[ Line: 218 ]] --[[ Name: _getDamage ]]
    -- upvalues: v6 (copy)
    local v55 = v53.Data[v54] and v53.Data[v54] or v53.Data;
    if v53.Level then
        local v56 = v55.DamageMultiplier or 1;
        local v57 = v53.MobData and v53.MobData.Elite and v6.MobEliteMultipliers.Damage or 1;
        return v6.CalculateMobDamage(v53.Level) * v56 * v57;
    else
        return v55.Damage;
    end;
end;
v14.Tick = function(v58, v59) --[[ Line: 229 ]] --[[ Name: Tick ]]
    -- upvalues: v22 (ref), l_Mobs_0 (copy), v7 (copy), v17 (copy), l_Players_0 (copy), l_Character_0 (ref), l_Sonar_0 (copy), v13 (copy), v19 (copy), v6 (copy), l_ReplicatedStorage_0 (copy), v15 (copy), l_Debris_0 (copy)
    if v22 >= v58.EndTime then
        v58:Destroy();
        return;
    else
        if v58.OnTick then
            v58:OnTick(v59);
        end;
        v58.Velocity = v58.Velocity + Vector3.new(0, -v58.Gravity * v59, 0);
        local v60, v61 = v58:_cast(v58.Velocity.Magnitude * v59, v58.Velocity);
        local l_Position_0 = (v58.Model.CFrame + v58.Velocity * v59).Position;
        local v63 = CFrame.lookAt(l_Position_0, l_Position_0 + v58.Velocity);
        v58.Model.CFrame = CFrame.new(l_Position_0) * v63.Rotation * (v58.ModelRotationOffset or CFrame.new());
        if v60 then
            local v64 = nil;
            if v58.HitMobs and l_Mobs_0 and v60:IsDescendantOf(workspace.MobFolder) then
                local v65 = v7.GetEntityFromHit(v60, false);
                if v65 and v58.HitEntityCallback then
                    v58.HitEntityCallback(v65);
                end;
            end;
            if v17 and v60:IsDescendantOf(v17) and v58.Source and l_Players_0:GetPlayerFromCharacter(v58.Source) then
                local v66 = v7.GetEntityFromHit(v60, false);
                if v66 then
                    v58.HitEntityCallback(v66);
                end;
            end;
            if v58.DamageDragons and l_Character_0 then
                local v67 = v58.HitNonLocalDragons and workspace.Characters or l_Character_0;
                if v60:IsDescendantOf(v67) then
                    local v68 = nil;
                    local v69 = nil;
                    local l_v60_0 = v60;
                    while true do
                        l_v60_0 = l_v60_0.Parent;
                        if l_v60_0.Parent.Name == "Dragons" then
                            local v71 = l_Sonar_0("DragonClassClient").getDragonFromParentModel(l_v60_0);
                            v68 = v71 and v71.DragonValue;
                            break;
                        elseif l_v60_0.Parent == v67 then
                            v69 = l_v60_0;
                            break;
                        elseif l_v60_0 == l_Character_0 then
                            v68 = v13.CurrentDragon and v13.CurrentDragon.DragonValue;
                            break;
                        elseif not l_v60_0:IsDescendantOf(v67) then
                            break;
                        end;
                    end;
                    if v68 then
                        v64 = v68;
                        if v58.FireDamageCallback then
                            v58.FireDamageCallback(v68, v58);
                        elseif v19 then
                            v19:FireServer(v68, v58:_getDamage(), v58.Source);
                        end;
                        if v58.Data.Ailment then
                            local l_FirstChild_0 = v13.DragonsFolder:FindFirstChild(v68.Name);
                            if l_FirstChild_0 and l_FirstChild_0.PrimaryPart and v6.Dragons[l_FirstChild_0.PrimaryPart] then
                                v13.CurrentDragon:IncreaseAilment(v58.Data.Ailment.Name, v58.Data.Ailment.Duration);
                            end;
                        end;
                    elseif v58.HitCharacterCallback and v69 then
                        v58.HitCharacterCallback(v69, v58);
                    end;
                end;
            end;
            local v73 = nil;
            if not v64 then
                v73 = Instance.new("Part");
                v73.Anchored = true;
                v73.Transparency = 1;
                v73.CanCollide = false;
                v73.CanTouch = false;
                v73.CanQuery = false;
                v73.Position = v61;
                v73.Parent = workspace.CurrentCamera;
            end;
            local v74 = v58.HitSound:Clone();
            v74.Parent = v64 and v60 or v73;
            v74:Play();
            do
                local l_v64_0, l_v73_0 = v64, v73;
                v74.Ended:Once(function() --[[ Line: 347 ]]
                    -- upvalues: l_v73_0 (ref), v74 (copy)
                    if l_v73_0 then
                        l_v73_0:Destroy();
                    end;
                    v74:Destroy();
                end);
                (function() --[[ Line: 355 ]] --[[ Name: createImpactAoE ]]
                    -- upvalues: v58 (copy), l_ReplicatedStorage_0 (ref), v61 (copy), v15 (ref), v19 (ref), v13 (ref), v6 (ref), l_v64_0 (ref), l_Debris_0 (ref)
                    if v58.Data.ImpactAoE then
                        local v77 = nil;
                        v77 = if v58.ImpactModelOverride then l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("MobProjectileData"):WaitForChild(v58.ImpactModelOverride):Clone() else v58.Data.ImpactAoE.Model:Clone();
                        v77.Position = v61;
                        v77.Parent = v15;
                        for _, v79 in ipairs(v77:GetDescendants()) do
                            if v79.ClassName == "ParticleEmitter" then
                                v79:Emit(v79:GetAttribute("Emit") or v79:GetAttribute("EmitCount") or 10);
                            end;
                        end;
                        if v58.Data.ImpactAoE.Size > 0 and v19 and v58.DamageDragons then
                            for _, v81 in ipairs(v13.DragonsFolder:GetChildren()) do
                                local v82 = v81.PrimaryPart and v6.Dragons[v81.PrimaryPart];
                                if v82 and (not l_v64_0 or v82.DragonValue ~= l_v64_0) and (v81.PrimaryPart.Position - v61).Magnitude <= v58.Data.ImpactAoE.Size * (v82.RealSizeMultiplier or 1) then
                                    v19:FireServer(v82.DragonValue, v58:_getDamage("ImpactAoE"), v58.Source);
                                end;
                            end;
                        end;
                        l_Debris_0:AddItem(v77, 10);
                    end;
                end)();
                v58:Destroy();
            end;
        end;
        return;
    end;
end;
v14.Destroy = function(v83) --[[ Line: 403 ]] --[[ Name: Destroy ]]
    -- upvalues: v16 (copy)
    v83._destroyed = true;
    v83.Maid:Destroy();
    v16[v83.Model] = nil;
    setmetatable(v83, nil);
end;
l_RunService_0.Heartbeat:Connect(function(v84) --[[ Line: 410 ]]
    -- upvalues: v22 (ref), v16 (copy)
    v22 = os.clock();
    for v85, _ in v16 do
        if v85.Tick and not v85._destroyed and v85._parented then
            v85:Tick(v84);
        end;
    end;
end);
return v14;