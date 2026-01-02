local v0 = {};
local l_RunService_0 = game:GetService("RunService");
local _ = require(script.Infra.Types);
local v3 = {
    sdkWarningsEnabled = true, 
    includeWarningStackTrace = false, 
    sdkDebugEnabled = false, 
    customUrl = nil
};
local v4 = {};
local v5 = {};
local v6 = false;
local v7 = false;
local v8 = l_RunService_0:IsServer();
local function _(v9) --[[ Line: 69 ]] --[[ Name: RequireModule ]]
    if v9.Loaded then
        return v9.Module;
    else
        local v10 = require(v9.Instance);
        v9.Module = v10;
        v9.Loaded = true;
        return v10;
    end;
end;
local function v15(v12, v13) --[[ Line: 81 ]] --[[ Name: AddModule ]]
    -- upvalues: v5 (copy), v4 (copy)
    if v13 then
        v5[v12.Name] = {
            Name = v12.Name, 
            Instance = v12
        };
        return;
    else
        local v14 = {
            Name = v12.Name, 
            Instance = v12, 
            Loaded = false, 
            Module = nil
        };
        v4[v12.Name] = v14;
        return;
    end;
end;
local function v28(v16) --[[ Line: 99 ]] --[[ Name: AddModuleFolder ]]
    -- upvalues: v15 (copy), v7 (ref), v4 (copy)
    local function v17(v18, v19) --[[ Line: 101 ]] --[[ Name: search ]]
        -- upvalues: v15 (ref), v17 (copy)
        for _, v21 in ipairs(v18:GetChildren()) do
            if v21:IsA("ModuleScript") then
                v15(v21, v19);
            end;
            v17(v21, v19);
        end;
    end;
    v17(v16:WaitForChild("Modules"));
    v17(v16:WaitForChild("Public"), true);
    local function v26(v22, v23) --[[ Line: 113 ]] --[[ Name: moduleAddedLate ]]
        -- upvalues: v15 (ref), v7 (ref), v4 (ref)
        if v22:IsA("ModuleScript") then
            v15(v22, v23);
            if v7 and not v23 then
                local v24 = v4[v22.Name];
                if v24.Loaded then
                    local _ = v24.Module;
                    return;
                else
                    v24.Module = require(v24.Instance);
                    v24.Loaded = true;
                end;
            end;
        end;
    end;
    v16.Modules.DescendantAdded:Connect(v26);
    v16.Public.DescendantAdded:Connect(function(v27) --[[ Line: 123 ]]
        -- upvalues: v15 (ref)
        if v27:IsA("ModuleScript") then
            v15(v27, true);
        end;
    end);
end;
local function v33(v29, v30, v31) --[[ Line: 128 ]] --[[ Name: FindModule ]]
    local v32 = tick();
    while true do
        if tick() - v32 < (v31 or 5) then
            if v29[v30] then
                return v29[v30];
            else
                task.wait();
            end;
        else
            error("Gamebeast service \"" .. v30 .. "\" not found!");
            return;
        end;
    end;
end;
local function _(v34) --[[ Line: 140 ]] --[[ Name: GetModule ]]
    -- upvalues: v33 (copy), v4 (copy)
    return v33(v4, v34);
end;
local function _(v36) --[[ Line: 144 ]] --[[ Name: GetPublicModule ]]
    -- upvalues: v33 (copy), v5 (copy)
    return v33(v5, v36);
end;
local function v48() --[[ Line: 148 ]] --[[ Name: StartSDK ]]
    -- upvalues: v6 (ref), v8 (copy), v28 (copy), v15 (copy), v33 (copy), v4 (copy), v3 (copy), v7 (ref)
    if v6 then
        return;
    else
        v6 = true;
        local v38 = v8 and script.Infra.Server or script.Infra.Client;
        v28(v38);
        v28(script.Infra.Shared);
        v15(script.Infra:WaitForChild("MetaData"));
        local v39 = v33(v4, "DataCache");
        local v40;
        if v39.Loaded then
            v40 = v39.Module;
        else
            local v41 = require(v39.Instance);
            v39.Module = v41;
            v39.Loaded = true;
            v40 = v41;
        end;
        v40:Set("Settings", table.clone(v3));
        for _, v43 in v4 do
            if v43.Loaded then
                local _ = v43.Module;
            else
                v43.Module = require(v43.Instance);
                v43.Loaded = true;
            end;
        end;
        v7 = true;
        for _, v46 in v4 do
            if type(v46.Module) == "table" then
                local v47 = rawget(v46.Module, "Init");
                if v47 then
                    task.spawn(v47, v46.Module);
                end;
            end;
        end;
        return;
    end;
end;
v0.GetService = function(_, v50) --[[ Line: 203 ]] --[[ Name: GetService ]]
    -- upvalues: v48 (copy), v33 (copy), v5 (copy)
    v48();
    v50 = string.gsub(v50, "Service", "");
    local v51 = v33(v5, v50);
    if v51 then
        return require(v51.Instance);
    else
        error("Gamebeast service \"" .. v50 .. "\" not found!");
        return;
    end;
end;
v0.Setup = function(_, v53) --[[ Line: 215 ]] --[[ Name: Setup ]]
    -- upvalues: v8 (copy), v3 (copy), v48 (copy), v33 (copy), v4 (copy)
    if v8 == true then
        assert(v53, "Gamebeast SDK requires a setup config on the server.");
        assert(v53.key, "Gamebeast SDK requires a key to be set in the setup config.");
    end;
    if v8 == false then
        v53 = v53 or {};
        assert(v53.key == nil, "Gamebeast SDK key should not be set on the client.");
    end;
    local v54 = v53.sdkSettings or {};
    for v55, v56 in v3 do
        if v54[v55] == nil then
            v54[v55] = v56;
        end;
    end;
    v48();
    local v57 = v33(v4, "DataCache");
    local v58;
    if v57.Loaded then
        v58 = v57.Module;
    else
        local v59 = require(v57.Instance);
        v57.Module = v59;
        v57.Loaded = true;
        v58 = v59;
    end;
    v58:Set("Key", v53.key);
    v58:Set("Settings", v54);
end;
shared.GBMod = function(v60) --[[ Line: 242 ]]
    -- upvalues: v33 (copy), v4 (copy)
    local v61 = v33(v4, v60);
    if v61 then
        if v61.Loaded then
            return v61.Module;
        else
            local v62 = require(v61.Instance);
            v61.Module = v62;
            v61.Loaded = true;
            return v62;
        end;
    else
        return;
    end;
end;
return v0;