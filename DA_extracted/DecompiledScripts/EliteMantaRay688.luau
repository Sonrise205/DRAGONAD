local v0 = {
    Attack = {
        Type = "Melee", 
        Range = 70, 
        MeleeSound = script.MantaRayAttack
    }
};
return {
    Elite = true, 
    Model = script.EliteMantaRay, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 50, 
    MoveSpeed = 60, 
    AggroDistance = 300, 
    MaxWanderDistance = 75, 
    AttackDistance = 46, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.1, 
    Drops = {
        HalloweenCandy = NumberRange.new(15, 30), 
        PossessedEgg = NumberRange.new(1, 1)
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