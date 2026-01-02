local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DragonService");
return function(v5, v6, v7, v8, v9, v10, v11) --[[ Line: 16 ]]
    -- upvalues: l_Sonar_0 (copy), v4 (copy), l_DataStoreService_0 (copy)
    local v12 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v6 = string.lower(v6);
    print("Code " .. v6 .. " had dragon " .. v7 .. "added by " .. v5.Executor.Name);
    if not v12[v6].Reward[v7] then
        v12[v6].Reward[v7] = {
            Amount = 1, 
            Age = v4.GetNearAgedFromAge(v8), 
            DefaultColors = v9, 
            Tradable = v10, 
            OriginalOwnerUserId = v11
        };
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v12);
        return "Dragon " .. v7 .. " was added to code " .. v6;
    else
        local v13 = v12[v6].Reward[v7];
        v13.Amount = v13.Amount + 1;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v12);
        return "Code " .. v6 .. " already has " .. v7 .. " in it. Amount has been increased by 1 " .. v12[v6].Reward[v7].Amount .. ". No other settings have changed.";
    end;
end;