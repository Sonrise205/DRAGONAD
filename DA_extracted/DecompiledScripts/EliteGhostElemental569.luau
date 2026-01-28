local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Constants");
local v12 = {
    Attack = {
        Type = "Projectile", 
        Projectile = "GhostElementalProjectile", 
        GetTargets = function(v2, v3) --[[ Line: 9 ]] --[[ Name: GetTargets ]]
            -- upvalues: v1 (copy)
            local v4 = {
                v3
            };
            for v5, v6 in pairs(v1.Dragons) do
                if v6.DragonModel ~= v3 and (v5.Position - v2.PrimaryPart.Position).Magnitude <= v2.Data.AttackDistance and not v6.IsYoung and (not v6.DeadValue or not v6.DeadValue.Value) then
                    table.insert(v4, v6.DragonModel);
                end;
            end;
            return v4;
        end
    }, 
    AttackElite = {
        Type = "Projectile", 
        Projectile = "EliteGhostElementalProjectile", 
        GetTargets = function(v7, v8) --[[ Line: 26 ]] --[[ Name: GetTargets ]]
            -- upvalues: v1 (copy)
            local v9 = {
                v8
            };
            for v10, v11 in pairs(v1.Dragons) do
                if v11.DragonModel ~= v8 and (v10.Position - v7.PrimaryPart.Position).Magnitude <= v7.Data.AttackDistance and not v11.IsYoung and (not v11.DeadValue or not v11.DeadValue.Value) then
                    table.insert(v9, v11.DragonModel);
                end;
            end;
            return v9;
        end
    }
};
return {
    Elite = true, 
    Model = script.EliteGhostElemental, 
    AdornDisplayToModel = true, 
    CanFly = true, 
    Level = 50, 
    MoveSpeed = 40, 
    AggroDistance = 300, 
    MaxWanderDistance = 75, 
    AttackDistance = 160, 
    IgnoreLevelMultiplier = 0.5, 
    PercentageDamage = 0.1, 
    Drops = {
        HalloweenCandy = NumberRange.new(15, 30), 
        PossessedEgg = NumberRange.new(1, 1)
    }, 
    AttacksData = v12, 
    Attacks = {
        Far = {
            "Attack", 
            "AttackElite"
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
        AttackElite = {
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