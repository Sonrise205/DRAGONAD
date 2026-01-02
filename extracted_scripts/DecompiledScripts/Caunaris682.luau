local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 3750, 
        FlySpeed = 35, 
        WalkSpeed = 30
    }, 
    BreathAttack = {
        Capacity = 13, 
        RegenRate = 2.5, 
        Damage = 115
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 30, 
        Cooldown = 4.5, 
        Damage = 365
    }, 
    TurnSpeed = 0.35, 
    FlyTurnSpeed = 0.35, 
    DashForce = 2, 
    FlyDashCooldown = 0.35, 
    DashCooldown = 0.25, 
    Dash3TimeUseCooldown = 4, 
    WalkSpeedMultiplier = 0.35, 
    GrowthTime = 9200, 
    HungerRate = 2, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.6, 
        Walk = 2.55, 
        Fly = 1.4, 
        Glide = 0.7, 
        Dive = 1
    }, 
    Source = "Season", 
    Rarity = "Epic"
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            CantAFK = true
        }, 
        Adult = {}, 
        Elder = {}
    }, 
    Animations = {
        Walk = "rbxassetid://140501512720658", 
        Idle = "rbxassetid://70404138327290", 
        AFK = "rbxassetid://75614848786067", 
        FlyForward = "rbxassetid://104462201624058", 
        FlyIdle = "rbxassetid://134540876451303", 
        Glide = "rbxassetid://116335013111958", 
        Dive = "rbxassetid://80480606450674", 
        Run = "rbxassetid://96132812472415", 
        Bite = "rbxassetid://113142733577392", 
        Breath = "rbxassetid://123261313444275"
    }, 
    Roar = {
        SoundId = "rbxassetid://84636453995681"
    }, 
    ConceptArtist = {
        2759979171
    }, 
    DisplayInDragonpedia = "Caunaris", 
    Source = "Dragon Season 47", 
    Image = 85266587886275, 
    Description = "Caunaris are an ancient dragon species believed to carry the memory of tides and deep time. Though rarely seen, they are said to be drawn to places where the sea once was, as if echoing the whispers of forgotten oceans. Known for their calm temperament and sharp intuition, Caunaris are often regarded as guardians of rhythm and balance. Sailors and historians alike revere them as living echoes of an older world\226\128\148one that moves in spirals rather than lines, and in cycles rather than ends."
}));