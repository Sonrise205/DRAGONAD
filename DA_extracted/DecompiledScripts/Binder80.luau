local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("Signal");
local v6 = {
    Model = true
};
local v7 = {};
v7.__index = v7;
v7.ClassName = "Binder";
v7.new = function(v8, v9, v10, ...) --[[ Line: 80 ]] --[[ Name: new ]]
    -- upvalues: v7 (copy), v4 (copy)
    local v11 = setmetatable({}, v7);
    v11._maid = v4.new();
    v11._tagName = v8 or error("Bad argument 'tagName', expected string");
    v11._constructor = v9 or error("Bad argument 'constructor', expected table or function");
    v11._predicate = v10 or function() --[[ Line: 91 ]]
        return true;
    end;
    v11._instToClass = {};
    v11._allClassSet = {};
    v11._pendingInstSet = {};
    v11._listeners = {};
    if select("#", ...) > 0 then
        v11._args = {
            ...
        };
    else
        v11._args = {};
    end;
    task.delay(5, function() --[[ Line: 107 ]]
        -- upvalues: v11 (copy)
        if not v11._loaded then
            warn("Binder is not loaded. Call :Init() on it!");
        end;
    end);
    return v11;
end;
v7.isBinder = function(v12) --[[ Line: 116 ]] --[[ Name: isBinder ]]
    local v13 = false;
    if type(v12) == "table" then
        v13 = v12.ClassName == "Binder";
    end;
    return v13;
end;
v7.Init = function(v14) --[[ Line: 120 ]] --[[ Name: Init ]]
    -- upvalues: l_CollectionService_0 (copy)
    if v14._loaded then
        return;
    else
        v14._loaded = true;
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        for _, v17 in pairs(l_CollectionService_0:GetTagged(v14._tagName)) do
            local v18 = l_BindableEvent_0.Event:Connect(function() --[[ Line: 128 ]]
                -- upvalues: v14 (copy), v17 (copy)
                v14:_waitForStreamedObject(v17, function() --[[ Line: 129 ]]
                    -- upvalues: v14 (ref), v17 (ref)
                    v14:_add(v17);
                end);
            end);
            l_BindableEvent_0:Fire();
            v18:Disconnect();
        end;
        l_BindableEvent_0:Destroy();
        v14._maid:GiveTask(l_CollectionService_0:GetInstanceAddedSignal(v14._tagName):Connect(function(v19) --[[ Line: 140 ]]
            -- upvalues: v14 (copy)
            v14:_waitForStreamedObject(v19, function() --[[ Line: 141 ]]
                -- upvalues: v14 (ref), v19 (copy)
                v14:_add(v19);
            end);
        end));
        v14._maid:GiveTask(l_CollectionService_0:GetInstanceRemovedSignal(v14._tagName):Connect(function(v20) --[[ Line: 145 ]]
            -- upvalues: v14 (copy)
            v14:_remove(v20);
        end));
        return v14;
    end;
end;
v7.GetConstructor = function(v21) --[[ Line: 152 ]] --[[ Name: GetConstructor ]]
    return v21._constructor;
end;
v7.ObserveInstance = function(v22, v23, v24) --[[ Line: 157 ]] --[[ Name: ObserveInstance ]]
    v22._listeners[v23] = v22._listeners[v23] or {};
    v22._listeners[v23][v24] = true;
    return function() --[[ Line: 161 ]]
        -- upvalues: v22 (copy), v23 (copy), v24 (copy)
        if not v22._listeners[v23] then
            return;
        else
            v22._listeners[v23][v24] = nil;
            if not next(v22._listeners[v23]) then
                v22._listeners[v23] = nil;
            end;
            return;
        end;
    end;
end;
v7._hasBasePart = function(_, v26) --[[ Line: 173 ]] --[[ Name: _hasBasePart ]]
    if v26:IsA("Model") and v26.PrimaryPart then
        return v26.PrimaryPart;
    elseif v26:IsA("GuiObject") then
        return true;
    else
        return v26:FindFirstChildWhichIsA("BasePart");
    end;
