local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Table");
local l_DestructiblesAssets_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("DestructiblesAssets");
local v9 = {
    Normal = {
        Health = 750, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        IgnoreLevelMultiplier = 0.5
    }, 
    Weak = {
        Health = 500, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        IgnoreLevelMultiplier = 0.75
    }, 
    Soft = {
        Health = 250, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = nil, 
        CanShake = true, 
        IgnoreLevelMultiplier = 0.75
    }, 
    Hard = {
        Health = 1000, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 2, 
            Preset = "Vibration"
        }, 
        CanShake = true
    }, 
    HardQuickRespawn = {
        Health = 100, 
        RespawnTime = 15, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 2, 
            Preset = "Vibration"
        }, 
        CanShake = true
    }, 
    Metal = {
        Health = 500, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true
    }, 
    BalefireCrystal = {
        Health = 10000, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = false, 
        CameraShake = {
            Duration = 2, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        ParticlesOnPrimaryPartOnly = true, 
        GetDamage = function(v5) --[[ Line: 103 ]] --[[ Name: GetDamage ]]
            -- upvalues: l_Sonar_0 (copy)
            if v5.CurrentDragon then
                return l_Sonar_0("EventService").GetService("EventHalloween").GetEventDamageForDragon(v5.CurrentDragon.DragonValue.Value);
            else
                return 1;
            end;
        end
    }, 
    BalefireShard = {
        Health = 500, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = false, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        ParticlesOnPrimaryPartOnly = true, 
        GetDamage = function(_) --[[ Line: 124 ]] --[[ Name: GetDamage ]]
            return 100;
        end
    }, 
    EvilRoot = {
        Health = 1500, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        ParticlesOnPrimaryPartOnly = false, 
        IgnoreLevelMultiplier = 0.75, 
        GetDamage = function(_) --[[ Line: 143 ]] --[[ Name: GetDamage ]]
            return 100;
        end, 
        DamageOnTouch = function(_) --[[ Line: 147 ]] --[[ Name: DamageOnTouch ]]
            return 0;
        end, 
        DamageOnTouchCooldown = 2, 
        ApplyAilmentOnTouch = {
            Ailment = "Evil Root", 
            Duration = 5
        }, 
        IsQuestDestructible = true, 
        HideWhenNoQuestInChapter = true
    }, 
    Training = {
        Health = 4000, 
        RespawnTime = 5, 
        InteractViewDistance = 100, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        EffectsFolder = l_DestructiblesAssets_0.Destructible_HayMound, 
        IgnoreLevelMultiplier = 0.5, 
        ExperiencePerHit = 1, 
        MaxExperienceHits = 3
    }, 
    TutorialDummy = {
        Tutorial = true, 
        Health = 300, 
        RespawnTime = -1, 
        InteractViewDistance = 100, 
        IsLocal = true, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        EffectsFolder = l_DestructiblesAssets_0.Destructible_HayMound
    }, 
    EventBossTentacle = {
        Health = 750, 
        RespawnTime = -1, 
        InteractViewDistance = 250, 
        IsLocal = false, 
        CameraShake = {
            Duration = 1, 
            Preset = "Vibration"
        }, 
        CanShake = true, 
        EffectsFolder = l_DestructiblesAssets_0.Destructible_ShadowTentacle, 
        IgnoreLevelMultiplier = 0.5
    }
};
for _, v11 in v9 do
    v11.Health = math.ceil(v11.Health / 5);
end;
local function _(v12, v13) --[[ Line: 217 ]] --[[ Name: CopyTable ]]
    -- upvalues: v3 (copy)
    local v14 = v3.DeepCopy(v12);
    for v15, v16 in pairs(v13) do
        v14[v15] = v16;
    end;
    return v14;
end;
local v18 = {
    Destructible_LogWall = v9.Normal, 
    Destructible_RockWall = v9.Normal, 
    Destructible_Metal = v9.Metal, 
    Destructible_VineWall = v9.Soft, 
    Destructible_Cobwebs = v9.Normal, 
    Destructible_SnowMound = v9.Soft, 
    Destructible_IceWall = v9.Normal, 
    Destructible_CoralDoor = v9.Normal
};
local l_Hard_0 = v9.Hard;
local v20 = {
    EffectsFolder = l_DestructiblesAssets_0.Destructible_RockWall
};
local v21 = v3.DeepCopy(l_Hard_0);
for v22, v23 in pairs(v20) do
    v21[v22] = v23;
