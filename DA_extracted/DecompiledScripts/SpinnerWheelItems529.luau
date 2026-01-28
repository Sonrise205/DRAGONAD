local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("ChinaPolicyService");
local v3 = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("LegacyUtils");
local _ = l_Sonar_0(l_Sonar_0("StorageUtils").Get("ItemRarity"));
local v6 = game:GetService("RunService"):IsServer();
local v7 = {
    {
        Amount = 2, 
        Items = {
            "RandomPurePotion", 
            "RandomPureMaterialPotion", 
            "SpinnerEgg", 
            {
                Name = "Coins", 
                Amount = 20000, 
                Rarity = "Legendary"
            }
        }
    }, 
    {
        Amount = 5, 
        Items = {
            "AridMaterialPotion", 
            "ArcticMaterialPotion", 
            "AshMaterialPotion", 
            "PupilPotion", 
            "PersonalityPotion", 
            "FossilThemePotion", 
            "StormThemePotion", 
            {
                Name = "Coins", 
                Amount = 5000, 
                Rarity = "Rare"
            }
        }
    }, 
    {
        Items = {
            "GoldenApple", 
            "PersonalityPotion", 
            "SecondaryMaterialPotion", 
            "PrimaryPotion", 
            "SecondaryPotion", 
            "GoldenDragonfruit", 
            "TertiaryPotion", 
            "PrimaryMaterialPotion", 
            "GoldenPear", 
            "TertiaryMaterialPotion", 
            {
                Name = "Coins", 
                Amount = 2500, 
                Rarity = "Common"
            }
        }
    }
};
if v6 then
    for _, v9 in pairs(v7) do
        for v10, v11 in pairs(v9.Items) do
            local v12 = v3.GetObjectNameFromData(v11);
            local v13 = v3.GetObjectFromName(v12);
            if not v3.VerifyItem(v13) then
                v9.Items[v10] = nil;
                warn("Item removed from Spinner Wheel", v12);
            elseif type(v11) == "table" then
                v11.Rarity = v3.GetObjectRarity(v11, v13);
            end;
        end;
    end;
    for _, v15 in ipairs(v7) do
        local v16 = {};
        for v17, v18 in pairs(v15.Items) do
            local v19 = v3.GetObjectNameFromData(v18);
            local v20 = type(v18) == "table" and v18 or v3.GetObjectFromName(v19);
            local v21 = type(v18) == "table" and v18.Rarity and v3.GetRarityFromName(v18.Rarity) or v20.Rarity;
            v16[v17] = {
                Name = v19, 
                P = v21.SpinnerWheel.DropChance, 
                Amount = type(v18) == "table" and v18.Amount or nil, 
                Rarity = type(v18) == "table" and v18.Rarity or nil
            };
        end;
        v15.Drops = v16;
    end;
end;
return v7;