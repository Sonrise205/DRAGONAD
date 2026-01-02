local v0 = {
    AttackMelee = {
        Type = "Melee", 
        Range = 30, 
        MeleeSound = script.PhantomSpiderAttack
    }, 
    AttackRanged = {
        Type = "Projectile", 
        Projectile = "SpiderWebElite"
    }
};
return {
    Elite = true, 
    Model = script.ElitePhantomSpider, 
    AdornDisplayToModel = true, 
    CanFly = false, 
    Level = 50, 
    MoveSpeed = 56, 
    AttackDistance = 170, 
    AggroDistance = 210, 
    MaxWanderDistance = 85, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.1, 
    Drops = {
        HalloweenCandy = NumberRange.new(15, 30), 
        PossessedEgg = NumberRange.new(1, 1)
    }, 
    AttacksData = v0, 
    Attacks = {
        Far = {
            "AttackRanged"
        }, 
        Close = {
            "AttackMelee"
        }
    }, 
    Animations = {
        Walk = {
            ID = "89517477794697", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1, 
            ScaleWithSpeed = true
        }, 
        Run = {
            ID = "89517477794697", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5, 
            ScaleWithSpeed = true
        }, 
        Idle = {
            ID = "79198574333291", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        AttackMelee = {
            ID = "120192442613350", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        AttackRanged = {
            ID = "136977472736004", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "73861908531188", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }
    }, 
    FootstepSounds = {
        "rbxassetid://110156889053867", 
        "rbxassetid://82817457333784", 
        "rbxassetid://114743228833031", 
        "rbxassetid://78714540056203"
    }
};