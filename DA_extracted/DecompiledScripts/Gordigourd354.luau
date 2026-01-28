local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 3600, 
        FlySpeed = 32, 
        WalkSpeed = 30
    }, 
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
    TurnSpeed = 0.3, 
    FlyTurnSpeed = 0.36, 
    DashForce = 2, 
    FlyDashCooldown = 0.45, 
    DashCooldown = 0.4, 
    Dash3TimeUseCooldown = 4.5, 
    WalkSpeedMultiplier = 0.25, 
    GrowthTime = 8400, 
    HungerRate = 4, 
    BreedTime = 43200, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.3, 
        Walk = 2, 
        Fly = 0.73, 
        Glide = 0.4, 
        Dive = 1
    }, 
    Source = "Season", 
    Rarity = "Epic"
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            SizeMultiplier = 1.8404351943346047
        }, 
        Adult = {
            SizeMultiplier = 2.085826553579219
        }, 
        Elder = {
            SizeMultiplier = 2.4539135924461397
        }
    }, 
    Animations = {
        Walk = "rbxassetid://132060416686525", 
        Idle = "rbxassetid://96010228707455", 
        AFK = "rbxassetid://133300938325635", 
        FlyForward = "rbxassetid://80285716479431", 
        FlyIdle = "rbxassetid://81076292444791", 
        Glide = "rbxassetid://116589387435618", 
        Dive = "rbxassetid://107287158269057", 
        Run = "rbxassetid://98337014974322", 
        Bite = "rbxassetid://133046463296733", 
        Breath = "rbxassetid://129060683225112"
    }, 
    Roar = {
        SoundId = "rbxassetid://94355571457383"
    }, 
    ConceptArtist = {
        1067479988
    }, 
    DisplayInDragonpedia = "Gordigourd", 
    Source = "Dragon Season 50", 
    Image = 131769730829234, 
    Description = "Of all dragons, none love food more than Gordigourd! These chunky pumpkins are known for their strong appetites. They especially love warm, comforting food. Gordigourd throughout history have lived alongside people, and are often spotted in farmland or in the gardens of countryside homes. They are great companions on the farms, as they are known to guard the crops due to their intimidating size. As scary as they may seem, they are harmless, friendly dragons. If you wish to have a big and hardy, yet friendly companion to warm your heart in cooling weather, then Gordigourd are perfect dragons for you."
}));