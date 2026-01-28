local v0 = {
    BlackAndWhite = {
        DisplayName = "Greyscale", 
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(31, 32, 117), 
            Brightness = 2, 
            ColorShift_Bottom = Color3.fromRGB(44, 0, 94), 
            ColorShift_Top = Color3.fromRGB(0, 138, 197), 
            OutdoorAmbient = Color3.fromRGB(109, 143, 159)
        }, 
        Atmosphere = {
            Color = Color3.fromRGB(95, 142, 173), 
            Decay = Color3.fromRGB(242, 247, 255)
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Contrast = 0.5, 
            Brightness = 0, 
            Saturation = -1
        }
    }, 
    Blossom = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(250, 179, 255), 
            ColorShift_Top = Color3.fromRGB(255, 169, 152), 
            OutdoorAmbient = Color3.fromRGB(29, 78, 130), 
            Brightness = 2
        }, 
        Atmosphere = {
            Color = Color3.fromRGB(255, 156, 247), 
            Decay = Color3.fromRGB(217, 237, 255), 
            Glare = 0.5, 
            Haze = 2.2
        }, 
        DepthOfField = {
            FarIntensity = 0.2, 
            FocusDistance = 75, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Cartoon = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(255, 241, 224), 
            ColorShift_Top = Color3.fromRGB(255, 199, 103), 
            OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
            Brightness = 2
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 255, 255), 
            Brightness = 0, 
            Contrast = 0.5, 
            Saturation = 1
        }, 
        Bloom = {
            Intensity = 0.8, 
            Size = 51, 
            Threshold = 4
        }
    }, 
    Dark = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(117, 122, 141), 
            Brightness = 0.2, 
            Contrast = 0.6, 
            Saturation = -0.5
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Frosted = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(206, 213, 255), 
            Brightness = 0.2, 
            Contrast = 0.1, 
            Saturation = -0.2
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Magic = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(248, 176, 255), 
            ColorShift_Top = Color3.fromRGB(255, 199, 103), 
            OutdoorAmbient = Color3.fromRGB(0, 32, 70), 
            Brightness = 2
        }, 
        Atmosphere = {
            Density = 0.35, 
            Color = Color3.fromRGB(61, 236, 255), 
            Decay = Color3.fromRGB(255, 129, 200), 
            Glare = 0.2, 
            Haze = 2
        }, 
        Bloom = {
            Intensity = 0.35, 
            Size = 12, 
            Threshold = 3
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(190, 224, 255), 
            Contrast = -0.1, 
            Brightness = 0.05, 
            Saturation = 0.3
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Rainy = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(194, 218, 255), 
            Brightness = 0, 
            Contrast = -0.1, 
            Saturation = -0.2
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Soft = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(100, 69, 255), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(153, 119, 255), 
            ColorShift_Top = Color3.fromRGB(191, 146, 255), 
            OutdoorAmbient = Color3.fromRGB(144, 116, 255)
        }, 
        Atmosphere = {
            Density = 0.35, 
            Color = Color3.fromRGB(170, 170, 255), 
            Decay = Color3.fromRGB(189, 204, 255), 
            Glare = 0.3, 
            Haze = 2.35
        }
    }, 
    Vibrant = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(100, 69, 255), 
            Brightness = 3, 
            ColorShift_Bottom = Color3.fromRGB(153, 119, 255), 
            ColorShift_Top = Color3.fromRGB(191, 146, 255), 
            OutdoorAmbient = Color3.fromRGB(144, 116, 255)
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(217, 255, 228), 
            Brightness = 0.05, 
            Contrast = -0.1, 
            Saturation = 0.7
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Bat = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(255, 175, 129), 
            Brightness = 0.2, 
            Contrast = 0.5, 
            Saturation = 0
        }, 
        DepthOfField = {
            FarIntensity = 0.25, 
            FocusDistance = 80, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }, 
    Evil = {
        Priority = 9000000000, 
        TweenTime = 0.5, 
        Lighting = {
            Ambient = Color3.fromRGB(85, 0, 0), 
            ColorShift_Bottom = Color3.fromRGB(255, 204, 0), 
            ColorShift_Top = Color3.fromRGB(255, 0, 0), 
            OutdoorAmbient = Color3.fromRGB(121, 0, 99), 
            Brightness = 2
        }, 
        Atmosphere = {
            Density = 0.5, 
            Color = Color3.fromRGB(45, 59, 77), 
            Decay = Color3.fromRGB(255, 0, 4), 
            Glare = 0, 
            Haze = 2.5
        }, 
        ColorCorrection = {
            TintColor = Color3.fromRGB(239, 182, 154), 
            Contrast = 0.1, 
            Brightness = 0, 
            Saturation = 0.3
        }, 
        DepthOfField = {
            FarIntensity = 0.7, 
            FocusDistance = 75, 
            InFocusRadius = 0, 
            NearIntensity = 0
        }
    }
};
local v1 = {};
for v2, v3 in pairs(v0) do
    v1["Filter_" .. v2] = v3;
end;
return v1;