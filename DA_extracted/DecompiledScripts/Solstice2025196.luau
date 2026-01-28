local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(48, 53, 71), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(168, 89, 0), 
            ColorShift_Top = Color3.fromRGB(145, 107, 142), 
            EnvironmentDiffuseScale = 0.7, 
            EnvironmentSpecularScale = 0.7, 
            OutdoorAmbient = Color3.fromRGB(128, 100, 83), 
            ExposureCompensation = 0
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.1, 
            Brightness = 0.06, 
            Saturation = 0.1
        }, 
        SunRays = {
            Intensity = 0, 
            Spread = 0
        }, 
        Bloom = {
            Intensity = 0.2, 
            Size = 31, 
            Threshold = 0.8
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(255, 218, 181), 
            Decay = Color3.fromRGB(230, 86, 67), 
            Glare = 0.5, 
            Haze = 2.1
        }, 
        DepthOfField = {
            FarIntensity = 0, 
            FocusDistance = 0, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(70, 42, 25), 
            Basalt = Color3.fromRGB(27, 28, 31), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(132, 123, 90), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(255, 244, 79), 
            Glacier = Color3.fromRGB(184, 73, 50), 
            Grass = Color3.fromRGB(149, 65, 8), 
            Ground = Color3.fromRGB(104, 59, 36), 
            Ice = Color3.fromRGB(152, 37, 22), 
            LeafyGrass = Color3.fromRGB(124, 76, 9), 
            Limestone = Color3.fromRGB(58, 35, 35), 
            Mud = Color3.fromRGB(58, 46, 36), 
            Pavement = Color3.fromRGB(148, 107, 88), 
            Rock = Color3.fromRGB(102, 108, 111), 
            Salt = Color3.fromRGB(198, 189, 181), 
            Sand = Color3.fromRGB(77, 53, 33), 
            Sandstone = Color3.fromRGB(138, 92, 92), 
            Slate = Color3.fromRGB(94, 83, 82), 
            Snow = Color3.fromRGB(255, 233, 233), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0
        }, 
        Sky = {
            SkyboxBk = "rbxassetid://653719502", 
            SkyboxDn = "rbxassetid://653718790", 
            SkyboxFt = "rbxassetid://653719067", 
            SkyboxLf = "rbxassetid://653719190", 
            SkyboxRt = "rbxassetid://653718931", 
            SkyboxUp = "rbxassetid://653719321", 
            MoonTextureId = "rbxasset://sky/moon.jpg", 
            SunTextureId = "rbxassetid://10443398944", 
            MoonAngularSize = 0, 
            SunAngularSize = 25, 
            StarCount = 0, 
            CelestialBodiesShown = true
        }
    }, 
    BossEntrance = {
        Priority = 100, 
        TweenTime = 5, 
        Lighting = {
            Brightness = 1, 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            ExposureCompensation = 0.2
        }
    }, 
    BossRoom = {
        Priority = 150, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(48, 53, 71), 
            Brightness = 1, 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.25, 
            ExposureCompensation = 0.4
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(255, 176, 119), 
            Decay = Color3.fromRGB(255, 0, 0), 
            Glare = 0.2, 
            Haze = 3
        }
    }, 
    BossRoomPhase3Explosion = {
        LightingOverlay = "Explosion", 
        Priority = 151, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(48, 53, 71), 
            Brightness = 1, 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.25, 
            ExposureCompensation = 0.4
        }, 
        Atmosphere = {
            Density = 0.4, 
            Offset = 0, 
            Color = Color3.fromRGB(255, 140, 0), 
            Decay = Color3.fromRGB(255, 0, 0), 
            Glare = 0.2, 
            Haze = 3
        }
    }, 
    Phase4Transition = {
        Priority = 153, 
        TweenTime = 5, 
        Lighting = {
            ClockTime = 24
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 1, 
            Brightness = 0, 
            Saturation = -1
        }
    }, 
    BossRoomPhase4 = {
        Priority = 152, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(48, 53, 71), 
            Brightness = 1, 
            ColorShift_Bottom = Color3.fromRGB(137, 170, 190), 
            ColorShift_Top = Color3.fromRGB(211, 228, 255), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.25, 
            OutdoorAmbient = Color3.fromRGB(128, 128, 128), 
            ExposureCompensation = 0.25, 
            ClockTime = 17
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0, 
            Color = Color3.fromRGB(0, 0, 0), 
            Decay = Color3.fromRGB(255, 255, 255), 
            Glare = 1, 
            Haze = 10
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.3, 
            Brightness = 0.06, 
            Saturation = 0.1
        }, 
        Terrain = {
            CrackedLava = Color3.fromRGB(255, 184, 19), 
            Grass = Color3.fromRGB(200, 200, 200), 
            Ground = Color3.fromRGB(79, 79, 79), 
            Slate = Color3.fromRGB(40, 36, 29)
        }
    }, 
    Eclipse = {
        Priority = 50, 
        TweenTime = 5, 
        Lighting = {
            Ambient = Color3.fromRGB(78, 63, 100), 
            Brightness = 0.5, 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            ExposureCompensation = 0
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(88, 29, 18), 
            Decay = Color3.fromRGB(81, 61, 36), 
            Glare = 0, 
            Haze = 2.5
        }, 
        Sky = {
            SunTextureId = "rbxassetid://81110633099933", 
            SunAngularSize = 40
        }
    }
};