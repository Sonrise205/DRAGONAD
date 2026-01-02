local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local _ = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    UndercityAmbience = {
        SoundId = "rbxassetid://7492340979", 
        PlaybackSpeed = 0.5, 
        Volume = 0.8
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(107, 137, 191), 
        Brightness = 0, 
        ColorShift_Bottom = Color3.fromRGB(100, 100, 150), 
        ColorShift_Top = Color3.fromRGB(255, 208, 131), 
        EnvironmentDiffuseScale = 0, 
        EnvironmentSpecularScale = 0.7, 
        OutdoorAmbient = Color3.fromRGB(0, 0, 0), 
        ExposureCompensation = 0.3
    }, 
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 255, 255), 
        Contrast = 0, 
        Brightness = 0, 
        Saturation = 0
    }, 
    SunRays = {
        Intensity = 0.035, 
        Spread = 0.2
    }, 
    Bloom = {
        Intensity = 0.3, 
        Size = 19, 
        Threshold = 1.1
    }, 
    Atmosphere = {
        Density = 0.28, 
        Offset = 0, 
        Color = Color3.fromRGB(206, 96, 0), 
        Decay = Color3.fromRGB(0, 0, 0), 
        Glare = 0, 
        Haze = 3
    }, 
    DepthOfField = {
        FarIntensity = 0, 
        FocusDistance = 0, 
        InFocusRadius = 0, 
        NearIntensity = 0
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(152, 150, 162), 
        Basalt = Color3.fromRGB(61, 42, 38), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(194, 201, 200), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(165, 197, 39), 
        Glacier = Color3.fromRGB(101, 176, 234), 
        Grass = Color3.fromRGB(52, 122, 94), 
        Ground = Color3.fromRGB(102, 92, 59), 
        Ice = Color3.fromRGB(37, 38, 38), 
        LeafyGrass = Color3.fromRGB(53, 122, 95), 
        Limestone = Color3.fromRGB(206, 173, 148), 
        Mud = Color3.fromRGB(58, 46, 36), 
        Pavement = Color3.fromRGB(157, 142, 141), 
        Rock = Color3.fromRGB(140, 146, 162), 
        Salt = Color3.fromRGB(86, 94, 78), 
        Sand = Color3.fromRGB(78, 74, 143), 
        Sandstone = Color3.fromRGB(122, 48, 172), 
        Slate = Color3.fromRGB(147, 142, 143), 
        Snow = Color3.fromRGB(195, 199, 218), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }
};
return v3;