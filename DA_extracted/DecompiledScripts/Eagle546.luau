local v0 = {
    Attack = {
        Type = "Melee", 
        Range = 30, 
        MeleeSound = script.FalconAttack
    }
};
return {
    Model = script.Eagle, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 9, 
    MoveSpeed = 60, 
    AggroDistance = 125, 
    AttackDistance = 20, 
    MaxWanderDistance = 40, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.05, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(4, 8), 
        Bacon = NumberRange.new(3, 4), 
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
            ID = "80586176064373", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "80586176064373", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "98693772124284", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "134066343232498", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "98792824016336", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    AnimationEffects = {
        Screach = function(v1, _) --[[ Line: 70 ]]
            local v3 = script.ScreachSound:Clone();
            v3.Parent = v1.RootPart;
            v3.Ended:Once(function() --[[ Line: 73 ]]
                -- upvalues: v3 (copy)
                v3:Destroy();
            end);
            v3:Play();
        end
    }
};