local v0 = {};
v0.__index = v0;
local _ = game:GetService("Players");
local l_Players_1 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("BossService");
local v8 = l_Sonar_0("CameraShaker");
local v9 = l_Sonar_0("CombatService");
local _ = l_Sonar_0("GameUtils");
local v11 = l_Sonar_0("Maid");
local v12 = l_Sonar_0("Signal");
local v13 = l_Sonar_0("StorageUtils");
local v14 = l_Sonar_0("Constants");
local l_BossClass_0 = l_ReplicatedStorage_0.Assets.Audio.BossClass;
local _ = v7.TotalStages;
local l_Bosses_0 = v14.Bosses;
local v18 = l_Sonar_0(v13.Get("Bosses"));
local l_ActiveBossModels_0 = workspace:WaitForChild("ActiveBossModels");
local v20 = Color3.fromRGB(150, 85, 85);
local v21 = Color3.fromRGB(163, 59, 60);
local v22 = Color3.fromRGB(196, 72, 60);
local l_LocalPlayer_0 = l_Players_1.LocalPlayer;
local v24 = v7.GetBossWorkspaceFolder();
local l_BossInstances_0 = v24:WaitForChild("BossInstances");
local l_InstancePositions_0 = v24:WaitForChild("InstancePositions");
local v27 = {};
local function v32(v28) --[[ Line: 46 ]] --[[ Name: getBasePartsForDeath ]]
    local v29 = {};
    for _, v31 in pairs(v28:GetChildren()) do
        if v31:IsA("BasePart") and v31.Name ~= "BossClassParticlePart" and v31 ~= v28.PrimaryPart then
            v29[#v29 + 1] = v31;
        end;
    end;
    return v29;
end;
v0.new = function(v33, v34) --[[ Line: 64 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v11 (copy), l_ActiveBossModels_0 (copy), l_BossClass_0 (copy), l_ReplicatedStorage_0 (copy), v12 (copy), v8 (copy), l_CurrentCamera_0 (copy), v24 (copy), l_InstancePositions_0 (copy), l_BossInstances_0 (copy), v18 (copy), l_LocalPlayer_0 (copy), v9 (copy), l_Bosses_0 (copy), v27 (copy)
    local v35 = setmetatable({}, v0);
    v35.Maid = v11.new();
    v35.BossModel = l_ActiveBossModels_0:WaitForChild(v33);
    v35.PrimaryPart = v35.BossModel:WaitForChild("HumanoidRootPart");
    v35.JawPart = v35.BossModel:WaitForChild("Jaw");
    v35.Sounds = {};
    for _, v37 in pairs(l_BossClass_0:GetChildren()) do
        v37 = v37:Clone();
        v37.Parent = v35.PrimaryPart;
        v35.Maid:GiveTask(v37);
        v35.Sounds[v37.Name] = v37;
    end;
    v35.Sounds.Death.Parent = nil;
    v35.RoarParticle = l_ReplicatedStorage_0.Assets.Particles.RoarParticle:Clone();
    v35.RoarParticle.Enabled = false;
    v35.RoarParticle.Parent = v35.JawPart:WaitForChild("RoarAttachment");
    v35.Maid:GiveTask(v35.RoarParticle);
    v35.PlayerLifeSignal = v12.new();
    v35.Maid:GiveTask(v35.PlayerLifeSignal);
    v35.CameraShake = v8.new(Enum.RenderPriority.Camera.Value, "Boss_" .. v33, function(v38) --[[ Line: 92 ]]
        -- upvalues: l_CurrentCamera_0 (ref)
        l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v38;
    end);
    v35.Maid:GiveTask(v35.CameraShake);
    v35.CameraShake:Start();
    v35.InstanceModel = v33 == "WorldBoss" and v24 or l_InstancePositions_0:WaitForChild(v34);
    v35.InstanceFolder = v33 == "WorldBoss" and v24 or l_BossInstances_0:WaitForChild(v33);
    v35.BossTypeValue = v35.InstanceFolder:WaitForChild("Type");
    v35.BossData = v18[v35.BossTypeValue.Value];
    if v33 ~= "WorldBoss" then
        v35.CameraPart = v35.InstanceModel:WaitForChild("CameraPart");
        v35.LivesFolder = v35.InstanceFolder:WaitForChild("Lives");
        v35.LivesValue = v35.LivesFolder:WaitForChild(l_LocalPlayer_0.Name);
        for _, v40 in pairs(v35.LivesFolder:GetChildren()) do
            v35.Maid:GiveTask(v40:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 109 ]]
                -- upvalues: v35 (copy)
                v35.PlayerLifeSignal:Fire();
            end));
        end;
    end;
    v35.EndValue = v35.InstanceFolder:WaitForChild("FightEnd");
    v35.DeadValue = v35.InstanceFolder:WaitForChild("Dead");
    v35.CantDamageValue = v35.InstanceFolder:WaitForChild("CantDamage");
    v35.Maid:GiveTask(v35.DeadValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 119 ]]
        -- upvalues: v0 (ref), v35 (copy)
        local l_status_0, l_result_0 = pcall(v0._animateDeath, v35, true);
        if not l_status_0 then
            warn(l_result_0);
        end;
    end));
    v35.HealthValue = v35.InstanceFolder:WaitForChild("Health");
    v35.MaxHealthValue = v35.HealthValue:WaitForChild("MaxHealth");
    v35.CountdownValue = v35.InstanceFolder:WaitForChild("Countdown");
    v35.StageValue = v35.InstanceFolder:WaitForChild("Stage");
    v35.MobsKilledValue = v35.StageValue:WaitForChild("MobsKilled");
    v35.TotalStageMobsValue = v35.MobsKilledValue:WaitForChild("TotalMobs");
    v35.Maid:GiveTask(v35.BossModel:GetAttributeChangedSignal("Roar"):Connect(function() --[[ Line: 135 ]]
        -- upvalues: v35 (copy)
        v35.Maid:GiveTask(task.spawn(function() --[[ Line: 136 ]]
            -- upvalues: v35 (ref)
            v35:_roar();
        end));
    end));
    v35.Maid:GiveTask(l_LocalPlayer_0:GetAttributeChangedSignal("Headbutt"):Connect(function() --[[ Line: 142 ]]
        -- upvalues: v35 (copy)
        v35:_headButt();
    end));
    v35.DamageGui = v9.CreateDamageReplicationGui(v35, v33 .. "Boss", UDim2.new(100, 0, 100, 0));
    v35.Maid:GiveTask(v35.DamageGui);
    l_Bosses_0[v35.PrimaryPart] = v35;
    v27[v35.BossModel] = v35;
    return v35;
