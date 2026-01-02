local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    UnderwaterAmbience = {
        SoundId = "rbxassetid://9063213133", 
        PlaybackSpeed = 1, 
        Volume = 0.6
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(120, 142, 176), 
        Brightness = 1, 
        ColorShift_Bottom = Color3.fromRGB(46, 106, 170), 
        ColorShift_Top = Color3.fromRGB(178, 133, 255), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(59, 133, 212), 
        GeographicLatitude = 0, 
        ExposureCompensation = 0
    }, 
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 255, 255), 
        Contrast = 0, 
        Brightness = 0, 
        Saturation = 0.3
    }, 
    SunRays = {
        Intensity = 0.035, 
        Spread = 0.2
    }, 
    Bloom = {
        Intensity = 0.1, 
        Size = 56, 
        Threshold = 0.8
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(146, 142, 255), 
        Decay = Color3.fromRGB(101, 255, 250), 
        Glare = 0.3, 
        Haze = 2.4
    }, 
    DepthOfField = {
        FarIntensity = 0.5, 
        FocusDistance = 50, 
        InFocusRadius = 250, 
        NearIntensity = 0, 
        Enabled = true
    }, 
    Clouds = {
        Cover = 0, 
        Density = 0, 
        Color = Color3.fromRGB(255, 255, 255)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(115, 123, 107), 
        Basalt = Color3.fromRGB(30, 30, 37), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(132, 123, 90), 
        Concrete = Color3.fromRGB(127, 102, 63), 
        CrackedLava = Color3.fromRGB(232, 156, 74), 
        Glacier = Color3.fromRGB(46, 150, 141), 
        Grass = Color3.fromRGB(14, 106, 32), 
        Ground = Color3.fromRGB(102, 92, 59), 
        Ice = Color3.fromRGB(21, 77, 167), 
        LeafyGrass = Color3.fromRGB(55, 94, 24), 
        Limestone = Color3.fromRGB(149, 124, 107), 
        Mud = Color3.fromRGB(39, 39, 47), 
        Pavement = Color3.fromRGB(148, 148, 140), 
        Rock = Color3.fromRGB(102, 108, 111), 
        Salt = Color3.fromRGB(68, 85, 31), 
        Sand = Color3.fromRGB(143, 126, 95), 
        Sandstone = Color3.fromRGB(137, 90, 71), 
        Slate = Color3.fromRGB(63, 127, 107), 
        Snow = Color3.fromRGB(195, 199, 218), 
        WoodPlanks = Color3.fromRGB(139, 109, 79)
    }, 
    Blur = {
        Size = 0
    }, 
    Sky = {
        SkyboxBk = "http://www.roblox.com/asset/?id=6859783821", 
        SkyboxDn = "http://www.roblox.com/asset/?id=6859783821", 
        SkyboxFt = "http://www.roblox.com/asset/?id=6859783821", 
        SkyboxLf = "http://www.roblox.com/asset/?id=6859783821", 
        SkyboxRt = "http://www.roblox.com/asset/?id=6859783821", 
        SkyboxUp = "http://www.roblox.com/asset/?id=6859783821", 
        MoonTextureId = "rbxasset://sky/moon.jpg", 
        SunTextureId = "rbxasset://sky/sun.jpg", 
        MoonAngularSize = 11, 
        SunAngularSize = 21, 
        StarCount = 0, 
        CelestialBodiesShown = false
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.UnderwaterAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        OutdoorAmbient = Color3.fromRGB(255, 175, 129), 
        ClockTime = 6.5
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(185, 185, 185), 
        Decay = Color3.fromRGB(101, 255, 250), 
        Glare = 0.3, 
        Haze = 2.4
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.UnderwaterAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(120, 142, 176), 
        ClockTime = 14
    }
};
v3.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.UnderwaterAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(130, 92, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(170, 255, 255), 
        ColorShift_Top = Color3.fromRGB(255, 167, 43), 
        OutdoorAmbient = Color3.fromRGB(51, 109, 202), 
        ExposureCompensation = 0.2, 
        ClockTime = 17.6
    }, 
    Clouds = {
        Density = 0.5, 
        Color = Color3.fromRGB(82, 153, 175)
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(139, 116, 255), 
        Decay = Color3.fromRGB(112, 150, 255), 
        Glare = 0.3, 
        Haze = 2.4
    }
};
v3.Night = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v4.UnderwaterAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(96, 146, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(95, 144, 207), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(89, 142, 255), 
        Decay = Color3.fromRGB(248, 247, 255), 
        Glare = 0.3, 
        Haze = 2.4
    }
};
return v3;