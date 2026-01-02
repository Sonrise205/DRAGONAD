local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("TimeUtils");
local v3 = l_Sonar_0("Constants");
local v4 = {
    Health = 0.1, 
    Damage = 0.105
};
local v34 = {
    Health = {
        Image = "rbxassetid://100754385956098", 
        Skill = "Bond", 
        StartPercentage = 1, 
        LevelIncrement = 1, 
        StatScaleMultiplier = v4.Health, 
        Description = "The total health of the dragon. Reaching 0 will cause your dragon to faint, and require healing using a revive heart. Dragons heal passively overtime as long as they are well fed. Instantly restore health using bandages."
    }, 
    HealthRegenRate = {
        Image = "rbxassetid://93919653209744", 
        DisplayName = "Heal Rate", 
        Get = function(_) --[[ Line: 31 ]] --[[ Name: Get ]]
            return 1;
        end, 
        Skill = "Bond", 
        Format = function(v6) --[[ Line: 35 ]] --[[ Name: Format ]]
            -- upvalues: v3 (copy)
            return v6 .. "/" .. v3.HealRate .. "s";
        end, 
        Description = "How fast the dragon regenerates health over time. Is disabled if a dragon becomes hungry.", 
        StartPercentage = 0.7, 
        LevelIncrement = 5
    }, 
    WalkSpeed = {
        Image = "rbxassetid://13617767544", 
        PersonalityStatEffect = "Speed", 
        Skill = "Riding", 
        StartPercentage = 0.8, 
        LevelIncrement = 1, 
        Description = "How fast the dragon runs and walks on the ground."
    }, 
    FlySpeed = {
        Image = "rbxassetid://15295746471", 
        PersonalityStatEffect = "Speed", 
        Skill = "Riding", 
        StartPercentage = 0.8, 
        LevelIncrement = 1, 
        CanShow = function(v7) --[[ Line: 62 ]] --[[ Name: CanShow ]]
            return v7.Stats.FlySpeed ~= nil;
        end, 
        Description = "How fast the dragon flies in the air."
    }, 
    JumpCooldown = {
        NegativeIsPositive = true, 
        Image = "rbxassetid://13672847967", 
        AbbreviatedName = "Jump CD.", 
        Format = v2.FormatCooldown, 
        Get = function(v8) --[[ Line: 73 ]] --[[ Name: Get ]]
            return v8.JumpCooldown or 0.5;
        end, 
        Description = "How long before a drake or ground dragon can perform a jump.", 
        CanShow = function(v9) --[[ Line: 77 ]] --[[ Name: CanShow ]]
            return v9.Stats.FlySpeed == nil;
        end
    }, 
    Dash3TimeUseCooldown = {
        NegativeIsPositive = true, 
        AbbreviatedName = "Dash CD.", 
        DisplayName = "Dash Cooldown", 
        Image = "rbxassetid://16191854189", 
        Description = "How long before a dragon can use its dash ability again once used.", 
        Format = v2.FormatCooldown, 
        Get = function(v10) --[[ Line: 88 ]] --[[ Name: Get ]]
            return v10.Dash3TimeUseCooldown or 4;
        end
    }, 
    DashForce = {
        Image = "rbxassetid://13552838922", 
        Format = function(v11) --[[ Line: 94 ]] --[[ Name: Format ]]
            return v11 .. "/studs";
        end, 
        Description = "How much force is applied to a dragon when it uses its dash ability. A higher force will make a dragon's dash more powerful.", 
        Get = function(v12) --[[ Line: 98 ]] --[[ Name: Get ]]
            return v12.DashForce or 2;
        end
    }, 
    FlyDashCooldown = {
        DisplayName = "Flying Dash Duration", 
        Image = "rbxassetid://16191854189", 
        Format = v2.FormatCooldown, 
        Get = function(v13) --[[ Line: 106 ]] --[[ Name: Get ]]
            return v13.FlyDashCooldown;
        end, 
        Description = "How long each dash lasts for when a dragon uses its dash ability whilst flying."
    }, 
    DashCooldown = {
        DisplayName = "Dash Duration", 
        Format = v2.FormatCooldown, 
        Get = function(v14) --[[ Line: 118 ]] --[[ Name: Get ]]
            return v14.DashCooldown;
        end, 
        Description = "How long each dash lasts for when a dragon uses its dash ability whilst on the ground."
    }, 
    BiteDamage = {
        Image = "rbxassetid://13552839029", 
        AbbreviatedName = "Bite Dmg.", 
        PersonalityStatEffect = "Attack", 
        Get = function(v15) --[[ Line: 132 ]] --[[ Name: Get ]]
            return v15.BiteAttack.Damage;
        end, 
        Skill = "Combat", 
        StartPercentage = 1, 
        LevelIncrement = 3, 
        StatScaleMultiplier = v4.Damage, 
        Description = "The maximum amount of damage a dragon will do when using its bite special attack."
    }, 
    BreathDamage = {
        Image = "rbxassetid://15295726922", 
        AbbreviatedName = "Breath Dmg.", 
        PersonalityStatEffect = "Attack", 
        Get = function(v16) --[[ Line: 149 ]] --[[ Name: Get ]]
            return v16.BreathAttack.Damage;
        end, 
        Skill = "Combat", 
        StartPercentage = 1, 
        LevelIncrement = 1, 
        StatScaleMultiplier = v4.Damage, 
        Description = "The maximum amount of damage a dragon will do when using its normal breath attack."
    }, 
    BreathCooldown = {
        NegativeIsPositive = true, 
        Image = "rbxassetid://16115205030", 
        AbbreviatedName = "Breath CD.", 
        Format = v2.FormatCooldown, 
        Description = "How long before the fire breath of a dragon will fully replenish when not being used.", 
        Get = function(v17) --[[ Line: 166 ]] --[[ Name: Get ]]
            return v17.BreathAttack.RegenRate;
        end
    }, 
    BiteCooldown = {
        NegativeIsPositive = true, 
        Image = "rbxassetid://13552839029", 
        AbbreviatedName = "Bite CD.", 
        Format = v2.FormatCooldown, 
        Description = "How long before a dragon can use its bite special attack again once used.", 
        Get = function(v18) --[[ Line: 176 ]] --[[ Name: Get ]]
            return v18.BiteAttack.Cooldown;
        end
    }, 
    BreathCapacity = {
        Image = "rbxassetid://16115205030", 
        DisplayName = "Breath Duration", 
        Get = function(v19) --[[ Line: 185 ]] --[[ Name: Get ]]
            return v19.BreathAttack.Capacity;
        end, 
        Format = v2.FormatString, 
        Skill = "Combat", 
        StartPercentage = 0.75, 
        LevelIncrement = 10, 
        Description = "How long a dragons fire breath attack will last before becoming fully drained."
    }, 
    TrackRadius = {
        Image = "rbxassetid://136373205085454", 
        DisplayName = "Sense Range", 
        Get = function(v20) --[[ Line: 201 ]] --[[ Name: Get ]]
            return v20.TrackRadius or 400;
        end, 
        Format = function(v21) --[[ Line: 204 ]] --[[ Name: Format ]]
            return v21 .. " studs";
        end, 
        Skill = "Tracking", 
        Description = "How far away a dragon can sense important objects such as Chests and Nests.", 
        StartPercentage = 0.5, 
        LevelIncrement = 1
    }, 
    BreedTime = {
        NegativeIsPositive = true, 
        Image = "rbxassetid://7122258065", 
        Get = function(v22) --[[ Line: 217 ]] --[[ Name: Get ]]
            return v22.BreedTime;
        end, 
        CanShow = function(v23) --[[ Line: 220 ]] --[[ Name: CanShow ]]
            return not v23.CantBreed;
        end, 
        Format = v2.FormatString, 
        Skill = "MainLevel", 
        Description = "How long before a dragon is able to be bred again once used.", 
        StartPercentage = 1.5, 
        EndPercentage = 0.9, 
        LevelIncrement = 1
    }, 
    ExpBoost = {
        Image = "rbxassetid://15295656753", 
        DisplayName = "EXP. Boost", 
        CanShow = function(_, v25) --[[ Line: 235 ]] --[[ Name: CanShow ]]
            return v25 ~= 1;
        end, 
        Get = function(_) --[[ Line: 238 ]] --[[ Name: Get ]]
            return 1;
        end, 
        Format = function(v27) --[[ Line: 241 ]] --[[ Name: Format ]]
            return "x" .. v27;
        end, 
        Description = "The multipler affecting how much XP you gain from leveling skills."
    }, 
    GrowthTime = {
        Image = "rbxassetid://7122285788", 
        NegativeIsPositive = true, 
        Format = v2.FormatString, 
        Get = function(v28) --[[ Line: 250 ]] --[[ Name: Get ]]
            return v28.GrowthTime;
        end, 
        Description = "How long it takes for a dragon to reach its Elder stage (Age 100), from a Baby (Age 0)."
    }, 
    HungerRate = {
        Image = "rbxassetid://17494748338", 
        DisplayName = "Hunger Loss", 
        Get = function(v29) --[[ Line: 258 ]] --[[ Name: Get ]]
            return v29.HungerRate;
        end, 
        Format = function(v30) --[[ Line: 261 ]] --[[ Name: Format ]]
            -- upvalues: v3 (copy)
            return v30 .. "/" .. v3.HungerRate .. "s";
        end, 
        NegativeIsPositive = true, 
        Description = "How fast a dragons hunger drains."
    }, 
    DamageTaken = {
        Image = "rbxassetid://16215142257", 
        Description = "Multiplier affecting how much damage a dragon can take from mobs or bosses.", 
        Get = function() --[[ Line: 270 ]] --[[ Name: Get ]]
            return 1;
        end, 
        CanShow = function(_, v32) --[[ Line: 273 ]] --[[ Name: CanShow ]]
            return v32 ~= 1;
        end, 
        Format = function(v33) --[[ Line: 276 ]] --[[ Name: Format ]]
            return "x" .. v33;
        end
    }
};
for v35, v36 in v34 do
    if v36.Skill then
        if not v36.LevelIncrement then
            warn("No stat level increment can be found for", v35);
            v36.LevelIncrement = 1;
        end;
        if not v36.StartPercentage then
            warn("No minimum stat percentage start value can be found for", v35);
            v36.StartPercentage = 0.5;
        end;
    end;
end;
return v34;