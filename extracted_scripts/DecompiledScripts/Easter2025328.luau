local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(153, 167, 255), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(100, 100, 150), 
            ColorShift_Top = Color3.fromRGB(255, 208, 131), 
            EnvironmentDiffuseScale = 0.2, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(153, 173, 193), 
            ExposureCompensation = 0.4
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0
        }, 
        SunRays = {
            Intensity = 0.01, 
            Spread = 0.1
        }, 
        Bloom = {
            Intensity = 1, 
            Size = 24, 
            Threshold = 2
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(218, 197, 215), 
            Decay = Color3.fromRGB(213, 173, 211), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        DepthOfField = {
            FarIntensity = 0, 
            FocusDistance = 0, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }, 
        Clouds = {
            Cover = 0.6, 
            Density = 0.7, 
            Color = Color3.fromRGB(237, 148, 255)
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(161, 152, 155), 
            Basalt = Color3.fromRGB(60, 60, 74), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(223, 196, 194), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(0, 0, 0), 
            Glacier = Color3.fromRGB(186, 118, 23), 
            Grass = Color3.fromRGB(98, 223, 133), 
            Ground = Color3.fromRGB(255, 179, 176), 
            Ice = Color3.fromRGB(186, 118, 23), 
            LeafyGrass = Color3.fromRGB(83, 255, 155), 
            Limestone = Color3.fromRGB(86, 47, 43), 
            Mud = Color3.fromRGB(255, 156, 164), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(94, 102, 111), 
            Salt = Color3.fromRGB(105, 186, 156), 
            Sand = Color3.fromRGB(143, 126, 95), 
            Sandstone = Color3.fromRGB(71, 56, 47), 
            Slate = Color3.fromRGB(80, 84, 111), 
            Snow = Color3.fromRGB(195, 199, 218), 
            WoodPlanks = Color3.fromRGB(139, 109, 79), 
            WaterColor = Color3.fromRGB(149, 123, 255), 
            WaterReflectance = 1, 
            WaterTransparency = 0.6, 
            WaterWaveSize = 0.15, 
            WaterWaveSpeed = 10
        }, 
        Blur = {
            Size = 0
        }
    }, 
    HoneyZone = {
        Priority = 10, 
        TweenTime = 5, 
        Lighting = {
            OutdoorAmbient = Color3.fromRGB(255, 168, 29)
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(89, 142, 255), 
            Decay = Color3.fromRGB(248, 247, 255), 
            Glare = 0.3, 
            Haze = 1.6
        }, 
        Terrain = {
            Grass = Color3.fromRGB(98, 223, 133), 
            WaterColor = Color3.fromRGB(255, 117, 48), 
            WaterReflectance = 0, 
            WaterTransparency = 0, 
            WaterWaveSize = 0.15, 
            WaterWaveSpeed = 10
        }
    }, 
    SnailZone = {
        Priority = 10, 
        TweenTime = 5, 
        Lighting = {
            ColorShift_Bottom = Color3.fromRGB(100, 100, 150), 
            ColorShift_Top = Color3.fromRGB(255, 208, 131), 
            OutdoorAmbient = Color3.fromRGB(132, 153, 54)
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 1, 
            Color = Color3.fromRGB(147, 218, 161), 
            Decay = Color3.fromRGB(205, 213, 119)
        }, 
        Clouds = {
            Cover = 0.6, 
            Density = 0.7, 
            Color = Color3.fromRGB(174, 248, 255)
        }
    }, 
    Caves = {
        Priority = 20, 
        TweenTime = 1, 
        Ambience = l_SoundService_0:WaitForChild("CaveAmbience"), 
        Lighting = {
            Brightness = 0, 
            ExposureCompensation = 0, 
            ClockTime = 6.5
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(34, 0, 61)
        }
    }, 
    Dungeon = {
        Priority = 20, 
        TweenTime = 1, 
        Ambience = l_SoundService_0:WaitForChild("CaveAmbience"), 
        Lighting = {
            Brightness = 0, 
            ClockTime = 6.5
        }
    }, 
    ArangaEggParty = {
        Priority = 50, 
        TweenTime = 5, 
        Lighting = {
            Brightness = 2, 
            ExposureCompensation = 0.4
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 1, 
            Color = Color3.fromRGB(207, 47, 218), 
            Decay = Color3.fromRGB(213, 173, 211)
        }
    }, 
    Dawn = {
        Priority = 8, 
        TweenTime = 5, 
        Ambience = l_SoundService_0:WaitForChild("NightAmbience"), 
        Lighting = {
            Ambient = Color3.fromRGB(255, 160, 83), 
            ExposureCompensation = 0.1, 
            ClockTime = 6.5
        }
    }, 
    Day = {
        Priority = 8, 
        TweenTime = 5, 
        Ambience = l_SoundService_0:WaitForChild("DayAmbience"), 
        Lighting = {
            Ambient = Color3.fromRGB(153, 167, 255), 
            ExposureCompensation = 0.4, 
            ClockTime = 14
        }
    }, 
    Dusk = {
        Priority = 15, 
        TweenTime = 5, 
        Ambience = l_SoundService_0:WaitForChild("DayAmbience"), 
        Lighting = {
            Ambient = Color3.fromRGB(8, 0, 94), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(0, 2, 94), 
            ColorShift_Top = Color3.fromRGB(60, 15, 197), 
            OutdoorAmbient = Color3.fromRGB(144, 128, 209), 
            ClockTime = 17.5
        }, 
        Clouds = {
            Density = 0.75, 
            Color = Color3.fromRGB(93, 81, 185)
        }
    }, 
    Night = {
        Priority = 15, 
        TweenTime = 5, 
        Ambience = l_SoundService_0:WaitForChild("NightAmbience"), 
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
    }, 
    BossRoom = {
        Priority = 150, 
        TweenTime = 5, 
        Lighting = {
            Brightness = 0.5, 
            Ambient = Color3.fromRGB(153, 167, 255), 
            ColorShift_Top = Color3.fromRGB(166, 102, 255), 
            OutdoorAmbient = Color3.fromRGB(153, 173, 193), 
            ClockTime = 6.5, 
            ExposureCompensation = 0.4
        }, 
        Atmosphere = {
            Density = 0.316, 
            Offset = 0, 
            Color = Color3.fromRGB(207, 47, 218), 
            Decay = Color3.fromRGB(213, 173, 211), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        Terrain = {
            Glacier = Color3.fromRGB(109, 65, 255), 
            WaterColor = Color3.fromRGB(255, 117, 48), 
            WaterReflectance = 0, 
            WaterTransparency = 0, 
            WaterWaveSize = 0.15, 
            WaterWaveSpeed = 10
        }
    }, 
    BossRoomDanger = {
        Priority = 1600, 
        TweenTime = 5, 
        Lighting = {
            Brightness = 0.5, 
            Ambient = Color3.fromRGB(153, 167, 255), 
            ColorShift_Top = Color3.fromRGB(166, 102, 255), 
            OutdoorAmbient = Color3.fromRGB(142, 97, 255), 
            ClockTime = 6.5, 
            ExposureCompensation = 0
        }, 
        Atmosphere = {
            Density = 0.316, 
            Offset = 0, 
            Color = Color3.fromRGB(207, 47, 218), 
            Decay = Color3.fromRGB(0, 0, 0), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        Terrain = {
            Glacier = Color3.fromRGB(109, 65, 255), 
            WaterColor = Color3.fromRGB(255, 117, 48), 
            WaterReflectance = 0, 
            WaterTransparency = 0, 
            WaterWaveSize = 0.15, 
            WaterWaveSpeed = 10
        }
    }, 
    BossRoomPurified = {
        Priority = 151, 
        TweenTime = 5, 
        Lighting = {
            Brightness = 0.5, 
            Ambient = Color3.fromRGB(153, 167, 255), 
            ColorShift_Top = Color3.fromRGB(166, 102, 255), 
            OutdoorAmbient = Color3.fromRGB(153, 173, 193), 
            ClockTime = 6.5
        }, 
        Atmosphere = {
            Density = 0.316, 
            Offset = 0, 
            Color = Color3.fromRGB(207, 47, 218), 
            Decay = Color3.fromRGB(213, 173, 211), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        Terrain = {
            Glacier = Color3.fromRGB(255, 117, 48), 
            WaterColor = Color3.fromRGB(255, 117, 48), 
            WaterReflectance = 0, 
            WaterTransparency = 0, 
            WaterWaveSize = 0.15, 
            WaterWaveSpeed = 10
        }
    }
};