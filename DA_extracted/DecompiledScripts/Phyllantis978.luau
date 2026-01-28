local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 2250, 
        FlySpeed = 45, 
        WalkSpeed = 34
    }, 
    BreathAttack = {
        Capacity = 10, 
        RegenRate = 2.5, 
        Damage = 110
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 35, 
        Cooldown = 5, 
        Damage = 390
    }, 
    TurnSpeed = 0.4, 
    FlyTurnSpeed = 0.4, 
    DashForce = 3, 
    FlyDashCooldown = 0.35, 
    DashCooldown = 0.4, 
    Dash3TimeUseCooldown = 5, 
    WalkSpeedMultiplier = 0.2, 
    GrowthTime = 7600, 
    HungerRate = 2.5, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.2, 
        Walk = 1.75, 
        Fly = 0.8, 
        Glide = 0.3, 
        Dive = 1.1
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
        Walk = "rbxassetid://83288944006465", 
        Idle = "rbxassetid://140666763255374", 
        AFK = "rbxassetid://135555378384753", 
        FlyForward = "rbxassetid://73291498432421", 
        FlyIdle = "rbxassetid://80030356874260", 
        Glide = "rbxassetid://118156743657043", 
        Dive = "rbxassetid://118628041151580", 
        Run = "rbxassetid://126098181527131", 
        Bite = "rbxassetid://112765854243648", 
        Breath = "rbxassetid://116009100909364"
    }, 
    Roar = {
        SoundId = "rbxassetid://93702694586631"
    }, 
    ConceptArtist = {
        3932503115, 
        2816574704
    }, 
    DisplayInDragonpedia = "Phyllantis", 
    Source = "Dragon Season 49", 
    Image = 112642708968636, 
    Description = "Phyllantis are uncommon, selectively bred dragons with spiked forelegs whose purpose is to hunt for invasive insects or cull native populations of them. They come in a variety of natural colors that provide crypsis and help them camouflage as flora in areas where they are tasked to hunt (or for ones that become wild, have territory). \n\nThey stalk prey with slow, stealthy movements and are very elegant to observe. The species is also docile toward tamers due to their origin and love foods like crab that resemble the bugs they enjoy perusing."
}));