local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1.4, 
        Walk = 2.2, 
        Fly = 0.87, 
        Glide = 0.93, 
        Dive = 1
    }, 
    FlySpeed = 50, 
    FlyTurnSpeed = 0.37, 
    WalkSpeed = 44, 
    TurnSpeed = 0.35, 
    WalkSpeedMultiplier = 0.15, 
    DashForce = 2, 
    DashCooldown = 0.45, 
    FlyDashCooldown = 0.5, 
    Dash3TimeUseCooldown = 4.5, 
    Health = 2350, 
    BreathAttack = {
        Capacity = 10, 
        RegenRate = 3.5, 
        Damage = 115
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 20, 
        Cooldown = 2.5, 
        Damage = 195
    }, 
    GrowthTime = 3600, 
    HungerRate = 3, 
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
    OriginalSizeMultiplier = nil, 
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://125363367785770", 
        Idle = "rbxassetid://98504682099130", 
        AFK = "rbxassetid://82145182582655", 
        FlyForward = "rbxassetid://97695506867169", 
        FlyIdle = "rbxassetid://109089141542771", 
        Glide = "rbxassetid://96282085808514", 
        Dive = "rbxassetid://114438822349107", 
        Run = "rbxassetid://85607179020353", 
        Bite = "rbxassetid://84925222244007", 
        Breath = "rbxassetid://70902775705048"
    }, 
    Roar = {
        SoundId = "rbxassetid://77551806048731"
    }, 
    ConceptArtist = {
        1067479988
    }, 
    DisplayInDragonpedia = "Penguitus", 
    Source = "Winter Event", 
    Origin = nil, 
    Rarity = "Legendary", 
    BreedOnce = true, 
    Image = 121727892496468, 
    Description = "The waddling cuties of Dragonaria\226\128\153s waters, here comes Penguitus! These semi-aquatic, birdlike dragons are commonly found in the Winter Wonderland. Don\226\128\153t be fooled by their stout, fat little bodies and stubby legs, Penguitus is perfectly aerodynamic and can slide on its belly and soar through the seas at surprising speeds. Befriending the Penguitus is easy, just throw them some fish and they\226\128\153ll follow you everywhere! The durable Penguitus\226\128\153 adaptability,  food motivated, and friendly nature make them the perfect dragon for beginners."
}));