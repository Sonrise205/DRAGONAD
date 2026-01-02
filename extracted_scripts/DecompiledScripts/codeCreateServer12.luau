local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v2, v3, v4) --[[ Line: 13 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v5 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v3 = string.lower(v3);
    if l_DataStoreService_0:GetDataStore("codes/live"):GetAsync(v3) then
        return "Code " .. v3 .. " already exists in live! Choose a new codename.";
    else
        print("Code " .. v3 .. " was created by " .. v2.Executor.Name);
        if v5[v3] then
            return "Code " .. v3 .. " is already waiting for approval";
        else
            v5[v3] = {
                Expire = v4 or 604800, 
                Reward = {}
            };
            l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v5);
            return "Code " .. v3 .. " is now pending approval";
        end;
    end;
end;