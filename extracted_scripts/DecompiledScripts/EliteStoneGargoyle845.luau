local v0 = {
    Attack = {
        Type = "Melee", 
        Range = 50, 
        MeleeSound = script.GargoyleAttack
    }
};
return {
    Elite = true, 
    Model = script.EliteStoneGargoyle, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 50, 
    MoveSpeed = 60, 
    AggroDistance = 300, 
    MaxWanderDistance = 75, 
    AttackDistance = 30, 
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
            ID = "112589389251598", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Run = {
            ID = "112589389251598", 
            Priority = Enum.AnimationPriority.Movement, 
            Speed = 1.5
        }, 
        Idle = {
            ID = "91567194182461", 
            Priority = Enum.AnimationPriority.Idle, 
            Speed = 1.2, 
            Idle = true, 
            FadeIn = 0.3
        }, 
        Attack = {
            ID = "111648903437081", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 1, 
            FadeOut = 0.3, 
            FadeIn = 0.2
        }, 
        Hurt = {
            ID = "122044918047458", 
            Priority = Enum.AnimationPriority.Action, 
            Speed = 0.9, 
            FadeOut = 0.3, 
            FadeIn = 0.3
        }, 
        Hurt2 = {
            ID = "17685327842", 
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