local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 5300, 
        FlySpeed = 60, 
        WalkSpeed = 36
    }, 
    BreathAttack = {
        Capacity = 10, 
        RegenRate = 4.5, 
        Damage = 143
    }, 
    BiteAttack = {
        MaxHitsPerBite = 3, 
        BiteRadius = 55, 
        Cooldown = 4.5, 
        Damage = 325
    }, 
    TurnSpeed = 0.25, 
    FlyTurnSpeed = 0.35, 
    DashForce = 4, 
    FlyDashCooldown = 0.5, 
    DashCooldown = 0.4, 
    Dash3TimeUseCooldown = 5, 
    WalkSpeedMultiplier = 0.25, 
    GrowthTime = 10800, 
    HungerRate = 3, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.4, 
        Walk = 1.5, 
        Fly = 0.84, 
        Glide = 1.16, 
        Dive = 1.5
    }, 
    ForcedDisplayName = "Source Dragon of Motion", 
    Rarity = "Legendary"
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            SizeMultiplier = 3.3009360759143354
        }, 
        Adult = {
            SizeMultiplier = 3.7410608860362466
        }, 
        Elder = {
            SizeMultiplier = 4.401248101219114
        }
    }, 
    Roar = {
        SoundId = "rbxassetid://71491877962538"
    }, 
    Animations = {
        Walk = "rbxassetid://102751440208960", 
        Idle = "rbxassetid://123413877510990", 
        AFK = "rbxassetid://79599073128575", 
        FlyForward = "rbxassetid://95755971644047", 
        FlyIdle = "rbxassetid://90621661768417", 
        Glide = "rbxassetid://90546739911336", 
        Dive = "rbxassetid://131994930212393", 
        Run = "rbxassetid://112657278013853", 
        Bite = "rbxassetid://120502632100289", 
        Breath = "rbxassetid://70855954286368"
    }, 
    ConceptArtist = {
        "LEGO NINJAGO"
    }, 
    DisplayInDragonpedia = "Source Dragon of Motion", 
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
    Image = 90172705695862, 
    Description = "The Source Dragon of Motion is one of 7 Source Dragons."
}));