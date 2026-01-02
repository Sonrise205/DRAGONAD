local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("PlayerWrapper");
local v6 = l_Sonar_0("RemoteUtils");
local v7 = l_Sonar_0("WorldService");
local v8 = l_RunService_0:IsServer();
local v9 = {};
local v10 = v6.GetRemoteFunction("ReplicateItemRemote");
local v12 = {
    World = v7.GetWorldFromName, 
    MiscModels = function(v11) --[[ Line: 23 ]] --[[ Name: MiscModels ]]
        -- upvalues: v8 (copy)
        return {
            Name = v11, 
            Category = "MiscModels", 
            Model = v8 and game.ServerStorage.ObjectModels.MiscModels:FindFirstChild(v11) or nil
        };
    end
};
local _ = function(v13, v14) --[[ Line: 33 ]] --[[ Name: getModelFromPath ]]
    if type(v14) == "string" then
        return v13[v14];
    else
        for _, v16 in pairs(v14) do
            v13 = v13[v16];
        end;
        return v13;
    end;
end;
local function v27(v18, v19, v20) --[[ Line: 45 ]] --[[ Name: yieldForModel ]]
    -- upvalues: l_RunService_0 (copy), v9 (copy)
    local l_v18_0 = v18;
    local v22;
    if type(v19) == "string" then
        v22 = l_v18_0[v19];
    else
        for _, v24 in pairs(v19) do
            l_v18_0 = l_v18_0[v24];
        end;
        v22 = l_v18_0;
    end;
    if not v22 then
        repeat
            l_v18_0 = v18;
            if type(v19) == "string" then
                v22 = l_v18_0[v19];
            else
                for _, v26 in pairs(v19) do
                    l_v18_0 = l_v18_0[v26];
                end;
                v22 = l_v18_0;
            end;
            l_RunService_0.Heartbeat:Wait();
        until v22 or not v9[v20];
    end;
    return v22;
end;
local _ = function(v28) --[[ Line: 59 ]] --[[ Name: getStringFromPath ]]
    if type(v28) == "string" then
        return v28;
    else
        local v29 = "";
        for _, v31 in pairs(v28) do
            v29 = v29 .. v31;
        end;
        return v29;
    end;
end;
local function v40(v33, v34, v35) --[[ Line: 72 ]] --[[ Name: setModelToPath ]]
    if not v35 then
        warn("No model returned for", v33, v34);
        return nil;
    else
        local v36 = type(v34) == "string" and {
            v34
        } or v34;
        for _, v38 in v36 do
            local v39 = v33[v38];
            if v39 then
                v33 = v39;
            else
                v33[v38] = v35;
                return v35;
            end;
        end;
        return nil;
    end;
end;
local function v43(v41, v42) --[[ Line: 98 ]] --[[ Name: getObjectData ]]
    -- upvalues: v12 (copy), v4 (copy)
    v42 = v42 or type(v41) == "table" and v41.Category;
    if v42 and v12[v42] then
        return v12[v42](v41.Name);
    else
        return type(v41) == "table" and v4.GetObjectFromName(v41.Name) or v4.GetObjectFromName(v41);
    end;
end;
local function v48(v44, v45) --[[ Line: 110 ]] --[[ Name: removeModelFromPath ]]
    if type(v45) == "string" then
        if v44[v45] then
            v44[v45] = nil;
            return true;
        end;
    else
        for v46, v47 in v45 do
            if v46 == #v45 then
                if v44[v47] then
                    v44[v47] = nil;
                    return true;
                end;
            else
                v44 = v44[v47];
            end;
        end;
    end;
    return false;
end;
v0.ClearReplicatedItemsOfType = function(v49, v50, v51) --[[ Line: 133 ]] --[[ Name: ClearReplicatedItemsOfType ]]
    if not v49.ReplicatedObjects then
        return;
    else
        for v52, v53 in pairs(v49.ReplicatedObjects) do
            if v53.Category == v50 and not table.find(v51, v52) then
                v53.Model:Destroy();
                v49.ReplicatedObjects[v52] = nil;
            end;
        end;
        return;
    end;
end;
v0.ClearAllReplicatedItems = function(v54) --[[ Line: 150 ]] --[[ Name: ClearAllReplicatedItems ]]
    for v55, v56 in pairs(v54.ReplicatedObjects) do
        v56.Model:Destroy();
        v54.ReplicatedObjects[v55] = nil;
    end;
    v54.ReplicatedObjects = nil;
end;
local function _(v57) --[[ Line: 159 ]] --[[ Name: getModelFromViewportRender ]]
    -- upvalues: v0 (copy)
    local v58 = v0.Get(v57.GetViewportRender.ModelName);
    if v58 then
        v57.GetViewportRender.Set(v58);
        v58.Name = v57.Name;
    end;
    return v58;
