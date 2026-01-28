local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    Stats = {
        Health = 2450, 
        FlySpeed = 58, 
        WalkSpeed = 45
    }, 
    BreathAttack = {
        Capacity = 14, 
        RegenRate = 3.5, 
        Damage = 125
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 30, 
        Cooldown = 4, 
        Damage = 290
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
    Rarity = "Epic"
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
    DisplayName = "MountainDragon", 
    ConceptArtist = {
        "LEGO NINJAGO"
    }, 
    DisplayInDragonpedia = "Mountain Dragon", 
    Source = "Into Shinrin World", 
    DoesNotCountForTitles = true, 
    Image = 109366216529816, 
    RewardImages = {
        119190777277723, 
        127839229606476, 
        109366216529816
    }, 
    Description = "The Mountain Dragon is a hardy and ancient breed, built for survival in harsh alpine climates. These dragons are renowned for their endurance, immense strength, and ability to navigate treacherous cliffs. Mountain Dragons\226\128\153 scales often take on the muted colors of rock and snow, allowing them to blend seamlessly into their surroundings as natural guardians of the highlands.\nFiercely territorial yet deeply loyal once bonds are formed, Mountain Dragons embody the quiet power and resilience of their kind. They stand as protectors of their domain and steadfast companions to those who earn their trust. In their presence, one can feel the unwavering strength of the mountains themselves."
}));