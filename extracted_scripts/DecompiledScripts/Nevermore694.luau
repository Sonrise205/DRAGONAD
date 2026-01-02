local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ServerScriptService_0 = game:GetService("ServerScriptService");
assert(script:IsA("ModuleScript"), "Invalid script type. For Nevermore to work correctly, it should be a ModuleScript named \"Nevermore\" parented to ReplicatedStorage");
assert(script.Name == "Nevermore", "Invalid script name. For Nevermore to work correctly, it should be a ModuleScript named \"Nevermore\" parented to ReplicatedStorage");
assert(script.Parent == l_ReplicatedStorage_0, "Invalid parent. For Nevermore to work correctly, it should be a ModuleScript named \"Nevermore\" parented to ReplicatedStorage");
local function v8(v3, v4, v5) --[[ Line: 19 ]] --[[ Name: handleRetrieving ]]
    assert(type(v3) == "table", "Error: retrieving must be a table");
    assert(type(v4) == "function", "Error: func must be a function");
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    local v7 = nil;
    v3[v5] = function() --[[ Line: 25 ]]
        -- upvalues: v7 (ref), l_BindableEvent_0 (copy)
        if v7 ~= nil and v7 then
            return v7;
        else
            l_BindableEvent_0.Event:Wait();
            return v7;
        end;
    end;
    v7 = v4(v5);
    assert(v7 ~= nil, "result cannot be nil");
    v3[v5] = nil;
    l_BindableEvent_0:Fire();
    l_BindableEvent_0:Destroy();
    return v7;
end;
local function v13(v9) --[[ Line: 44 ]] --[[ Name: asyncCache ]]
    -- upvalues: v8 (copy)
    assert(type(v9) == "function", "Error: func must be a userdata");
    local v10 = {};
    local v11 = {};
    return function(v12) --[[ Line: 50 ]]
        -- upvalues: v10 (copy), v11 (copy), v8 (ref), v9 (copy)
        assert(v12 ~= nil, "Error: Argument");
        if v10[v12] ~= nil then
            return v10[v12];
        elseif v11[v12] then
            return v11[v12]();
        else
            v10[v12] = v8(v11, v9, v12);
            return v10[v12];
        end;
    end;
end;
local function v20(v14, v15) --[[ Line: 65 ]] --[[ Name: retrieve ]]
    -- upvalues: l_RunService_0 (copy)
    assert(type(v15) == "string", "Error: className must be a string");
    assert(typeof(v14) == "Instance", ("Error: parent must be an Instance, got '%s'"):format((typeof(v14))));
    return l_RunService_0:IsServer() and function(v16) --[[ Line: 69 ]]
        -- upvalues: v14 (copy), v15 (copy)
        local l_v14_FirstChild_0 = v14:FindFirstChild(v16);
        if not l_v14_FirstChild_0 then
            l_v14_FirstChild_0 = Instance.new(v15);
            l_v14_FirstChild_0.Archivable = false;
            l_v14_FirstChild_0.Name = v16;
            l_v14_FirstChild_0.Parent = v14;
        end;
        return l_v14_FirstChild_0;
    end or function(v18) --[[ Line: 78 ]]
        -- upvalues: v14 (copy), v15 (copy)
        local v19 = v14:WaitForChild(v18, 5);
        if v19 then
            return v19;
        else
            warn(("Warning: No '%s' found, be sure to require '%s' on the server. Yielding for '%s'"):format(tostring(v18), tostring(v18), v15));
            return v14:WaitForChild(v18);
        end;
    end;
end;
local function v23(v21) --[[ Line: 92 ]] --[[ Name: getRepository ]]
    -- upvalues: l_RunService_0 (copy), l_ServerScriptService_0 (copy)
    if l_RunService_0:IsServer() then
        local l_Nevermore_0 = l_ServerScriptService_0:FindFirstChild("Nevermore");
        if not l_Nevermore_0 then
            warn("Warning: No repository of Nevermore modules found (Expected in ServerScriptService with name \"Nevermore\"). Library retrieval will fail.");
            l_Nevermore_0 = Instance.new("Folder");
            l_Nevermore_0.Name = "Nevermore";
        end;
        return l_Nevermore_0;
    else
        return v21("Modules");
    end;
