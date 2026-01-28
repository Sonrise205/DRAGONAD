local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Dictionary");
local v2 = {
    AnimationSpeeds = {
        Run = 1.2, 
        Walk = 1.6, 
        Fly = 0.74, 
        Glide = 0.68, 
        Dive = 1
    }, 
    FlySpeed = 42, 
    FlyTurnSpeed = 0.3, 
    WalkSpeed = 38, 
    TurnSpeed = 0.35, 
    WalkSpeedMultiplier = 0.2, 
    DashForce = 2, 
    DashCooldown = 0.4, 
    FlyDashCooldown = 0.4, 
    Dash3TimeUseCooldown = 4.5, 
    Health = 2000, 
    BreathAttack = {
        Capacity = 12, 
        RegenRate = 3.5, 
        Damage = 110
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 25, 
        Cooldown = 3, 
        Damage = 250
    }, 
    GrowthTime = 2700, 
    HungerRate = 2, 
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
        Walk = "rbxassetid://88370025593507", 
        Idle = "rbxassetid://123899886742893", 
        AFK = "rbxassetid://134854188198990", 
        FlyForward = "rbxassetid://79758402141598", 
        FlyIdle = "rbxassetid://119119312711053", 
        Glide = "rbxassetid://117537942367986", 
        Dive = "rbxassetid://103648753219775", 
        Run = "rbxassetid://131249808705264", 
        Bite = "rbxassetid://99545335997276", 
        Breath = "rbxassetid://92464684500899"
    }, 
    Roar = {
        SoundId = "rbxassetid://115407762816612"
    }, 
    ConceptArtist = {
        150379491, 
        3932503115
    }, 
    DisplayInDragonpedia = "Snoballista", 
    Source = "Dragon Season 51", 
    Origin = nil, 
    Rarity = "Epic", 
    BreedOnce = true, 
    Image = 127223139174639, 
    Description = "Snoballista are mischievous dragons that appear to be made of up snow, ice, and other materials. Many observers consider them similar to golems that are able to create new members of their kind during winter. Before tamers find them, they typically live in packs together and are known to have snowball fights to determine the leader of the group. The claw shape at the end of their tails can hold and throw even the biggest of snowballs! \n\nThey can be stubborn to tame, but are very food motivated. Many people find it to be barbaric that their favorite food are carrots..."
}));