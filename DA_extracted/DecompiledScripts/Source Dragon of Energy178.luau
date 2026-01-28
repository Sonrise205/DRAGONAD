local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 3500, 
        FlySpeed = 45, 
        WalkSpeed = 34
    }, 
    BreathAttack = {
        Capacity = 18, 
        RegenRate = 4.5, 
        Damage = 145
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 45, 
        Cooldown = 3.5, 
        Damage = 275
    }, 
    TurnSpeed = 0.4, 
    FlyTurnSpeed = 0.45, 
    DashForce = 3, 
    FlyDashCooldown = 0.45, 
    DashCooldown = 0.4, 
    Dash3TimeUseCooldown = 4.5, 
    WalkSpeedMultiplier = 0.35, 
    GrowthTime = 7600, 
    HungerRate = 2.5, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 0.85, 
        Walk = 1.5, 
        Fly = 0.75, 
        Glide = 0.94, 
        Dive = 0.86
    }, 
    ForcedDisplayName = "Source Dragon of Energy", 
    Rarity = "Legendary"
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            SizeMultiplier = 3.0230717934216877
        }, 
        Adult = {
            SizeMultiplier = 3.4261480325445794
        }, 
        Elder = {
            SizeMultiplier = 4.030762391228917
        }
    }, 
    Roar = {
        SoundId = "rbxassetid://111157736218980"
    }, 
    Animations = {
        Walk = "rbxassetid://100784232194852", 
        Idle = "rbxassetid://100276995608948", 
        AFK = "rbxassetid://139740492047259", 
        FlyForward = "rbxassetid://107267427231009", 
        FlyIdle = "rbxassetid://111444435211033", 
        Glide = "rbxassetid://135952273081065", 
        Dive = "rbxassetid://92314682231213", 
        Run = "rbxassetid://132303585139093", 
        Bite = "rbxassetid://70758680207777", 
        Breath = "rbxassetid://132098035845443"
    }, 
    ConceptArtist = {
        "LEGO NINJAGO"
    }, 
    DisplayInDragonpedia = "Source Dragon of Energy", 
    Source = "LEGO NINJAGO", 
    PreventGenderChange = true, 
    CantAuction = true, 
    CantTrade = true, 
    PreventMutationPotionUse = true, 
    PreventCosmeticPotionUse = true, 
    ForceOwnerDisplayName = "Council of Sources", 
    IsSourceDragon = true, 
    PreventCustomise = true, 
    DoesNotCountForTitles = true, 
    Image = 127894896732475, 
    Description = "The Source Dragon of Energy is one of 7 Source Dragons."
}));