end;
v0.Get = function(v60, v61) --[[ Line: 171 ]] --[[ Name: Get ]]
    -- upvalues: v43 (copy), v8 (copy), v0 (copy), v9 (copy), v27 (copy), v10 (copy), v40 (copy), v48 (copy)
    v60 = v43(v60);
    if not v60 then
        return;
    else
        v61 = v61 or "Model";
        local l_v60_0 = v60;
        local l_v61_0 = v61;
        local v64;
        if type(l_v61_0) == "string" then
            v64 = l_v60_0[l_v61_0];
        else
            for _, v66 in pairs(l_v61_0) do
                l_v60_0 = l_v60_0[v66];
            end;
            v64 = l_v60_0;
        end;
        if v64 then
            return v64;
        else
            if v8 and v60.GetViewportRender then
                l_v60_0 = v60;
                l_v61_0 = v0.Get(l_v60_0.GetViewportRender.ModelName);
                if l_v61_0 then
                    l_v60_0.GetViewportRender.Set(l_v61_0);
                    l_v61_0.Name = l_v60_0.Name;
                end;
                v64 = l_v61_0;
                if v64 then
                    return v64;
                end;
            end;
            l_v61_0 = v60.Name;
            local l_Category_0 = v60.Category;
            local l_v61_1 = v61;
            local v69;
            if type(l_v61_1) == "string" then
                v69 = l_v61_1;
            else
                local v70 = "";
                for _, v72 in pairs(l_v61_1) do
                    v70 = v70 .. v72;
                end;
                v69 = v70;
            end;
            l_v60_0 = l_v61_0 .. l_Category_0 .. v69;
            if v9[l_v60_0] then
                return (v27(v60, v61, l_v60_0));
            else
                v9[l_v60_0] = true;
                l_v61_0 = v10:InvokeServer({
                    Name = v60.Name, 
                    Category = v60.Category
                }, v61);
                if not l_v61_0 then
                    v9[l_v60_0] = nil;
                    return;
                else
                    v40(v60, v61, l_v61_0);
                    l_v61_0.Destroying:Once(function() --[[ Line: 217 ]]
                        -- upvalues: v9 (ref), l_v60_0 (copy), v48 (ref), v60 (ref), v61 (ref)
                        v9[l_v60_0] = nil;
                        if v48(v60, v61) then
                            v9[l_v60_0] = nil;
                        end;
                    end);
                    return l_v61_0;
                end;
            end;
        end;
    end;
end;
v0.GetObject = function(v73) --[[ Line: 231 ]] --[[ Name: GetObject ]]
    -- upvalues: v43 (copy)
    return v43(v73.Category);
end;
v0.Replicate = function(v74, v75, v76) --[[ Line: 236 ]] --[[ Name: Replicate ]]
    -- upvalues: v43 (copy), v0 (copy)
    local l_ReplicationGui_0 = v74.ReplicationGui;
    v75 = v43(v75, v75.Category);
    if not v75 then
        return;
    elseif v75.DontReplicate then
        return;
    else
        local v78 = nil;
        if v75.GetViewportRender then
            local l_v75_0 = v75;
            local v80 = v0.Get(l_v75_0.GetViewportRender.ModelName);
            if v80 then
                l_v75_0.GetViewportRender.Set(v80);
                v80.Name = l_v75_0.Name;
            end;
            v78 = v80;
        end;
        if not v78 then
            local l_v75_1 = v75;
            if type(v76) == "string" then
                v78 = l_v75_1[v76];
            else
                for _, v83 in pairs(v76) do
                    l_v75_1 = l_v75_1[v83];
                end;
                v78 = l_v75_1;
            end;
        end;
        if not v78 then
            return;
        else
            local l_Name_0 = v75.Name;
            local l_Category_1 = v75.Category;
            local v86;
            if type(v76) == "string" then
                v86 = v76;
            else
                local v87 = "";
                for _, v89 in pairs(v76) do
                    v87 = v87 .. v89;
                end;
                v86 = v87;
            end;
            local v90 = l_Name_0 .. l_Category_1 .. v86;
            if v75.Category == "Dragons" then
                v0.ClearReplicatedItemsOfType(v74, "Dragons", {});
            end;
            l_Name_0 = l_ReplicationGui_0:FindFirstChild(v90);
            if not l_Name_0 then
                l_Name_0 = v78:Clone();
                l_Name_0.Name = v90;
                l_Name_0.Parent = l_ReplicationGui_0;
                if not v74.ReplicatedObjects then
                    v74.ReplicatedObjects = {};
                    v74.Maid:GiveTask(function() --[[ Line: 279 ]]
                        -- upvalues: v0 (ref), v74 (copy)
                        local l_status_0, l_result_0 = pcall(v0.ClearAllReplicatedItems, v74);
                        if not l_status_0 then
                            warn(l_result_0);
                        end;
                    end);
                end;
                v74.ReplicatedObjects[v75.Name] = {
                    Category = v75.Category, 
                    Model = l_Name_0
                };
            end;
            return l_Name_0;
        end;
    end;
end;
if v8 then
    v10.OnServerInvoke = function(v93, ...) --[[ Line: 298 ]]
        -- upvalues: v5 (copy), v0 (copy)
        local v94 = v5.getWrapperFromPlayer(v93);
        if not v94 then
            return;
        else
            return v0.Replicate(v94, ...);
        end;
    end;
end;
v4.GetItemModel = v0.Get;
return v0;