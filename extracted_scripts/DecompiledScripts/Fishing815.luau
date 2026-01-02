local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("Players");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Table");
return {
    ExcludeMissions = true, 
    Drops = {
        Lobby = {
            "BrownFish", 
            "Goldfish", 
            "PinkAngelfish"
        }, 
        Undercity = {
            "BrownFish", 
            "Goldfish", 
            "PinkAngelfish", 
            {
                Name = "DreamPotion", 
                P = 1
            }, 
            {
                Name = "DreamPresetPotion", 
                P = 1
            }
        }, 
        Grassland = {
            "GreenAngelfish", 
            "GrasslandFish", 
            "RainbowArapaima"
        }, 
        Jungle = {
            "BlueFish", 
            "JungleFish", 
            "Long-Nose"
        }, 
        Volcano = {
            "DragonFin", 
            "SunriseCrab", 
            "SunWhale"
        }, 
        Tundra = {
            "SnowMinnow", 
            "SpeckledMantaRay", 
            "TitanScaleShark"
        }, 
        Ocean = {
            "GemtoothedPiranha", 
            "DeepSeaCrab", 
            "BlueWhale"
        }, 
        Desert = {
            "SandFish", 
            "DesertRay", 
            "GreatHornedEel"
        }, 
        Fantasy = {
            "Mothback", 
            "RainbowPirahna", 
            "HoloMantaRay"
        }, 
        Toxic = {
            "ToxicEel", 
            "RadioactiveSquid", 
            "GreatWhiteShark"
        }, 
        Prehistoric = {
            "AncientSquid", 
            "GlowRay", 
            "SabertoothWhale"
        }, 
        Shinrin = {
            "Koi", 
            "Maguro"
        }, 
        Easter2025 = {
            {
                Name = "HoneyPots", 
                Amount = NumberRange.new(3, 5), 
                P = 50, 
                Rarity = "Uncommon"
            }, 
            {
                Name = "HoneyPots", 
                Amount = NumberRange.new(5, 7), 
                P = 46, 
                Rarity = "Rare"
            }, 
            {
                Name = "HoneyEgg2025", 
                Amount = 1, 
                P = 0.5
            }, 
            {
                Name = "HoneyPotion", 
                Amount = 1, 
                P = 0.5
            }, 
            {
                Name = "EasterPresetPotion", 
                Amount = 1, 
                P = 1
            }, 
            {
                Name = "PastelPresetPotion", 
                Amount = 1, 
                P = 2
            }
        }, 
        Halloween2025 = {
            {
                Name = "HalloweenCandy", 
                Amount = NumberRange.new(3, 5), 
                P = 49, 
                Rarity = "Uncommon"
            }, 
            {
                Name = "HalloweenCandy", 
                Amount = NumberRange.new(8, 10), 
                P = 25, 
                Rarity = "Uncommon"
            }, 
            {
                Name = "ParanormalPresetPotion", 
                Amount = 1, 
                P = 5, 
                Rarity = "Rare"
            }, 
            {
                Name = "AutumnPresetPotion", 
                Amount = 1, 
                P = 5, 
                Rarity = "Rare"
            }, 
            {
                Name = "TwilightPresetPotion", 
                Amount = 1, 
                P = 5, 
                Rarity = "Rare"
            }, 
            {
                Name = "PhantomThemePotion", 
                Amount = 1, 
                P = 5, 
                Rarity = "Epic"
            }, 
            {
                Name = "WitchBrewThemePotion", 
                Amount = 1, 
                P = 5, 
                Rarity = "Epic"
            }, 
            {
                Name = "VampirePotion", 
                Amount = 1, 
                P = 1, 
                Rarity = "Legendary"
            }
        }, 
        Christmas2025 = {
            {
                Name = "SnowMinnow", 
                Amount = NumberRange.new(2, 2), 
                P = 30
            }, 
            {
                Name = "SpeckledMantaRay", 
                Amount = 1, 
                P = 15
            }, 
            {
                Name = "TitanScaleShark", 
                Amount = 1, 
                P = 5
            }, 
            {
                Name = "Santa_FestiveHat", 
                Amount = 1, 
                P = 1
            }, 
            {
                Name = "Snowflakes", 
                Amount = NumberRange.new(5, 15), 
                P = 41
            }, 
            {
                Name = "FrostbitePotion", 
                Amount = 1, 
                P = 1
            }, 
            {
                Name = "WinterEgg", 
                Amount = 1, 
                P = 1
            }, 
            {
                Name = "WonderlandEgg", 
                Amount = 1, 
                P = 1
            }
        }, 
        ChristmasIceFishing = {
            {
                Name = "WinterEgg", 
                Amount = 1, 
                P = 85
            }, 
            {
                Name = "WonderlandEgg", 
                Amount = 1, 
                P = 10
            }, 
            {
                Name = "ShootingStarPotion", 
                Amount = 1, 
                P = 5
            }
        }
    }
};