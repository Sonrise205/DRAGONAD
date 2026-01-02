local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Constants");
local v4 = l_RunService_0:IsServer();
local l_RemoteStorageName_0 = v3.RemoteStorageName;
local function _() --[[ Line: 16 ]] --[[ Name: getStorageFolder ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_RemoteStorageName_0 (copy)
    local l_l_ReplicatedStorage_0_FirstChild_0 = l_ReplicatedStorage_0:FindFirstChild(l_RemoteStorageName_0);
    if not l_l_ReplicatedStorage_0_FirstChild_0 then
        l_l_ReplicatedStorage_0_FirstChild_0 = Instance.new("Folder");
        l_l_ReplicatedStorage_0_FirstChild_0.Name = l_RemoteStorageName_0;
        l_l_ReplicatedStorage_0_FirstChild_0.Parent = l_ReplicatedStorage_0;
    end;
    return l_l_ReplicatedStorage_0_FirstChild_0;
end;
local function _(v8, v9, v10) --[[ Line: 28 ]] --[[ Name: getRemoteFromFolder ]]
    local l_v8_FirstChild_0 = v8:FindFirstChild(v9);
    if l_v8_FirstChild_0 then
        return l_v8_FirstChild_0;
    else
        l_v8_FirstChild_0 = Instance.new(v10);
        l_v8_FirstChild_0.Name = v9;
        l_v8_FirstChild_0.Parent = v8;
        return l_v8_FirstChild_0;
    end;
end;
v0.GetRemoteFunction = function(v13) --[[ Line: 48 ]] --[[ Name: GetRemoteFunction ]]
    -- upvalues: v4 (copy), l_ReplicatedStorage_0 (copy), l_RemoteStorageName_0 (copy)
    if v4 then
        local l_l_ReplicatedStorage_0_FirstChild_1 = l_ReplicatedStorage_0:FindFirstChild(l_RemoteStorageName_0);
        if not l_l_ReplicatedStorage_0_FirstChild_1 then
            l_l_ReplicatedStorage_0_FirstChild_1 = Instance.new("Folder");
            l_l_ReplicatedStorage_0_FirstChild_1.Name = l_RemoteStorageName_0;
            l_l_ReplicatedStorage_0_FirstChild_1.Parent = l_ReplicatedStorage_0;
        end;
        local l_l_l_ReplicatedStorage_0_FirstChild_1_0 = l_l_ReplicatedStorage_0_FirstChild_1;
        l_l_ReplicatedStorage_0_FirstChild_1 = l_l_l_ReplicatedStorage_0_FirstChild_1_0:FindFirstChild(v13);
        if l_l_ReplicatedStorage_0_FirstChild_1 then
            return l_l_ReplicatedStorage_0_FirstChild_1;
        else
            l_l_ReplicatedStorage_0_FirstChild_1 = Instance.new("RemoteFunction");
            l_l_ReplicatedStorage_0_FirstChild_1.Name = v13;
            l_l_ReplicatedStorage_0_FirstChild_1.Parent = l_l_l_ReplicatedStorage_0_FirstChild_1_0;
            return l_l_ReplicatedStorage_0_FirstChild_1;
        end;
    else
        return l_ReplicatedStorage_0:WaitForChild(l_RemoteStorageName_0):WaitForChild(v13);
    end;
end;
v0.GetRemoteEvent = function(v16) --[[ Line: 59 ]] --[[ Name: GetRemoteEvent ]]
    -- upvalues: v4 (copy), l_ReplicatedStorage_0 (copy), l_RemoteStorageName_0 (copy)
    if v4 then
        local l_l_ReplicatedStorage_0_FirstChild_2 = l_ReplicatedStorage_0:FindFirstChild(l_RemoteStorageName_0);
        if not l_l_ReplicatedStorage_0_FirstChild_2 then
            l_l_ReplicatedStorage_0_FirstChild_2 = Instance.new("Folder");
            l_l_ReplicatedStorage_0_FirstChild_2.Name = l_RemoteStorageName_0;
            l_l_ReplicatedStorage_0_FirstChild_2.Parent = l_ReplicatedStorage_0;
        end;
        local l_l_l_ReplicatedStorage_0_FirstChild_2_0 = l_l_ReplicatedStorage_0_FirstChild_2;
        l_l_ReplicatedStorage_0_FirstChild_2 = l_l_l_ReplicatedStorage_0_FirstChild_2_0:FindFirstChild(v16);
        if l_l_ReplicatedStorage_0_FirstChild_2 then
            return l_l_ReplicatedStorage_0_FirstChild_2;
        else
            l_l_ReplicatedStorage_0_FirstChild_2 = Instance.new("RemoteEvent");
            l_l_ReplicatedStorage_0_FirstChild_2.Name = v16;
            l_l_ReplicatedStorage_0_FirstChild_2.Parent = l_l_l_ReplicatedStorage_0_FirstChild_2_0;
            return l_l_ReplicatedStorage_0_FirstChild_2;
        end;
    else
        return l_ReplicatedStorage_0:WaitForChild(l_RemoteStorageName_0):WaitForChild(v16);
    end;
end;
return v0;