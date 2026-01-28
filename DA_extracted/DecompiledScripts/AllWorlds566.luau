local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
return {
    FireworksCutscene = {
        Priority = 99999, 
        TweenTime = 5, 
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
    Valentines = {
        Priority = 9999, 
        TweenTime = 2, 
        MusicPlaylist = "Valentines"
    }, 
    ValentinesMaze = {
        Priority = 99999, 
        TweenTime = 2, 
        MusicPlaylist = "Maze"
    }, 
    ValentinesTimeRace = {
        Priority = 99999, 
        TweenTime = 2, 
        MusicPlaylist = "TimeRace"
    }
};