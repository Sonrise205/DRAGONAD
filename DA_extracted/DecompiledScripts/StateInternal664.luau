local v0 = require(script.Parent.Parent.Signal);
local v1 = {};
local v2 = table.freeze({
    __index = v1
});
local function v5(v3) --[[ Line: 22 ]] --[[ Name: State ]]
    -- upvalues: v2 (copy), v0 (copy)
    local v4 = setmetatable({}, v2);
    v4.Value = v3;
    v4.Changed = v0.new();
    v4.ValueConnection = nil;
    v4.ValueInstance = nil;
    return v4;
end;
v1.Get = function(v6) --[[ Line: 33 ]] --[[ Name: Get ]]
    if v6.ValueInstance ~= nil then
        return v6.ValueInstance.Value;
    else
        return v6.Value;
    end;
end;
v1.Set = function(v7, v8) --[[ Line: 41 ]] --[[ Name: Set ]]
    if v7.ValueInstance ~= nil then
        if v7.ValueInstance.Value ~= v8 then
            v7.ValueInstance.Value = v8;
        end;
        return v7.ValueInstance.Value;
    else
        local l_Value_0 = v7.Value;
        if l_Value_0 ~= v8 then
            v7.Value = v8;
            v7.Changed:Fire(v8, l_Value_0);
        end;
        return v7.Value;
    end;
end;
v1.Connect = function(v10, v11) --[[ Line: 60 ]] --[[ Name: Connect ]]
    return v10.Changed:Connect(v11);
end;
v1.Bind = function(v12, v13) --[[ Line: 64 ]] --[[ Name: Bind ]]
    local v14 = v12:Get();
    v13(v14, v14);
    return v12.Changed:Connect(v13);
end;
v1.Update = function(v15, v16) --[[ Line: 70 ]] --[[ Name: Update ]]
    return v15:Set((v16((v15:Get()))));
end;
v1.Destroy = function(v17) --[[ Line: 76 ]] --[[ Name: Destroy ]]
    if v17.ValueConnection ~= nil then
        v17.ValueConnection:Disconnect();
        v17.ValueConnection = nil;
    end;
    v17.Changed:Destroy();
end;
v1.Is = function(v18) --[[ Line: 85 ]] --[[ Name: Is ]]
    local v19 = false;
    if type(v18) == "table" then
        v19 = type(getmetatable(v18).__call) == "function";
    end;
    return v19;
end;
table.freeze(v1);
return v5;