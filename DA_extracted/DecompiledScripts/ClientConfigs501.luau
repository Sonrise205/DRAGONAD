local v0 = {};
local _ = game:GetService("ReplicatedStorage");
local v2 = shared.GBMod("GetRemote");
local v3 = shared.GBMod("Signal");
local v4 = shared.GBMod("SignalConnection");
local v5 = v2("Function", "Get");
local v6 = v2("Event", "ConfigChanged");
local v7 = v3.new();
local v8 = v3.new();
local v9 = {};
local v10 = false;
local function v11(v12) --[[ Line: 45 ]] --[[ Name: DeepCopy ]]
    -- upvalues: v11 (copy)
    local v13 = {};
    for v14, v15 in pairs(v12) do
        if type(v15) == "table" then
            v13[v14] = v11(v15);
        else
            v13[v14] = v15;
        end;
    end;
    return v13;
end;
v0.WaitForConfigsReady = function(_) --[[ Line: 59 ]] --[[ Name: WaitForConfigsReady ]]
    -- upvalues: v10 (ref), v8 (copy)
    if not v10 then
        v8:Wait();
    end;
end;
v0.Get = function(v17, v18, v19) --[[ Line: 65 ]] --[[ Name: Get ]]
    -- upvalues: v9 (ref)
    if typeof(v18) ~= "table" and typeof(v18) ~= "string" then
        error("Config path must be a string or list of strings.");
        return nil;
    else
        v17:WaitForConfigsReady();
        if typeof(v18) == "string" then
            v18 = {
                v18
            };
        end;
        local v20 = v19 or v9;
        for _, v22 in v18 do
            v20 = v20[v22];
            if v20 == nil then
                return nil;
            end;
        end;
        return v20;
    end;
end;
v0.OnChanged = function(v23, v24, v25) --[[ Line: 89 ]] --[[ Name: OnChanged ]]
    -- upvalues: v7 (copy)
    if type(v24) == "string" then
        v24 = {
            v24
        };
    end;
    return v7:Connect(function(v26, v27) --[[ Line: 94 ]]
        -- upvalues: v24 (ref), v25 (copy), v23 (copy)
        for _, v29 in v26 do
            local v30 = true;
            for v31, v32 in v24 do
                if v29.path[v31] ~= nil then
                    if v29.path[v31] ~= v32 then
                        v30 = false;
                        break;
                    end;
                else
                    break;
                end;
            end;
            if v30 then
                v25(v23:Get(v24), v23:Get(v24, v27));
                return;
            end;
        end;
    end);
end;
v0.OnReady = function(_, v34) --[[ Line: 114 ]] --[[ Name: OnReady ]]
    -- upvalues: v10 (ref), v9 (ref), v4 (copy), v8 (copy)
    if v10 then
        task.spawn(v34, v9);
        return v4.new();
    else
        return v8:Once(function() --[[ Line: 120 ]]
            -- upvalues: v34 (copy), v9 (ref)
            v34(v9);
        end);
    end;
end;
v0.IsReady = function(_) --[[ Line: 125 ]] --[[ Name: IsReady ]]
    -- upvalues: v10 (ref)
    return v10;
end;
v0.Init = function(_) --[[ Line: 130 ]] --[[ Name: Init ]]
    -- upvalues: v6 (copy), v10 (ref), v11 (copy), v9 (ref), v7 (copy), v5 (copy), v8 (copy)
    v6.OnClientEvent:Connect(function(v37) --[[ Line: 131 ]]
        -- upvalues: v10 (ref), v11 (ref), v9 (ref), v7 (ref)
        if not v10 then
            return;
        else
            local v38 = v11(v9);
            for _, v40 in v37 do
                local l_v9_0 = v9;
                for v42, v43 in v40.path do
                    if v42 == #v40.path then
                        l_v9_0[v43] = v40.newValue;
                    else
                        l_v9_0 = l_v9_0[v43];
                    end;
                end;
            end;
            v7:Fire(v37, v38);
            return;
        end;
    end);
    task.spawn(function() --[[ Line: 150 ]]
        -- upvalues: v9 (ref), v5 (ref), v10 (ref), v8 (ref)
        v9 = v5:InvokeServer();
        v10 = true;
        v8:Fire(v9);
    end);
end;
return v0;