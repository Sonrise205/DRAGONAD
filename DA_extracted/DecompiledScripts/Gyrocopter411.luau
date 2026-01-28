local v0 = {};
local v1 = 1;
for _, v3 in script:GetChildren() do
    if v3.ClassName == "Sound" and v3.Name ~= "IdleSound" then
        v3:AddTag("EffectsSound");
        v3.Name = tostring(v1);
        table.insert(v0, v3);
        v1 = v1 + 1;
    end;
end;
return {
    FlapSounds = v0, 
    Ages = {
        Juvenile = {
            CantAFK = true
        }, 
        Adult = {}, 
        Elder = {}
    }, 
    Stats = {
        Health = 4000, 
        FlySpeed = 58, 
        WalkSpeed = 25
    }, 
    BreathAttack = {
        Capacity = 10, 
        RegenRate = 2.5, 
        Damage = 130
    }, 
    BiteAttack = {
        MaxHitsPerBite = 2, 
        BiteRadius = 32, 
        Cooldown = 4, 
        Damage = 310
    }, 
    TurnSpeed = 0.25, 
    FlyTurnSpeed = 0.4, 
    DashForce = 2, 
    FlyDashCooldown = 0.3, 
    DashCooldown = 0.25, 
    Dash3TimeUseCooldown = 5.5, 
    WalkSpeedMultiplier = 0.3, 
    GrowthTime = 9300, 
    HungerRate = 2, 
    BreedTime = 129600, 
    BreedOnce = true, 
    CantBreed = true, 
    XPCoefficient = 0.055, 
    AnimationSpeeds = {
        Run = 0.8, 
        Walk = 1, 
        Fly = 1.2, 
        Glide = 0.5, 
        Dive = 0.5
    }, 
    Animations = {
        Walk = "rbxassetid://113520423101788", 
        Idle = "rbxassetid://77592375105320", 
        AFK = "rbxassetid://75669398594550", 
        FlyForward = "rbxassetid://71466632852738", 
        FlyIdle = "rbxassetid://86109741059795", 
        Glide = "rbxassetid://75702346280017", 
        Dive = "rbxassetid://112698128885852", 
        Run = "rbxassetid://108811600243999", 
        Bite = "rbxassetid://106871010521265", 
        Breath = "rbxassetid://120594288597050"
    }, 
    Roar = {
        SoundId = "rbxassetid://103108473213076"
    }, 
    Rarity = "Legendary", 
    ConceptArtist = {
        468988548
    }, 
    DisplayInDragonpedia = "Gyrocopter", 
    Source = "Bundle", 
    SourceDisplay = "Gyrocopter Pack", 
    Image = 75091519389185, 
    Description = "Created by Wasteland scientists, the Gyrocopter is an intermeshing blade, multi-role aircraft. The tail rotor is not necessary but does increase turning speed in the air, in addition to the powerful lifting capacity of its dual rotors. The Gyrocopter is, controversially, not a dragon. It's powered nominally through electrical batteries, though the on-board biomass converter can turn foodstuffs into additional power.\n\t\nGyrocopters are the main \"mount\" of the Wasteland Rangers, a group dedicated to the cleanup of Wasteland's toxic biosphere and conservation of its remaining biological species. The Rangers use it mainly for search and rescue or for lifting heavy cargo, although it does have combat capabilities. The insectoid landing gear enables it to \"drive\" when on the ground, as well as land in rough, uneven terrain.\n\t\nIts development is a direct response to the threat of a \"Logic Virus\" -- a little understood but highly dangerous transmissible \"disease\" that overrides and corrupts the mental faculties of robotic dragons. The most well-known case of a logic virus would be found on Lunar Mine 459-BP, where a Robodon went rogue and terrorized the facility. Researchers have had little success in producing a cure. Since the Gyrocopter is not sentient and operates based on the pilot's direct input, it has been so far immune to any encountered instance of a logic virus.\n\t\nIt's for that reason, along with its metal construction being innately more resistant to the worst of what Wasteland has to offer, that the Rangers choose to fly Gyros in the most dangerous parts of Wasteland instead of putting their actual dragons at risk. These machines give them the confidence to continue their conservation work, protecting Dragoneers, their companions, and the native species of this world from the ever-encroaching dangers of the Wasteland."
};