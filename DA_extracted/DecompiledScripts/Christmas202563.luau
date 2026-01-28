local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Table");
local v3 = {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(122, 122, 122), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(0, 0, 0), 
            ColorShift_Top = Color3.fromRGB(0, 0, 0), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(70, 70, 70), 
            ExposureCompensation = 0
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0
        }, 
        Bloom = {
            Intensity = 0.2, 
            Size = 10, 
            Threshold = 1.104
        }, 
        Atmosphere = {
            Density = 0.4, 
            Offset = 0, 
            Color = Color3.fromRGB(115, 185, 199), 
            Decay = Color3.fromRGB(115, 176, 255), 
            Glare = 0.2, 
            Haze = 2.1
        }, 
        DepthOfField = {
            FarIntensity = 0.75, 
            FocusDistance = 80, 
            InFocusRadius = 250, 
            NearIntensity = 0
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(115, 123, 107), 
            Basalt = Color3.fromRGB(30, 30, 37), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(215, 185, 154), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(0, 4, 232), 
            Glacier = Color3.fromRGB(101, 176, 234), 
            Grass = Color3.fromRGB(117, 100, 58), 
            Ground = Color3.fromRGB(255, 206, 177), 
            Ice = Color3.fromRGB(1, 56, 255), 
            LeafyGrass = Color3.fromRGB(115, 132, 74), 
            Limestone = Color3.fromRGB(206, 173, 148), 
            Mud = Color3.fromRGB(58, 46, 36), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(85, 81, 72), 
            Salt = Color3.fromRGB(198, 189, 181), 
            Sand = Color3.fromRGB(143, 126, 95), 
            Sandstone = Color3.fromRGB(137, 90, 71), 
            Slate = Color3.fromRGB(124, 129, 142), 
            Snow = Color3.fromRGB(233, 239, 254), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0
        }, 
        Sky = {
            SkyboxBk = "rbxassetid://5084575798", 
            SkyboxDn = "rbxassetid://5084575916", 
            SkyboxFt = "rbxassetid://5103949679", 
            SkyboxLf = "rbxassetid://5103948542", 
            SkyboxRt = "rbxassetid://5103948784", 
            SkyboxUp = "rbxassetid://5084576400", 
            MoonTextureId = "rbxasset://sky/moon.jpg", 
            SunTextureId = "rbxasset://sky/sun.jpg", 
            MoonAngularSize = 11, 
            SunAngularSize = 13, 
            StarCount = 3000, 
            CelestialBodiesShown = false
        }
    }, 
    Blizzard = {
        Priority = 51, 
        TweenTime = 3, 
        Ambience = "BlizzardAmbience", 
        Lighting = {
            Ambient = Color3.fromRGB(122, 122, 122), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(20, 62, 139), 
            ColorShift_Top = Color3.fromRGB(179, 237, 255), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(60, 146, 193), 
            ExposureCompensation = 0
        }, 
        Atmosphere = {
            Density = 0.4, 
            Offset = 0, 
            Color = Color3.fromRGB(115, 185, 199), 
            Decay = Color3.fromRGB(255, 255, 255), 
            Glare = 0.7, 
            Haze = 2.1
        }
    }, 
    Town = {
        Priority = 50, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(0, 0, 0), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(122, 23, 139), 
            ColorShift_Top = Color3.fromRGB(239, 151, 255), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(123, 172, 193), 
            ExposureCompensation = 0
        }, 
        Atmosphere = {
            Density = 0.35, 
            Offset = 0, 
            Color = Color3.fromRGB(115, 185, 199), 
            Decay = Color3.fromRGB(115, 176, 255), 
            Glare = 0.2, 
            Haze = 2.1
        }
    }, 
    EventEggSpawned = {
        Priority = 80, 
        TweenTime = 3, 
        Atmosphere = {
            Color = Color3.fromRGB(207, 0, 214), 
            Decay = Color3.fromRGB(0, 89, 255)
        }
    }, 
    WinterPresent = {
        Priority = 90, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(0, 0, 0), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(139, 7, 128), 
            ColorShift_Top = Color3.fromRGB(117, 214, 255), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(109, 91, 179), 
            ExposureCompensation = -0.2, 
            ClockTime = 0
        }, 
        Atmosphere = {
            Density = 0.239, 
            Offset = 0, 
            Color = Color3.fromRGB(115, 199, 164), 
            Decay = Color3.fromRGB(126, 199, 255)
        }, 
        ColorCorrection = {
            Contrast = 0.1, 
            Saturation = 0.1
        }, 
        MusicPlaylist = "WinterPresent"
    }, 
    WinterPresentSpawned = {
        Priority = 91, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(0, 0, 0), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(139, 7, 128), 
            ColorShift_Top = Color3.fromRGB(112, 114, 255), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(109, 91, 179), 
            ExposureCompensation = -0.2, 
            ClockTime = 0
        }, 
        Atmosphere = {
            Density = 0.239, 
            Offset = 0, 
            Color = Color3.fromRGB(115, 199, 164), 
            Decay = Color3.fromRGB(232, 105, 255)
        }, 
        ColorCorrection = {
            Contrast = 0.1, 
            Saturation = 0.1
        }
    }
};
v3.EventIntro = v2.DeepCopy(v3.Default);
v3.EventIntro.Priority = 99999;
v3.Nutcracker = {
    Priority = 100, 
    TweenTime = 3, 
    MusicPlaylist = "Nutcracker", 
    Minigame = true
};
v3.SnowmanShowdown = {
    Priority = 100, 
    TweenTime = 3, 
    MusicPlaylist = "Nutcracker", 
    Minigame = true
};
v3.Snowdown = {
    Priority = 100, 
    TweenTime = 3, 
    MusicPlaylist = "Snowdown", 
    Minigame = true
};
for _, v5 in v3 do
    if v5.Minigame then
        for v6, v7 in v3.Default do
            if not v5[v6] then
                v5[v6] = v7;
            end;
        end;
    end;
end;
return v3;