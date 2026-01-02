local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    CricketsAmbience = {
        SoundId = "rbxassetid://9063114466", 
        PlaybackSpeed = 1, 
        Volume = 0.8
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(189, 216, 90), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(85, 85, 127), 
        ColorShift_Top = Color3.fromRGB(125, 188, 255), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(135, 212, 166), 
        ExposureCompensation = 0.3
    }, 
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 255, 255), 
        Contrast = 0, 
        Brightness = 0, 
        Saturation = 0
    }, 
    SunRays = {
        Intensity = 0.007, 
        Spread = 0.2
    }, 
    Bloom = {
        Intensity = 0.2, 
        Size = 19, 
        Threshold = 1.1
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(128, 255, 149), 
        Decay = Color3.fromRGB(147, 235, 255), 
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
        Cover = 0.75, 
        Density = 0.33, 
        Color = Color3.fromRGB(151, 193, 255)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(51, 53, 45), 
        Basalt = Color3.fromRGB(30, 30, 37), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(74, 63, 56), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(232, 156, 74), 
        Glacier = Color3.fromRGB(106, 82, 65), 
        Grass = Color3.fromRGB(75, 91, 76), 
        Ground = Color3.fromRGB(93, 69, 58), 
        Ice = Color3.fromRGB(129, 194, 224), 
        LeafyGrass = Color3.fromRGB(69, 83, 64), 
        Limestone = Color3.fromRGB(76, 64, 59), 
        Mud = Color3.fromRGB(23, 30, 21), 
        Pavement = Color3.fromRGB(140, 101, 94), 
        Rock = Color3.fromRGB(102, 108, 111), 
        Salt = Color3.fromRGB(11, 26, 20), 
        Sand = Color3.fromRGB(39, 53, 45), 
        Sandstone = Color3.fromRGB(68, 84, 74), 
        Slate = Color3.fromRGB(19, 77, 70), 
        Snow = Color3.fromRGB(195, 199, 218), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.CricketsAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        OutdoorAmbient = Color3.fromRGB(212, 126, 68), 
        ExposureCompensation = 0.2, 
        ClockTime = 6.5
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(129, 158, 255), 
        Decay = Color3.fromRGB(147, 235, 255), 
        Glare = 1, 
        Haze = 2
    }, 
    Clouds = {
        Color = Color3.fromRGB(205, 205, 255)
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.CricketsAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(189, 216, 90), 
        OutdoorAmbient = Color3.fromRGB(135, 212, 166), 
        ExposureCompensation = 0.3, 
        ClockTime = 14
    }
};
v3.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.CricketsAmbience, 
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
        Density = 0.33, 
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
    Ambience = v4.CricketsAmbience, 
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
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(89, 142, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.3, 
        Haze = 1.6
    }
};
return v3;