local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(v3, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    if v5 < 0 then
        return "Must be greater than 0";
    elseif math.floor(v5 / 25) ~= v5 / 25 then
        return "Must be in intervals of 25";
    else
        local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
        v4 = string.lower(v4);
        print("Code " .. v4 .. " had boost " .. v5 .. " added by " .. v3.Executor.Name);
        v6[v4].Reward.EventCurrencyBoost = v5;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
        return "Event currency boost " .. v5 .. " was added to code " .. v4;
    end;
end;