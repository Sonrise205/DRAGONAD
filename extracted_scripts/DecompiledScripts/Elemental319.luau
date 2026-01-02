local v0 = {
    Attack = {
        Type = "Projectile"
    }
};
return {
    Model = script.Elemental, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 7, 
    MoveSpeed = 60, 
    AggroDistance = 400, 
    AttackDistance = 160, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(4, 6), 
        Bacon = NumberRange.new(6, 15), 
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
            ID = "90403533800605", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "90403533800605", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Idle = {
            ID = "76737068897489", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "98169879573108", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "133658479070252", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};