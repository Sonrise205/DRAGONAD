local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("BreedingService");
local _ = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("PlayerWrapper");
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("TitlesService");
local v7 = l_Sonar_0("WorldService");
local v8 = l_Sonar_0(v5.Get("Currency"));
local v9 = l_Sonar_0(v5.Get("Items"));
local l_TitlesByName_0 = v6.TitlesByName;
local v11 = l_Sonar_0(v5.Get("Dragons"));
local v12 = l_Sonar_0(v5.Get("Worlds"));
return function(_, v14) --[[ Line: 20 ]]
    -- upvalues: v4 (copy), v9 (copy), l_TitlesByName_0 (copy), v6 (copy), v12 (copy), v7 (copy), v11 (copy), v2 (copy), v8 (copy)
    local v15 = v4.getWrapperFromPlayer(v14);
    if not v15 then
        return;
    else
        for _, v17 in pairs(v9) do
            for v18, v19 in pairs(v17) do
                v15:GiveItem(v19.ItemType, v18, 1, "AdminCommands");
            end;
        end;
        for v20, _ in pairs(l_TitlesByName_0) do
            v6:GiveTitleToPlayer(v14, v20);
        end;
        for v22, _ in pairs(v12) do
            v7.UnlockWorld(v15.PlayerData, v22);
        end;
        for v24, v25 in pairs(v11) do
            if not v25.DisableAdminCommands and (v25.DisplayInDragonpedia == v25.Name or v15:IsRole("Tester")) then
                v2.CreateDragon(v15, {
                    Species = v24, 
                    ItemType = "AdminCommands", 
                    EggType = "RedEggBoy", 
                    Age = 100
                });
            end;
        end;
        v15:GiveItem("AlchemyElixir", 200);
        v15:GiveItem("AlchemyBottles", 5);
        for v26, _ in pairs(v8) do
            v15:GiveItem("Currency", v26, v26 == "Coins" and 200000 or 1, "AdminCommands");
        end;
        return "Gave " .. v14.Name .. " all displayable items";
    end;
end;