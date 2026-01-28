local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    HeavyWindAmbience = {
        SoundId = "rbxassetid://596046130", 
        PlaybackSpeed = 0.75, 
        Volume = 0.4
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(71, 0, 113), 
        Brightness = 1, 
        ColorShift_Bottom = Color3.fromRGB(170, 255, 255), 
        ColorShift_Top = Color3.fromRGB(220, 239, 255), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(225, 249, 255), 
        GeographicLatitude = 0, 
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
        Spread = 0.67
    }, 
    Bloom = {
        Intensity = 0.1, 
        Size = 56, 
        Threshold = 0.8
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(10, 141, 255), 
        Decay = Color3.fromRGB(170, 255, 255), 
        Glare = 0.3, 
        Haze = 2.5
    }, 
    DepthOfField = {
        FarIntensity = 0.5, 
        FocusDistance = 50, 
        InFocusRadius = 250, 
        NearIntensity = 0, 
        Enabled = true
    }, 
    Clouds = {
        Cover = 0.75, 
        Density = 1, 
        Color = Color3.fromRGB(111, 142, 255)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(119, 141, 140), 
        Basalt = Color3.fromRGB(47, 255, 238), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(97, 132, 124), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(39, 164, 197), 
        Glacier = Color3.fromRGB(90, 255, 238), 
        Grass = Color3.fromRGB(130, 171, 173), 
        Ground = Color3.fromRGB(204, 198, 178), 
        Ice = Color3.fromRGB(148, 204, 220), 
        LeafyGrass = Color3.fromRGB(255, 251, 222), 
        Limestone = Color3.fromRGB(210, 218, 221), 
        Mud = Color3.fromRGB(84, 73, 59), 
        Pavement = Color3.fromRGB(148, 148, 140), 
        Rock = Color3.fromRGB(111, 115, 122), 
        Salt = Color3.fromRGB(189, 200, 213), 
        Sand = Color3.fromRGB(144, 217, 205), 
        Sandstone = Color3.fromRGB(184, 150, 130), 
        Slate = Color3.fromRGB(126, 130, 135), 
        Snow = Color3.fromRGB(243, 251, 255), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }, 
    Sky = {
        SkyboxBk = "rbxassetid://6444884337", 
        SkyboxDn = "rbxassetid://16417109217", 
        SkyboxFt = "rbxassetid://6444884337", 
        SkyboxLf = "rbxassetid://6444884337", 
        SkyboxRt = "rbxassetid://6444884337", 
        SkyboxUp = "rbxassetid://16417109487", 
        MoonTextureId = "rbxassetid://6444320592", 
        SunTextureId = "rbxassetid://6196665106", 
        MoonAngularSize = 11, 
        SunAngularSize = 21, 
        StarCount = 3000, 
        CelestialBodiesShown = true
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.HeavyWindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        OutdoorAmbient = Color3.fromRGB(255, 175, 129), 
        ExposureCompensation = 0.1, 
        ClockTime = 6.5
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 120, 196), 
        Decay = Color3.fromRGB(253, 255, 128), 
        Glare = 0.3, 
        Haze = 2.5
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.HeavyWindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(71, 0, 113), 
        ExposureCompensation = 0.3, 
        ClockTime = 14
    }
};
v3.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.HeavyWindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(170, 255, 255), 
        ColorShift_Top = Color3.fromRGB(255, 167, 43), 
        OutdoorAmbient = Color3.fromRGB(131, 169, 202), 
        ExposureCompensation = 0.2, 
        ClockTime = 17.7
    }, 
    Clouds = {
        Density = 0.5, 
        Color = Color3.fromRGB(82, 153, 175)
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(139, 116, 255), 
        Decay = Color3.fromRGB(255, 238, 153), 
        Glare = 0.3, 
        Haze = 3
    }
};
v3.Night = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.HeavyWindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(95, 144, 207), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Clouds = {
        Density = 0.1, 
        Color = Color3.fromRGB(49, 63, 93)
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(89, 142, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.3, 
        Haze = 2.1
    }
};
return v3;