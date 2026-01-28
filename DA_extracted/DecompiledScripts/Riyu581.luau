local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 2300, 
        FlySpeed = 58, 
        WalkSpeed = 45
    }, 
    BreathAttack = {
        Capacity = 14, 
        RegenRate = 4, 
        Damage = 142
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 30, 
        Cooldown = 4, 
        Damage = 270
    }, 
    TurnSpeed = 0.4, 
    FlyTurnSpeed = 0.35, 
    DashForce = 3, 
    FlyDashCooldown = 0.3, 
    DashCooldown = 0.35, 
    Dash3TimeUseCooldown = 4.5, 
    WalkSpeedMultiplier = 0.2, 
    GrowthTime = 5600, 
    HungerRate = 2, 
    BreedTime = 43200, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 1.5, 
        Walk = 2.75, 
        Fly = 1, 
        Glide = 0.5, 
        Dive = 1
    }, 
    Rarity = "Legendary"
};
local v3 = {
    Juvenile = {
        Walk = "rbxassetid://132252849025204", 
        Idle = "rbxassetid://73061622615251", 
        AFK = "rbxassetid://82386503116353", 
        FlyForward = "rbxassetid://115685277197742", 
        FlyIdle = "rbxassetid://112582733915550", 
        Glide = "rbxassetid://81680953173801", 
        Dive = "rbxassetid://80126803845949", 
        Run = "rbxassetid://85189671897261", 
        Bite = "rbxassetid://114785040522805", 
        Breath = "rbxassetid://110570002695675"
    }, 
    Adult = {
        Walk = "rbxassetid://130405800053517", 
        Idle = "rbxassetid://87332335577532", 
        AFK = "rbxassetid://74886435524551", 
        FlyForward = "rbxassetid://121509348564668", 
        FlyIdle = "rbxassetid://137478286484218", 
        Glide = "rbxassetid://93099937301743", 
        Dive = "rbxassetid://117172434035384", 
        Run = "rbxassetid://75464218786187", 
        Bite = "rbxassetid://119344893719814", 
        Breath = "rbxassetid://123264801869314"
    }
};
return (v1.Assign(v2, {
    Ages = {
        Juvenile = {
            Animations = v3.Juvenile
        }, 
        Adult = {
            Animations = v3.Adult
        }, 
        Elder = {
            Animations = v3.Adult
        }, 
        Young = {
            Roar = {
                SoundId = "rbxassetid://125999866613982"
            }
        }
    }, 
    Roar = {
        SoundId = "rbxassetid://111157736218980"
    }, 
    Animations = v3.Juvenile, 
    ConceptArtist = {
        "LEGO NINJAGO"
    }, 
    DisplayInDragonpedia = "Riyu", 
    Source = "Into Shinrin World", 
    PreventGenderChange = true, 
    CantAuction = true, 
    CantTrade = true, 
    PreventMutationPotionUse = true, 
    DoesNotCountForTitles = true, 
    RewardImages = {
        119190777277723, 
        127839229606476, 
        109366216529816
    }, 
    Image = 109366216529816, 
    Description = "Riyu is a young mountain dragon, native to the rugged peaks where icy winds carve through stone and snow. Riyu was rescued from the Claws of the Imperium by Erin and Sora. Even though Sora no longer relies on Riyu to spark her Elemental Powers, he still wants to be in the thick of the action. Now as a larger adolescent, Riyu can hold his own in battle and even fly. Riyu trains under Rontu to master Spinjitzu \226\128\148 yes, dragons can learn Spinjitzu!"
}));