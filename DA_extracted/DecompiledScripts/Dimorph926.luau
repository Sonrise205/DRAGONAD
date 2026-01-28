local v0 = {
    Attack = {
        Type = "Melee", 
        Range = 20, 
        MeleeSound = script.DimorphAttack, 
        Cooldown = 1.5
    }
};
return {
    Model = script.Dimorph, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 19, 
    MoveSpeed = 60, 
    AggroDistance = 125, 
    AttackDistance = 20, 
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
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "139515331080033", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "139515331080033", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "139320364890575", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "94730749680743", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "92782382463626", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {
        Screach = function(v1, _) --[[ Line: 69 ]]
            local v3 = script.ScreachSound:Clone();
            v3.Parent = v1.RootPart;
            v3.Ended:Once(function() --[[ Line: 72 ]]
                -- upvalues: v3 (copy)
                v3:Destroy();
            end);
            v3:Play();
        end
    }
};