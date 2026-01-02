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
    Level = 17, 
    MoveSpeed = 60, 
    AggroDistance = 150, 
    MaxWanderDistance = 100, 
    AttackDistance = 23, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(5, 9), 
        Bacon = NumberRange.new(2, 5), 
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