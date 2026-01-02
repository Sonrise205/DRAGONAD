local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "EliteBoarRock"
    }
};
return {
    Elite = true, 
    Model = script.BoarElite, 
    DisplayName = "EliteBoar", 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 4, 
    MoveSpeed = 30, 
    AggroDistance = 125, 
    AttackDistance = 200, 
    MaxWanderDistance = 40, 
    Drops = {
        Ashes = 1, 
        Bacon = NumberRange.new(5, 6), 
        BoneMeal = NumberRange.new(0, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "113939727279711", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "113939727279711", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "122467874623935", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "135289331422736", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "83172073607567", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {
        BoarDirt = function(v1, _) --[[ Line: 68 ]]
            if not v1 or not v1.MobModel then
                return;
            else
                local l_FirstChild_0 = v1.MobModel:FindFirstChild("ProjectileAttachment", true);
                if not l_FirstChild_0 then
                    return;
                else
                    for _, v5 in ipairs(script.BoarDirtEffect:GetChildren()) do
                        local v6 = v5:Clone();
                        game.Debris:AddItem(v6, 5);
                        v6.Enabled = true;
                        task.delay(1.5, function() --[[ Line: 76 ]]
                            -- upvalues: v6 (copy)
                            if not v6 or not v6.Parent then
                                return;
                            else
                                v6.Enabled = false;
                                return;
                            end;
                        end);
                        v6.Parent = l_FirstChild_0;
                    end;
                    return;
                end;
            end;
        end
    }
};