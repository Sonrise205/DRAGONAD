local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("PlayerWrapper");
return function(_, v5, v6, v7) --[[ Line: 9 ]]
    -- upvalues: v2 (copy), v3 (copy)
    local v8 = v2.GetObjectFromName(v6);
    if not v8 then
        return;
    else
        if v6 == "AlchemyElixir" or v6 == "AlchemyBottles" then
            v3.getWrapperFromPlayer(v5):GiveItem(v8.ItemType, v7, "AdminCommands");
        else
            v3.getWrapperFromPlayer(v5):GiveItem(v8.ItemType, v6, v7, "AdminCommands");
        end;
        return "Gave " .. v5.Name .. " " .. v7 .. " " .. v6;
    end;
end;