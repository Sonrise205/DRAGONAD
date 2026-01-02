local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 3500, 
        FlySpeed = 35, 
        WalkSpeed = 30
    }, 
    BreathAttack = {
        Capacity = 11, 
        RegenRate = 3.5, 
        Damage = 120
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 38, 
        Cooldown = 4, 
        Damage = 250
    }, 
    TurnSpeed = 0.25, 
    FlyTurnSpeed = 0.35, 
    DashForce = 3, 
    FlyDashCooldown = 0.45, 
    DashCooldown = 0.25, 
    Dash3TimeUseCooldown = 4, 
    WalkSpeedMultiplier = 0.3, 
    GrowthTime = 9200, 
    HungerRate = 2, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.2, 
        Walk = 2, 
        Fly = 1.2, 
        Glide = 0.75, 
        Dive = 1
    }, 
    Source = "Season", 
    Rarity = "Epic"
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            CantAFK = true, 
            SizeMultiplier = 0.7250863854490969
        }, 
        Adult = {
            SizeMultiplier = 2.0340707182565425
        }, 
        Elder = {
            SizeMultiplier = 2.3930243744194617
        }
    }, 
    Animations = {
        Walk = "rbxassetid://98227379783055", 
        Idle = "rbxassetid://106560833053320", 
        AFK = "rbxassetid://95406432417462", 
        FlyForward = "rbxassetid://103460951741605", 
        FlyIdle = "rbxassetid://125614038519065", 
        Glide = "rbxassetid://136740754188002", 
        Dive = "rbxassetid://92528857849357", 
        Run = "rbxassetid://130610158677744", 
        Bite = "rbxassetid://136025752553729", 
        Breath = "rbxassetid://87648935879043"
    }, 
    Roar = {
        SoundId = "rbxassetid://82345253294192"
    }, 
    ConceptArtist = {
        214566716, 
        1144335832
    }, 
    DisplayInDragonpedia = "Pananisea", 
    Source = "Dragon Season 46", 
    Image = 110968668014025, 
    Description = "Roaming the tropical forests of Dragonaria, Pananisea are a rare sight among the tall trees. These flashy dragons group up into large flocks, chasing off any inhabitants to claim the perfect nesting spots. Well equipped, these dragons wield massive, spiked, club-like tails and powerful talons, making even a single one a tough opponent to defeat. Their leafy nesting regions can go for miles, and males will spend days perfecting mating dances to attract females. Adventurers who manage to tame this species often notice that their dragon is extremely protective of them and other companions of the tamer. This behavior is speculated to stem from the fact that the Pananisea is considering their tamer as part of their flock. Although this trait is desired by many adventurers, the Pananisea\226\128\153s territorial nature makes them difficult to tame, and ultimately leads to many adventurers coming back unsuccessful and injured."
}));