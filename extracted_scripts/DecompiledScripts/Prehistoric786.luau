local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    WindAmbience = {
        SoundId = "rbxassetid://9112781689", 
        PlaybackSpeed = 0.5, 
        Volume = 2
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(175, 110, 111), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(86, 61, 39), 
        ColorShift_Top = Color3.fromRGB(49, 155, 220), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(76, 62, 148), 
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
        Intensity = 0.2, 
        Size = 19, 
        Threshold = 1.1
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(148, 148, 186), 
        Decay = Color3.fromRGB(86, 86, 108), 
        Glare = 0.3, 
        Haze = 2
    }, 
    DepthOfField = {
        FarIntensity = 0.5, 
        FocusDistance = 50, 
        InFocusRadius = 250, 
        NearIntensity = 0, 
        Enabled = true
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(194, 171, 118)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(69, 74, 64), 
        Basalt = Color3.fromRGB(30, 30, 37), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(132, 123, 90), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(255, 200, 88), 
        Glacier = Color3.fromRGB(101, 176, 234), 
        Grass = Color3.fromRGB(100, 126, 43), 
        Ground = Color3.fromRGB(102, 92, 59), 
        Ice = Color3.fromRGB(50, 11, 83), 
        LeafyGrass = Color3.fromRGB(151, 129, 157), 
        Limestone = Color3.fromRGB(109, 66, 55), 
        Mud = Color3.fromRGB(29, 15, 4), 
        Pavement = Color3.fromRGB(148, 148, 140), 
        Rock = Color3.fromRGB(102, 108, 111), 
        Salt = Color3.fromRGB(59, 34, 198), 
        Sand = Color3.fromRGB(143, 126, 95), 
        Sandstone = Color3.fromRGB(99, 64, 50), 
        Slate = Color3.fromRGB(0, 0, 0), 
        Snow = Color3.fromRGB(165, 135, 170), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        ExposureCompensation = 0.2, 
        ClockTime = 7
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(129, 158, 255), 
        Decay = Color3.fromRGB(255, 200, 133), 
        Glare = 0.3, 
        Haze = 2
    }, 
    Clouds = {
        Color = Color3.fromRGB(156, 134, 119)
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(175, 110, 111), 
        ExposureCompensation = 0.3, 
        ClockTime = 14
    }
};
v3.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(156, 200, 241), 
        ExposureCompensation = 0.2, 
        ClockTime = 17.7
    }, 
    Clouds = {
        Density = 0.75, 
        Color = Color3.fromRGB(98, 91, 109)
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(139, 116, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.3, 
        Haze = 2
    }
};
v3.Night = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(156, 200, 241), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Clouds = {
        Density = 0.1, 
        Color = Color3.fromRGB(49, 63, 93)
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(66, 106, 188), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.3, 
        Haze = 1.6
    }
};
return v3;