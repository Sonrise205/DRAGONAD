local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("InstanceUtils");
local v4 = {};
local v5 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    WindAmbience = {
        SoundId = "rbxassetid://9112781689", 
        PlaybackSpeed = 0.5, 
        Volume = 2
    }
});
v4.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 255, 255), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(245, 208, 187), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(255, 231, 0), 
        ExposureCompensation = 0.3, 
        ClockTime = 12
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
        Density = 0.22, 
        Offset = 0.4, 
        Color = Color3.fromRGB(238, 131, 0), 
        Decay = Color3.fromRGB(139, 198, 242), 
        Glare = 1, 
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
        Density = 1, 
        Color = Color3.fromRGB(92, 160, 224)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(23, 64, 77), 
        Basalt = Color3.fromRGB(73, 125, 60), 
        Brick = Color3.fromRGB(138, 97, 73), 
        Cobblestone = Color3.fromRGB(134, 134, 118), 
        Concrete = Color3.fromRGB(152, 152, 152), 
        CrackedLava = Color3.fromRGB(255, 200, 88), 
        Glacier = Color3.fromRGB(221, 228, 229), 
        Grass = Color3.fromRGB(111, 126, 62), 
        Ground = Color3.fromRGB(140, 130, 104), 
        Ice = Color3.fromRGB(37, 62, 85), 
        LeafyGrass = Color3.fromRGB(150, 170, 95), 
        Limestone = Color3.fromRGB(236, 253, 119), 
        Mud = Color3.fromRGB(181, 157, 65), 
        Pavement = Color3.fromRGB(98, 104, 108), 
        Rock = Color3.fromRGB(99, 100, 102), 
        Salt = Color3.fromRGB(220, 193, 214), 
        Sand = Color3.fromRGB(184, 172, 135), 
        Sandstone = Color3.fromRGB(209, 25, 103), 
        Slate = Color3.fromRGB(60, 60, 60), 
        Snow = Color3.fromRGB(235, 253, 255), 
        WoodPlanks = Color3.fromRGB(172, 148, 108)
    }, 
    Blur = {
        Size = 0
    }
};
v4.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v5.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(242, 207, 0), 
        ColorShift_Bottom = Color3.fromRGB(0, 42, 233), 
        ColorShift_Top = Color3.fromRGB(199, 247, 239), 
        OutdoorAmbient = Color3.fromRGB(252, 247, 253), 
        ClockTime = 8
    }, 
    Atmosphere = {
        Density = 0.24, 
        Offset = 1, 
        Color = Color3.fromRGB(248, 145, 0), 
        Decay = Color3.fromRGB(166, 204, 234), 
        Glare = 0.8, 
        Haze = 2.3
    }, 
    Clouds = {
        Cover = 0.66, 
        Density = 1, 
        Color = Color3.fromRGB(92, 99, 128)
    }
};
v4.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v5.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(174, 174, 174), 
        ExposureCompensation = 0.3, 
        ClockTime = 12
    }
};
v4.Dusk = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v5.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(242, 207, 0), 
        ColorShift_Bottom = Color3.fromRGB(0, 37, 238), 
        ColorShift_Top = Color3.fromRGB(255, 181, 0), 
        OutdoorAmbient = Color3.fromRGB(255, 243, 109), 
        ClockTime = 17
    }, 
    Atmosphere = {
        Density = 0.24, 
        Offset = 0.3, 
        Color = Color3.fromRGB(248, 145, 0), 
        Decay = Color3.fromRGB(176, 131, 235), 
        Glare = 0.8, 
        Haze = 2.3
    }, 
    Clouds = {
        Cover = 0.66, 
        Density = 1, 
        Color = Color3.fromRGB(115, 56, 25)
    }
};
v4.Night = {
    Priority = 15, 
    TweenTime = 5, 
    Ambience = v5.WindAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(0, 161, 246), 
        ColorShift_Bottom = Color3.fromRGB(255, 216, 0), 
        ColorShift_Top = Color3.fromRGB(255, 226, 141), 
        ClockTime = 22
    }, 
    Atmosphere = {
        Density = 0.285, 
        Offset = 0.1, 
        Color = Color3.fromRGB(85, 235, 248), 
        Decay = Color3.fromRGB(159, 203, 253), 
        Glare = 1, 
        Haze = 2
    }, 
    Clouds = {
        Cover = 0, 
        Density = 0, 
        Color = Color3.fromRGB(0, 0, 0)
    }
};
local l_Soundtrack_0 = l_SoundService_0:WaitForChild("Soundtrack");
local v7 = v3.Create("EqualizerSoundEffect", {
    Enabled = false, 
    HighGain = -26, 
    LowGain = 0.1, 
    MidGain = -7.1, 
    Priority = 0, 
    Parent = l_Soundtrack_0
});
v4.KiriFog = {
    Priority = 20, 
    TweenTime = 10, 
    Ambience = v5.WindAmbience, 
    LightingOverlay = "KiriFog", 
    Lighting = {
        Ambient = Color3.fromRGB(0, 103, 203), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(121, 0, 255), 
        EnvironmentDiffuseScale = 0, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(0, 0, 0), 
        ExposureCompensation = 0.3, 
        ClockTime = 13
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0.2, 
        Color = Color3.fromRGB(209, 166, 211), 
        Decay = Color3.fromRGB(145, 190, 241), 
        Glare = 1, 
        Haze = 1.35
    }, 
    Clouds = {
        Cover = 1, 
        Density = 0.2, 
        Color = Color3.fromRGB(14, 24, 75)
    }, 
    OnStart = function() --[[ Line: 243 ]] --[[ Name: OnStart ]]
        -- upvalues: v7 (copy)
        v7.Enabled = true;
    end, 
    OnStop = function() --[[ Line: 246 ]] --[[ Name: OnStop ]]
        -- upvalues: v7 (copy)
        v7.Enabled = false;
    end
};
v4.Boss = {
    Priority = 999, 
    TweenTime = 10, 
    LightingOverlay = ""
};
return v4;