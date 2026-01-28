local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1, 
        Walk = 1.1, 
        Fly = 0.7, 
        Glide = 0.8, 
        Dive = 2
    }, 
    FlySpeed = 50, 
    FlyTurnSpeed = 0.35, 
    WalkSpeed = 34, 
    TurnSpeed = 0.3, 
    WalkSpeedMultiplier = 0.25, 
    DashForce = 3, 
    DashCooldown = 0.35, 
    FlyDashCooldown = 0.4, 
    Dash3TimeUseCooldown = 5, 
    Health = 2600, 
    BreathAttack = {
        Capacity = 14, 
        RegenRate = 3.5, 
        Damage = 130
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 38, 
        Cooldown = 2, 
        Damage = 220
    }, 
    GrowthTime = 6400, 
    HungerRate = 2.5, 
    BreedTime = 43200, 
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
    OriginalSizeMultiplier = nil, 
    Ages = {}, 
    Animations = {
        Walk = "rbxassetid://76999475725276", 
        Idle = "rbxassetid://114678399637291", 
        AFK = "rbxassetid://102227923668178", 
        FlyForward = "rbxassetid://129651620091848", 
        FlyIdle = "rbxassetid://71097197138702", 
        Glide = "rbxassetid://132126570660833", 
        Dive = "rbxassetid://139655294976643", 
        Run = "rbxassetid://134210893409759", 
        Bite = "rbxassetid://135582659191682", 
        Breath = "rbxassetid://85124244140243"
    }, 
    Roar = {
        SoundId = "rbxassetid://115640388470431"
    }, 
    ConceptArtist = {
        387258039
    }, 
    DisplayInDragonpedia = "Stratalix", 
    DisplayInDragonpediaTime = 1766782800, 
    Source = "Winter Event", 
    Origin = nil, 
    Rarity = "Legendary", 
    BreedOnce = true, 
    Image = 127511471707263, 
    Description = "Stratalix is an elusive dragon, seen only during the winter months and Holiday Season. Stratalix can be seen shooting across the sky at night, though they much dislike being spotted. Some adventurers and star watchers believe that if you see it in the sky, good luck is sure to follow. They are more solitary and do not like big groups, but will enjoy the quiet company with its tamer."
}));