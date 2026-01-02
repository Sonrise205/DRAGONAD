local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v1 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("ChinaPolicyService");
local _ = l_Sonar_0("LegacyUtils");
local v4 = {
    Lobby = {
        Items = {
            "AppleSeed", 
            "LobbyBackpack", 
            "LobbyFishingRod", 
            "OriginPresetPotion"
        }
    }, 
    Grassland = {
        Items = {
            "CarrotSeed", 
            "GrasslandBackpack", 
            "GrasslandFishingRod", 
            "MeadowPresetPotion"
        }
    }, 
    Jungle = {
        Items = {
            "PeachSeed", 
            "JungleBackpack", 
            "JungleFishingRod", 
            "LichenPresetPotion"
        }
    }, 
    Volcano = {
        Items = {
            "BananaSeed", 
            "VolcanoBackpack", 
            "VolcanoFishingRod", 
            "LavaPresetPotion"
        }
    }, 
    Tundra = {
        Items = {
            "OnionSeed", 
            "TundraBackpack", 
            "TundraFishingRod", 
            "GlacierPresetPotion"
        }
    }, 
    Ocean = {
        Items = {
            "WatermelonSeed", 
            "OceanBackpack", 
            "OceanFishingRod", 
            "SeafoamPresetPotion"
        }
    }, 
    Desert = {
        Items = {
            "PumpkinSeed", 
            "DesertBackpack", 
            "DesertFishingRod", 
            "DunePresetPotion"
        }
    }, 
    Fantasy = {
        Items = {
            "PineappleSeed", 
            "FantasyBackpack", 
            "FantasyFishingRod", 
            "RoyalPresetPotion"
        }
    }, 
    Toxic = {
        Items = {
            "DragonfruitSeed", 
            "ToxicBackpack", 
            "ToxicFishingRod", 
            "RadioactivePresetPotion"
        }
    }, 
    Prehistoric = {
        Items = {
            "CoconutSeed", 
            "PrehistoricBackpack", 
            "PrehistoricFishingRod", 
            "AncientPresetPotion"
        }
    }, 
    Shinrin = {
        Currency = "ShinrinToken", 
        Items = {
            "KoiPresetPotion", 
            "ShinrinBackpack", 
            "ShinrinFishingRod", 
            "StoneDragonStatue", 
            "ShrineIncubator", 
            "TaikoDrum"
        }
    }
};
for v5, v6 in pairs(v4) do
    v6.Currency = v6.Currency or "Coins";
    for v7, v8 in v6.Items do
        local v9 = v1.GetObjectFromName(v8);
        if not v1.VerifyItem(v9) then
            warn("Item removed from World Shop", v8, v5);
            v6.Items[v7] = nil;
        end;
        if v9 then
            if not v9.Buy then
                warn("Item Buy Price not found for world shop item", v8, v5);
            end;
            if v9.Origin then

            end;
            v9.Origin = v5;
        end;
    end;
end;
return v4;