local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("MobProjectile", "Client");
local v7 = l_Sonar_0("GetAutoTargetFromPosition", "Client");
local v8 = l_Sonar_0("PlayerWrapper");
local v9 = l_Sonar_0("EventService");
local v10 = v9.IsOngoing("EventChristmas") and v9.InWorld("EventChristmas") and l_Sonar_0("SnowdownService") or nil;
local v11 = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0("GameUtils");
local v13 = l_Sonar_0("Constants");
local v14 = l_Sonar_0(v5.Get("Dragons"));
local l_Food_0 = l_Sonar_0(v5.Get("Items")).Food;
local v16 = l_Sonar_0(v5.Get("MobProjectileData"));
local l_Fireball_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Particles"):WaitForChild("Fireball");
local l_Snowball_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Particles"):WaitForChild("Snowball");
local v19 = 1765573200;
if v12.IsTestGame() then
    v19 = 1764882000;
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local function v25(v21) --[[ Line: 43 ]] --[[ Name: getDragonModelsToHit ]]
    -- upvalues: v13 (copy)
    v21 = v21 or {};
    local v22 = {};
    for _, v24 in v13.Dragons do
        if not table.find(v21, v24.DragonValue) then
            table.insert(v22, v24.DragonModel);
        end;
    end;
    return v22;