end;
v7._waitForStreamedObject = function(v27, v28, v29) --[[ Line: 183 ]] --[[ Name: _waitForStreamedObject ]]
    -- upvalues: v6 (copy)
    if v6[v28.ClassName] then
        if v27:_hasBasePart(v28) then
            v29();
            return;
        else
            local v30 = nil;
            v30 = v28.ChildAdded:Connect(function() --[[ Line: 189 ]]
                -- upvalues: v27 (copy), v28 (copy), v30 (ref), v29 (copy)
                if not v27:_hasBasePart(v28) then
                    return;
                else
                    v30:Disconnect();
                    v29();
                    return;
                end;
            end);
            v27._maid:GiveTask(v30);
            return;
        end;
    else
        v29();
        return;
    end;
end;
v7.GetClassAddedSignal = function(v31) --[[ Line: 204 ]] --[[ Name: GetClassAddedSignal ]]
    -- upvalues: v5 (copy)
    if v31._classAddedSignal then
        return v31._classAddedSignal;
    else
        v31._classAddedSignal = v5.new();
        v31._maid:GiveTask(v31._classAddedSignal);
        return v31._classAddedSignal;
    end;
end;
v7.GetClassRemovingSignal = function(v32) --[[ Line: 214 ]] --[[ Name: GetClassRemovingSignal ]]
    -- upvalues: v5 (copy)
    if v32._classRemovingSignal then
        return v32._classRemovingSignal;
    else
        v32._classRemovingSignal = v5.new();
        v32._maid:GiveTask(v32._classRemovingSignal);
        return v32._classRemovingSignal;
    end;
end;
v7.GetTag = function(v33) --[[ Line: 225 ]] --[[ Name: GetTag ]]
    return v33._tagName;
