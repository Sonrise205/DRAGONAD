local v0 = {
    Attack = {
        Type = "Projectile"
    }
};
return {
    Model = script.Vulture, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 13, 
    MoveSpeed = 60, 
    AttackDistance = 120, 
    Drops = {
        Ashes = 1, 
        Meat = NumberRange.new(5, 10), 
        Bacon = NumberRange.new(4, 6), 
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
            ID = "17734832299", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1
        }, 
        Run = {
            ID = "17734832299", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "17734829585", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "17734821901", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "17734824239", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};