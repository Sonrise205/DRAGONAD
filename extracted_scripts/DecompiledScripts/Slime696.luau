local v0 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "SlimeBall"
    }
};
return {
    Model = script.Slime, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 17, 
    MoveSpeed = 13, 
    AggroDistance = 250, 
    AttackDistance = 100, 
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
            ID = "94908489093820", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "94908489093820", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "90989002954352", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "110040131060889", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "104437816164006", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }
};