local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1, 
        Walk = 1.6, 
        Fly = 0.55, 
        Glide = 0.45, 
        Dive = 0.7
    }, 
    FlySpeed = 35, 
    FlyTurnSpeed = 0.32, 
    WalkSpeed = 35, 
    TurnSpeed = 0.28, 
    WalkSpeedMultiplier = 0.26, 
    DashForce = 2.5, 
    DashCooldown = 0.45, 
    FlyDashCooldown = 0.4, 
    Dash3TimeUseCooldown = 5, 
    Health = 4200, 
    BreathAttack = {
        Capacity = 12, 
        RegenRate = 4.5, 
        Damage = 125
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 42, 
        Cooldown = 6, 
        Damage = 485
    }, 
    GrowthTime = 7200, 
    HungerRate = 2, 
    BreedTime = 86400, 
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
    OriginalSizeMultiplier = 0.6, 
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://118531038100500", 
        Idle = "rbxassetid://122122671856941", 
        AFK = "rbxassetid://82399716167916", 
        FlyForward = "rbxassetid://72461783916666", 
        FlyIdle = "rbxassetid://139347562370340", 
        Glide = "rbxassetid://137228268689314", 
        Dive = "rbxassetid://104910632975769", 
        Run = "rbxassetid://137251250085104", 
        Bite = "rbxassetid://126992418009675", 
        Breath = "rbxassetid://114753324978328"
    }, 
    Roar = {
        SoundId = "rbxassetid://81153304899774"
    }, 
    DashDiveAnimationSpeed = 1, 
    ConceptArtist = {
        3412722311, 
        2896343407
    }, 
    DisplayInDragonpedia = "Polairistel", 
    Source = "Winter Event", 
    Origin = nil, 
    Rarity = "Legendary", 
    BreedOnce = true, 
    Image = 110972986488212, 
    Description = "Look to the brightest star in the night sky and you just might see this magnificent dragon careen through it. Though this large beast sports scales that radiate a frigid coldness, this dragon offers only warmth to the adventures it encounters. Polairistel are often seen guiding lost souls to safety through intense blizzards. This dragon is an incredibly loyal companion to any adventure who can brave the cold to find them."
}));