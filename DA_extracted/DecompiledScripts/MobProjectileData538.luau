local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("MathUtils");
local l_MobProjectileData_0 = l_ReplicatedStorage_0.Assets.MobProjectileData;
local v5 = {};
local function _(v6, v7) --[[ Line: 11 ]] --[[ Name: scale ]]
    local l_Parent_0 = v6.Parent;
    local l_Model_0 = Instance.new("Model");
    v6.Parent = l_Model_0;
    l_Model_0:ScaleTo(v7);
    v6.Parent = l_Parent_0;
    l_Model_0:Destroy();
end;
v5.OwlStick = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v11, _) --[[ Line: 28 ]] --[[ Name: GetSpawnCFrame ]]
        local v13 = v11.RootPart:FindFirstChild("ProjectileAttachment", true) or v11.MobModel and v11.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v13 then
            return v13.WorldCFrame;
        else
            return v11.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v14, v15) --[[ Line: 37 ]] --[[ Name: OnTick ]]
        if not v14.ModelRotationOffset then
            v14.ModelRotationOffset = CFrame.new();
        end;
        v14.ModelRotationOffset = v14.ModelRotationOffset * CFrame.Angles(2.0943951023931953 * v15, 1.0471975511965976 * v15, 4.363323129985824 * v15);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.OwlStickImpact, 
        Size = 0
    }
};
v5.BoarRock = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v16, _) --[[ Line: 58 ]] --[[ Name: GetSpawnCFrame ]]
        local v18 = v16.RootPart:FindFirstChild("ProjectileAttachment", true) or v16.MobModel and v16.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v18 then
            return v18.WorldCFrame;
        else
            return v16.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.RockImpact, 
        Size = 0
    }
};
v5.EliteBoarRock = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v19, _) --[[ Line: 81 ]] --[[ Name: GetSpawnCFrame ]]
        local v21 = v19.RootPart:FindFirstChild("ProjectileAttachment", true) or v19.MobModel and v19.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v21 then
            return v21.WorldCFrame;
        else
            return v19.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.RockImpact, 
        Size = 0
    }
};
v5.ScarabSpit = {
    Lifetime = 3, 
    Speed = 80, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v22, _) --[[ Line: 104 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_0 = v22.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_0 then
            return l_FirstChild_0.WorldCFrame;
        else
            return v22.RootPart.CFrame * CFrame.new(0, 10, -7);
        end;
    end
};
v5.VultureRock = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v25, _) --[[ Line: 121 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_1 = v25.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_1 then
            return l_FirstChild_1.WorldCFrame;
        else
            return v25.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.RockImpact, 
        Size = 0
    }
};
v5.ScorpionStinger = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v28, _, _, v31) --[[ Line: 143 ]] --[[ Name: GetSpawnCFrame ]]
        local v32 = "ProjectileAttachment" .. (v31[2] or "");
        local l_FirstChild_2 = v28.MobModel:FindFirstChild(v32, true);
        if l_FirstChild_2 then
            return l_FirstChild_2.WorldCFrame;
        else
            return v28.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.ScorpionStingerAoE, 
        Size = 15
    }
};
v5.VultureRockGalaxy = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v34, _) --[[ Line: 167 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_3 = v34.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_3 then
            return l_FirstChild_3.WorldCFrame;
        else
            return v34.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end
};
v5.SalamanderSpit = {
    Lifetime = 3, 
    Speed = 80, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v37, _) --[[ Line: 184 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_4 = v37.MobModel:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_4 then
            return l_FirstChild_4.WorldCFrame;
        else
            return v37.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end
};
v5.VolcanoElementalProjectile = {
    Lifetime = 3, 
    Speed = 300, 
    AimAt = "Target", 
    Gravity = 35, 
    SpawnSound = "rbxassetid://608600954", 
    HitSound = "rbxassetid://4975721137", 
    GetSpawnCFrame = function(v40, _, v42) --[[ Line: 201 ]] --[[ Name: GetSpawnCFrame ]]
        -- upvalues: l_Sonar_0 (copy), v5 (copy)
        v42 = (v42 or Vector3.new(0, 0, 0, 0)) + Vector3.new(0, 50, 0, 0);
        local v43 = nil;
        local l_FirstChild_5 = v40.MobModel:FindFirstChild("ProjectileAttachment", true);
        v43 = if l_FirstChild_5 then l_FirstChild_5.WorldPosition else (v40.RootPart.CFrame * CFrame.new(0, 10, -20)).Position;
        local v45 = l_Sonar_0("Trajectory");
        local v46 = CFrame.lookAt(v43, v42).LookVector.Unit * v5.VolcanoElementalProjectile.Speed;
        local _, _, _, v50 = v45.model(Vector3.new(0, v5.VolcanoElementalProjectile.Gravity, 0), v46, v43, 0);
        return v50;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.VolcanoElementalProjectileHit, 
        Size = 15
    }
};
v5.FireworkBall = {
    Lifetime = 3, 
    Speed = 120, 
    AimAt = "Target", 
    Gravity = 35, 
    SpawnSound = "rbxassetid://551051176", 
    HitSound = "rbxassetid://4975721137", 
    GetSpawnCFrame = function(v51, _, v53) --[[ Line: 238 ]] --[[ Name: GetSpawnCFrame ]]
        -- upvalues: l_Sonar_0 (copy), v5 (copy)
        v53 = (v53 or Vector3.new(0, 0, 0, 0)) + Vector3.new(0, 50, 0, 0);
        local v54 = nil;
        local l_FirstChild_6 = v51.MobModel:FindFirstChild("ProjectileAttachment", true);
        v54 = if l_FirstChild_6 then l_FirstChild_6.WorldPosition else (v51.RootPart.CFrame * CFrame.new(0, 10, -20)).Position;
        local v56 = l_Sonar_0("Trajectory");
        local v57 = CFrame.lookAt(v54, v53).LookVector.Unit * v5.FireworkBall.Speed;
        local _, _, _, v61 = v56.model(Vector3.new(0, v5.FireworkBall.Gravity, 0), v57, v54, 0);
        return v61;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.VolcanoElementalProjectileHit, 
        Size = 15
    }
};
v5.GhostElementalProjectile = {
    Lifetime = 3, 
    Speed = 75, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://608600954", 
    HitSound = "rbxassetid://4975721137", 
    GetSpawnCFrame = function(v62, _) --[[ Line: 273 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_7 = v62.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_7 then
            return l_FirstChild_7.WorldCFrame;
        else
            return v62.RootPart.CFrame * CFrame.new(0, 10, -7);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.GhostElementalProjectileHit, 
        Size = 15
    }
};
v5.KiriGhostElementalProjectile = {
    Lifetime = 3, 
    Speed = 75, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://608600954", 
    HitSound = "rbxassetid://4975721137", 
    GetSpawnCFrame = function(v65, _) --[[ Line: 294 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_8 = v65.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_8 then
            return l_FirstChild_8.WorldCFrame;
        else
            return v65.RootPart.CFrame * CFrame.new(0, 10, -7);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.KiriGhostElementalProjectileHit, 
        Size = 15
    }
};
v5.EliteGhostElementalProjectile = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://608600954", 
    HitSound = "rbxassetid://4975721137", 
    GetSpawnCFrame = function(v68, _) --[[ Line: 315 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_9 = v68.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_9 then
            return l_FirstChild_9.WorldCFrame;
        else
            return v68.RootPart.CFrame * CFrame.new(0, 10, -7);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.EliteGhostElementalProjectileHit, 
        Size = 20
    }
};
v5.SonicScreach = {
    Lifetime = 1.5, 
    Speed = 50, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://9113990570", 
    SpawnSoundPlaybackSpeed = {
        Min = 1.65, 
        Max = 2
    }, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v71, _) --[[ Line: 337 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_10 = v71.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_10 then
            return l_FirstChild_10.WorldCFrame;
        else
            return v71.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v74, v75) --[[ Line: 345 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v74.ModelRotationOffset then
            v74.ScaleModel = Instance.new("Model");
            v74.ScaleModel.Parent = v74.Model.Parent;
            v74.Model.Parent = v74.ScaleModel;
            v74.Maid:GiveTask(v74.ScaleModel);
            v74.ModelRotationOffset = CFrame.new();
            v74.Scale = 1;
            v74.OriginalVelocity = v74.Velocity;
            v74.OriginalTransparencyMain = v74.Model.Transparency;
            v74.OriginalTransparencyWaves = v74.Model.Waves.Transparency;
            v74.OriginalTrailLifetime = v74.Model.Trail.Lifetime;
            v74.OriginalTrailAttachment0 = v74.Model.Trail.Attachment0.Position;
            v74.OriginalTrailAttachment1 = v74.Model.Trail.Attachment1.Position;
        end;
        v74.ModelRotationOffset = v74.ModelRotationOffset * CFrame.Angles(0, 0, 4.363323129985824 * v75);
        v74.Scale = math.min(v74.Scale + 2 * v75, 3);
        v74.ScaleModel:ScaleTo(v74.Scale);
        local v76 = math.clamp((os.clock() - v74.StartTime) / v74.Data.Lifetime, 0, 1);
        v74.Velocity = v74.OriginalVelocity * (1 - math.clamp(v76, 0.1, 0.9));
        v74.Model.Transparency = v3.lerp(v74.OriginalTransparencyMain, 1, v76);
        v74.Model.Waves.Transparency = v3.lerp(v74.OriginalTransparencyWaves, 1, v76);
        v74.Model.Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(0.5, v76))), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v74.Model.Trail.Lifetime = v3.lerp(v74.OriginalTrailLifetime, 0, v76);
        v74.Model.Trail.Attachment0.Position = v74.OriginalTrailAttachment0:Lerp(Vector3.new(0, 0, 0, 0), v76);
        v74.Model.Trail.Attachment1.Position = v74.OriginalTrailAttachment1:Lerp(Vector3.new(0, 0, 0, 0), v76);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.SonicScreachProjectileHit, 
        Size = 15
    }
};
v5.CrocodileAttack = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v77, _) --[[ Line: 396 ]] --[[ Name: GetSpawnCFrame ]]
        local v79 = v77.RootPart:FindFirstChild("ProjectileAttachment", true) or v77.MobModel and v77.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v79 then
            return v79.WorldCFrame;
        else
            return v77.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v80, _) --[[ Line: 405 ]] --[[ Name: OnTick ]]
        -- upvalues: l_TweenService_0 (copy)
        if not v80.MobAnimator then
            return;
        else
            if not v80.ProjectileAttachment then
                v80.ProjectileAttachment = v80.MobAnimator.RootPart:FindFirstChild("ProjectileAttachment", true) or v80.MobAnimator.MobModel:FindFirstChild("ProjectileAttachment", true);
                v80.SpawnCFrame = v80.ProjectileAttachment.WorldCFrame;
                v80.Maid:GiveTask(function() --[[ Line: 415 ]]
                    -- upvalues: l_TweenService_0 (ref), v80 (copy)
                    local v82 = l_TweenService_0:Create(v80.Model.MouthAttachment, TweenInfo.new(0.15), {
                        Position = Vector3.new(0, 0, 0, 0)
                    });
                    v82.Completed:Once(function() --[[ Line: 417 ]]
                        -- upvalues: v80 (ref)
                        for _, v84 in {
                            v80.Model.BeamPrimary, 
                            v80.Model.BeamSecondary
                        } do
                            v84.Enabled = false;
                        end;
                    end);
                    v82:Play();
                end);
            end;
            if not v80.ProjectileAttachment then
                return;
            elseif (v80.Model.Position - v80.SpawnCFrame.Position).Magnitude < 25 then
                v80.Model.MouthAttachment.WorldCFrame = v80.SpawnCFrame;
                return;
            else
                if not v80.MadeBeamsSmaller then
                    v80.MadeBeamsSmaller = true;
                    for _, v86 in {
                        v80.Model.BeamPrimary, 
                        v80.Model.BeamSecondary
                    } do
                        l_TweenService_0:Create(v86, TweenInfo.new(0.15), {
                            Width0 = 0
                        }):Play();
                    end;
                end;
                v80.Model.MouthAttachment.WorldCFrame = CFrame.lookAt(v80.Model.Attachment.WorldPosition, v80.SpawnCFrame.Position) * CFrame.new(0, 0, -25);
                return;
            end;
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.CrocodileAttackAoE, 
        Size = 0
    }
};
v5.MonkeyBanana = {
    Lifetime = 3, 
    Speed = 75, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v87, _) --[[ Line: 466 ]] --[[ Name: GetSpawnCFrame ]]
        local v89 = v87.RootPart:FindFirstChild("ProjectileAttachment", true) or v87.MobModel and v87.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v89 then
            return v89.WorldCFrame;
        else
            return v87.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v90, v91) --[[ Line: 475 ]] --[[ Name: OnTick ]]
        if not v90.ModelRotationOffset then
            v90.ModelRotationOffset = CFrame.new();
        end;
        v90.ModelRotationOffset = v90.ModelRotationOffset * CFrame.Angles(-11.170107212763709 * v91, 0, 0);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.MonkeyBananaImpact, 
        Size = 0
    }
};
v5.LionfishSpike = {
    Lifetime = 3, 
    Speed = 50, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://9114454668", 
    HitSound = "rbxassetid://9118598470", 
    SpawnAmount = 3, 
    DamageMultiplier = 0.25, 
    Ailment = {
        Name = "Poison", 
        Duration = 2
    }, 
    GetSpawnCFrame = function(v92, v93) --[[ Line: 502 ]] --[[ Name: GetSpawnCFrame ]]
        local v94 = v92.RootPart:FindFirstChild("ProjectileAttachment", true) or v92.MobModel and v92.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v94 then
            local l_WorldCFrame_0 = v94.WorldCFrame;
            local v96 = v93 * 3.141592653589793 * 2 + 2.0943951023931953;
            return l_WorldCFrame_0 * CFrame.new(math.cos(v96) * 10, 0, math.sin(v96) * 10);
        else
            return v92.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v97, v98) --[[ Line: 515 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v97.ModelRotationOffset then
            v97.ScaleModel = Instance.new("Model");
            v97.ScaleModel.Parent = v97.Model.Parent;
            v97.Model.Parent = v97.ScaleModel;
            v97.Maid:GiveTask(v97.ScaleModel);
            v97.ModelRotationOffset = CFrame.new();
            v97.Scale = 1;
            v97.OriginalVelocity = v97.Velocity;
            v97.OriginalTransparencyMain = v97.Model.Transparency;
            v97.OriginalTrailLifetime = v97.Model.Trail.Lifetime;
        end;
        v97.ModelRotationOffset = v97.ModelRotationOffset * CFrame.Angles(0, 0, 6.283185307179586 * v98);
        v97.Scale = math.max(v97.Scale - 0.5 / v97.Data.Lifetime * v98, 0.5);
        v97.ScaleModel:ScaleTo(v97.Scale);
        local v99 = math.clamp((os.clock() - v97.StartTime) / v97.Data.Lifetime, 0, 1);
        v97.Velocity = v97.OriginalVelocity * (1 - math.clamp(v99, 0.1, 0.5));
        v97.Model.Transparency = v3.lerp(v97.OriginalTransparencyMain, 1, v99);
        v97.Model.Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(0.5, v99))), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v97.Model.Trail.Lifetime = v3.lerp(v97.OriginalTrailLifetime, 0, v99);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.LionfishSpikeImpact, 
        Size = 0
    }
};
v5.CrabRock = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v100, _) --[[ Line: 560 ]] --[[ Name: GetSpawnCFrame ]]
        local v102 = v100.RootPart:FindFirstChild("ProjectileAttachment", true) or v100.MobModel and v100.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v102 then
            return v102.WorldCFrame;
        else
            return v100.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.CrabRockImpact, 
        Size = 0
    }
};
v5.SlimeBall = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    Ailment = {
        Name = "Poison", 
        Duration = 4
    }, 
    GetSpawnCFrame = function(v103, _) --[[ Line: 587 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_11 = v103.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_11 then
            return l_FirstChild_11.WorldCFrame;
        else
            return v103.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end, 
    OnTick = function(v106, _) --[[ Line: 595 ]] --[[ Name: OnTick ]]
        -- upvalues: l_TweenService_0 (copy)
        if not v106.MobAnimator then
            return;
        else
            if not v106.ProjectileAttachment then
                v106.ProjectileAttachment = v106.MobAnimator.RootPart:FindFirstChild("ProjectileAttachment", true) or v106.MobAnimator.MobModel:FindFirstChild("ProjectileAttachment", true);
                v106.SpawnCFrame = v106.ProjectileAttachment.WorldCFrame;
                v106.Maid:GiveTask(function() --[[ Line: 605 ]]
                    -- upvalues: l_TweenService_0 (ref), v106 (copy)
                    local v108 = l_TweenService_0:Create(v106.Model.MouthAttachment, TweenInfo.new(0.15), {
                        Position = Vector3.new(0, 0, 0, 0)
                    });
                    v108.Completed:Once(function() --[[ Line: 607 ]]
                        -- upvalues: v106 (ref)
                        for _, v110 in {
                            v106.Model.BeamPrimary, 
                            v106.Model.BeamSecondary
                        } do
                            v110.Enabled = false;
                        end;
                    end);
                    v108:Play();
                end);
            end;
            if not v106.ProjectileAttachment then
                return;
            elseif (v106.Model.Position - v106.SpawnCFrame.Position).Magnitude < 25 then
                v106.Model.MouthAttachment.WorldCFrame = v106.SpawnCFrame;
                return;
            else
                if not v106.MadeBeamsSmaller then
                    v106.MadeBeamsSmaller = true;
                    for _, v112 in {
                        v106.Model.BeamPrimary, 
                        v106.Model.BeamSecondary
                    } do
                        l_TweenService_0:Create(v112, TweenInfo.new(0.15), {
                            Width0 = 0
                        }):Play();
                    end;
                end;
                v106.Model.MouthAttachment.WorldCFrame = CFrame.lookAt(v106.Model.Attachment.WorldPosition, v106.SpawnCFrame.Position) * CFrame.new(0, 0, -25);
                return;
            end;
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.SlimeBallAoE, 
        Size = 0
    }
};
v5.PteroBone = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v113, _) --[[ Line: 656 ]] --[[ Name: GetSpawnCFrame ]]
        local v115 = v113.RootPart:FindFirstChild("ProjectileAttachment", true) or v113.MobModel and v113.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v115 then
            return v115.WorldCFrame;
        else
            return v113.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v116, v117) --[[ Line: 665 ]] --[[ Name: OnTick ]]
        if not v116.ModelRotationOffset then
            v116.ModelRotationOffset = CFrame.new();
        end;
        v116.ModelRotationOffset = v116.ModelRotationOffset * CFrame.Angles(2.0943951023931953 * v117, 1.0471975511965976 * v117, 4.363323129985824 * v117);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.PteroBoneImpact, 
        Size = 0
    }
};
v5.HydraSpit = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    Inaccuracy = 10, 
    Model = l_MobProjectileData_0:FindFirstChild("ScorpionStinger"), 
    DamageMultiplier = 0.25, 
    Ailment = {
        Name = "Poison", 
        Duration = 2
    }, 
    GetSpawnCFrame = function(v118, _, _, v121) --[[ Line: 693 ]] --[[ Name: GetSpawnCFrame ]]
        local v122 = "ProjectileAttachment" .. (v121[2] or "");
        local l_FirstChild_12 = v118.MobModel:FindFirstChild(v122, true);
        if l_FirstChild_12 then
            return l_FirstChild_12.WorldCFrame;
        else
            return v118.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.ScorpionStingerAoE, 
        Size = 0
    }
};
v5.DeerLaser = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v124, _) --[[ Line: 717 ]] --[[ Name: GetSpawnCFrame ]]
        local v126 = v124.RootPart:FindFirstChild("ProjectileAttachment", true) or v124.MobModel and v124.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v126 then
            return v126.WorldCFrame;
        else
            return v124.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.RockImpact, 
        Size = 0
    }
};
v5.MimicCoin = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    SpawnAmount = 3, 
    DamageMultiplier = 0.33, 
    Gravity = 40, 
    GetGravityOffset = function(_, v128) --[[ Line: 743 ]] --[[ Name: GetGravityOffset ]]
        if v128 < 100 then

        end;
        return 0.15 * v128;
    end, 
    GetSpawnCFrame = function(v129, v130) --[[ Line: 751 ]] --[[ Name: GetSpawnCFrame ]]
        local v131 = v129.RootPart:FindFirstChild("ProjectileAttachment", true) or v129.MobModel and v129.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v131 then
            local l_WorldCFrame_1 = v131.WorldCFrame;
            local v133 = v130 * 3.141592653589793 * 2 + 2.0943951023931953;
            return l_WorldCFrame_1 * CFrame.new(math.cos(v133) * 10, 0, math.sin(v133) * 10);
        else
            return v129.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v134, v135) --[[ Line: 764 ]] --[[ Name: OnTick ]]
        if not v134.ModelRotationOffset then
            v134.ModelRotationOffset = CFrame.new();
        end;
        v134.ModelRotationOffset = v134.ModelRotationOffset * CFrame.Angles(4.1887902047863905 * v135, 5.235987755982989 * v135, 4.363323129985824 * v135);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.RockImpact, 
        Size = 0
    }
};
v5.Fireball = {
    Lifetime = 3, 
    Speed = 80, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v136, _, _, v139) --[[ Line: 785 ]] --[[ Name: GetSpawnCFrame ]]
        local v140 = "ProjectileAttachment" .. (v139[2] or "");
        local l_FirstChild_13 = v136.MobModel:FindFirstChild(v140, true);
        if l_FirstChild_13 then
            return l_FirstChild_13.WorldCFrame;
        else
            return v136.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end
};
local v142 = l_MobProjectileData_0.Fireball:Clone();
local l_Parent_1 = v142.Parent;
local l_Model_1 = Instance.new("Model");
v142.Parent = l_Model_1;
l_Model_1:ScaleTo(3);
v142.Parent = l_Parent_1;
l_Model_1:Destroy();
v5.EliteFireball = {
    Lifetime = 3, 
    Speed = 100, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    Model = v142, 
    GetSpawnCFrame = function(v145, _, _, v148) --[[ Line: 809 ]] --[[ Name: GetSpawnCFrame ]]
        local v149 = "ProjectileAttachment" .. (v148[2] or "");
        local l_FirstChild_14 = v145.MobModel:FindFirstChild(v149, true);
        if l_FirstChild_14 then
            return l_FirstChild_14.WorldCFrame;
        else
            return v145.RootPart.CFrame * CFrame.new(0, 10, -20);
        end;
    end
};
v5.KitsuneFire = {
    Lifetime = 5, 
    Speed = 80, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v151, _) --[[ Line: 828 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_15 = v151.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_15 then
            return l_FirstChild_15.WorldCFrame;
        else
            return v151.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v154, v155) --[[ Line: 836 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v154.ModelRotationOffset then
            v154.ScaleModel = Instance.new("Model");
            v154.ScaleModel.Parent = v154.Model.Parent;
            v154.Model.Parent = v154.ScaleModel;
            v154.Maid:GiveTask(v154.ScaleModel);
            v154.ModelRotationOffset = CFrame.new();
            v154.Scale = 1;
            v154.OriginalVelocity = v154.Velocity;
            v154.OriginalTransparencyWaves = v154.Model.ExplosionRing.Transparency;
        end;
        v154.ModelRotationOffset = v154.ModelRotationOffset * CFrame.Angles(0, 0, 4.363323129985824 * v155);
        v154.Scale = math.min(v154.Scale + 2 * v155, 3);
        v154.ScaleModel:ScaleTo(v154.Scale);
        local v156 = math.clamp((os.clock() - v154.StartTime) / v154.Data.Lifetime, 0, 1);
        v154.Velocity = v154.OriginalVelocity * (1 - math.clamp(v156, 0.1, 0.9));
        v154.Model.ExplosionRing.Transparency = v3.lerp(v154.OriginalTransparencyWaves, 1, v156);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.KitsuneFireProjectileHit, 
        Size = 0
    }
};
v5.ShadowBarrage = {
    Lifetime = 1.5, 
    Speed = 400, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193"
};
v5.BlackHoleFragment = {
    Lifetime = 3, 
    Speed = 285, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://9114454668", 
    HitSound = "rbxassetid://9118612665", 
    GetSpawnCFrame = function(v157, v158) --[[ Line: 884 ]] --[[ Name: GetSpawnCFrame ]]
        local v159 = v157.RootPart:FindFirstChild("ProjectileAttachment", true) or v157.MobModel and v157.MobModel:FindFirstChild("ProjectileAttachment", true);
        if v159 then
            local l_WorldCFrame_2 = v159.WorldCFrame;
            local v161 = v158 * 3.141592653589793 * 2 + 2.0943951023931953;
            return l_WorldCFrame_2 * CFrame.new(math.cos(v161) * 10, 0, math.sin(v161) * 10);
        else
            return v157.RootPart.CFrame * CFrame.new(-7.25, 0, -8.5);
        end;
    end, 
    OnTick = function(v162, v163) --[[ Line: 897 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v162.ModelRotationOffset then
            v162.ScaleModel = Instance.new("Model");
            v162.ScaleModel.Parent = v162.Model.Parent;
            v162.Model.Parent = v162.ScaleModel;
            v162.Maid:GiveTask(v162.ScaleModel);
            v162.ModelRotationOffset = CFrame.new();
            v162.Scale = 1;
            v162.OriginalVelocity = v162.Velocity;
            v162.OriginalTransparencyMain = v162.Model.Transparency;
            v162.OriginalTrailLifetime = v162.Model.Trail.Lifetime;
        end;
        v162.ModelRotationOffset = v162.ModelRotationOffset * CFrame.Angles(0, 0, 6.283185307179586 * v163);
        v162.Scale = math.max(v162.Scale - 0.5 / v162.Data.Lifetime * v163, 0.5);
        v162.ScaleModel:ScaleTo(v162.Scale);
        local v164 = math.clamp((os.clock() - v162.StartTime) / v162.Data.Lifetime, 0, 1);
        v162.Velocity = v162.OriginalVelocity * (1 - math.clamp(v164, 0.1, 0.5));
        v162.Model.Transparency = v3.lerp(v162.OriginalTransparencyMain, 1, v164);
        v162.Model.Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(0.5, v164))), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v162.Model.Trail.Lifetime = v3.lerp(v162.OriginalTrailLifetime, 0, v164);
    end, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.BlackHoleFragmentImpact, 
        Size = 0
    }, 
    SpawnSoundProperties = {
        RollOffMaxDistance = 1000, 
        RollOffMinDistance = 100, 
        Volume = 3
    }, 
    HitSoundProperties = {
        RollOffMaxDistance = 800, 
        RollOffMinDistance = 30, 
        Volume = 1
    }
};
v5.ThunderfangLaser = {
    Lifetime = 5, 
    Speed = 1000, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://7278163473", 
    SpawnSoundStartTimePosition = 0.65, 
    HitSound = "rbxassetid://8595977193"
};
v5.CupidArrow = {
    Lifetime = 2, 
    Speed = 120, 
    AimAt = "Target", 
    Gravity = 40, 
    SpawnSound = "rbxassetid://173979241", 
    HitSound = "rbxassetid://9125639449", 
    HitMobs = true, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.CupidArrowProjectileHit, 
        Size = 0
    }
};
v5.DragonFireball = {
    Lifetime = 10, 
    Speed = 300, 
    AimAt = nil, 
    Gravity = 0, 
    SpawnSound = "rbxassetid://131905121513018", 
    HitSound = "rbxassetid://4975721137", 
    HitMobs = true, 
    SpawnSoundProperties = {
        Volume = 3
    }, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.DragonFireballHit, 
        Size = 0
    }
};
v5.DragonSnowball = {
    Lifetime = 10, 
    Speed = 300, 
    AimAt = nil, 
    Gravity = 0, 
    SpawnSound = "rbxassetid://9114374439", 
    HitSound = "rbxassetid://9119310368", 
    HitMobs = true, 
    SpawnSoundProperties = {
        Volume = 3
    }, 
    ImpactAoE = {
        Model = l_MobProjectileData_0.DragonSnowballHit, 
        Size = 0
    }
};
v5.SpiderWeb = {
    Lifetime = 3, 
    Speed = 110, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://9113990570", 
    SpawnSoundPlaybackSpeed = {
        Min = 1.65, 
        Max = 2
    }, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v165, _) --[[ Line: 1016 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_16 = v165.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_16 then
            return l_FirstChild_16.WorldCFrame;
        else
            return v165.RootPart.CFrame;
        end;
    end, 
    OnTick = function(v168, v169) --[[ Line: 1024 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v168.ModelRotationOffset then
            v168.ScaleModel = Instance.new("Model");
            v168.ScaleModel.Parent = v168.Model.Parent;
            v168.Model.Parent = v168.ScaleModel;
            v168.Maid:GiveTask(v168.ScaleModel);
            v168.ModelRotationOffset = CFrame.new() * CFrame.Angles(1.5707963267948966, 0, 0);
            v168.Scale = 0.7;
            v168.OriginalVelocity = v168.Velocity;
            v168.OriginalTransparencyMain = v168.Model.WebModel.Transparency;
            v168.OriginalTrailLifetime = v168.Model.WebModel.Trail.Lifetime;
            v168.OriginalTrailAttachment0 = v168.Model.WebModel.Trail.Attachment0.Position;
            v168.OriginalTrailAttachment1 = v168.Model.WebModel.Trail.Attachment1.Position;
        end;
        v168.ModelRotationOffset = v168.ModelRotationOffset * CFrame.Angles(0, 6.283185307179586 * v169, 0);
        v168.Scale = math.min(v168.Scale + 2 * v169, 3);
        v168.ScaleModel:ScaleTo(v168.Scale);
        local v170 = math.clamp((os.clock() - v168.StartTime) / v168.Data.Lifetime, 0, 1);
        v168.Velocity = v168.OriginalVelocity * (1 - math.clamp(v170, 0.1, 0.9));
        v168.Model.WebModel.Transparency = v3.lerp(v168.OriginalTransparencyMain, 1, v170);
        v168.Model.WebModel.Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(0.5, v170))), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v168.Model.WebModel.Trail.Lifetime = v3.lerp(v168.OriginalTrailLifetime, 0, v170);
        v168.Model.WebModel.Trail.Attachment0.Position = v168.OriginalTrailAttachment0:Lerp(Vector3.new(0, 0, 0, 0), v170);
        v168.Model.WebModel.Trail.Attachment1.Position = v168.OriginalTrailAttachment1:Lerp(Vector3.new(0, 0, 0, 0), v170);
    end
};
v5.SpiderWebElite = {
    Lifetime = 3.5, 
    Speed = 150, 
    AimAt = "Target", 
    SpawnSound = "rbxassetid://9113990570", 
    SpawnSoundPlaybackSpeed = {
        Min = 1.65, 
        Max = 2
    }, 
    HitSound = "rbxassetid://8595977193", 
    GetSpawnCFrame = function(v171, _) --[[ Line: 1073 ]] --[[ Name: GetSpawnCFrame ]]
        local l_FirstChild_17 = v171.RootPart:FindFirstChild("ProjectileAttachment", true);
        if l_FirstChild_17 then
            return l_FirstChild_17.WorldCFrame;
        else
            return v171.RootPart.CFrame;
        end;
    end, 
    OnTick = function(v174, v175) --[[ Line: 1081 ]] --[[ Name: OnTick ]]
        -- upvalues: v3 (copy)
        if not v174.ModelRotationOffset then
            v174.ScaleModel = Instance.new("Model");
            v174.ScaleModel.Parent = v174.Model.Parent;
            v174.Model.Parent = v174.ScaleModel;
            v174.Maid:GiveTask(v174.ScaleModel);
            v174.ModelRotationOffset = CFrame.new() * CFrame.Angles(1.5707963267948966, 0, 0);
            v174.Scale = 1;
            v174.OriginalVelocity = v174.Velocity;
            v174.OriginalTransparencyMain = v174.Model.WebModel.Transparency;
            v174.OriginalTrailLifetime = v174.Model.WebModel.Trail.Lifetime;
            v174.OriginalTrailAttachment0 = v174.Model.WebModel.Trail.Attachment0.Position;
            v174.OriginalTrailAttachment1 = v174.Model.WebModel.Trail.Attachment1.Position;
        end;
        v174.ModelRotationOffset = v174.ModelRotationOffset * CFrame.Angles(0, 6.283185307179586 * v175, 0);
        v174.Scale = math.min(v174.Scale + 2 * v175, 3);
        v174.ScaleModel:ScaleTo(v174.Scale);
        local v176 = math.clamp((os.clock() - v174.StartTime) / v174.Data.Lifetime, 0, 1);
        v174.Velocity = v174.OriginalVelocity * (1 - math.clamp(v176, 0.1, 0.9));
        v174.Model.WebModel.Transparency = v3.lerp(v174.OriginalTransparencyMain, 1, v176);
        v174.Model.WebModel.Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, (math.min(0.5, v176))), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v174.Model.WebModel.Trail.Lifetime = v3.lerp(v174.OriginalTrailLifetime, 0, v176);
        v174.Model.WebModel.Trail.Attachment0.Position = v174.OriginalTrailAttachment0:Lerp(Vector3.new(0, 0, 0, 0), v176);
        v174.Model.WebModel.Trail.Attachment1.Position = v174.OriginalTrailAttachment1:Lerp(Vector3.new(0, 0, 0, 0), v176);
    end
};
for v177, v178 in l_MobProjectileData_0.FishCannon.Fish:GetChildren() do
    v178.Name = v177;
    v5["FC" .. v178.Name] = {
        Model = v178, 
        Lifetime = 2, 
        Speed = 60, 
        AimAt = "Target", 
        Gravity = 10, 
        SpawnSound = "rbxassetid://9119478389", 
        HitSound = "rbxassetid://9125701959", 
        HitMobs = false, 
        ImpactAoE = {
            Model = l_MobProjectileData_0.FishCannon.FishCannonProjectileHit, 
            Size = 0
        }, 
        OnTick = function(v179, v180) --[[ Line: 1139 ]] --[[ Name: OnTick ]]
            if not v179.ModelRotationOffset then
                v179.ModelRotationOffset = CFrame.new();
            end;
            v179.ModelRotationOffset = v179.ModelRotationOffset * CFrame.Angles(0, 0, -11.170107212763709 * v180);
        end
    };
end;
for v181, v182 in l_MobProjectileData_0.ShinrinBossBambooSpikes.Spikes:GetChildren() do
    v182.Name = v181;
    v5["BambooSpike" .. v182.Name] = {
        Model = v182, 
        Lifetime = 8, 
        Speed = 300, 
        AimAt = "Target", 
        SpawnSound = "rbxassetid://7278163473", 
        SpawnSoundStartTimePosition = 0.65, 
        HitSound = "rbxassetid://8595977193", 
        ImpactAoE = {
            Model = l_MobProjectileData_0.ShinrinBossBambooSpikes.BambooSpikeHit, 
            Size = 0
        }, 
        SpawnSoundProperties = {
            RollOffMaxDistance = 600, 
            RollOffMinDistance = 30, 
            Volume = 3
        }, 
        HitSoundProperties = {
            RollOffMaxDistance = 800, 
            RollOffMinDistance = 30, 
            Volume = 1
        }
    };
end;
for v183, v184 in pairs(v5) do
    v184.Model = v184.Model or l_MobProjectileData_0:FindFirstChild(v183);
end;
return v5;