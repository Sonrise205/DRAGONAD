local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local l_Accessories_0 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Items")).Accessories;
local v2 = game:GetService("RunService"):IsServer();
local v3 = {
    GoldenArmorSet = {
        ProductId = 1086937028, 
        Image = 12400930571, 
        Accessories = {
            "Gold_DragonHelm", 
            "Gold_NeckArmor", 
            "Gold_ArmouredSaddle", 
            "Gold_WingArmorPlates(L)", 
            "Gold_WingArmorPlates(R)", 
            "Gold_SpikedTail"
        }
    }, 
    SorcererSet = {
        Image = 12400915409, 
        ProductId = 1086937048, 
        Accessories = {
            "Twilight_WizardHat", 
            "Twilight_CircularGlasses", 
            "Twilight_BaubleNecklace", 
            "Twilight_ThinCape", 
            "Twilight_WingSparkles(L)", 
            "Twilight_WingSparkles(R)", 
            "Twilight_TailSparkles"
        }
    }, 
    MilitarySet = {
        ProductId = 1105456139, 
        Image = 12400913045, 
        Accessories = {
            "Military_ShoulderRockets(L)", 
            "Military_Helmet", 
            "Military_DogTags", 
            "Military_ShoulderRockets(R)", 
            "Military_Bandolier", 
            "Military_MissileLauncher"
        }, 
        NotSuitableForChina = true
    }, 
    SonarSet = {
        Image = 12400920500, 
        ProductId = 1201684781, 
        Accessories = {
            "SonarVisor", 
            "Sonar_WideWingRibbons(L)", 
            "Sonar_UnicornHorn", 
            "Sonar_TailBow", 
            "Sonar_FeltCloak", 
            "Sonar_NeckPlate", 
            "Sonar_Headbows", 
            "Sonar_WideWingRibbons(R)"
        }
    }, 
    BlackValkyrieSet = {
        ProductId = 1201684929, 
        Image = 12400885026, 
        Accessories = {
            "Shadow_MechaWings", 
            "Shadow_MechaJaw", 
            "Shadow_MechaCore", 
            "Shadow_MechaTailfin"
        }
    }, 
    RedValkyrieSet = {
        ProductId = 1201684998, 
        Image = 12400889608, 
        Accessories = {
            "Heated_MechaWings", 
            "Heated_MechaJaw", 
            "Heated_MechaCore", 
            "Heated_MechaTailfin"
        }
    }, 
    PurpleValkyrieSet = {
        Image = 12400888278, 
        ProductId = 1201685087, 
        Accessories = {
            "Distorted_MechaWings", 
            "Distorted_MechaJaw", 
            "Distorted_MechaCore", 
            "Distorted_MechaTailfin"
        }
    }, 
    DevilSet = {
        Image = 12400924107, 
        ProductId = 1201685345, 
        Accessories = {
            "Devilish_FireWings(R)", 
            "Devilish_FireWings(L)", 
            "Devilish_FireCollar", 
            "Devilish_Moustache", 
            "Devilish_Horns", 
            "Devilish_DevilTail"
        }, 
        NotSuitableForChina = true
    }, 
    FrostDevilSet = {
        Image = 12400925725, 
        ProductId = 1201685292, 
        Accessories = {
            "FrostDevil_Moustache", 
            "FrostDevil_Horns", 
            "FrostDevil_FireCollar", 
            "FrostDevil_DevilTail", 
            "FrostDevil_FireWings(L)", 
            "FrostDevil_FireWings(R)"
        }
    }, 
    CoolMermaidSet = {
        ProductId = 1201685439, 
        Image = 12400908379, 
        Accessories = {
            "Mermaid_MagicOceanStaff", 
            "DarkOcean_WingShellGuard(R)", 
            "Mermaid_ShellRibbon", 
            "Mermaid_FishEars", 
            "DarkOcean_ShellStuddedCollar", 
            "Seaweed_MermaidTail", 
            "Seaweed_MermaidFins", 
            "DarkOcean_WingShellGuard(L)"
        }
    }, 
    WarmMermaidSet = {
        ProductId = 1201685397, 
        Image = 12400909726, 
        Accessories = {
            "DarkOcean_FishEars", 
            "Mermaid_WingShellGuard(L)", 
            "Sunset_MermaidFins", 
            "Sunset_MermaidTail", 
            "Mermaid_ShellStuddedCollar", 
            "Mermaid_MagicShellCrown", 
            "DarkOcean_MagicOceanStaff", 
            "Mermaid_WingShellGuard(R)"
        }
    }, 
    DarkAngelSet = {
        Image = 12400940620, 
        ProductId = 1201685530, 
        Accessories = {
            "Luciferic_LargeWings", 
            "Luciferic_StarShine(R)", 
            "Luciferic_StarShine(L)", 
            "Luciferic_PhoenixSword"
        }
    }, 
    LightAngelSet = {
        Image = 12400938680, 
        ProductId = 1201685639, 
        Accessories = {
            "Angelic_PhoenixSword", 
            "Angelic_StarShine(R)", 
            "Angelic_Halo", 
            "Angelic_LargeWings", 
            "Angelic_StarShine(L)"
        }
    }, 
    CandySet = {
        Image = 12400889608, 
        ProductId = 1201685741, 
        Accessories = {
            "Peppermint_SugarHorns", 
            "Peppermint_SugarVision", 
            "Peppermint_PopBracelet(R)", 
            "DonutOnYourWings(R)", 
            "GingerbreadSaddle", 
            "SeatOfCake", 
            "HeartCandyNecklace", 
            "Bubblegum_CottanNeckfluff", 
            "CookieBracelet(R)", 
            "WhippedCream", 
            "Peppermint_PopBracelet(L)", 
            "CookieBracelet(L)", 
            "DonutOnYourWings(L)"
        }
    }, 
    NightmareCloudsSet = {
        Image = 12400954520, 
        ProductId = 1201685850, 
        Accessories = {
            "Nightmare_CloudStuddedCollar", 
            "Nightmare_MagicalBodyClouds", 
            "Nightmare_CloudTailRibbon", 
            "Nightmare_MagicalClouds(R)", 
            "Nightmare_CloudHalo", 
            "Nightmare_MagicalClouds(L)", 
            "Nightmare_CloudBowtie"
        }
    }, 
    HeavenlyCloudsSet = {
        Image = 12400952869, 
        ProductId = 1201685887, 
        Accessories = {
            "Heavenly_CloudBowtie", 
            "Heavenly_MagicalBodyClouds", 
            "Heavenly_MagicalClouds(R)", 
            "Heavenly_CloudHalo", 
            "Heavenly_MagicalClouds(L)", 
            "Heavenly_CloudTailRibbon", 
            "Heavenly_CloudStuddedCollar"
        }
    }, 
    DreamCloudsSet = {
        Image = 12400956843, 
        ProductId = 1201685982, 
        Accessories = {
            "Dream_MagicalBodyClouds", 
            "Dream_CloudStuddedCollar", 
            "Dream_MagicalClouds(R)", 
            "Dream_CloudHalo", 
            "Dream_CloudTailRibbon", 
            "Dream_CloudBowtie", 
            "Dream_MagicalClouds(L)"
        }
    }
};
for v4, v5 in pairs(v3) do
    v5.Name = v4;
    v5.ProductType = "AccessorySet";
    v5.ItemType = "AccessorySet";
    v5.Category = "AccessorySet";
    for v6, v7 in pairs(v5.Accessories) do
        local v8 = l_Accessories_0[v7];
        if v8 then
            if not v5.AlwaysPurchasable then
                v8.NotPurchasable = false;
            end;
        else
            v5.Accessories[v6] = nil;
            if v2 then
                warn("Accessory data not found for", v7, v4);
            end;
        end;
    end;
    v5.Model = script:FindFirstChild(v4, true);
    if not v5.Model and v2 then
        warn("No model can be found for this accessory set", v4);
    end;
end;
return v3;