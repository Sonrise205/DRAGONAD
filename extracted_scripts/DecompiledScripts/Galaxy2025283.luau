local v0 = {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(115, 148, 137), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(70, 49, 88), 
            ColorShift_Top = Color3.fromRGB(74, 132, 135), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(99, 142, 203), 
            ExposureCompensation = 0.2
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0
        }, 
        SunRays = {
            Intensity = 0, 
            Spread = 0
        }, 
        Bloom = {
            Intensity = 0.1, 
            Size = 49, 
            Threshold = 0.8
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(16, 120, 255), 
            Decay = Color3.fromRGB(46, 111, 67), 
            Glare = 1, 
            Haze = 0.2
        }, 
        DepthOfField = {
            FarIntensity = 0, 
            FocusDistance = 0, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(109, 87, 117), 
            Basalt = Color3.fromRGB(40, 40, 50), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(163, 117, 255), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(112, 58, 166), 
            Glacier = Color3.fromRGB(58, 189, 146), 
            Grass = Color3.fromRGB(106, 127, 63), 
            Ground = Color3.fromRGB(102, 92, 59), 
            Ice = Color3.fromRGB(178, 101, 255), 
            LeafyGrass = Color3.fromRGB(185, 115, 255), 
            Limestone = Color3.fromRGB(115, 211, 115), 
            Mud = Color3.fromRGB(33, 54, 53), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(110, 106, 122), 
            Salt = Color3.fromRGB(60, 62, 56), 
            Sand = Color3.fromRGB(165, 139, 188), 
            Sandstone = Color3.fromRGB(72, 86, 113), 
            Slate = Color3.fromRGB(85, 47, 104), 
            Snow = Color3.fromRGB(43, 141, 13), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0
        }, 
        Sky = {
            SkyboxBk = "rbxassetid://13769246741", 
            SkyboxDn = "rbxassetid://13769247490", 
            SkyboxFt = "rbxassetid://13769248275", 
            SkyboxLf = "rbxassetid://13769249179", 
            SkyboxRt = "rbxassetid://13769250326", 
            SkyboxUp = "rbxassetid://13769251246", 
            MoonTextureId = "rbxasset://sky/moon.jpg", 
            SunTextureId = "rbxassetid://17833193705", 
            MoonAngularSize = 0, 
            SunAngularSize = 0, 
            StarCount = 0, 
            CelestialBodiesShown = true
        }
    }, 
    Underground = {
        Priority = 100, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(115, 148, 137), 
            Brightness = 0, 
            ColorShift_Bottom = Color3.fromRGB(70, 49, 88), 
            ColorShift_Top = Color3.fromRGB(74, 132, 135), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(99, 142, 203), 
            ExposureCompensation = 0.2
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(16, 120, 255), 
            Decay = Color3.fromRGB(46, 111, 67), 
            Glare = 1, 
            Haze = 0.2
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0
        }
    }, 
    Nebula = {
        Priority = 50, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(200, 56, 240), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(72, 10, 88), 
            ColorShift_Top = Color3.fromRGB(74, 132, 135), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(99, 142, 203), 
            ExposureCompensation = 0.3
        }, 
        Atmosphere = {
            Density = 0.15, 
            Offset = 0, 
            Color = Color3.fromRGB(65, 4, 130), 
            Decay = Color3.fromRGB(57, 41, 241), 
            Glare = 10, 
            Haze = 0.2
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(224, 185, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0.2
        }, 
        Sky = {
            SunTextureId = "rbxassetid://17833193705", 
            SunAngularSize = 60
        }
    }, 
    MeteorShower = {
        Priority = 99, 
        MusicPlaylist = {
            Name = "MeteorShower", 
            Tracks = {
                {
                    SoundId = "rbxassetid://81162950420085", 
                    Volume = 0.5, 
                    PlaybackSpeed = 1
                }
            }
        }
    }
};
for v1, v2 in v0.Nebula do
    v0.MeteorShower[v1] = v0.MeteorShower[v1] or v2;
end;
v0.SuperchargedUnderground = {
    Priority = 150, 
    TweenTime = 5, 
    Lighting = {
        Ambient = Color3.fromRGB(115, 148, 137), 
        Brightness = 0, 
        ColorShift_Bottom = Color3.fromRGB(70, 49, 88), 
        ColorShift_Top = Color3.fromRGB(74, 132, 135), 
        EnvironmentDiffuseScale = 0.25, 
        EnvironmentSpecularScale = 0.5, 
        OutdoorAmbient = Color3.fromRGB(99, 142, 203), 
        ExposureCompensation = 0.2
    }, 
    Atmosphere = {
        Density = 0.25, 
        Offset = 0, 
        Color = Color3.fromRGB(16, 120, 255), 
        Decay = Color3.fromRGB(46, 111, 67), 
        Glare = 1, 
        Haze = 0.2
    }, 
    ColorCorrection = {
        TintColor = Color3.fromRGB(255, 249, 161), 
        Contrast = 0, 
        Brightness = 0, 
        Saturation = 0
    }, 
    Terrain = {
        Glacier = Color3.fromRGB(189, 126, 24), 
        Limestone = Color3.fromRGB(211, 206, 51)
    }
};
return v0;