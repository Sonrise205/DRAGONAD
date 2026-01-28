local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy), l_Players_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    print("Code " .. v4 .. " had UserId" .. v5 .. " added by " .. v3.Executor.Name);
    if not v6[v4].Player then
        v6[v4].Player = {};
    end;
    if table.find(v6[v4].Player, v5) == nil then

    end;
    table.insert(v6[v4].Player, v5);
    l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
    return "UserId: " .. v5 .. " / Username: " .. l_Players_0:GetNameFromUserIdAsync(v5) .. " was added to code " .. v4;
end;