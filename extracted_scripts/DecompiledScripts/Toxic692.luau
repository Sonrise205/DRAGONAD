local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    Default = {
        Priority = -100, 
        TweenTime = 3, 
        Lighting = {
            Ambient = Color3.fromRGB(102, 102, 102), 
            Brightness = 1, 
            ColorShift_Bottom = Color3.fromRGB(77, 47, 20), 
            ColorShift_Top = Color3.fromRGB(52, 179, 29), 
            EnvironmentDiffuseScale = 1, 
            EnvironmentSpecularScale = 1, 
            OutdoorAmbient = Color3.fromRGB(63, 43, 48), 
            ExposureCompensation = 0.8
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0, 
            Brightness = 0, 
            Saturation = 0
        }, 
        SunRays = {
            Intensity = 0.035, 
            Spread = 0.4
        }, 
        Bloom = {
            Intensity = 0.1, 
            Size = 49, 
            Threshold = 0.8
        }, 
        Atmosphere = {
            Density = 0.25, 
            Offset = 0.25, 
            Color = Color3.fromRGB(119, 0, 255), 
            Decay = Color3.fromRGB(0, 0, 0), 
            Glare = 0, 
            Haze = 0
        }, 
        DepthOfField = {
            FarIntensity = 0.5, 
            FocusDistance = 50, 
            InFocusRadius = 250, 
            NearIntensity = 0, 
            Enabled = true
        }, 
        Clouds = {
            Cover = 0.4, 
            Density = 0.1, 
            Color = Color3.fromRGB(31, 22, 20)
        }, 
        Terrain = {
            Asphalt = Color3.fromRGB(115, 105, 114), 
            Basalt = Color3.fromRGB(43, 42, 41), 
            Brick = Color3.fromRGB(138, 86, 62), 
            Cobblestone = Color3.fromRGB(170, 255, 0), 
            Concrete = Color3.fromRGB(127, 102, 63), 
            CrackedLava = Color3.fromRGB(190, 60, 255), 
            Glacier = Color3.fromRGB(170, 255, 0), 
            Grass = Color3.fromRGB(144, 150, 126), 
            Ground = Color3.fromRGB(102, 92, 59), 
            Ice = Color3.fromRGB(135, 254, 0), 
            LeafyGrass = Color3.fromRGB(193, 187, 255), 
            Limestone = Color3.fromRGB(128, 129, 123), 
            Mud = Color3.fromRGB(40, 40, 40), 
            Pavement = Color3.fromRGB(148, 148, 140), 
            Rock = Color3.fromRGB(94, 94, 94), 
            Salt = Color3.fromRGB(86, 86, 86), 
            Sand = Color3.fromRGB(140, 130, 111), 
            Sandstone = Color3.fromRGB(121, 122, 110), 
            Slate = Color3.fromRGB(126, 255, 214), 
            Snow = Color3.fromRGB(38, 0, 163), 
            WoodPlanks = Color3.fromRGB(139, 109, 79)
        }, 
        Blur = {
            Size = 0
        }, 
        Sky = {
            SkyboxBk = "rbxassetid://4674959911", 
            SkyboxDn = "rbxassetid://4674959974", 
            SkyboxFt = "rbxassetid://4674960089", 
            SkyboxLf = "rbxassetid://4674960028", 
            SkyboxRt = "rbxassetid://4674960224", 
            SkyboxUp = "rbxassetid://4674960155", 
            MoonTextureId = "rbxassetid://4701369152", 
            SunTextureId = "rbxasset://sky/sun.jpg", 
            MoonAngularSize = 20, 
            SunAngularSize = 11, 
            StarCount = 5000, 
            CelestialBodiesShown = true
        }
    }
};