end;
local v26 = nil;
v26 = {
    Fireball = {
        DamageMultiplier = 3, 
        Cooldown = 5, 
        NormalImage = "rbxassetid://108683400277325", 
        EnhancedImage = "rbxassetid://94500678294760", 
        Speed = v16.DragonFireball.Speed, 
        ClientRun = function(v27) --[[ Line: 65 ]] --[[ Name: ClientRun ]]
            -- upvalues: l_Sonar_0 (copy), v0 (copy), v26 (ref), l_Fireball_0 (copy), v6 (copy)
            local v28 = l_Sonar_0("DragonBreathClass");
            local v29 = l_Sonar_0("DragonDamageClient");
            local l_Position_0 = v27.HeadPart.Position;
            v28.FakeMouse.MaxDistance = 9999;
            local v31 = v0.GetEffectiveEnhancementsValue(v27.DragonValue);
            local v32 = (v31 and v31.Value or v27.SpecialAttackEnhancementsValue and v27.SpecialAttackEnhancementsValue.Value or 0) > 0;
            local v33, v34 = v0.GetSpecialAttackAutoTarget(v27, v28.FakeMouse.Hit.p);
            if v33 and v33.PrimaryPart then
                local v35 = (v34 - v27.HeadPart.Position).Magnitude / v26.Fireball.Speed;
                v34 = v34 + v33.PrimaryPart.Velocity * v35;
            end;
            if v27.MainFireAttachment and not v27.FireballAttachment then
                local v36 = l_Fireball_0:Clone();
                v36.CFrame = v27.MainFireAttachment.CFrame;
                v36.Parent = v27.MainFireAttachment.Parent;
                v27.FireballAttachment = v36;
            end;
            if v27.FireballAttachment then
                for _, v38 in v27.FireballAttachment:GetDescendants() do
                    if v38:IsA("ParticleEmitter") then
                        if v38.Parent.Name == "Enhanced" and v32 then
                            v38.Enabled = true;
                            task.delay(1, function() --[[ Line: 100 ]]
                                -- upvalues: v38 (copy)
                                pcall(function() --[[ Line: 101 ]]
                                    -- upvalues: v38 (ref)
                                    v38.Enabled = false;
                                end);
                            end);
                        elseif v38.Parent.Name == "Normal" and not v32 then
                            v38.Enabled = true;
                            task.delay(1, function() --[[ Line: 107 ]]
                                -- upvalues: v38 (copy)
                                pcall(function() --[[ Line: 108 ]]
                                    -- upvalues: v38 (ref)
                                    v38.Enabled = false;
                                end);
                            end);
                        end;
                    end;
                end;
            end;
            v6.new({
                ProjectileType = "DragonFireball", 
                Source = v27.Player.Character, 
                HitEntityCallback = function(v39, _) --[[ Line: 119 ]] --[[ Name: HitEntityCallback ]]
                    -- upvalues: v27 (copy), v29 (copy)
                    if not v27.DamageRemote then
                        return;
                    else
                        v29.RegisterHits("SpecialAttack", v27, {
                            v39
                        });
                        return;
                    end;
                end, 
                DamageDragons = false, 
                HitSoundProperties = {
                    Volume = 3, 
                    RollOffMaxDistance = 9999, 
                    RollOffMinDistance = 100
                }, 
                ModelOverride = v32 and "EnhancedDragonFireball" or nil, 
                ImpactModelOverride = v32 and "EnhancedDragonFireballHit" or nil
            }).Model.CFrame = CFrame.lookAt(l_Position_0, v34);
            return v34;
        end, 
        OtherClientRun = function(v41, v42) --[[ Line: 143 ]] --[[ Name: OtherClientRun ]]
            -- upvalues: v0 (copy), l_Fireball_0 (copy), v6 (copy)
            local v43 = v0.GetEffectiveEnhancementsValue(v41.DragonValue);
            local v44 = (v43 and v43.Value or v41.SpecialAttackEnhancementsValue and v41.SpecialAttackEnhancementsValue.Value or 0) > 0;
            if v41.MainFireAttachment and not v41.FireballAttachment then
                local v45 = l_Fireball_0:Clone();
                v45.CFrame = v41.MainFireAttachment.CFrame;
                v45.Parent = v41.MainFireAttachment.Parent;
                v41.FireballAttachment = v45;
            end;
            if v41.FireballAttachment then
                for _, v47 in v41.FireballAttachment:GetDescendants() do
                    if v47:IsA("ParticleEmitter") then
                        if v47.Parent.Name == "Enhanced" and v44 then
                            v47.Enabled = true;
                            task.delay(1, function() --[[ Line: 164 ]]
                                -- upvalues: v47 (copy)
                                pcall(function() --[[ Line: 165 ]]
                                    -- upvalues: v47 (ref)
                                    v47.Enabled = false;
                                end);
                            end);
                        elseif v47.Parent.Name == "Normal" and not v44 then
                            v47.Enabled = true;
                            task.delay(1, function() --[[ Line: 171 ]]
                                -- upvalues: v47 (copy)
                                pcall(function() --[[ Line: 172 ]]
                                    -- upvalues: v47 (ref)
                                    v47.Enabled = false;
                                end);
                            end);
                        end;
                    end;
                end;
            end;
            v6.new({
                ProjectileType = "DragonFireball", 
                ModelOverride = v44 and "EnhancedDragonFireball" or nil, 
                DamageDragons = false, 
                HitSoundProperties = {
                    Volume = 3
                }
            }).Model.CFrame = CFrame.lookAt(v41.PrimaryPart.Position, v42);
        end, 
        Run = function(v48, v49) --[[ Line: 192 ]] --[[ Name: Run ]]
            v48.SpecialAttackRemote:FireAllClients("Fireball", v49);
        end
    }, 
    Snowball = {
        DamageMultiplier = 0.3, 
        Cooldown = 0.5, 
        NormalImage = "rbxassetid://129956452055069", 
        EnhancedImage = "rbxassetid://98398089417925", 
        Speed = v16.DragonSnowball.Speed, 
        ClientRun = function(v50) --[[ Line: 205 ]] --[[ Name: ClientRun ]]
            -- upvalues: l_Sonar_0 (copy), v0 (copy), l_Players_0 (copy), v10 (copy), l_LocalPlayer_0 (copy), v8 (copy), v25 (copy), v13 (copy), v26 (ref), l_Snowball_0 (copy), v6 (copy), v11 (copy)
            local v51 = l_Sonar_0("DragonBreathClass");
            local v52 = l_Sonar_0("DragonDamageClient");
            local l_Position_1 = v50.HeadPart.Position;
            v51.FakeMouse.MaxDistance = 9999;
            local v54 = v0.GetEffectiveEnhancementsValue(v50.DragonValue);
            local v55 = (v54 and v54.Value or v50.SpecialAttackEnhancementsValue and v50.SpecialAttackEnhancementsValue.Value or 0) > 0;
            local v56 = {};
            local v57 = {};
            for _, v59 in l_Players_0:GetPlayers() do
                local v60 = false;
                if v10 then
                    v60 = not table.find(v10.MinigameInfo.TeamAPlayers, v59.Name) and not table.find(v10.MinigameInfo.TeamBPlayers, v59.Name) and true or v10.IsPlayerATeammateTo(l_LocalPlayer_0, v59) or false;
                end;
                if v60 then
                    table.insert(v56, v59);
                    local v61 = v8.getWrapperFromPlayer(v59);
                    if v61 then
                        local v62 = v61.DragonsFolder or v61.Character:FindFirstChild("Dragons");
                        if v62 then
                            for _, v64 in v62:GetChildren() do
                                local v65 = l_Sonar_0("DragonClassClient").getDragonFromParentModel(v64);
                                if v65 then
                                    table.insert(v57, v65.DragonValue);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            local v66 = v25(v57);
            local v67 = nil;
            if v13.Minigame == "Snowdown" then
                v67 = RaycastParams.new();
                v67.FilterDescendantsInstances = {
                    workspace.Terrain, 
                    workspace:FindFirstChild("Environment") or nil, 
                    v66
                };
                v67.FilterType = Enum.RaycastFilterType.Include;
                v67.RespectCanCollide = false;
            end;
            local v68, v69 = v0.GetSpecialAttackAutoTarget(v50, v51.FakeMouse.Hit.p);
            if v68 and v68.PrimaryPart then
                local v70 = (v69 - v50.HeadPart.Position).Magnitude / v26.Snowball.Speed;
                v69 = v69 + v68.PrimaryPart.Velocity * v70;
            end;
            if v50.MainFireAttachment and not v50.SnowballAttachment then
                local v71 = l_Snowball_0:Clone();
                v71.CFrame = v50.MainFireAttachment.CFrame;
                v71.Parent = v50.MainFireAttachment.Parent;
                v50.SnowballAttachment = v71;
            end;
            if v50.SnowballAttachment then
                for _, v73 in v50.SnowballAttachment:GetDescendants() do
                    if v73:IsA("ParticleEmitter") then
                        if v73.Parent.Name == "Enhanced" and v55 then
                            v73.Enabled = true;
                            task.delay(1, function() --[[ Line: 295 ]]
                                -- upvalues: v73 (copy)
                                pcall(function() --[[ Line: 296 ]]
                                    -- upvalues: v73 (ref)
                                    v73.Enabled = false;
                                end);
                            end);
                        elseif v73.Parent.Name == "Normal" and not v55 then
                            v73.Enabled = true;
                            task.delay(1, function() --[[ Line: 302 ]]
                                -- upvalues: v73 (copy)
                                pcall(function() --[[ Line: 303 ]]
                                    -- upvalues: v73 (ref)
                                    v73.Enabled = false;
                                end);
                            end);
                        end;
                    end;
                end;
            end;
            v6.new({
                ProjectileType = "DragonSnowball", 
                CastParams = v67, 
                Source = v50.Player.Character, 
                HitEntityCallback = function(v74, _) --[[ Line: 315 ]] --[[ Name: HitEntityCallback ]]
                    -- upvalues: v50 (copy), v52 (copy)
                    if not v50.DamageRemote then
                        return;
                    else
                        v52.RegisterHits("SpecialAttack", v50, {
                            v74
                        });
                        return;
                    end;
                end, 
                FireDamageCallback = function(v76, _) --[[ Line: 322 ]] --[[ Name: FireDamageCallback ]]
                    -- upvalues: v50 (copy), v13 (ref), v10 (ref), v11 (ref), v52 (copy)
                    if not v50.DamageRemote then
                        return;
                    else
                        local v78 = nil;
                        for _, v80 in pairs(v13.Dragons) do
                            if v80.DragonValue == v76 then
                                v78 = v80;
                                break;
                            end;
                        end;
                        if v13.Minigame == "Snowdown" and v78 then
                            if not table.find(v10.MinigameInfo.TeamAPlayers, v78.Player.Name) and not table.find(v10.MinigameInfo.TeamBPlayers, v78.Player.Name) then
                                return;
                            elseif v10.IsPlayerATeammateTo(v50.Player, v78.Player) then
                                return;
                            else
                                v10.HitSignal:Fire(v78.Player);
                            end;
                        end;
                        if v78 then
                            local l_v78_0 = v78;
                            l_v78_0.EntityType = "Dragons";
                            l_v78_0.EntityRoot = v78.PrimaryPart;
                            if v13.Minigame == "Snowdown" then
                                v11.GetRemoteEvent("SnowdownHitRemote"):FireServer(v78.DragonValue);
                                return;
                            else
                                v52.RegisterHits("SpecialAttack", v50, {
                                    l_v78_0
                                });
                            end;
                        end;
                        return;
                    end;
                end, 
                DamageDragons = v13.Minigame == "Snowdown", 
                HitNonLocalDragons = v13.Minigame == "Snowdown", 
                HitSoundProperties = {
                    Volume = 3, 
                    RollOffMaxDistance = 9999, 
                    RollOffMinDistance = 100
                }, 
                ModelOverride = v55 and "EnhancedDragonSnowball" or nil, 
                ImpactModelOverride = v55 and "EnhancedDragonSnowballHit" or nil
            }).Model.CFrame = CFrame.lookAt(l_Position_1, v69);
            return v69;
        end, 
        OtherClientRun = function(v82, v83) --[[ Line: 382 ]] --[[ Name: OtherClientRun ]]
            -- upvalues: v0 (copy), l_Snowball_0 (copy), v6 (copy)
            local v84 = v0.GetEffectiveEnhancementsValue(v82.DragonValue);
            local v85 = (v84 and v84.Value or v82.SpecialAttackEnhancementsValue and v82.SpecialAttackEnhancementsValue.Value or 0) > 0;
            if v82.MainFireAttachment and not v82.SnowballAttachment then
                local v86 = l_Snowball_0:Clone();
                v86.CFrame = v82.MainFireAttachment.CFrame;
                v86.Parent = v82.MainFireAttachment.Parent;
                v82.SnowballAttachment = v86;
            end;
            if v82.SnowballAttachment then
                for _, v88 in v82.SnowballAttachment:GetDescendants() do
                    if v88:IsA("ParticleEmitter") then
                        if v88.Parent.Name == "Enhanced" and v85 then
                            v88.Enabled = true;
                            task.delay(1, function() --[[ Line: 403 ]]
                                -- upvalues: v88 (copy)
                                pcall(function() --[[ Line: 404 ]]
                                    -- upvalues: v88 (ref)
                                    v88.Enabled = false;
                                end);
                            end);
                        elseif v88.Parent.Name == "Normal" and not v85 then
                            v88.Enabled = true;
                            task.delay(1, function() --[[ Line: 410 ]]
                                -- upvalues: v88 (copy)
                                pcall(function() --[[ Line: 411 ]]
                                    -- upvalues: v88 (ref)
                                    v88.Enabled = false;
                                end);
                            end);
                        end;
                    end;
                end;
            end;
            v6.new({
                ProjectileType = "DragonSnowball", 
                ModelOverride = v85 and "EnhancedDragonSnowball" or nil, 
                DamageDragons = false, 
                HitSoundProperties = {
                    Volume = 3
                }
            }).Model.CFrame = CFrame.lookAt(v82.PrimaryPart.Position, v83);
        end, 
        Run = function(v89, v90) --[[ Line: 431 ]] --[[ Name: Run ]]
            v89.SpecialAttackRemote:FireAllClients("Snowball", v90);
        end
    }
};
local v93 = {
    MaxEnhancements = function(_) --[[ Line: 439 ]] --[[ Name: MaxEnhancements ]]
        return "Your dragon's attack is already enhanced to the max.";
    end, 
    MaxUses = function(_) --[[ Line: 442 ]] --[[ Name: MaxUses ]]
        return "Your dragon's attack has already reached the max number of uses.";
    end, 
    Error = function() --[[ Line: 445 ]] --[[ Name: Error ]]
        return "An error occured using this food item!";
    end
};
local function v99(v94) --[[ Line: 452 ]] --[[ Name: getPlayerFromDragonValue ]]
    -- upvalues: l_Players_0 (copy)
    if v94.Parent and v94.Parent.Parent and v94.Parent.Parent.Parent then
        local l_Parent_0 = v94.Parent.Parent.Parent;
        if typeof(l_Parent_0) == "Instance" and l_Parent_0:IsA("Player") then
            return l_Parent_0;
        end;
    end;
    for _, v97 in pairs(l_Players_0:GetPlayers()) do
        if v97:FindFirstChild("Data") then
            local l_Dragons_0 = v97.Data:FindFirstChild("Dragons");
            if l_Dragons_0 and l_Dragons_0:FindFirstChild(v94.Name) == v94 then
                return v97;
            end;
        end;
    end;
    return nil;
