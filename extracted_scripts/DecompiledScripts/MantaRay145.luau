local v0 = {
    Attack = {
        Type = "Melee", 
        Range = 35, 
        MeleeSound = script.MantaRayAttack
    }
};
return {
    Model = script.MantaRay, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = NumberRange.new(19, 20), 
    MoveSpeed = 60, 
    AggroDistance = 150, 
    MaxWanderDistance = 100, 
    AttackDistance = 23, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.05, 
    PercentageDamageTo = 0.06, 
    Drops = {
        Ashes = NumberRange.new(1, 3), 
        HalloweenCandy = NumberRange.new(3, 5)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "Attack"
        }
    }, 
    Animations = {
        Walk = {
            ID = "113523915311559", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "113523915311559", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Idle = {
            ID = "110084938372437", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "135555261929805", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "83784081166228", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};