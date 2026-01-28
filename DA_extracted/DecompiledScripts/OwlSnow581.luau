local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "OwlStick"
    }
};
return {
    Model = script.OwlSnow, 
    DisplayName = "SnowOwl", 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 1, 
    MoveSpeed = 60, 
    AggroDistance = 125, 
    AttackDistance = 120, 
    MaxWanderDistance = 40, 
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
            ID = "78644393473355", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "78644393473355", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "114038549953238", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "121192003410925", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "75950714170269", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};