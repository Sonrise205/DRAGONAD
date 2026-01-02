local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v3 = l_Sonar_0("Constants");
return function(v4, v5) --[[ Line: 15 ]]
    -- upvalues: l_Sonar_0 (copy), v3 (copy), l_DataStoreService_0 (copy)
    local v6 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    v5 = string.lower(v5);
    if v6[v5] ~= nil then
        local v7 = false;
        for _, v9 in ipairs(v3.CodeRoles) do
            if v6[v5][v9] then
                v7 = true;
                break;
            end;
        end;
        local v10 = false;
        if v6[v5].Player then
            v10 = #v6[v5].Player > 0;
        end;
        if not table.find(v3.LiveDeveloperAdminUse, v4.Executor.UserId) and not v7 and not v10 then
            return "Code " .. v5 .. " must have a role or player id added";
        else
            print("Code " .. v5 .. " has been approved by " .. v4.Executor.Name);
            v6[v5].Expire = os.time() + v6[v5].Expire;
            l_DataStoreService_0:GetDataStore("codes/live"):SetAsync(v5, v6[v5]);
            v6[v5] = nil;
            l_DataStoreService_0:GetDataStore("codes/approvals"):SetAsync("1", v6);
            return v5 .. " was added to live codes";
        end;
    else
        return "Code " .. v5 .. " is not in approval queue?";
    end;
end;