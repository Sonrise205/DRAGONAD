local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5, v6) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v7 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    print("Code " .. v4 .. " had accessory " .. v5 .. " " .. v6 .. "added by " .. v3.Executor.Name);
    if table.find(v7[v4].Reward, v5) == nil then

    end;
    v7[v4].Reward[v5] = v6;
    l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v7);
    return "Item " .. v5 .. " " .. v6 .. " was added to code " .. v4;
end;