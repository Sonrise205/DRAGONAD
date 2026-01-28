local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("BreedingService");
local v3 = l_Sonar_0("ColorUtils");
local _ = l_Sonar_0("DataUtils");
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("PlayerWrapper");
return function(_, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19) --[[ Line: 12 ]]
    -- upvalues: v6 (copy), v5 (copy), v2 (copy), v3 (copy)
    if v12 == nil then
        v12 = true;
    end;
    if v11 == nil then
        v11 = false;
    end;
    local v20 = v6.getWrapperFromPlayer(v8);
    local v21 = v5.GetSpeciesFromName(v9);
    if v21.DisplayInDragonpedia ~= v21.Name and not v20:IsRole("Tester") then
        return "Unable to give dragon " .. v9;
    else
        local v22 = {
            Species = v9, 
            EggType = "RedEggBoy", 
            ItemType = "AdminCommands", 
            Age = v5.GetNearAgedFromAge(v10), 
            DefaultColors = v12, 
            CantTrade = not v11, 
            OriginalOwnerUserId = v19
        };
        local v23 = v2.CreateDragon(v20, v22);
        v20.DragonpediaWrapper:DragonHatched(v23);
        if v16 and v16.Name ~= "nil" then
            v23.Primary.Value = v3.GetColorFromHex(v16.Color);
        end;
        if v17 and v17.Name ~= "nil" then
            v23.Secondary.Value = v3.GetColorFromHex(v17.Color);
        end;
        if v18 and v18.Name ~= "nil" then
            v23.Tertiary.Value = v3.GetColorFromHex(v18.Color);
        end;
        if v13 and v13 ~= "nil" then
            v23.Mat1.Value = v13;
        end;
        if v14 and v14 ~= "nil" then
            v23.Mat2.Value = v14;
        end;
        if v15 and v15 ~= "nil" then
            v23.Mat3.Value = v15;
        end;
        return "Gave " .. v8.Name .. " a " .. v9;
    end;
end;