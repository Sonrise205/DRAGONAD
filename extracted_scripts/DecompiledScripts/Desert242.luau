local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    DayAmbience = {
        SoundId = "rbxassetid://9114057128", 
        PlaybackSpeed = 1, 
        Volume = 1
    }, 
    NightAmbience = {
        SoundId = "rbxassetid://179507208", 
        PlaybackSpeed = 1, 
        Volume = 1
    }, 
    SandstormAmbience = {
        SoundId = "rbxassetid://1298950649", 
        PlaybackSpeed = 1, 
        Volume = 1
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 175, 138), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(145, 98, 98), 
        ColorShift_Top = Color3.fromRGB(255, 224, 187), 
        EnvironmentDiffuseScale = 0.4, 
        EnvironmentSpecularScale = 0.5, 
        OutdoorAmbient = Color3.fromRGB(225, 219, 142), 
        ExposureCompensation = 0.2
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
        Intensity = 0.2, 
        Size = 56, 
        Threshold = 1.1
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0.25, 
        Color = Color3.fromRGB(255, 155, 125), 
        Decay = Color3.fromRGB(255, 212, 162), 
        Glare = 0.2, 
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
        Cover = 0.45, 
        Density = 0.75, 
        Color = Color3.fromRGB(158, 247, 255)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(75, 60, 62), 
        Basalt = Color3.fromRGB(30, 30, 30), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(132, 99, 78), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(230, 202, 189), 
        Glacier = Color3.fromRGB(70, 131, 131), 
        Grass = Color3.fromRGB(77, 117, 24), 
        Ground = Color3.fromRGB(112, 76, 60), 
        Ice = Color3.fromRGB(99, 71, 57), 
        LeafyGrass = Color3.fromRGB(77, 107, 31), 
        Limestone = Color3.fromRGB(170, 101, 179), 
        Mud = Color3.fromRGB(52, 31, 29), 
        Pavement = Color3.fromRGB(148, 148, 140), 
        Rock = Color3.fromRGB(149, 99, 209), 
        Salt = Color3.fromRGB(163, 116, 85), 
        Sand = Color3.fromRGB(179, 137, 95), 
        Sandstone = Color3.fromRGB(185, 121, 91), 
        Slate = Color3.fromRGB(141, 92, 69), 
        Snow = Color3.fromRGB(207, 207, 207), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.NightAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        ExposureCompensation = 0.2, 
        ClockTime = 6.5
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(129, 158, 255), 
        Decay = Color3.fromRGB(255, 202, 137), 
        Glare = 1, 
        Haze = 2
    }, 
    Clouds = {
        Color = Color3.fromRGB(255, 219, 194)
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.DayAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 175, 138), 
        ExposureCompensation = 0.2, 
        ClockTime = 14
    }
};
v3.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.DayAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(206, 168, 169), 
        ExposureCompensation = 0.1, 
        ClockTime = 17.7
    }, 
    Clouds = {
        Density = 0.75, 
        Color = Color3.fromRGB(107, 141, 185)
    }, 
    Atmosphere = {
        Density = 0.25, 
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
    Ambience = v4.NightAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(129, 194, 255), 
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
        Haze = 1.6
    }
};
v3.Sandstorm = {
    Priority = 20, 
    TweenTime = 5, 
    Ambience = v4.SandstormAmbience, 
    LightingOverlay = "Sandstorm", 
    Clouds = {
        Density = 0
    }, 
    Atmosphere = {
        Density = 0.4, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 155, 125), 
        Decay = Color3.fromRGB(255, 212, 162), 
        Glare = 0.3, 
        Haze = 3
    }
};
v3.BossFight = {
    Priority = 50, 
    TweenTime = 5, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 175, 138), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(145, 98, 98), 
        ColorShift_Top = Color3.fromRGB(255, 224, 187), 
        EnvironmentDiffuseScale = 0.4, 
        EnvironmentSpecularScale = 0.5, 
        OutdoorAmbient = Color3.fromRGB(225, 219, 142), 
        ExposureCompensation = 0.2
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0.25, 
        Color = Color3.fromRGB(255, 155, 125), 
        Decay = Color3.fromRGB(255, 212, 162), 
        Glare = 0.2, 
        Haze = 2
    }
};
return v3;