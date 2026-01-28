local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(9, 189, 141), 
            Brightness = 1, 
            ColorShift_Bottom = Color3.fromRGB(33, 109, 89), 
            ColorShift_Top = Color3.fromRGB(22, 255, 236), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 0.7, 
            OutdoorAmbient = Color3.fromRGB(7, 144, 107), 
            ExposureCompensation = 0.5
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.1, 
            Brightness = 0, 
            Saturation = 0.1
        }, 
        SunRays = {
            Intensity = 0.01, 
            Spread = 0.355
        }, 
        Bloom = {
            Intensity = 0.2, 
            Size = 19, 
            Threshold = 1.1
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(0, 170, 127), 
            Decay = Color3.fromRGB(97, 191, 149), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        DepthOfField = {
            FarIntensity = 0, 
            FocusDistance = 0, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(115, 123, 107), 
            Basalt = Color3.fromRGB(30, 30, 37), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(132, 123, 90), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(0, 232, 19), 
            Glacier = Color3.fromRGB(101, 176, 234), 
            Grass = Color3.fromRGB(117, 100, 58), 
            Ground = Color3.fromRGB(102, 92, 59), 
            Ice = Color3.fromRGB(129, 194, 224), 
            LeafyGrass = Color3.fromRGB(115, 132, 74), 
            Limestone = Color3.fromRGB(206, 173, 148), 
            Mud = Color3.fromRGB(58, 46, 36), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(85, 81, 72), 
            Salt = Color3.fromRGB(198, 189, 181), 
            Sand = Color3.fromRGB(143, 126, 95), 
            Sandstone = Color3.fromRGB(137, 90, 71), 
            Slate = Color3.fromRGB(63, 127, 107), 
            Snow = Color3.fromRGB(195, 199, 218), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0.5
        }, 
        Sky = {
            SkyboxBk = "rbxassetid://1233158420", 
            SkyboxDn = "rbxassetid://1233158838", 
            SkyboxFt = "rbxassetid://1233157105", 
            SkyboxLf = "rbxassetid://1233157640", 
            SkyboxRt = "rbxassetid://1233157995", 
            SkyboxUp = "rbxassetid://1233159158", 
            MoonTextureId = "rbxasset://sky/moon.jpg", 
            SunTextureId = "rbxassetid://15103829625", 
            MoonAngularSize = 20, 
            SunAngularSize = 30, 
            StarCount = 3000, 
            CelestialBodiesShown = true
        }
    }, 
    Ghostly = {
        Priority = 50, 
        TweenTime = 8, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.1
        }, 
        Atmosphere = {
            Density = 0.45, 
            Offset = 0, 
            Color = Color3.fromRGB(92, 212, 218), 
            Decay = Color3.fromRGB(94, 161, 213), 
            Glare = 0.4, 
            Haze = 2.1
        }
    }, 
    BalefireCrystalActive = {
        Priority = 30, 
        TweenTime = 8, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.5
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(0, 170, 127), 
            Decay = Color3.fromRGB(97, 191, 149), 
            Glare = 0.4, 
            Haze = 2.1
        }
    }, 
    BalefireCrystalRaining = {
        Priority = 31, 
        TweenTime = 8, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.5
        }, 
        Atmosphere = {
            Density = 0.45, 
            Offset = 0, 
            Color = Color3.fromRGB(0, 170, 127), 
            Decay = Color3.fromRGB(97, 191, 149), 
            Glare = 0.8, 
            Haze = 2.1
        }
    }, 
    ParanoxBoss = {
        Priority = 99, 
        TweenTime = 8, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.1
        }, 
        Atmosphere = {
            Density = 0.35, 
            Offset = 0, 
            Color = Color3.fromRGB(0, 0, 0), 
            Decay = Color3.fromRGB(0, 0, 0), 
            Glare = 0, 
            Haze = 5
        }, 
        Terrain = {
            Limestone = Color3.fromRGB(33, 33, 33)
        }
    }, 
    ParanoxBossPhase4 = {
        Priority = 100, 
        TweenTime = 8, 
        Lighting = {
            Ambient = Color3.fromRGB(189, 119, 120), 
            ColorShift_Bottom = Color3.fromRGB(109, 51, 52), 
            ColorShift_Top = Color3.fromRGB(255, 71, 129), 
            OutdoorAmbient = Color3.fromRGB(144, 56, 94)
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Saturation = 0.3
        }, 
        Atmosphere = {
            Density = 0.35, 
            Offset = 0, 
            Color = Color3.fromRGB(170, 43, 45), 
            Decay = Color3.fromRGB(191, 0, 3), 
            Glare = 0.4, 
            Haze = 2.1
        }, 
        Terrain = {
            Limestone = Color3.fromRGB(33, 33, 33)
        }
    }
};