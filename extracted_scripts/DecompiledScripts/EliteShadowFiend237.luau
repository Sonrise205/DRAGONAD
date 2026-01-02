local v0 = {
    Attack = {
        Type = "Projectile"
    }
};
return {
    Elite = true, 
    Model = script.DesertScarab, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 20, 
    MoveSpeed = 60, 
    AttackDistance = 46, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.1, 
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
            ID = "17685283718", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Run = {
            ID = "17685283718", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 2
        }, 
        Idle = {
            ID = "17685277787", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1.5, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "17685307923", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "17685325751", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }, 
        Death = {
            ID = {
                "17062245754", 
                "17062968575"
            }, 
            Priority = Enum.AnimationPriority.Action4, 
            Speed = 0.9, 
            FadeOut = 0.25
        }
    }
};