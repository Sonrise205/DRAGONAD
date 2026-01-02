local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    print("Code " .. v4 .. " had role " .. v5 .. " removed by " .. v3.Executor.Name);
    if table.find(v6[v4], v5) == nil then

    end;
    v6[v4][v5] = nil;
    l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
    return "Role " .. v5 .. " was removed from code " .. v4;
end;