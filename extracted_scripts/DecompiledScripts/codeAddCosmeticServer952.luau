local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    print("Code " .. v4 .. " had cosmetic " .. v5 .. " added by " .. v3.Executor.Name);
    if not v6[v4].Reward[v5] then
        v6[v4].Reward[v5] = 1;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
        return "Cosmetic " .. v5 .. " was added to code " .. v4;
    else
        return "Code " .. v4 .. " already has " .. v5 .. " in it?";
    end;
end;