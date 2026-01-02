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
        Ambient = Color3.fromRGB(61, 114, 143), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(85, 85, 127), 
        ColorShift_Top = Color3.fromRGB(255, 191, 145), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(181, 169, 198), 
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
        Spread = 0.35
    }, 
    Bloom = {
        Intensity = 0.2, 
        Size = 19, 
        Threshold = 1
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(56, 222, 255), 
        Decay = Color3.fromRGB(247, 199, 255), 
        Glare = 0.4, 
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
        Cover = 0.629, 
        Density = 1, 
        Color = Color3.fromRGB(255, 143, 133)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(74, 114, 152), 
        Basalt = Color3.fromRGB(30, 30, 37), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(158, 143, 131), 
        Concrete = Color3.fromRGB(194, 194, 194), 
        CrackedLava = Color3.fromRGB(0, 131, 191), 
        Glacier = Color3.fromRGB(102, 102, 102), 
        Grass = Color3.fromRGB(69, 148, 172), 
        Ground = Color3.fromRGB(104, 94, 88), 
        Ice = Color3.fromRGB(218, 54, 54), 
        LeafyGrass = Color3.fromRGB(88, 144, 158), 
        Limestone = Color3.fromRGB(161, 142, 142), 
        Mud = Color3.fromRGB(53, 50, 52), 
        Pavement = Color3.fromRGB(138, 168, 175), 
        Rock = Color3.fromRGB(30, 7, 7), 
        Salt = Color3.fromRGB(17, 16, 15), 
        Sand = Color3.fromRGB(143, 126, 95), 
        Sandstone = Color3.fromRGB(65, 58, 40), 
        Slate = Color3.fromRGB(183, 229, 215), 
        Snow = Color3.fromRGB(218, 152, 210), 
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
        ClockTime = 6.5
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 178, 115), 
        Decay = Color3.fromRGB(255, 196, 219), 
        Glare = 0.5, 
        Haze = 2
    }, 
    Clouds = {
        Color = Color3.fromRGB(255, 140, 83)
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(61, 114, 143), 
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
        Color = Color3.fromRGB(185, 125, 110)
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(139, 116, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.4, 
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
        OutdoorAmbient = Color3.fromRGB(118, 151, 241), 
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
        Color = Color3.fromRGB(17, 69, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.4, 
        Haze = 2
    }
};
v3.SpiritAltar = {
    Priority = 25, 
    TweenTime = 5, 
    Lighting = {
        Ambient = Color3.fromRGB(114, 64, 223), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(13, 63, 241), 
        ColorShift_Top = Color3.fromRGB(82, 233, 241), 
        OutdoorAmbient = Color3.fromRGB(118, 151, 241)
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(162, 53, 181), 
        Decay = Color3.fromRGB(206, 189, 255), 
        Glare = 0.5, 
        Haze = 2
    }
};
v3.AncientRuins = {
    Priority = 25, 
    TweenTime = 5, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(118, 151, 241), 
        ExposureCompensation = 0
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(162, 53, 181), 
        Decay = Color3.fromRGB(206, 189, 255), 
        Glare = 0.5, 
        Haze = 2
    }
};
return v3;