end;
local function v103(v100) --[[ Line: 477 ]] --[[ Name: getOrCreatePlayerSpecialAttackOverrides ]]
    -- upvalues: v8 (copy), v3 (copy)
    if not v100 then
        return nil;
    else
        local v101 = v8.getWrapperFromPlayer(v100);
        if v101 and v101.SpecialAttackOverrides then
            return v101.SpecialAttackOverrides;
        elseif v3 then
            local l_SpecialAttackOverrides_0 = v100:FindFirstChild("SpecialAttackOverrides");
            if not l_SpecialAttackOverrides_0 then
                l_SpecialAttackOverrides_0 = Instance.new("Folder");
                l_SpecialAttackOverrides_0.Name = "SpecialAttackOverrides";
                l_SpecialAttackOverrides_0.Parent = v100;
            end;
            return l_SpecialAttackOverrides_0;
        else
            return v100:WaitForChild("SpecialAttackOverrides", 10);
        end;
    end;
end;
local function _(v104) --[[ Line: 505 ]] --[[ Name: getPlayerSpecialAttackOverrides ]]
    -- upvalues: v8 (copy)
    if not v104 then
        return nil;
    else
        local v105 = v8.getWrapperFromPlayer(v104);
        if v105 and v105.SpecialAttackOverrides then
            return v105.SpecialAttackOverrides;
        else
            return v104:FindFirstChild("SpecialAttackOverrides");
        end;
    end;
