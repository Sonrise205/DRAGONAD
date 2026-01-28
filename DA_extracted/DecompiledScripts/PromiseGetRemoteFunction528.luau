local l_Nevermore_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"));
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = l_Nevermore_0("GetRemoteFunction");
local v4 = l_Nevermore_0("Promise");
local v5 = l_Nevermore_0("ResourceConstants");
if l_RunService_0:IsServer() then
    return function(v6) --[[ Line: 14 ]]
        -- upvalues: v4 (copy), v3 (copy)
        return v4.resolved(v3(v6));
    end;
else
    return function(v7) --[[ Line: 18 ]]
        -- upvalues: l_ReplicatedStorage_0 (copy), v5 (copy), v4 (copy), v3 (copy)
        assert(type(v7) == "string");
        local l_l_ReplicatedStorage_0_FirstChild_0 = l_ReplicatedStorage_0:FindFirstChild(v5.REMOTE_FUNCTION_STORAGE_NAME);
        if l_l_ReplicatedStorage_0_FirstChild_0 then
            local l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0 = l_l_ReplicatedStorage_0_FirstChild_0:FindFirstChild(v7);
            if l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0 then
                return v4.resolved(l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0);
            end;
        end;
        return v4.spawn(function(v10, _) --[[ Line: 29 ]]
            -- upvalues: v3 (ref), v7 (copy)
            v10(v3(v7));
        end);
    end;
end;