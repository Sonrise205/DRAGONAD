local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 2350, 
        FlySpeed = 48, 
        WalkSpeed = 36
    }, 
    BreathAttack = {
        Capacity = 9, 
        RegenRate = 2.5, 
        Damage = 120
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 30, 
        Cooldown = 2, 
        Damage = 175
    }, 
    TurnSpeed = 0.4, 
    FlyTurnSpeed = 0.35, 
    DashForce = 3, 
    FlyDashCooldown = 0.3, 
    DashCooldown = 0.35, 
    Dash3TimeUseCooldown = 4.5, 
    WalkSpeedMultiplier = 0.25, 
    GrowthTime = 7600, 
    HungerRate = 2, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.3, 
        Walk = 2.1, 
        Fly = 0.7, 
        Glide = 0.6, 
        Dive = 1.5
    }, 
    Source = "Season", 
    Rarity = "Epic"
};
return (v1.Assign(v2, {
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://117951756743474", 
        Idle = "rbxassetid://126481512840597", 
        AFK = "rbxassetid://118513869151943", 
        FlyForward = "rbxassetid://96971665044733", 
        FlyIdle = "rbxassetid://113686129052648", 
        Glide = "rbxassetid://140596350714119", 
        Dive = "rbxassetid://99619037027022", 
        Run = "rbxassetid://105783494399887", 
        Bite = "rbxassetid://91171389819821", 
        Breath = "rbxassetid://137456853007332"
    }, 
    Roar = {
        SoundId = "rbxassetid://133876520060904"
    }, 
    ConceptArtist = {
        2469682312
    }, 
    DisplayInDragonpedia = "Calimaki", 
    Source = "Dragon Season 48", 
    Image = 74613355587878, 
    Description = "Hailing from the freshest freshwaters, these curious dragons were once known for being reserved and delicate, best handled only by experienced riders with years of guidance. Nowadays, as the Calimaki have grown more accustomed to human companionship, they\226\128\153ve become far more adventurous. Calimaki can be found in any imaginable range of colors, bolder patterns, diets... though you may still find some have retained their more refined palettes!"
}));