local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(255, 171, 87), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(68, 34, 3), 
            ColorShift_Top = Color3.fromRGB(161, 141, 171), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(144, 126, 119), 
            ExposureCompensation = 0.2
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
            Intensity = 0.5, 
            Size = 20, 
            Threshold = 1.6
        }, 
        Atmosphere = {
            Density = 0.22, 
            Offset = 0, 
            Color = Color3.fromRGB(255, 157, 0), 
            Decay = Color3.fromRGB(255, 0, 0), 
            Glare = 0.5, 
            Haze = 2.2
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
            Color = Color3.fromRGB(35, 18, 6)
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(65, 65, 36), 
            Basalt = Color3.fromRGB(26, 26, 33), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(78, 79, 74), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(252, 107, 10), 
            Glacier = Color3.fromRGB(93, 0, 57), 
            Grass = Color3.fromRGB(88, 14, 95), 
            Ground = Color3.fromRGB(58, 52, 33), 
            Ice = Color3.fromRGB(255, 162, 0), 
            LeafyGrass = Color3.fromRGB(211, 205, 207), 
            Limestone = Color3.fromRGB(206, 173, 148), 
            Mud = Color3.fromRGB(58, 46, 36), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(79, 0, 0), 
            Salt = Color3.fromRGB(198, 189, 181), 
            Sand = Color3.fromRGB(0, 23, 67), 
            Sandstone = Color3.fromRGB(70, 70, 58), 
            Slate = Color3.fromRGB(41, 63, 53), 
            Snow = Color3.fromRGB(29, 25, 19), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0
        }
    }, 
    Eruption = {
        Priority = 20, 
        TweenTime = 5, 
        Ambience = "EruptionAmbience", 
        Lighting = {
            Ambient = Color3.fromRGB(255, 69, 12), 
            Brightness = 0.5, 
            ColorShift_Bottom = Color3.fromRGB(217, 108, 11), 
            ColorShift_Top = Color3.fromRGB(161, 141, 171), 
            EnvironmentDiffuseScale = 0.25, 
            EnvironmentSpecularScale = 0.5, 
            OutdoorAmbient = Color3.fromRGB(144, 126, 119)
        }, 
        Clouds = {
            Cover = 0.75, 
            Density = 1, 
            Color = Color3.fromRGB(35, 18, 6)
        }, 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(75, 42, 19), 
            Decay = Color3.fromRGB(99, 0, 0), 
            Glare = 0.5, 
            Haze = 2.5
        }
    }, 
    Firenado = {
        Priority = 20, 
        TweenTime = 1, 
        LightingOverlay = "Burn", 
        Atmosphere = {
            Density = 0.3, 
            Offset = 0, 
            Color = Color3.fromRGB(255, 157, 0), 
            Decay = Color3.fromRGB(255, 0, 0), 
            Glare = 0.5, 
            Haze = 2.5
        }
    }
};