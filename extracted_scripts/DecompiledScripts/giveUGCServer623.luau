local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("PlayerWrapper");
local v3 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("UGCItems"));
return function(_, v5, v6) --[[ Line: 12 ]]
    -- upvalues: v3 (copy)
    if not v3.Loaded then
        return "UGCItems not loaded yet";
    else
        local v7 = nil;
        for _, v9 in ipairs(v3.Items) do
            if v9.ItemDetails.Name == v6 then
                v7 = v9.Accessory;
                break;
            end;
        end;
        if not v7 then
            return "Unable to find Accessory for " .. v6;
        elseif not v5.Character then
            return "Player missing Character";
        else
            v7:Clone().Parent = v5.Character;
            return "Gave " .. v5.Name .. " " .. v6;
        end;
    end;
end;