end;
local function _(v107) --[[ Line: 522 ]] --[[ Name: getDragonOverrideFolder ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v108 = v99(v107);
    if not v108 then
        return nil;
    else
        local v109;
        if not v108 then
            v109 = nil;
        else
            local v110 = v8.getWrapperFromPlayer(v108);
            v109 = if v110 and v110.SpecialAttackOverrides then v110.SpecialAttackOverrides else v108:FindFirstChild("SpecialAttackOverrides");
        end;
        if not v109 then
            return nil;
        else
            return v109:FindFirstChild(v107.Name);
        end;
    end;
end;
local function v117(v112) --[[ Line: 539 ]] --[[ Name: getOrCreateDragonOverrideFolder ]]
    -- upvalues: v99 (copy), v103 (copy)
    local v113 = v99(v112);
    if not v113 then
        return nil;
    else
        local v114 = v103(v113);
        if not v114 then
            return nil;
        else
            local l_Name_0 = v112.Name;
            local l_v114_FirstChild_0 = v114:FindFirstChild(l_Name_0);
            if not l_v114_FirstChild_0 then
                l_v114_FirstChild_0 = Instance.new("Folder");
                l_v114_FirstChild_0.Name = l_Name_0;
                l_v114_FirstChild_0.Parent = v114;
            end;
            return l_v114_FirstChild_0;
        end;
    end;
end;
local function v119(v118) --[[ Line: 560 ]] --[[ Name: getNativeEnhancementTimeValue ]]
    if not v118.SpecialAttack or not v118.SpecialAttack.Enhancements then
        return nil;
    else
        return v118.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime");
    end;
end;
local function _(v120) --[[ Line: 568 ]] --[[ Name: pauseNativeEnhancementTime ]]
    local v121 = if v120.SpecialAttack and v120.SpecialAttack.Enhancements then v120.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
    if not v121 then
        return;
    elseif v121:GetAttribute("OverridePaused") then
        return;
    else
        v121:SetAttribute("OverridePaused", true);
        v121:SetAttribute("PausedValue", v121.Value);
        return;
    end;
end;
local function v126(v123) --[[ Line: 582 ]] --[[ Name: resumeNativeEnhancementTime ]]
    local v124 = if v123.SpecialAttack and v123.SpecialAttack.Enhancements then v123.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
    if not v124 then
        return;
    elseif not v124:GetAttribute("OverridePaused") then
        return;
    else
        local l_v124_Attribute_0 = v124:GetAttribute("PausedValue");
        if l_v124_Attribute_0 ~= nil then
            v124.Value = l_v124_Attribute_0;
        end;
        v124:SetAttribute("PausedValue", nil);
        v124:SetAttribute("OverridePaused", nil);
        return;
    end;
end;
local function _(v127) --[[ Line: 601 ]] --[[ Name: getEnhancementDurationForDragon ]]
    -- upvalues: v14 (copy)
    if v127.SpecialAttack.Enhancements.Value <= 0 then
        return 0;
    else
        local v128 = v14[v127.Value];
        if not v128 then
            return 600;
        else
            return v128.SpecialAttack and v128.SpecialAttack.EnhancementDuration or 600;
        end;
    end;
end;
local function _(v130, v131, v132) --[[ Line: 615 ]] --[[ Name: ensureOverrideEnhancementTimeValue ]]
    if not v131 then
        return nil;
    else
        local l_EnhancementTime_0 = v131:FindFirstChild("EnhancementTime");
        if not l_EnhancementTime_0 then
            l_EnhancementTime_0 = Instance.new("IntValue");
            l_EnhancementTime_0.Name = "EnhancementTime";
            l_EnhancementTime_0.Value = v132 ~= nil and v132 or 0;
            l_EnhancementTime_0.Parent = v131;
        end;
        local v134 = if v130.SpecialAttack and v130.SpecialAttack.Enhancements then v130.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
        if not v134 then
            return l_EnhancementTime_0;
        elseif v134:GetAttribute("OverridePaused") then
            return l_EnhancementTime_0;
        else
            v134:SetAttribute("OverridePaused", true);
            v134:SetAttribute("PausedValue", v134.Value);
            return l_EnhancementTime_0;
        end;
    end;
end;
local function _(v136, v137, v138) --[[ Line: 635 ]] --[[ Name: getOverrideValue ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v139 = v99(v136);
    local v140;
    if not v139 then
        v140 = nil;
    else
        local v141;
        if not v139 then
            v141 = nil;
        else
            local v142 = v8.getWrapperFromPlayer(v139);
            v141 = if v142 and v142.SpecialAttackOverrides then v142.SpecialAttackOverrides else v139:FindFirstChild("SpecialAttackOverrides");
        end;
        v140 = if not v141 then nil else v141:FindFirstChild(v136.Name);
    end;
    if v140 then
        v139 = v140:FindFirstChild(v137);
        if v139 then
            return v139.Value;
        end;
    end;
    return v138;
end;
local function v153(v144, v145, v146) --[[ Line: 648 ]] --[[ Name: setOverrideValue ]]
    -- upvalues: v117 (copy)
    local v147 = v117(v144);
    if not v147 then
        return;
    else
        local l_v147_FirstChild_0 = v147:FindFirstChild(v145);
        if not l_v147_FirstChild_0 then
            local v149 = typeof(v146);
            l_v147_FirstChild_0 = if v149 == "boolean" then Instance.new("BoolValue") else if v149 == "number" then Instance.new("IntValue") else Instance.new("StringValue");
            l_v147_FirstChild_0.Name = v145;
            l_v147_FirstChild_0.Parent = v147;
        end;
        if v145 == "Enhancements" then
            local l_l_v147_FirstChild_0_0 = l_v147_FirstChild_0;
            if l_l_v147_FirstChild_0_0 then
                if not l_l_v147_FirstChild_0_0:FindFirstChild("EnhancementTime") then
                    local l_IntValue_0 = Instance.new("IntValue");
                    l_IntValue_0.Name = "EnhancementTime";
                    l_IntValue_0.Value = 0;
                    l_IntValue_0.Parent = l_l_v147_FirstChild_0_0;
                end;
                local v152 = if v144.SpecialAttack and v144.SpecialAttack.Enhancements then v144.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
                if v152 and not v152:GetAttribute("OverridePaused") then
                    v152:SetAttribute("OverridePaused", true);
                    v152:SetAttribute("PausedValue", v152.Value);
                end;
            end;
        end;
        l_v147_FirstChild_0.Value = v146;
        return;
    end;
end;
local function _(v154) --[[ Line: 677 ]] --[[ Name: getEffectiveSpecialAttackValue ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v154.SpecialAttack then
        return "";
    else
        local l_Value_0 = v154.SpecialAttack.Value;
        local v156 = v99(v154);
        local v157;
        if not v156 then
            v157 = nil;
        else
            local v158;
            if not v156 then
                v158 = nil;
            else
                local v159 = v8.getWrapperFromPlayer(v156);
                v158 = if v159 and v159.SpecialAttackOverrides then v159.SpecialAttackOverrides else v156:FindFirstChild("SpecialAttackOverrides");
            end;
            v157 = if not v158 then nil else v158:FindFirstChild(v154.Name);
        end;
        if v157 then
            v156 = v157:FindFirstChild("Value");
            if v156 then
                return v156.Value;
            end;
        end;
        return l_Value_0;
    end;
end;
local function _(v161) --[[ Line: 686 ]] --[[ Name: getEffectiveUsesLeft ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v161.SpecialAttack or not v161.SpecialAttack.UsesLeft then
        return 0;
    else
        local l_Value_1 = v161.SpecialAttack.UsesLeft.Value;
        local v163 = v99(v161);
        local v164;
        if not v163 then
            v164 = nil;
        else
            local v165;
            if not v163 then
                v165 = nil;
            else
                local v166 = v8.getWrapperFromPlayer(v163);
                v165 = if v166 and v166.SpecialAttackOverrides then v166.SpecialAttackOverrides else v163:FindFirstChild("SpecialAttackOverrides");
            end;
            v164 = if not v165 then nil else v165:FindFirstChild(v161.Name);
        end;
        if v164 then
            v163 = v164:FindFirstChild("UsesLeft");
            if v163 then
                return v163.Value;
            end;
        end;
        return l_Value_1;
    end;
end;
local function _(v168) --[[ Line: 695 ]] --[[ Name: getEffectiveKeepWhileEmpty ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v168.SpecialAttack then
        return false;
    else
        local l_KeepWhileEmpty_0 = v168.SpecialAttack:FindFirstChild("KeepWhileEmpty");
        local v170 = l_KeepWhileEmpty_0 and l_KeepWhileEmpty_0.Value or false;
        local v171 = v99(v168);
        local v172;
        if not v171 then
            v172 = nil;
        else
            local v173;
            if not v171 then
                v173 = nil;
            else
                local v174 = v8.getWrapperFromPlayer(v171);
                v173 = if v174 and v174.SpecialAttackOverrides then v174.SpecialAttackOverrides else v171:FindFirstChild("SpecialAttackOverrides");
            end;
            v172 = if not v173 then nil else v173:FindFirstChild(v168.Name);
        end;
        if v172 then
            v171 = v172:FindFirstChild("KeepWhileEmpty");
            if v171 then
                return v171.Value;
            end;
        end;
        return v170;
    end;
end;
local function _(v176) --[[ Line: 706 ]] --[[ Name: getEffectiveEnhancements ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v176.SpecialAttack or not v176.SpecialAttack.Enhancements then
        return 0;
    else
        local l_Value_2 = v176.SpecialAttack.Enhancements.Value;
        local v178 = v99(v176);
        local v179;
        if not v178 then
            v179 = nil;
        else
            local v180;
            if not v178 then
                v180 = nil;
            else
                local v181 = v8.getWrapperFromPlayer(v178);
                v180 = if v181 and v181.SpecialAttackOverrides then v181.SpecialAttackOverrides else v178:FindFirstChild("SpecialAttackOverrides");
            end;
            v179 = if not v180 then nil else v180:FindFirstChild(v176.Name);
        end;
        if v179 then
            v178 = v179:FindFirstChild("Enhancements");
            if v178 then
                return v178.Value;
            end;
        end;
        return l_Value_2;
    end;
end;
local function v191(v183) --[[ Line: 713 ]] --[[ Name: getEffectiveEnhancementTimeValue ]]
    -- upvalues: v99 (copy), v8 (copy), v126 (copy), v119 (copy)
    local v184 = v99(v183);
    local v185;
    if not v184 then
        v185 = nil;
    else
        local v186;
        if not v184 then
            v186 = nil;
        else
            local v187 = v8.getWrapperFromPlayer(v184);
            v186 = if v187 and v187.SpecialAttackOverrides then v187.SpecialAttackOverrides else v184:FindFirstChild("SpecialAttackOverrides");
        end;
        v185 = if not v186 then nil else v186:FindFirstChild(v183.Name);
    end;
    if v185 then
        v184 = v185:FindFirstChild("Enhancements");
        if v184 then
            local v188 = if v183.SpecialAttack and v183.SpecialAttack.Enhancements then v183.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
            if v188 and not v188:GetAttribute("OverridePaused") then
                v188:SetAttribute("OverridePaused", true);
                v188:SetAttribute("PausedValue", v188.Value);
            end;
            v188 = v184:FindFirstChild("EnhancementTime");
            if not v188 then
                if not v184 then
                    v188 = nil;
                else
                    local l_EnhancementTime_1 = v184:FindFirstChild("EnhancementTime");
                    if not l_EnhancementTime_1 then
                        l_EnhancementTime_1 = Instance.new("IntValue");
                        l_EnhancementTime_1.Name = "EnhancementTime";
                        l_EnhancementTime_1.Value = 0;
                        l_EnhancementTime_1.Parent = v184;
                    end;
                    local v190 = if v183.SpecialAttack and v183.SpecialAttack.Enhancements then v183.SpecialAttack.Enhancements:FindFirstChild("EnhancementTime") else nil;
                    if v190 and not v190:GetAttribute("OverridePaused") then
                        v190:SetAttribute("OverridePaused", true);
                        v190:SetAttribute("PausedValue", v190.Value);
                    end;
                    v188 = l_EnhancementTime_1;
                end;
            end;
            if v188 then
                return v188;
            end;
        end;
    end;
    v126(v183);
    if not v183.SpecialAttack or not v183.SpecialAttack.Enhancements then
        return nil;
    else
        return v119(v183);
    end;
end;
local function v204(v192, v193, v194) --[[ Line: 736 ]] --[[ Name: applySpecialAttack ]]
    -- upvalues: v14 (copy), v0 (copy)
    if not v14[v192.Value] then
        return;
    else
        local l_SpecialAttack_0 = v193.SpecialAttack;
        if not l_SpecialAttack_0 then
            return;
        elseif v0.HasSpecialAttackOverride(v192) then
            return;
        else
            local v196 = v0.GetNativeSpecialAttackFromDragon(v192);
            local v197, _ = v0.GetSpecialAttackFromDragon(v192);
            local l_Value_3 = v192.SpecialAttack.Enhancements.Value;
            if v196 and l_SpecialAttack_0 == v196 then
                if l_Value_3 >= 5 then
                    return "MaxEnhancements";
                else
                    local l_Enhancements_0 = v192.SpecialAttack.Enhancements;
                    l_Enhancements_0.Value = l_Enhancements_0.Value + 1;
                    v0.SetSpecialAttackEnhancedTime(v192);
                    v192.SpecialAttack.Value = "";
                    v192.SpecialAttack.UsesLeft.Value = 0;
                    v194.QuestsWrapper.EventSignal:Fire("ReplenishSpecialAttack", 1);
                end;
            else
                if v197 and v197.Name ~= l_SpecialAttack_0 then
                    v192.SpecialAttack.UsesLeft.Value = 0;
                end;
                local l_Value_4 = v192.SpecialAttack.UsesLeft.Value;
                local v202 = math.min(v193.SpecialAttackUses, 100 - l_Value_4);
                if v202 <= 0 then
                    return "MaxUses";
                else
                    v192.SpecialAttack.Enhancements.Value = 0;
                    local l_UsesLeft_0 = v192.SpecialAttack.UsesLeft;
                    l_UsesLeft_0.Value = l_UsesLeft_0.Value + v202;
                    v192.SpecialAttack.Value = l_SpecialAttack_0;
                    v194.QuestsWrapper.EventSignal:Fire("ReplenishSpecialAttack", v202);
                end;
            end;
            return true;
        end;
    end;
end;
v0.SetSpecialAttackEnhancedTime = function(v205) --[[ Line: 805 ]] --[[ Name: SetSpecialAttackEnhancedTime ]]
    -- upvalues: v191 (copy), v14 (copy)
    local v206 = v191(v205);
    if not v206 then
        return;
    else
        local v207;
        if v205.SpecialAttack.Enhancements.Value <= 0 then
            v207 = 0;
        else
            local v208 = v14[v205.Value];
            v207 = not v208 and 600 or v208.SpecialAttack and v208.SpecialAttack.EnhancementDuration or 600;
        end;
        v206.Value = v207;
        return;
    end;
end;
v0.CanEnhanceSpecialAttack = function(v209) --[[ Line: 814 ]] --[[ Name: CanEnhanceSpecialAttack ]]
    -- upvalues: v14 (copy), v0 (copy)
    local v210 = v14[v209.Value];
    if not v210 then
        return;
    else
        local v211, v212 = v0.GetSpecialAttackFromDragon(v209);
        if not v211 or not v212 then
            return false;
        elseif v0.HasSpecialAttackOverride(v209) then
            return false;
        elseif v209.SpecialAttack.Value == "" then
            return true;
        else
            return v210.SpecialAttack.Attack == v209.SpecialAttack.Value;
        end;
    end;
end;
v0.IsAtMaxEnhancements = function(v213) --[[ Line: 837 ]] --[[ Name: IsAtMaxEnhancements ]]
    return v213.SpecialAttack.Enhancements.Value >= 5;
end;
local function v215(_) --[[ Line: 841 ]] --[[ Name: getTipForSpecialAttack ]]
    return "Enhances the special attack of the dragon.";
end;
v0.GetNativeSpecialAttackFromDragon = function(v216) --[[ Line: 845 ]] --[[ Name: GetNativeSpecialAttackFromDragon ]]
    -- upvalues: v14 (copy), v19 (ref)
    local v217 = v14[v216.Value];
    if not v217 then
        return;
    else
        return v217.SpecialAttack and v217.SpecialAttack.Attack or nil or v217.Source == "Winter Event" and v216.Genetics.BirthTime.Value >= v19 and "Snowball";
    end;
end;
v0.GetSpecialAttackFromDragon = function(v218) --[[ Line: 857 ]] --[[ Name: GetSpecialAttackFromDragon ]]
    -- upvalues: v14 (copy), v0 (copy), v99 (copy), v8 (copy), v26 (ref)
    local v219 = false;
    local v220 = v14[v218.Value];
    if not v220 then
        return;
    else
        local v221 = v0.HasSpecialAttackOverride(v218);
        local v222 = nil;
        local v223 = false;
        if v221 then
            if not v218.SpecialAttack then
                v222 = "";
            else
                local l_Value_5 = v218.SpecialAttack.Value;
                local v225 = v99(v218);
                local v226;
                if not v225 then
                    v226 = nil;
                else
                    local v227;
                    if not v225 then
                        v227 = nil;
                    else
                        local v228 = v8.getWrapperFromPlayer(v225);
                        v227 = if v228 and v228.SpecialAttackOverrides then v228.SpecialAttackOverrides else v225:FindFirstChild("SpecialAttackOverrides");
                    end;
                    v226 = if not v227 then nil else v227:FindFirstChild(v218.Name);
                end;
                if v226 then
                    v225 = v226:FindFirstChild("Value");
                    if v225 then
                        v222 = v225.Value;
                        v219 = true;
                    end;
                end;
                if not v219 then
                    v222 = l_Value_5;
                end;
            end;
        elseif v218 and v218:FindFirstChild("SpecialAttack") then
            if #v218.SpecialAttack.Value > 0 then
                v222 = v218.SpecialAttack.Value;
            else
                local v229 = v0.GetNativeSpecialAttackFromDragon(v218);
                if v229 then
                    v222 = v229;
                    v223 = true;
                end;
            end;
        end;
        v219 = false;
        return v222 and v26[v222] or nil, v223 or not v221 and v220.SpecialAttack and v220.SpecialAttack.Attack == v222;
    end;
end;
v0.GetSpecialAttack = function(v230) --[[ Line: 894 ]] --[[ Name: GetSpecialAttack ]]
    -- upvalues: v26 (ref)
    return v26[v230];
end;
v0.GetEffectiveSpecialAttackValue = function(v231) --[[ Line: 899 ]] --[[ Name: GetEffectiveSpecialAttackValue ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v231.SpecialAttack then
        return "";
    else
        local l_Value_6 = v231.SpecialAttack.Value;
        local v233 = v99(v231);
        local v234;
        if not v233 then
            v234 = nil;
        else
            local v235;
            if not v233 then
                v235 = nil;
            else
                local v236 = v8.getWrapperFromPlayer(v233);
                v235 = if v236 and v236.SpecialAttackOverrides then v236.SpecialAttackOverrides else v233:FindFirstChild("SpecialAttackOverrides");
            end;
            v234 = if not v235 then nil else v235:FindFirstChild(v231.Name);
        end;
        if v234 then
            v233 = v234:FindFirstChild("Value");
            if v233 then
                return v233.Value;
            end;
        end;
        return l_Value_6;
    end;
end;
v0.GetEffectiveUsesLeft = function(v237) --[[ Line: 904 ]] --[[ Name: GetEffectiveUsesLeft ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v237.SpecialAttack or not v237.SpecialAttack.UsesLeft then
        return 0;
    else
        local l_Value_7 = v237.SpecialAttack.UsesLeft.Value;
        local v239 = v99(v237);
        local v240;
        if not v239 then
            v240 = nil;
        else
            local v241;
            if not v239 then
                v241 = nil;
            else
                local v242 = v8.getWrapperFromPlayer(v239);
                v241 = if v242 and v242.SpecialAttackOverrides then v242.SpecialAttackOverrides else v239:FindFirstChild("SpecialAttackOverrides");
            end;
            v240 = if not v241 then nil else v241:FindFirstChild(v237.Name);
        end;
        if v240 then
            v239 = v240:FindFirstChild("UsesLeft");
            if v239 then
                return v239.Value;
            end;
        end;
        return l_Value_7;
    end;
end;
v0.GetEffectiveKeepWhileEmpty = function(v243) --[[ Line: 909 ]] --[[ Name: GetEffectiveKeepWhileEmpty ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v243.SpecialAttack then
        return false;
    else
        local l_KeepWhileEmpty_1 = v243.SpecialAttack:FindFirstChild("KeepWhileEmpty");
        local v245 = l_KeepWhileEmpty_1 and l_KeepWhileEmpty_1.Value or false;
        local v246 = v99(v243);
        local v247;
        if not v246 then
            v247 = nil;
        else
            local v248;
            if not v246 then
                v248 = nil;
            else
                local v249 = v8.getWrapperFromPlayer(v246);
                v248 = if v249 and v249.SpecialAttackOverrides then v249.SpecialAttackOverrides else v246:FindFirstChild("SpecialAttackOverrides");
            end;
            v247 = if not v248 then nil else v248:FindFirstChild(v243.Name);
        end;
        if v247 then
            v246 = v247:FindFirstChild("KeepWhileEmpty");
            if v246 then
                return v246.Value;
            end;
        end;
        return v245;
    end;
end;
v0.GetEffectiveEnhancements = function(v250) --[[ Line: 914 ]] --[[ Name: GetEffectiveEnhancements ]]
    -- upvalues: v99 (copy), v8 (copy)
    if not v250.SpecialAttack or not v250.SpecialAttack.Enhancements then
        return 0;
    else
        local l_Value_8 = v250.SpecialAttack.Enhancements.Value;
        local v252 = v99(v250);
        local v253;
        if not v252 then
            v253 = nil;
        else
            local v254;
            if not v252 then
                v254 = nil;
            else
                local v255 = v8.getWrapperFromPlayer(v252);
                v254 = if v255 and v255.SpecialAttackOverrides then v255.SpecialAttackOverrides else v252:FindFirstChild("SpecialAttackOverrides");
            end;
            v253 = if not v254 then nil else v254:FindFirstChild(v250.Name);
        end;
        if v253 then
            v252 = v253:FindFirstChild("Enhancements");
            if v252 then
                return v252.Value;
            end;
        end;
        return l_Value_8;
    end;
end;
v0.GetEffectiveEnhancementTime = function(v256) --[[ Line: 919 ]] --[[ Name: GetEffectiveEnhancementTime ]]
    -- upvalues: v191 (copy)
    local v257 = v191(v256);
    return v257 and v257.Value or 0;
end;
v0.GetEffectiveEnhancementTimeValue = function(v258) --[[ Line: 925 ]] --[[ Name: GetEffectiveEnhancementTimeValue ]]
    -- upvalues: v191 (copy)
    return v191(v258);
end;
v0.GetEffectiveUsesLeftValue = function(v259) --[[ Line: 931 ]] --[[ Name: GetEffectiveUsesLeftValue ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v260 = v99(v259);
    local v261;
    if not v260 then
        v261 = nil;
    else
        local v262;
        if not v260 then
            v262 = nil;
        else
            local v263 = v8.getWrapperFromPlayer(v260);
            v262 = if v263 and v263.SpecialAttackOverrides then v263.SpecialAttackOverrides else v260:FindFirstChild("SpecialAttackOverrides");
        end;
        v261 = if not v262 then nil else v262:FindFirstChild(v259.Name);
    end;
    if v261 then
        v260 = v261:FindFirstChild("UsesLeft");
        if v260 then
            return v260;
        end;
    end;
    return v259.SpecialAttack and v259.SpecialAttack.UsesLeft or nil;
end;
v0.GetEffectiveSpecialAttackValueObject = function(v264) --[[ Line: 943 ]] --[[ Name: GetEffectiveSpecialAttackValueObject ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v265 = v99(v264);
    local v266;
    if not v265 then
        v266 = nil;
    else
        local v267;
        if not v265 then
            v267 = nil;
        else
            local v268 = v8.getWrapperFromPlayer(v265);
            v267 = if v268 and v268.SpecialAttackOverrides then v268.SpecialAttackOverrides else v265:FindFirstChild("SpecialAttackOverrides");
        end;
        v266 = if not v267 then nil else v267:FindFirstChild(v264.Name);
    end;
    if v266 then
        v265 = v266:FindFirstChild("Value");
        if v265 then
            return v265;
        end;
    end;
    return v264.SpecialAttack or nil;
end;
v0.GetEffectiveEnhancementsValue = function(v269) --[[ Line: 955 ]] --[[ Name: GetEffectiveEnhancementsValue ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v270 = v99(v269);
    local v271;
    if not v270 then
        v271 = nil;
    else
        local v272;
        if not v270 then
            v272 = nil;
        else
            local v273 = v8.getWrapperFromPlayer(v270);
            v272 = if v273 and v273.SpecialAttackOverrides then v273.SpecialAttackOverrides else v270:FindFirstChild("SpecialAttackOverrides");
        end;
        v271 = if not v272 then nil else v272:FindFirstChild(v269.Name);
    end;
    if v271 then
        v270 = v271:FindFirstChild("Enhancements");
        if v270 then
            return v270;
        end;
    end;
    return v269.SpecialAttack and v269.SpecialAttack.Enhancements or nil;
end;
v0.GetIssueFromReason = function(v274, ...) --[[ Line: 966 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v93 (copy)
    return v93[v274](table.unpack({
        ...
    }));
end;
v0.ApplySpecialAttackToDragon = function(v275, v276, v277, v278) --[[ Line: 971 ]] --[[ Name: ApplySpecialAttackToDragon ]]
    -- upvalues: v204 (copy)
    v204(v275, {
        SpecialAttack = v276, 
        SpecialAttackUses = v277
    }, v278);
end;
v0.SetUsesLeftForDragon = function(v279, v280, v281) --[[ Line: 978 ]] --[[ Name: SetUsesLeftForDragon ]]
    -- upvalues: v14 (copy), v0 (copy), v153 (copy)
    if not v14[v279.Value] then
        return;
    elseif not v279.SpecialAttack and not v279.SpecialAttack.UsesLeft then
        return;
    elseif v0.HasSpecialAttackOverride(v279) then
        v153(v279, "UsesLeft", (math.min(v280, v281 and 1e999 or 100)));
        return;
    else
        v279.SpecialAttack.UsesLeft.Value = math.min(v280, v281 and 1e999 or 100);
        return;
    end;
end;
v0.SetSpecialAttackTypeForDragon = function(v282, v283, v284) --[[ Line: 996 ]] --[[ Name: SetSpecialAttackTypeForDragon ]]
    -- upvalues: v26 (ref), v14 (copy), v0 (copy), v153 (copy)
    local v285 = true;
    if v283 ~= nil then
        v285 = v283 == "";
    end;
    if not v285 and not v26[v283] then
        warn("Invalid special attack type:", v283);
        return;
    elseif not v14[v282.Value] then
        return;
    elseif not v282.SpecialAttack or not v282.SpecialAttack.KeepWhileEmpty then
        return;
    elseif v0.HasSpecialAttackOverride(v282) then
        if v285 then
            v153(v282, "Value", "");
            v153(v282, "KeepWhileEmpty", false);
            return;
        else
            v153(v282, "Value", v283);
            v153(v282, "KeepWhileEmpty", v284 or false);
            return;
        end;
    elseif v285 then
        v282.SpecialAttack.Value = "";
        v282.SpecialAttack.KeepWhileEmpty.Value = false;
        return;
    else
        v282.SpecialAttack.Value = v283;
        v282.SpecialAttack.KeepWhileEmpty.Value = v284 or false;
        return;
    end;
end;
v0.SetKeepWhileEmptyForDragon = function(v286, v287) --[[ Line: 1034 ]] --[[ Name: SetKeepWhileEmptyForDragon ]]
    -- upvalues: v14 (copy), v99 (copy), v8 (copy), v0 (copy), v153 (copy)
    local v288 = false;
    local v289 = v14[v286.Value];
    if not v289 then
        return;
    elseif not v286.SpecialAttack or not v286.SpecialAttack.KeepWhileEmpty then
        return;
    else
        v289.SpecialAttack.KeepWhileEmpty = v287;
        if not v287 then
            local v290;
            if not v286.SpecialAttack or not v286.SpecialAttack.UsesLeft then
                v290 = 0;
            else
                local l_Value_9 = v286.SpecialAttack.UsesLeft.Value;
                local v292 = v99(v286);
                local v293;
                if not v292 then
                    v293 = nil;
                else
                    local v294;
                    if not v292 then
                        v294 = nil;
                    else
                        local v295 = v8.getWrapperFromPlayer(v292);
                        v294 = if v295 and v295.SpecialAttackOverrides then v295.SpecialAttackOverrides else v292:FindFirstChild("SpecialAttackOverrides");
                    end;
                    v293 = if not v294 then nil else v294:FindFirstChild(v286.Name);
                end;
                if v293 then
                    v292 = v293:FindFirstChild("UsesLeft");
                    if v292 then
                        v290 = v292.Value;
                        v288 = true;
                    end;
                end;
                if not v288 then
                    v290 = l_Value_9;
                end;
            end;
            v288 = false;
            if v290 <= 0 then
                if v0.HasSpecialAttackOverride(v286) then
                    v153(v286, "Value", "");
                    return;
                else
                    v286.SpecialAttack.Value = "";
                end;
            end;
        end;
        return;
    end;
end;
v0.CreateSpecialAttackOverride = function(v296, v297, v298, v299) --[[ Line: 1058 ]] --[[ Name: CreateSpecialAttackOverride ]]
    -- upvalues: v14 (copy), v153 (copy), v99 (copy), v8 (copy)
    local v300 = false;
    if not v14[v296.Value] then
        return false;
    elseif not v296.SpecialAttack then
        return false;
    else
        v153(v296, "Value", v297 or "");
        local v301 = nil;
        if v298 ~= nil then
            v301 = math.min(v298, 100);
        elseif not v296.SpecialAttack or not v296.SpecialAttack.UsesLeft then
            v301 = 0;
        else
            local l_Value_10 = v296.SpecialAttack.UsesLeft.Value;
            local v303 = v99(v296);
            local v304;
            if not v303 then
                v304 = nil;
            else
                local v305;
                if not v303 then
                    v305 = nil;
                else
                    local v306 = v8.getWrapperFromPlayer(v303);
                    v305 = if v306 and v306.SpecialAttackOverrides then v306.SpecialAttackOverrides else v303:FindFirstChild("SpecialAttackOverrides");
                end;
                v304 = if not v305 then nil else v305:FindFirstChild(v296.Name);
            end;
            if v304 then
                v303 = v304:FindFirstChild("UsesLeft");
                if v303 then
                    v301 = v303.Value;
                    v300 = true;
                end;
            end;
            if not v300 then
                v301 = l_Value_10;
            end;
        end;
        v300 = false;
        v153(v296, "UsesLeft", v301);
        if v299 ~= nil then
            v153(v296, "KeepWhileEmpty", v299);
        end;
        v153(v296, "Enhancements", 0);
        return true;
    end;
end;
v0.ClearSpecialAttackOverride = function(v307) --[[ Line: 1091 ]] --[[ Name: ClearSpecialAttackOverride ]]
    -- upvalues: v99 (copy), v8 (copy), v126 (copy)
    local v308 = v99(v307);
    local v309;
    if not v308 then
        v309 = nil;
    else
        local v310;
        if not v308 then
            v310 = nil;
        else
            local v311 = v8.getWrapperFromPlayer(v308);
            v310 = if v311 and v311.SpecialAttackOverrides then v311.SpecialAttackOverrides else v308:FindFirstChild("SpecialAttackOverrides");
        end;
        v309 = if not v310 then nil else v310:FindFirstChild(v307.Name);
    end;
    if not v309 then
        return false;
    else
        v126(v307);
        v309:Destroy();
        return true;
    end;
end;
v0.HasSpecialAttackOverride = function(v312) --[[ Line: 1104 ]] --[[ Name: HasSpecialAttackOverride ]]
    -- upvalues: v99 (copy), v8 (copy)
    local v313 = v99(v312);
    local v314;
    if not v313 then
        v314 = nil;
    else
        local v315;
        if not v313 then
            v315 = nil;
        else
            local v316 = v8.getWrapperFromPlayer(v313);
            v315 = if v316 and v316.SpecialAttackOverrides then v316.SpecialAttackOverrides else v313:FindFirstChild("SpecialAttackOverrides");
        end;
        v314 = if not v315 then nil else v315:FindFirstChild(v312.Name);
    end;
    return v314 ~= nil;
end;
v0.SetOverrideUsesLeft = function(v317, v318) --[[ Line: 1109 ]] --[[ Name: SetOverrideUsesLeft ]]
    -- upvalues: v0 (copy), v153 (copy)
    if not v0.HasSpecialAttackOverride(v317) then
        return false;
    else
        v153(v317, "UsesLeft", (math.min(v318, 100)));
        return true;
    end;
end;
v0.AddOverrideUsesLeft = function(v319, v320) --[[ Line: 1119 ]] --[[ Name: AddOverrideUsesLeft ]]
    -- upvalues: v0 (copy), v99 (copy), v8 (copy), v153 (copy)
    local v321 = false;
    if not v0.HasSpecialAttackOverride(v319) then
        return false;
    else
        local v322;
        if not v319.SpecialAttack or not v319.SpecialAttack.UsesLeft then
            v322 = 0;
        else
            local l_Value_11 = v319.SpecialAttack.UsesLeft.Value;
            local v324 = v99(v319);
            local v325;
            if not v324 then
                v325 = nil;
            else
                local v326;
                if not v324 then
                    v326 = nil;
                else
                    local v327 = v8.getWrapperFromPlayer(v324);
                    v326 = if v327 and v327.SpecialAttackOverrides then v327.SpecialAttackOverrides else v324:FindFirstChild("SpecialAttackOverrides");
                end;
                v325 = if not v326 then nil else v326:FindFirstChild(v319.Name);
            end;
            if v325 then
                v324 = v325:FindFirstChild("UsesLeft");
                if v324 then
                    v322 = v324.Value;
                    v321 = true;
                end;
            end;
            if not v321 then
                v322 = l_Value_11;
            end;
        end;
        v321 = false;
        v153(v319, "UsesLeft", (math.min(v322 + v320, 100)));
        return true;
    end;
end;
v0.DecrementUsesLeft = function(v328) --[[ Line: 1130 ]] --[[ Name: DecrementUsesLeft ]]
    -- upvalues: v0 (copy), v99 (copy), v8 (copy), v153 (copy)
    local v329 = false;
    local v330 = false;
    if not v328.SpecialAttack or not v328.SpecialAttack.UsesLeft then
        return false;
    else
        local v331 = v0.HasSpecialAttackOverride(v328);
        local v332;
        if v331 then
            if not v328.SpecialAttack or not v328.SpecialAttack.UsesLeft then
                v332 = 0;
            else
                local l_Value_12 = v328.SpecialAttack.UsesLeft.Value;
                local v334 = v99(v328);
                local v335;
                if not v334 then
                    v335 = nil;
                else
                    local v336;
                    if not v334 then
                        v336 = nil;
                    else
                        local v337 = v8.getWrapperFromPlayer(v334);
                        v336 = if v337 and v337.SpecialAttackOverrides then v337.SpecialAttackOverrides else v334:FindFirstChild("SpecialAttackOverrides");
                    end;
                    v335 = if not v336 then nil else v336:FindFirstChild(v328.Name);
                end;
                if v335 then
                    v334 = v335:FindFirstChild("UsesLeft");
                    if v334 then
                        v332 = v334.Value;
                        v330 = true;
                    end;
                end;
                if not v330 then
                    v332 = l_Value_12;
                end;
            end;
            v330 = false;
            v329 = v332;
        end;
        if not v329 then
            v332 = v328.SpecialAttack.UsesLeft.Value;
        end;
        v329 = false;
        if v332 <= 0 then
            return false;
        else
            if v331 then
                v153(v328, "UsesLeft", v332 - 1);
            else
                v328.SpecialAttack.UsesLeft.Value = v332 - 1;
            end;
            return true;
        end;
    end;
end;
v0.GetSpecialAttackAutoTarget = function(v338, v339) --[[ Line: 1152 ]] --[[ Name: GetSpecialAttackAutoTarget ]]
    -- upvalues: v0 (copy), v13 (copy), v10 (copy), l_Players_0 (copy), l_LocalPlayer_0 (copy), v7 (copy)
    if not v338 or not v338.SpecialAttack then
        return nil, v339;
    else
        local v340 = v0.GetSpecialAttackFromDragon(v338.DragonValue);
        if not v340 then
            return nil, v339;
        else
            local v341 = nil;
            if v340.Name == "Snowball" then
                local v342 = {};
                if v13.Minigame == "Snowdown" and v10 then
                    for _, v344 in l_Players_0:GetPlayers() do
                        if v10.IsPlayerATeammateTo(l_LocalPlayer_0, v344) or false then
                            table.insert(v342, v344);
                        end;
                        if not table.find(v10.MinigameInfo.TeamAPlayers, v344.Name) and not table.find(v10.MinigameInfo.TeamBPlayers, v344.Name) then
                            table.insert(v342, v344);
                        end;
                    end;
                end;
                local l_v342_0 = v342 --[[ copy: 4 -> 10 ]];
                v341 = v7(v339, {
                    Distance = v13.Minigame == "Snowdown" and 400 or 100, 
                    Mobs = v13.Minigame ~= "Snowdown", 
                    Destructible = v13.Minigame ~= "Snowdown", 
                    Players = v13.Minigame == "Snowdown"
                }, function(v346) --[[ Line: 1188 ]]
                    -- upvalues: v13 (ref), l_v342_0 (copy)
                    if v13.Minigame ~= "Snowdown" then
                        return true;
                    elseif typeof(v346) ~= "Instance" or not v346:IsA("Player") then
                        return false;
                    else
                        return not table.find(l_v342_0, v346);
                    end;
                end);
            elseif v340.Name == "Fireball" then
                v341 = v7(v339, {
                    Distance = 100, 
                    Mobs = true, 
                    Destructible = true
                });
            end;
            if v341 then
                local l_Position_2 = v341.PrimaryPart.Position;
                if v341._getTargetPosition then
                    l_Position_2 = v341:_getTargetPosition();
                end;
                return v341, l_Position_2;
            else
                return nil, v339;
            end;
        end;
    end;
end;
v0.Init = function(_) --[[ Line: 1219 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), v93 (copy), v26 (ref), l_Food_0 (copy), v3 (copy), v204 (copy), v215 (copy)
    v0.IssueStrings = v93;
    v0.SPECIAL_ATTACKS = v26;
    for v349, v350 in pairs(v26) do
        v350.Name = v349;
    end;
    for _, v352 in pairs(l_Food_0) do
        if v352.SpecialAttack then
            if v3 then
                v352.Apply = v204;
            else
                v352.GetTip = v215;
            end;
        end;
    end;
end;
v0:Init();
return v0;