local v0 = game:GetService("RunService"):IsServer();
local v5 = {
    requireByName = function(v1, v2) --[[ Line: 13 ]] --[[ Name: requireByName ]]
        -- upvalues: v0 (copy)
        assert(type(v1) == "function");
        assert(type(v2) == "table");
        return function(v3, v4) --[[ Line: 17 ]]
            -- upvalues: v0 (ref), v1 (copy), v2 (copy)
            if v4 == "Server" and not v0 then
                return nil;
            elseif v4 == "Client" and v0 then
                return nil;
            elseif typeof(v3) == "Instance" and v3:IsA("ModuleScript") then
                return v1(v3);
            elseif type(v3) == "string" then
                if v2[v3] then
                    return v1(v2[v3]);
                else
                    error("Error: Library '" .. tostring(v3) .. "' does not exist.", 2);
                    return;
                end;
            else
                error(("Error: module must be a string or ModuleScript, got '%s' for '%s'"):format(typeof(v3), (tostring(v3))));
                return;
            end;
        end;
    end
};
v5.detectCyclicalRequires = function(v6) --[[ Line: 40 ]] --[[ Name: detectCyclicalRequires ]]
    -- upvalues: v5 (copy)
    assert(type(v6) == "function");
    local v7 = {};
    local v8 = {};
    return function(v9, ...) --[[ Line: 46 ]]
        -- upvalues: v8 (copy), v5 (ref), v7 (copy), v6 (copy)
        assert(typeof(v9) == "Instance");
        if v8[v9] then
            local _ = v5.getCyclicalStateFromStack(v7, v8[v9]);
            return v6(v9);
        else
            v8[v9] = #v7 + 1;
            table.insert(v7, v9);
            local v11 = os.clock();
            local v12 = v6(v9, ...);
            local _ = os.clock() - v11;
            v8[v9] = nil;
            return v12;
        end;
    end;
end;
v5.getCyclicalStateFromStack = function(v14, v15) --[[ Line: 74 ]] --[[ Name: getCyclicalStateFromStack ]]
    local v16 = "";
    for v17 = v15, #v14 do
        v16 = v16 .. v14[v17].Name .. " -> ";
    end;
    return v16 .. v14[v15].Name;
end;
return v5;