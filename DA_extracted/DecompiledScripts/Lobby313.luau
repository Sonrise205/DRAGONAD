local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = {};
local v4 = l_Sonar_0(script.Parent.Utils.LightingTrackerUtils).CreateAmbiences({
    DayAmbience = {
        SoundId = "rbxassetid://9112781689", 
        PlaybackSpeed = 0.5, 
        Volume = 2
    }, 
    NightAmbience = {
        SoundId = "rbxassetid://179507208", 
        PlaybackSpeed = 1, 
        Volume = 1
    }
});
v3.Default = {
    Priority = -100, 
    TweenTime = 3, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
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
        Density = 0.28, 
        Offset = 0, 
        Color = Color3.fromRGB(129, 158, 255), 
        Decay = Color3.fromRGB(147, 235, 255), 
        Glare = 0.1, 
        Haze = 1.28
    }, 
    DepthOfField = {
        FarIntensity = 0.5, 
        FocusDistance = 50, 
        InFocusRadius = 250, 
        NearIntensity = 0, 
        Enabled = true
    }, 
    Clouds = {
        Cover = 0.656, 
        Density = 0.639, 
        Color = Color3.fromRGB(220, 253, 255)
    }, 
    Terrain = {
        Asphalt = Color3.fromRGB(239, 218, 179), 
        Basalt = Color3.fromRGB(71, 73, 112), 
        Brick = Color3.fromRGB(138, 86, 62), 
        Cobblestone = Color3.fromRGB(199, 174, 153), 
        Concrete = Color3.fromRGB(65, 75, 89), 
        CrackedLava = Color3.fromRGB(255, 252, 148), 
        Glacier = Color3.fromRGB(179, 167, 173), 
        Grass = Color3.fromRGB(115, 197, 86), 
        Ground = Color3.fromRGB(206, 150, 129), 
        Ice = Color3.fromRGB(222, 165, 52), 
        LeafyGrass = Color3.fromRGB(81, 153, 59), 
        Limestone = Color3.fromRGB(243, 152, 152), 
        Mud = Color3.fromRGB(204, 137, 75), 
        Pavement = Color3.fromRGB(157, 39, 23), 
        Rock = Color3.fromRGB(144, 136, 130), 
        Salt = Color3.fromRGB(226, 253, 255), 
        Sand = Color3.fromRGB(255, 202, 96), 
        Sandstone = Color3.fromRGB(250, 243, 194), 
        Slate = Color3.fromRGB(98, 97, 116), 
        Snow = Color3.fromRGB(233, 243, 255), 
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
        SunAngularSize = 11, 
        StarCount = 3000, 
        CelestialBodiesShown = true
    }
};
v3.TutorialSelectDragon = {
    Priority = 999999999, 
    TweenTime = 0, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        GeographicLatitude = 0, 
        ExposureCompensation = 0.3, 
        ClockTime = 14
    }, 
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 255, 255), 
        Contrast = 0, 
        Brightness = 0, 
        Saturation = 0
    }, 
    Bloom = {
        Intensity = 0, 
        Size = 56, 
        Threshold = 0.8
    }, 
    Atmosphere = {
        Density = 0, 
        Offset = 0, 
        Color = Color3.fromRGB(129, 158, 255), 
        Decay = Color3.fromRGB(147, 235, 255), 
        Glare = 0, 
        Haze = 0
    }, 
    DepthOfField = {
        FarIntensity = 0.5, 
        FocusDistance = 50, 
        InFocusRadius = 250, 
        NearIntensity = 0, 
        Enabled = false
    }
};
v3.EventHalloween = {
    Priority = 30, 
    TweenTime = 5, 
    Ambience = v4.NightAmbience, 
    DisableDayNight = true, 
    Lighting = {
        Ambient = Color3.fromRGB(98, 98, 98), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(100, 100, 150), 
        ColorShift_Top = Color3.fromRGB(255, 208, 131), 
        OutdoorAmbient = Color3.fromRGB(0, 0, 0), 
        ExposureCompensation = 0.3, 
        ClockTime = 0
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 1, 
        Color = Color3.fromRGB(107, 141, 185)
    }, 
    Atmosphere = {
        Density = 0.28, 
        Offset = 0, 
        Color = Color3.fromRGB(218, 197, 215), 
        Decay = Color3.fromRGB(213, 173, 211), 
        Glare = 0.4, 
        Haze = 2.1
    }
};
v3.EventChristmas = {
    Priority = 30, 
    TweenTime = 5, 
    DisableDayNight = true, 
    Ambience = v4.DayAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(40, 36, 171), 
        ColorShift_Top = Color3.fromRGB(27, 0, 94), 
        OutdoorAmbient = Color3.fromRGB(19, 145, 255), 
        ExposureCompensation = 0.3, 
        ClockTime = 9
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 1, 
        Color = Color3.fromRGB(60, 70, 255)
    }, 
    Atmosphere = {
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(102, 176, 255), 
        Decay = Color3.fromRGB(42, 92, 255), 
        Glare = 0.4, 
        Haze = 2.1
    }, 
    Sky = {
        SkyboxBk = "rbxassetid://5084575798", 
        SkyboxDn = "rbxassetid://5084575916", 
        SkyboxFt = "rbxassetid://5103949679", 
        SkyboxLf = "rbxassetid://5103948542", 
        SkyboxRt = "rbxassetid://5103948784", 
        SkyboxUp = "rbxassetid://5084576400", 
        MoonTextureId = "rbxassetid://6444320592", 
        SunTextureId = "rbxassetid://6196665106", 
        MoonAngularSize = 11, 
        SunAngularSize = 11, 
        StarCount = 3000, 
        CelestialBodiesShown = true
    }
};
v3.Dawn = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.NightAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 160, 83), 
        ExposureCompensation = 0.1, 
        ClockTime = 6.5
    }
};
v3.Day = {
    Priority = 8, 
    TweenTime = 5, 
    Ambience = v4.DayAmbience, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        ExposureCompensation = 0.3, 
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
        OutdoorAmbient = Color3.fromRGB(156, 200, 241), 
        ExposureCompensation = 0.3, 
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
        Haze = 1.6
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
v3.Mountaintop = {
    Priority = 20, 
    TweenTime = 5, 
    Atmosphere = {
        Density = 0.421
    }
};
v3.CaveZone = {
    Priority = 20, 
    TweenTime = 5, 
    Lighting = {
        Brightness = 0.5, 
        EnvironmentDiffuseScale = 0, 
        EnvironmentSpecularScale = 1, 
        ExposureCompensation = 0
    }, 
    Atmosphere = {
        Density = 0.3
    }
};
v3.GreenScreenPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(255, 255, 255), 
        Brightness = 1, 
        ColorShift_Bottom = Color3.fromRGB(255, 255, 255), 
        ColorShift_Top = Color3.fromRGB(255, 255, 255), 
        EnvironmentDiffuseScale = 0, 
        EnvironmentSpecularScale = 0, 
        ExposureCompensation = 0, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 255, 255), 
        Decay = Color3.fromRGB(255, 255, 255), 
        Glare = 0, 
        Haze = 0
    }, 
    Clouds = {
        Cover = 0, 
        Density = 0
    }, 
    Sky = {
        SkyboxBk = "rbxassetid://61831385", 
        SkyboxDn = "rbxassetid://61831385", 
        SkyboxFt = "rbxassetid://61831385", 
        SkyboxLf = "rbxassetid://61831385", 
        SkyboxRt = "rbxassetid://61831385", 
        SkyboxUp = "rbxassetid://61831385", 
        CelestialBodiesShown = false
    }
};
v3.Halloween2021PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(156, 200, 241), 
        ExposureCompensation = 0.3, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(70, 48, 159), 
        Decay = Color3.fromRGB(148, 111, 211), 
        Glare = 0.5, 
        Haze = 2.2
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(42, 37, 84)
    }
};
v3.HarvestPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 140, 58), 
        Decay = Color3.fromRGB(255, 170, 127), 
        Glare = 0.4, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(255, 164, 112)
    }
};
v3.SteampunkPlotTheme = {
    Priority = 100, 
    TweenTime = 1
};
v3.NewYearPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(218, 145, 212), 
        Decay = Color3.fromRGB(213, 173, 211), 
        Glare = 0.6, 
        Haze = 3
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(252, 255, 254)
    }
};
v3.NaturePlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        ExposureCompensation = 0.3, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(149, 244, 255), 
        Decay = Color3.fromRGB(255, 223, 187), 
        Glare = 0.1, 
        Haze = 1.28
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(252, 255, 254)
    }
};
v3.Christmas2021PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(70, 70, 70), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(0, 0, 0), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0.3, 
        ClockTime = 14.5
    }, 
    SunRays = {
        Intensity = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(91, 113, 199), 
        Decay = Color3.fromRGB(122, 180, 216), 
        Glare = 0.4, 
        Haze = 2.1
    }, 
    Sky = {
        CelestialBodiesShown = false
    }
};
v3.Christmas2023PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(98, 98, 98), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(100, 100, 150), 
        ColorShift_Top = Color3.fromRGB(255, 208, 131), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 0.7, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0.3, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.333, 
        Offset = 0, 
        Color = Color3.fromRGB(0, 229, 255), 
        Decay = Color3.fromRGB(255, 255, 255), 
        Glare = 0.6, 
        Haze = 2.2
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(252, 255, 254)
    }
};
v3.Easter2022PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        GeographicLatitude = 0, 
        ExposureCompensation = 0.5, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(237, 103, 255), 
        Decay = Color3.fromRGB(238, 108, 255), 
        Glare = 2, 
        Haze = 1.5
    }, 
    Clouds = {
        Cover = 0.6, 
        Density = 0.5, 
        Color = Color3.fromRGB(91, 8, 150)
    }
};
v3.Easter2023PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(109, 176, 182), 
        Decay = Color3.fromRGB(140, 57, 140), 
        Glare = 0.5, 
        Haze = 2.1
    }
};
v3.EvilLairPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(98, 98, 98), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(0, 0, 0), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        ExposureCompensation = 0, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(208, 126, 54), 
        Decay = Color3.fromRGB(255, 108, 34), 
        Glare = 0.5, 
        Haze = 2.5
    }, 
    Clouds = {
        Cover = 0.7, 
        Density = 0.4, 
        Color = Color3.fromRGB(9, 9, 9)
    }, 
    Sky = {
        SunAngularSize = 2
    }
};
v3.CelestialPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(156, 200, 241), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(0, 0, 0), 
        Decay = Color3.fromRGB(0, 0, 0), 
        Glare = 0, 
        Haze = 0
    }, 
    Clouds = {
        Density = 0
    }, 
    Sky = {
        StarCount = 5000, 
        CelestialBodiesShown = false
    }
};
v3.MetropolisPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(215, 228, 241), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(0, 0, 0), 
        Decay = Color3.fromRGB(0, 0, 0), 
        Glare = 0, 
        Haze = 0
    }, 
    Clouds = {
        Density = 0
    }
};
v3.TropicalBeachPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(191, 191, 191), 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(0, 0, 0), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0, 
        ClockTime = 14.5
    }, 
    Clouds = {
        Cover = 0.656, 
        Density = 0.639, 
        Color = Color3.fromRGB(220, 253, 255)
    }
};
v3.Solstice2022PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(191, 191, 191), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(0, 0, 0), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 218, 181), 
        Decay = Color3.fromRGB(230, 86, 67), 
        Glare = 0.5, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0.65, 
        Density = 0.75, 
        Color = Color3.fromRGB(185, 106, 106)
    }, 
    Sky = {
        SunAngularSize = 15
    }
};
v3.MushroomValleyPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(191, 191, 191), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(51, 0, 255), 
        ColorShift_Top = Color3.fromRGB(107, 253, 255), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0.3, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(74, 42, 255), 
        Decay = Color3.fromRGB(205, 25, 255), 
        Glare = 0.5, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0.65, 
        Density = 0.1, 
        Color = Color3.fromRGB(82, 47, 185)
    }
};
v3.DarkForestPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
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
        Density = 0.33, 
        Offset = 0, 
        Color = Color3.fromRGB(52, 84, 149), 
        Decay = Color3.fromRGB(114, 113, 117), 
        Glare = 0.3, 
        Haze = 1.6
    }
};
v3.ParanoxPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(191, 191, 191), 
        Brightness = 1, 
        ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
        ColorShift_Top = Color3.fromRGB(0, 0, 0), 
        EnvironmentDiffuseScale = 1, 
        EnvironmentSpecularScale = 1, 
        OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
        ExposureCompensation = 0.2, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(67, 255, 82), 
        Decay = Color3.fromRGB(36, 63, 40), 
        Glare = 0.1, 
        Haze = 2.1
    }, 
    Clouds = {
        Density = 0.2, 
        Color = Color3.fromRGB(25, 225, 48)
    }
};
v3.PicnicPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(157, 196, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        ExposureCompensation = 0.2, 
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(255, 179, 180), 
        Decay = Color3.fromRGB(181, 128, 128), 
        Glare = 0.1, 
        Haze = 0
    }
};
v3.StPatricksPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 14.5
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(138, 255, 255), 
        Decay = Color3.fromRGB(76, 91, 140), 
        Glare = 0.25, 
        Haze = 2.1
    }, 
    Clouds = {
        Density = 0.6, 
        Color = Color3.fromRGB(148, 230, 255)
    }
};
v3.CyberShipPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(0, 0, 0), 
        Decay = Color3.fromRGB(0, 0, 0), 
        Glare = 0, 
        Haze = 0
    }, 
    Clouds = {
        Cover = 0
    }, 
    Sky = {
        StarCount = 5000, 
        CelestialBodiesShown = false
    }
};
v3.SolarAltarPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 12.5, 
        GeographicLatitude = 92.922
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(237, 119, 96), 
        Decay = Color3.fromRGB(135, 25, 91), 
        Glare = 0.5, 
        Haze = 2.1
    }, 
    Clouds = {
        Density = 0
    }, 
    Sky = {
        SunAngularSize = 18
    }
};
v3.HalloweenCastlePlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(73, 82, 130), 
        Decay = Color3.fromRGB(89, 213, 139), 
        Glare = 0.4, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0
    }
};
v3.HoneyIslandPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(149, 244, 255), 
        Decay = Color3.fromRGB(255, 223, 187), 
        Glare = 0.1, 
        Haze = 1.28
    }
};
v3.ClassicRobloxPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 12
    }
};
v3.Galaxy2024PlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        Ambient = Color3.fromRGB(78, 55, 153), 
        Brightness = 3, 
        ColorShift_Bottom = Color3.fromRGB(0, 47, 255), 
        ColorShift_Top = Color3.fromRGB(191, 213, 241), 
        OutdoorAmbient = Color3.fromRGB(215, 228, 241), 
        ExposureCompensation = 0, 
        ClockTime = 0
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(0, 0, 0), 
        Decay = Color3.fromRGB(0, 0, 0), 
        Glare = 0, 
        Haze = 0
    }, 
    Clouds = {
        Density = 0
    }
};
v3.SunWorshipPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 12.5, 
        GeographicLatitude = 92.922
    }, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(237, 119, 96), 
        Decay = Color3.fromRGB(135, 25, 91), 
        Glare = 0.5, 
        Haze = 2.1
    }, 
    Clouds = {
        Density = 0
    }, 
    Sky = {
        SunAngularSize = 18
    }
};
v3.CastleGardenPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 0, 
        Ambient = Color3.fromRGB(255, 255, 255), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(27, 0, 94), 
        ColorShift_Top = Color3.fromRGB(255, 195, 160), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
        ExposureCompensation = 0.2
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0, 
        Color = Color3.fromRGB(73, 82, 130), 
        Decay = Color3.fromRGB(89, 213, 139), 
        Glare = 0.4, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0
    }
};
v3.EasterShellPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Atmosphere = {
        Density = 0.3, 
        Offset = 0, 
        Color = Color3.fromRGB(149, 244, 255), 
        Decay = Color3.fromRGB(219, 183, 255), 
        Glare = 0.1, 
        Haze = 1.28
    }
};
v3.PumpkinPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 0, 
        Ambient = Color3.fromRGB(210, 210, 210), 
        Brightness = 2, 
        ColorShift_Bottom = Color3.fromRGB(29, 111, 88), 
        ColorShift_Top = Color3.fromRGB(255, 142, 89), 
        EnvironmentDiffuseScale = 0.5, 
        EnvironmentSpecularScale = 0.4, 
        OutdoorAmbient = Color3.fromRGB(255, 81, 0), 
        ExposureCompensation = 0.2
    }, 
    Atmosphere = {
        Density = 0.35, 
        Offset = 0.1, 
        Color = Color3.fromRGB(193, 100, 58), 
        Decay = Color3.fromRGB(163, 41, 41), 
        Glare = 0.3, 
        Haze = 2.1
    }, 
    Clouds = {
        Cover = 0
    }
};
v3.GingerbreadPlotTheme = {
    Priority = 100, 
    TweenTime = 1, 
    Lighting = {
        ClockTime = 6.5, 
        ColorShift_Bottom = Color3.fromRGB(255, 0, 0), 
        OutdoorAmbient = Color3.fromRGB(185, 185, 185), 
        EnvironmentDiffuseScale = 0, 
        EnvironmentSpecularScale = 0.2, 
        ColorShift_Top = Color3.fromRGB(181, 181, 181), 
        Ambient = Color3.fromRGB(106, 141, 168), 
        Brightness = 1, 
        ExposureCompensation = 0
    }, 
    SunRays = {
        Intensity = 0
    }, 
    Atmosphere = {
        Density = 0.229, 
        Offset = 0, 
        Color = Color3.fromRGB(199, 199, 199), 
        Decay = Color3.fromRGB(216, 216, 216), 
        Glare = 7.19, 
        Haze = 4.06
    }, 
    Sky = {
        CelestialBodiesShown = false
    }
};
return v3;