end;
local function v28(v24) --[[ Line: 110 ]] --[[ Name: getLibraryCache ]]
    local v25 = {};
    for _, v27 in pairs(v24:GetDescendants()) do
        if v27:IsA("ModuleScript") and not v27:FindFirstAncestorOfClass("ModuleScript") then
            if v25[v27.Name] then
                warn(("Warning: Duplicate name of '%s' already exists! Using first found!"):format(v27.Name));
            end;
            v25[v27.Name] = v27;
        end;
    end;
    return v25;
end;
local v29 = {
    BOTH = 0, 
    SERVER = 1, 
    CLIENT = 2
};
local function v35(v30, v31, v32) --[[ Line: 131 ]] --[[ Name: doReplicate ]]
    -- upvalues: v29 (copy)
    if v30:lower():find("server") then
        return v29.SERVER;
    elseif v30:lower():find("client") then
        return v29.CLIENT;
    else
        local l_Parent_0 = v31.Parent;
        while true do
            if l_Parent_0 and l_Parent_0 ~= v32 then
                local v34 = l_Parent_0.Name:lower();
                if v34:find("server") then
                    return v29.SERVER;
                elseif v34:find("client") then
                    return v29.CLIENT;
                else
                    l_Parent_0 = l_Parent_0.Parent;
                end;
            else
                return v29.BOTH;
            end;
        end;
    end;
end;
local function v45(v36, v37, v38) --[[ Line: 152 ]] --[[ Name: replicateRepository ]]
    -- upvalues: v35 (copy), v29 (copy)
    local v39 = {};
    for v40, v41 in pairs(v37) do
        local v42 = v35(v40, v41, v38);
        if v42 == v29.BOTH then
            v41.Parent = v36;
        elseif v42 == v29.CLIENT then
            v41.Parent = v36;
            table.insert(v39, v40);
        end;
    end;
    for _, v44 in pairs(v39) do
        v39[v44] = nil;
    end;
end;
local _ = function(v46) --[[ Line: 170 ]] --[[ Name: debugLoading ]]
    local v47 = 0;
    local _ = 0;
    return function(v49, ...) --[[ Line: 174 ]]
        -- upvalues: v47 (ref), v46 (copy)
        v47 = v47 + 1;
        local _ = v47;
        local _ = tick();
        return (v46(v49, ...));
    end;
end;
local function _(v53) --[[ Line: 195 ]] --[[ Name: getLibraryLoader ]]
    return function(v54) --[[ Line: 196 ]]
        -- upvalues: v53 (copy)
        if typeof(v54) == "Instance" and v54:IsA("ModuleScript") then
            return require(v54);
        elseif type(v54) == "string" then
            local v55 = v53[v54] or error("Error: Library '" .. v54 .. "' does not exist.", 2);
            return require(v55);
        else
            error(("Error: module must be a string or ModuleScript, got '%s' for '%s'"):format(typeof(v54), (tostring(v54))));
            return;
        end;
    end;
end;
local v57 = v20(v20(l_ReplicatedStorage_0, "Folder")("NevermoreResources"), "Folder");
local v58 = v23(v57);
local v59 = v28(v58);
if l_RunService_0:IsServer() and not l_RunService_0:IsClient() then
    v45(v57("Modules"), v59, v58);
end;
local v60 = {};
local l_v13_0 = v13;
local function v64(v62) --[[ Line: 196 ]]
    -- upvalues: v59 (copy)
    if typeof(v62) == "Instance" and v62:IsA("ModuleScript") then
        return require(v62);
    elseif type(v62) == "string" then
        local v63 = v59[v62] or error("Error: Library '" .. v62 .. "' does not exist.", 2);
        return require(v63);
    else
        error(("Error: module must be a string or ModuleScript, got '%s' for '%s'"):format(typeof(v62), (tostring(v62))));
        return;
    end;
end;
local v65 = 0;
local _ = 0;
local v67;
do
    local l_v65_0 = v65;
    v67 = function(v69, ...) --[[ Line: 174 ]]
        -- upvalues: l_v65_0 (ref), v64 (copy)
        l_v65_0 = l_v65_0 + 1;
        local _ = l_v65_0;
        local _ = tick();
        return (v64(v69, ...));
    end;
end;
v60.require = l_v13_0(v67);
setmetatable(v60, {
    __call = function(_, ...) --[[ Line: 225 ]] --[[ Name: __call ]]
        -- upvalues: v60 (copy)
        return v60.require(...);
    end, 
    __index = function(_, v74) --[[ Line: 228 ]] --[[ Name: __index ]]
        -- upvalues: v60 (copy)
        return v60.require(v74);
    end
});
return v60;