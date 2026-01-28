local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("PlayerWrapper");
local v6 = l_Sonar_0("RemoteUtils");
local l_WorkspaceStorageName_0 = l_Sonar_0("Constants").WorkspaceStorageName;
local v8 = l_RunService_0:IsServer();
local v9 = not v8 and v5.GetClient();
local v10 = {};
local v11 = v6.GetRemoteFunction("ReplicateWorkspaceModelRemote");
local v12 = nil;
if v8 then
    v12 = Instance.new("Folder");
    v12.Name = l_WorkspaceStorageName_0;
    v12.Parent = game:GetService("ServerStorage");
end;
local function v15(v13) --[[ Line: 34 ]] --[[ Name: yieldForModel ]]
    -- upvalues: v9 (copy), l_RunService_0 (copy), v10 (copy)
    local l_FirstChild_0 = v9.ReplicationGui:FindFirstChild(v13);
    if not l_FirstChild_0 then
        repeat
            l_FirstChild_0 = v9.ReplicationGui:FindFirstChild(v13);
            l_RunService_0.Heartbeat:Wait();
        until l_FirstChild_0 or not v10[v13];
    end;
    return l_FirstChild_0;
end;
v0.Get = function(v16) --[[ Line: 48 ]] --[[ Name: Get ]]
    -- upvalues: v10 (copy), v15 (copy), v11 (copy)
    if v10[v16] then
        return (v15(v16));
    else
        v10[v16] = true;
        local v17 = v11:InvokeServer(v16);
        if not v17 then
            v10[v16] = nil;
            return;
        else
            return v17;
        end;
    end;
end;
v0.Reparent = function(v18, ...) --[[ Line: 67 ]] --[[ Name: Reparent ]]
    -- upvalues: v8 (copy), l_RunService_0 (copy), v12 (ref)
    local v19 = {
        ...
    };
    if v8 then
        v18.Name = v19[1];
        v18.Parent = nil;
        task.wait();
        l_RunService_0.Stepped:Wait();
        v18.Parent = v12;
        return;
    else
        local l_Folder_0 = Instance.new("Folder");
        l_Folder_0.Name = "LocalStreamingModel";
        l_Folder_0.Parent = v19[1];
        v18.Parent = l_Folder_0;
        return;
    end;
end;
v0.Replicate = function(v21, v22) --[[ Line: 86 ]] --[[ Name: Replicate ]]
    -- upvalues: v12 (ref)
    local l_ReplicationGui_0 = v21.ReplicationGui;
    local l_v12_FirstChild_0 = v12:FindFirstChild(v22);
    if not l_v12_FirstChild_0 then
        return;
    else
        local l_l_ReplicationGui_0_FirstChild_0 = l_ReplicationGui_0:FindFirstChild(v22);
        if not l_l_ReplicationGui_0_FirstChild_0 then
            l_l_ReplicationGui_0_FirstChild_0 = l_v12_FirstChild_0:Clone();
            l_l_ReplicationGui_0_FirstChild_0.Name = v22;
            l_l_ReplicationGui_0_FirstChild_0.Parent = l_ReplicationGui_0;
        end;
        return l_l_ReplicationGui_0_FirstChild_0;
    end;
end;
v0.CreateLocationAttachment = function(v26, v27) --[[ Line: 106 ]] --[[ Name: CreateLocationAttachment ]]
    -- upvalues: l_Workspace_0 (copy)
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Name = v26;
    l_Attachment_0.WorldPosition = v27;
    l_Attachment_0.Parent = l_Workspace_0.Terrain;
    return l_Attachment_0;
end;
if v8 then
    v11.OnServerInvoke = function(v29, ...) --[[ Line: 116 ]]
        -- upvalues: v5 (copy), v0 (copy)
        local v30 = v5.getWrapperFromPlayer(v29);
        if not v30 then
            return;
        else
            return v0.Replicate(v30, ...);
        end;
    end;
end;
return v0;