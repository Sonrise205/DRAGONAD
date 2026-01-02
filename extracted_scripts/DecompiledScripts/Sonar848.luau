local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerScriptService_0 = game:GetService("ServerScriptService");
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Workspace_0 = game:GetService("Workspace");
local l_ModuleScriptLoader_0 = require(script:WaitForChild("ModuleScriptLoader"));
local l_ReplicationUtils_0 = require(script:WaitForChild("ReplicationUtils"));
local function v9(v7, v8) --[[ Line: 20 ]] --[[ Name: waitForTag ]]
    -- upvalues: l_CollectionService_0 (copy), l_RunService_0 (copy)
    if not l_CollectionService_0:HasTag(v7, v8) then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until l_CollectionService_0:HasTag(v7, v8);
    end;
end;
v9(l_Workspace_0, "Setup");
if l_RunService_0:IsServer() and l_RunService_0:IsClient() or not l_RunService_0:IsRunning() then
    if l_RunService_0:IsRunning() then
        warn("Warning: Loading all modules in PlaySolo. It's recommended you use accurate play solo.");
    end;
    local v10 = l_ModuleScriptLoader_0.new({
        l_ReplicationUtils_0.ScriptType.SHARED, 
        l_ReplicationUtils_0.ScriptType.SERVER, 
        l_ReplicationUtils_0.ScriptType.CLIENT
    });
    v10:AddModulesFromParent(l_ServerScriptService_0:WaitForChild("Sonar"));
    return v10;
elseif l_RunService_0:IsServer() then
    local v11 = l_ReplicationUtils_0.createReplicationFolder("_replicationFolder");
    local v12 = l_ModuleScriptLoader_0.new({
        l_ReplicationUtils_0.ScriptType.SHARED, 
        l_ReplicationUtils_0.ScriptType.SERVER
    }, {
        [l_ReplicationUtils_0.ScriptType.CLIENT] = v11, 
        [l_ReplicationUtils_0.ScriptType.SHARED] = v11
    });
    v12:AddModulesFromParent(l_ServerScriptService_0:WaitForChild("Sonar"));
    if l_ServerScriptService_0:FindFirstChild("Library") then
        v12:AddModulesFromParent(l_ServerScriptService_0.Library);
    end;
    if l_ServerScriptService_0:FindFirstChild("WorldModules") then
        v12:AddModulesFromParent(l_ServerScriptService_0.WorldModules);
    end;
    l_CollectionService_0:AddTag(l_Workspace_0, "ModulesReplicated");
    return v12;
elseif l_RunService_0:IsClient() then
    v9(l_Workspace_0, "ModulesReplicated");
    local v13 = l_ModuleScriptLoader_0.new({
        l_ReplicationUtils_0.ScriptType.SHARED, 
        l_ReplicationUtils_0.ScriptType.CLIENT
    });
    v13:AddModulesFromParent(l_ReplicatedStorage_0:WaitForChild("_replicationFolder"));
    return v13;
else
    error("Error: Unknown state");
    return;
end;