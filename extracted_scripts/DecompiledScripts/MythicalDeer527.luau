local v0 = {
    AttackMelee = {
        Type = "Melee", 
        Range = 30, 
        MeleeSound = script.FalconAttack
    }, 
    AttackRanged = {
        Type = "Projectile", 
        Projectile = "DeerLaser"
    }
};
return {
    Model = script.MythicalDeer, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 15, 
    MoveSpeed = 35, 
    AggroDistance = 125, 
    AttackDistance = 170, 
    MaxWanderDistance = 40, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(6, 12), 
        Bacon = NumberRange.new(6, 8), 
        BoneMeal = NumberRange.new(0, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "AttackRanged"
        }, 
        Close = {
            "AttackMelee"
        }
    }, 
    Animations = {
        Walk = {
            ID = "84285684680157", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "84285684680157", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "87549889815471", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        AttackMelee = {
            ID = "84814430718360", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        AttackRanged = {
            ID = "118236407473157", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "128734094095850", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {
        DeerCharge = function(v1, _) --[[ Line: 79 ]]
            if not v1 or not v1.MobModel then
                return;
            else
                local l_FirstChild_0 = v1.MobModel:FindFirstChild("ProjectileAttachment", true);
                if not l_FirstChild_0 then
                    return;
                else
                    for _, v5 in ipairs(script.MythicalDeerChargeEffect:GetChildren()) do
                        local v6 = v5:Clone();
                        game.Debris:AddItem(v6, 5);
                        v6.Parent = l_FirstChild_0;
                        if v6.ClassName == "ParticleEmitter" then
                            v6.Enabled = true;
                            task.delay(1, function() --[[ Line: 90 ]]
                                -- upvalues: v6 (copy)
                                if not v6 or not v6.Parent then
                                    return;
                                else
                                    v6.Enabled = false;
                                    return;
                                end;
                            end);
                        else
                            v6.Ended:Once(function() --[[ Line: 95 ]]
                                -- upvalues: v6 (copy)
                                v6:Destroy();
                            end);
                            v6:Play();
                        end;
                    end;
                    return;
                end;
            end;
        end
    }
};