end;
v18.Destructible_CollapsedStone = v21;
v18.Destructible_HayMound = v9.Soft;
v18.Destructible_Gong = v9.HardQuickRespawn;
v18.Destructible_ShadowTentacle = v9.Normal;
v18.Destructible_ShadowTentacleLarge = v9.Hard;
v18.Destructible_BalefireDeposit = v9.BalefireCrystal;
v18.Destructible_BalefireShard = v9.BalefireShard;
v18.Destructible_TrainingDummy = v9.Training;
v18.Destructible_TutorialDummy = v9.TutorialDummy;
v18.Destructible_BigDoor = v9.Normal;
v18.Destructible_EvilRoot = v9.EvilRoot;
v18.Destructible_RockWallEasterFog = v9.Normal;
v18.Destructible_LogWallDoor5 = v9.Normal;
v18.Destructible_BossTentacle = v9.EventBossTentacle;
v0.AddDestructibleData = function(v24, v25) --[[ Line: 258 ]] --[[ Name: AddDestructibleData ]]
    -- upvalues: v18 (copy)
    if v18[v24] then
        return;
    else
        v18[v24] = v25;
        return;
    end;
end;
v0.GetEffectsFolder = function(v26) --[[ Line: 266 ]] --[[ Name: GetEffectsFolder ]]
    -- upvalues: l_DestructiblesAssets_0 (copy)
    return l_DestructiblesAssets_0:FindFirstChild(v26);
end;
v0.CanGetDamaged = function(v27, _) --[[ Line: 271 ]] --[[ Name: CanGetDamaged ]]
    if v27.DeadValue.Value then
        return false;
    elseif v27.PrimaryPart:GetAttribute("PreventDamage") then
        return false;
    else
        return true;
    end;
end;
v0.addEffects = function(v29) --[[ Line: 283 ]] --[[ Name: addEffects ]]
    -- upvalues: v0 (copy)
    local v30 = v29.DestructibleData.EffectsFolder or v0.GetEffectsFolder(v29.Model.Name);
    if not v30 then
        return;
    elseif v29.PrimaryPart:GetAttribute("EffectsAssigned") == true then
        return;
    else
        v29.PrimaryPart:SetAttribute("EffectsAssigned", true);
        for _, v32 in ipairs(v30:GetChildren()) do
            v32 = v32:Clone();
            if v32.ClassName == "ParticleEmitter" then
                v32.Name = v32.Name .. "ParticleEmitter";
            end;
            v32.Parent = v29.PrimaryPart;
        end;
        return;
    end;
end;
getOrCreateValue = function(v33, v34, v35) --[[ Line: 301 ]] --[[ Name: getOrCreateValue ]]
    local l_v33_FirstChild_0 = v33:FindFirstChild(v34);
    if not l_v33_FirstChild_0 then
        l_v33_FirstChild_0 = Instance.new(v35);
        l_v33_FirstChild_0.Name = v34;
        l_v33_FirstChild_0.Parent = v33;
    end;
    return l_v33_FirstChild_0;
end;
v0.addCoreValues = function(v37, v38) --[[ Line: 312 ]] --[[ Name: addCoreValues ]]
    v37.MaxHealthValue = getOrCreateValue(v37.PrimaryPart, "MaxHealth", "IntValue");
    v37.MaxHealthValue.Value = v38.Health;
    v37.Maid:GiveTask(v37.MaxHealthValue);
    v37.HealthValue = getOrCreateValue(v37.PrimaryPart, "Health", "IntValue");
    v37.HealthValue.Value = v37.MaxHealthValue.Value;
    v37.Maid:GiveTask(v37.HealthValue);
    v37.DeadValue = getOrCreateValue(v37.PrimaryPart, "Dead", "BoolValue");
    v37.Maid:GiveTask(v37.DeadValue);
    v37.LastHit = tick();
    v37.LastHits = {};
    v37.PlayersWhoDamaged = {};
end;
v0.Presets = v9;
v0.Destructibles = v18;
return v0;