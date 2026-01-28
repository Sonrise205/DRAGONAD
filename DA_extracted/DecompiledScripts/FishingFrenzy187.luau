local v0 = {
    {
        P = 4, 
        Items = {
            {
                Name = "FishCannon", 
                P = 1
            }, 
            {
                Name = "LegendaryPupilPotion", 
                P = 5
            }, 
            {
                Name = "AridMaterialPotion", 
                P = 10
            }, 
            {
                Name = "PartialRandomPurePotion", 
                P = 20
            }, 
            {
                Name = "PersonalityPotion", 
                P = 30
            }, 
            {
                Name = "ColorShufflePotion", 
                P = 34
            }
        }
    }, 
    {
        P = 4, 
        Items = {
            {
                Name = "FishCannon", 
                P = 1
            }, 
            {
                Name = "MutationPotion", 
                P = 5
            }, 
            {
                Name = "ArcticMaterialPotion", 
                P = 10
            }, 
            {
                Name = "GenderPotion", 
                P = 20
            }, 
            {
                Name = "BabyPotion", 
                P = 30
            }, 
            {
                Name = "MaterialShufflePotion", 
                P = 34
            }
        }
    }, 
    {
        P = 4, 
        Items = {
            {
                Name = "FishCannon", 
                P = 1
            }, 
            {
                Name = "LegendaryColorPotion", 
                P = 5
            }, 
            {
                Name = "MutationCurePotion", 
                P = 22
            }, 
            {
                Name = "AshMaterialPotion", 
                P = 27
            }, 
            {
                Name = "PupilPotion", 
                P = 45
            }
        }
    }, 
    {
        P = 4, 
        Items = {
            {
                Name = "FishCannon", 
                P = 1
            }, 
            {
                Name = "RandomPureMaterialPotion", 
                P = 5
            }, 
            {
                Name = "ElementalPotion", 
                P = 15
            }, 
            {
                Name = "GrowthPotion", 
                P = 30
            }, 
            {
                Name = "MaterialOrderPotion", 
                P = 49
            }
        }
    }, 
    {
        P = 4, 
        Items = {
            {
                Name = "FishCannon", 
                P = 1
            }, 
            {
                Name = "RandomPurePotion", 
                P = 5
            }, 
            {
                Name = "MutationCurePotion", 
                P = 10
            }, 
            {
                Name = "PartialRandomPureMaterialPotion", 
                P = 20
            }, 
            {
                Name = "BreedingCooldownPotion", 
                P = 30
            }, 
            {
                Name = "ColorOrderPotion", 
                P = 34
            }
        }
    }
};
for v1, v2 in pairs(v0) do
    v2.Weighted = true;
    local v3 = 0;
    for _, v5 in v2.Items do
        v3 = v3 + v5.P;
    end;
    if v3 ~= 100 then
        warn("Preset doesn't add up to 100", v1, v2);
    end;
end;
return v0;