local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v2, v3) --[[ Line: 13 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v4 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v3 = string.lower(v3);
    print("Code " .. v3 .. " was removed by " .. v2.Executor.Name);
    if v4[v3] then
        v4[v3] = nil;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v4);
        return "Code " .. v3 .. " was removed from the approval queue";
    else
        return v3 .. " is not in the approval queue?";
    end;
end;