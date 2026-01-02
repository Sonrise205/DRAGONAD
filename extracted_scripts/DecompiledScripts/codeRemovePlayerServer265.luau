local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy), l_Players_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    if not v6[v4] then
        return v4 .. " does not exist.";
    elseif not v6[v4].Player then
        return v4 .. " does not have any players in it.";
    else
        print("Code " .. v4 .. " had userId " .. v5 .. " removed by " .. v3.Executor.Name);
        if table.find(v6[v4].Player, v5) == nil then

        end;
        table.remove(v6[v4].Player, table.find(v6[v4].Player, v5));
        if not next(v6[v4].Player) then
            v6[v4].Player = nil;
        end;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
        return "UserId: " .. v5 .. " / Username: " .. l_Players_0:GetNameFromUserIdAsync(v5) .. " was removed from " .. v4;
    end;
end;