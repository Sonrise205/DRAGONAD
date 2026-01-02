local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1, 
        Walk = 1, 
        Fly = 1, 
        Glide = 1, 
        Dive = 1
    }, 
    FlySpeed = 32, 
    FlyTurnSpeed = 0.36, 
    WalkSpeed = 30, 
    TurnSpeed = 0.3, 
    WalkSpeedMultiplier = 0.25, 
    DashForce = 2, 
    DashCooldown = 0.4, 
    FlyDashCooldown = 0.45, 
    Dash3TimeUseCooldown = 4.5, 
    Health = 3600, 
    BreathAttack = {
        Capacity = 8, 
        RegenRate = 3, 
        Damage = 115
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 32, 
        Cooldown = 3.5, 
        Damage = 300
    }, 
    GrowthTime = 8400, 
    HungerRate = 4, 
    BreedTime = 43200, 
    CantBreed = true, 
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
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://000000000000000000", 
        Idle = "rbxassetid://000000000000000000", 
        AFK = "rbxassetid://000000000000000000", 
        FlyForward = "rbxassetid://000000000000000000", 
        FlyIdle = "rbxassetid://000000000000000000", 
        Glide = "rbxassetid://000000000000000000", 
        Dive = "rbxassetid://000000000000000000", 
        Run = "rbxassetid://000000000000000000", 
        Bite = "rbxassetid://000000000000000000", 
        Breath = "rbxassetid://000000000000000000"
    }, 
    Roar = {
        SoundId = "rbxassetid://000000000000000000"
    }, 
    ConceptArtist = {
        0
    }, 
    DisplayInDragonpedia = "", 
    Source = "", 
    Origin = nil, 
    Rarity = "Epic", 
    BreedOnce = true, 
    Image = 0, 
    Description = ""
}));