end;
v0.Destroy = function(v43) --[[ Line: 156 ]] --[[ Name: Destroy ]]
    -- upvalues: v27 (copy), l_Bosses_0 (copy)
    v27[v43.BossModel] = nil;
    l_Bosses_0[v43.PrimaryPart] = nil;
    v43.Maid:Destroy();
    setmetatable(v43, nil);
end;
v0._waitForForcefield = function(v44) --[[ Line: 165 ]] --[[ Name: _waitForForcefield ]]
    repeat
        wait();
    until not v44.Destroy or v44.BossModel:GetAttribute("ForcefieldCreated") == true;
end;
v0._roar = function(v45) --[[ Line: 172 ]] --[[ Name: _roar ]]
    -- upvalues: v8 (copy)
    v45.Sounds.Roar:Play();
    v45.RoarParticle.Enabled = true;
    task.delay(v45.Sounds.Roar.TimeLength * 0.75, function() --[[ Line: 176 ]]
        -- upvalues: v45 (copy)
        v45.RoarParticle.Enabled = false;
    end);
    v45.CameraShake:ShakeSustain(v8.Presets.Vibration);
    wait(2.75);
    v45.CameraShake:StopSustained(1);
end;
v0._headButt = function(v46) --[[ Line: 186 ]] --[[ Name: _headButt ]]
    -- upvalues: v8 (copy)
    v46.CameraShake:Shake(v8.Presets.Explosion);
end;
v0._animateDeath = function(v47) --[[ Line: 191 ]] --[[ Name: _animateDeath ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v32 (copy), v21 (copy), l_TweenService_0 (copy), v20 (copy), v22 (copy)
    if not v47.BossModel.PrimaryPart then
        return;
    else
        for _, v49 in pairs(v47.BossModel:GetChildren()) do
            if v49:IsA("BasePart") then
                v49.Anchored = true;
            end;
        end;
        for _, v51 in pairs(v47.BossModel:GetChildren()) do
            if v51 ~= v47.PrimaryPart then
                if not v51:IsA("MeshPart") then
                    if v51:IsA("BasePart") then
                        v51:Destroy();
                    end;
                elseif #v51.TextureID <= 0 then
                    v51:Destroy();
                end;
            end;
        end;
        v47.ParticlePart = l_ReplicatedStorage_0.Assets.Particles.BossClassParticlePart:Clone();
        v47.ParticlePart.Size = v47.BossModel:GetExtentsSize() * 0.6;
        v47.ParticlePart.Massless = true;
        v47.ParticlePart.Parent = v47.BossModel;
        v47.ParticlePart.CFrame = v47.PrimaryPart.CFrame;
        v47.Maid:GiveTask(v47.ParticlePart);
        local v52 = v32(v47.BossModel);
        for _, v54 in pairs(v52) do
            if v54:IsA("MeshPart") then
                v54.TextureID = "";
            end;
            v54.Color = v21;
            v54.Transparency = 1;
            v54.CastShadow = false;
            v54.Material = Enum.Material.Neon;
        end;
        v47.Sounds.Death.Parent = v47.ParticlePart;
        v47.Sounds.Death:Play();
        v47.ParticlePart.ShatterParticle:Emit(120);
        for _, v56 in pairs(v52) do
            l_TweenService_0:Create(v56, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                Transparency = 0.02, 
                Color = v20
            }):Play();
        end;
        wait(1.5);
        for _, v58 in pairs(v52) do
            v58.Material = Enum.Material.Neon;
            l_TweenService_0:Create(v58, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                Transparency = 1, 
                Color = v22
            }):Play();
        end;
        wait(4);
        return;
    end;
end;
v0.getBossFromIndex = function(v59) --[[ Line: 265 ]] --[[ Name: getBossFromIndex ]]
    -- upvalues: l_Bosses_0 (copy)
    return l_Bosses_0[v59];
end;
v0._areAllPlayersDead = function(v60) --[[ Line: 270 ]] --[[ Name: _areAllPlayersDead ]]
    if not v60.LivesFolder then
        return false;
    else
        for _, v62 in pairs(v60.LivesFolder:GetChildren()) do
            if v62.Value > 0 then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.getBossFromParentModel = function(v63) --[[ Line: 285 ]] --[[ Name: getBossFromParentModel ]]
    -- upvalues: v27 (copy)
    return v27[v63];
end;
v14.BossEntityFolder = l_ActiveBossModels_0;
v9.SetEntityFunction("Bosses", "Get", v0.getBossFromIndex);
v9.SetEntityFunction("Bosses", "GetFromParent", v0.getBossFromParentModel);
v9.SetEntityFunction("Bosses", "GetRoot", function(v64) --[[ Line: 294 ]]
    return v64.PrimaryPart;
end);
v0.CombatSounds = {};
v0.CombatSounds.Hit = l_BossClass_0.HitSound;
return v0;