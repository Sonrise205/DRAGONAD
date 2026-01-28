local l_Nevermore_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"));
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = l_Nevermore_0("ResourceConstants");
if l_RunService_0:IsServer() then
    return function(v4) --[[ Line: 12 ]]
        -- upvalues: l_ReplicatedStorage_0 (copy), v3 (copy)
        assert(type(v4) == "string");
        local l_l_ReplicatedStorage_0_FirstChild_0 = l_ReplicatedStorage_0:FindFirstChild(v3.REMOTE_FUNCTION_STORAGE_NAME);
        if not l_l_ReplicatedStorage_0_FirstChild_0 then
            l_l_ReplicatedStorage_0_FirstChild_0 = Instance.new("Folder");
            l_l_ReplicatedStorage_0_FirstChild_0.Name = v3.REMOTE_FUNCTION_STORAGE_NAME;
            l_l_ReplicatedStorage_0_FirstChild_0.Parent = l_ReplicatedStorage_0;
        end;
        local l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0 = l_l_ReplicatedStorage_0_FirstChild_0:FindFirstChild(v4);
        if l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0 then
            return l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0;
        else
            l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0 = Instance.new("RemoteFunction");
            l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0.Name = v4;
            l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0.Parent = l_l_ReplicatedStorage_0_FirstChild_0;
            return l_l_l_ReplicatedStorage_0_FirstChild_0_FirstChild_0;
        end;
    end;
else
    return function(v7) --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (copy), v3 (copy)
        assert(type(v7) == "string");
        return l_ReplicatedStorage_0:WaitForChild(v3.REMOTE_FUNCTION_STORAGE_NAME):WaitForChild(v7);
    end;
end;