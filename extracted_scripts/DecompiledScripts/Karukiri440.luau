local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1.6, 
        Walk = 2.2, 
        Fly = 1.3, 
        Glide = 0.86, 
        Dive = 1
    }, 
    FlySpeed = 48, 
    FlyTurnSpeed = 0.31, 
    WalkSpeed = 34, 
    TurnSpeed = 0.24, 
    WalkSpeedMultiplier = 0.18, 
    DashForce = 2, 
    DashCooldown = 0.45, 
    FlyDashCooldown = 0.45, 
    Dash3TimeUseCooldown = 5, 
    Health = 3400, 
    BreathAttack = {
        Capacity = 12, 
        RegenRate = 3.5, 
        Damage = 120
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 38, 
        Cooldown = 4, 
        Damage = 300
    }, 
    GrowthTime = 8400, 
    HungerRate = 4, 
    BreedTime = 5600, 
    XPCoefficient = 0.055, 
    Stats = {}
};
for _, v4 in {
    "Health", 
    "FlySpeed", 
    "WalkSpeed"
} do
    v2.Stats[v4] = v2[v4];
    v2[v4] = nil;
end;
return (v1.Assign(v2, {
    OriginalSizeMultiplier = 0.6, 
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://70919860423911", 
        Idle = "rbxassetid://138130950549162", 
        AFK = "rbxassetid://103044722104147", 
        FlyForward = "rbxassetid://95207800023676", 
        FlyIdle = "rbxassetid://108225234453645", 
        Glide = "rbxassetid://74456252573506", 
        Dive = "rbxassetid://81208688992776", 
        Run = "rbxassetid://128963236890211", 
        Bite = "rbxassetid://87423901904112", 
        Breath = "rbxassetid://118400239934605"
    }, 
    Roar = {
        SoundId = "rbxassetid://93676330708199"
    }, 
    BreedingUnlockable = {
        BreedingUnlockLevel = 35
    }, 
    ConceptArtist = {
        387258039
    }, 
    DisplayInDragonpedia = "Karukiri", 
    Source = "Shinrin", 
    Origin = "Shinrin", 
    Rarity = "Epic", 
    Image = 133776144756400, 
    Description = "Karukiri are elegant dragons said to be born from the dense Kiri Fog that flows through the land of Shinrin World. As the fog rolls in and the air grows heavy, adventurers will sometimes catch a glimpse of a faint shimmer within the mist. Karukiri are masters of concealment, with their bodies refracting light in such a way that they vanish completely when surrounded by the fog. Their bodies ripple like mist in the wind, and their breath carries a gentle humidity that nurtures nearby plant life."
}));