local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(_, v4, v5) --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v4 = string.lower(v4);
    if v6[v4].Reward[v5] then
        v6[v4].Reward[v5] = nil;
        l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
        return "Cosmetic " .. v5 .. " reward was removed from code " .. v4;
    else
        return "Code " .. v4 .. " does not have " .. v5 .. " cosmetic reward in it?";
    end;
end;