end;
v7.GetAll = function(v34) --[[ Line: 229 ]] --[[ Name: GetAll ]]
    local v35 = {};
    for v36, _ in pairs(v34._allClassSet) do
        v35[#v35 + 1] = v36;
    end;
    return v35;
end;
v7.GetAllSet = function(v38) --[[ Line: 238 ]] --[[ Name: GetAllSet ]]
    return v38._allClassSet;
end;
v7.BindClient = function(v39, v40) --[[ Line: 244 ]] --[[ Name: BindClient ]]
    -- upvalues: l_RunService_0 (copy), l_CollectionService_0 (copy)
    if not l_RunService_0:IsClient() then
        warn(("[Binder.BindClient] - Bindings '%s' done on the server! Will be replicated!"):format(v39._tagName));
    end;
    l_CollectionService_0:AddTag(v40, v39._tagName);
    return v39:Get(v40);
end;
v7.Bind = function(v41, v42) --[[ Line: 253 ]] --[[ Name: Bind ]]
    -- upvalues: l_RunService_0 (copy), l_CollectionService_0 (copy)
    if l_RunService_0:IsClient() then
        warn(("[Binder.Bind] - Bindings '%s' done on the client! Will be disrupted upon server replication!"):format(v41._tagName));
    end;
    l_CollectionService_0:AddTag(v42, v41._tagName);
    return v41:Get(v42);
end;
v7.Unbind = function(v43, v44) --[[ Line: 266 ]] --[[ Name: Unbind ]]
    -- upvalues: l_RunService_0 (copy), l_CollectionService_0 (copy)
    assert(typeof(v44) == "Instance");
    if l_RunService_0:IsClient() then
        warn(("[Binder.Bind] - Unbinding '%s' done on the client! Might be disrupted upon server replication!"):format(v43._tagName));
    end;
    l_CollectionService_0:RemoveTag(v44, v43._tagName);
end;
v7.UnbindClient = function(v45, v46) --[[ Line: 280 ]] --[[ Name: UnbindClient ]]
    -- upvalues: l_CollectionService_0 (copy)
    assert(typeof(v46) == "Instance");
    l_CollectionService_0:RemoveTag(v46, v45._tagName);
end;
v7.Get = function(v47, v48) --[[ Line: 285 ]] --[[ Name: Get ]]
    assert(typeof(v48) == "Instance", "Argument 'inst' is not an Instance");
    return v47._instToClass[v48];
end;
v7._add = function(v49, v50) --[[ Line: 290 ]] --[[ Name: _add ]]
    assert(typeof(v50) == "Instance", "Argument 'inst' is not an Instance");
    if not v49._predicate(v50) then
        return;
    elseif v49._instToClass[v50] then
        return;
    elseif v49._pendingInstSet[v50] == true then
        warn("[Binder._add] - Reentered add. Still loading, probably caused by error in constructor.");
        return;
    else
        v49._pendingInstSet[v50] = true;
        local v51 = nil;
        v51 = if type(v49._constructor) == "function" then v49._constructor(v50, unpack(v49._args)) else if v49._constructor.Create then v49._constructor:Create(v50, unpack(v49._args)) else v49._constructor.new(v50, unpack(v49._args));
        if v49._pendingInstSet[v50] ~= true then
            warn(("[Binder._add] - Failed to load instance %q of %q, removed while loading!"):format(v50:GetFullName(), (tostring(type(v49._constructor) == "table" and v49._constructor.ClassName or v49._constructor))));
            return;
        else
            v49._pendingInstSet[v50] = nil;
            if type(v51) ~= "table" or type(v51.Destroy) ~= "function" then
                warn(("[Binder._add] - Bad class constructed for tag %q"):format(v49._tagName));
                return;
            else
                assert(v49._instToClass[v50] == nil, "Overwrote");
                v49._allClassSet[v51] = true;
                v49._instToClass[v50] = v51;
                local v52 = v49._listeners[v50];
                if v52 then
                    local l_BindableEvent_1 = Instance.new("BindableEvent");
                    for v54, _ in pairs(v52) do
                        local v56 = l_BindableEvent_1.Event:Connect(function() --[[ Line: 348 ]]
                            -- upvalues: v54 (copy), v51 (ref)
                            v54(v51);
                        end);
                        l_BindableEvent_1:Fire();
                        v56:Disconnect();
                    end;
                    l_BindableEvent_1:Destroy();
                end;
                if v49._classAddedSignal then
                    v49._classAddedSignal:Fire(v51, v50);
                end;
                return;
            end;
        end;
    end;
end;
v7._remove = function(v57, v58) --[[ Line: 364 ]] --[[ Name: _remove ]]
    v57._pendingInstSet[v58] = nil;
    local v59 = v57._instToClass[v58];
    if v59 == nil then
        return;
    else
        if v57._classRemovingSignal then
            v57._classRemovingSignal:Fire(v59, v58);
        end;
        v57._instToClass[v58] = nil;
        v57._allClassSet[v59] = nil;
        local v60 = v57._listeners[v58];
        if v60 then
            local l_BindableEvent_2 = Instance.new("BindableEvent");
            for v62, _ in pairs(v60) do
                local v64 = l_BindableEvent_2.Event:Connect(function() --[[ Line: 387 ]]
                    -- upvalues: v62 (copy)
                    v62(nil);
                end);
                l_BindableEvent_2:Fire();
                v64:Disconnect();
            end;
            l_BindableEvent_2:Destroy();
        end;
        if v59.Destroy then
            v59:Destroy();
            return;
        else
            warn(("[Binder._remove] - Class %q no longer has destroy, something destroyed it!"):format((tostring(v57._tagName))));
            return;
        end;
    end;
end;
v7.Destroy = function(v65) --[[ Line: 410 ]] --[[ Name: Destroy ]]
    local _, _ = next(v65._instToClass);
    for v68, _ in pairs(v65._instToClass) do
        v65:_remove(v68);
    end;
    v65._maid:DoCleaning();
    setmetatable(v65, nil);
end;
return v7;