local v0 = {};
v0.__index = v0;
local v1 = require(script.SignalConnection);
local function v2(v3) --[[ Line: 34 ]] --[[ Name: DeepCopy ]]
    -- upvalues: v2 (copy)
    if type(v3) ~= "table" then
        return v3;
    else
        local v4 = {};
        for v5, v6 in pairs(v3) do
            if type(v6) == "table" then
                v4[v5] = v2(v6);
            else
                v4[v5] = v6;
            end;
        end;
        return v4;
    end;
end;
v0.new = function() --[[ Line: 52 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v7 = setmetatable({}, v0);
    v7._callbacks = {};
    return v7;
end;
v0._createConnection = function(v8, v9, v10) --[[ Line: 62 ]] --[[ Name: _createConnection ]]
    -- upvalues: v1 (copy)
    local v11 = {
        isOnce = v9, 
        callback = v10
    };
    v11.connection = v1.new(function() --[[ Line: 68 ]]
        -- upvalues: v8 (copy), v11 (copy)
        local v12 = table.find(v8._callbacks, v11);
        if v12 then
            table.remove(v8._callbacks, v12);
        end;
    end);
    table.insert(v8._callbacks, v11);
    return v11.connection;
end;
v0.Connect = function(v13, v14) --[[ Line: 81 ]] --[[ Name: Connect ]]
    return v13:_createConnection(false, v14);
end;
v0.Once = function(v15, v16) --[[ Line: 85 ]] --[[ Name: Once ]]
    return v15:_createConnection(true, v16);
end;
v0.Wait = function(v17) --[[ Line: 89 ]] --[[ Name: Wait ]]
    local v18 = false;
    local v19 = nil;
    local v20 = {
        isOnce = false, 
        callback = function(...) --[[ Line: 95 ]] --[[ Name: callback ]]
            -- upvalues: v18 (ref), v19 (ref)
            v18 = true;
            v19 = table.pack(...);
        end
    };
    table.insert(v17._callbacks, v20);
    repeat
        task.wait();
    until v18;
    local v21 = table.find(v17._callbacks, v20);
    if v21 then
        table.remove(v17._callbacks, v21);
    end;
    return table.unpack(v19);
end;
v0.Fire = function(v22, ...) --[[ Line: 112 ]] --[[ Name: Fire ]]
    -- upvalues: v2 (copy)
    local v23 = select("#", ...);
    local v24 = #v22._callbacks;
    local v25 = 1;
    while v25 <= #v22._callbacks do
        local v26 = v22._callbacks[v25];
        local v27 = table.create(v23);
        for v28 = 1, v23 do
            local v29 = select(v28, ...);
            v27[v28] = v2(v29);
        end;
        task.spawn(v26.callback, table.unpack(v27, 1, v23));
        if v26.isOnce then
            v26.connection:Disconnect();
        end;
        local v30 = #v22._callbacks;
        v25 = v25 + (1 - (v24 - v30));
        v24 = v30;
    end;
end;
v0.Destroy = function(v31) --[[ Line: 135 ]] --[[ Name: Destroy ]]
    for _, v33 in ipairs(v31._callbacks) do
        if v33.connection then
            v33.connection:Disconnect();
        end;
    end;
end;
return v0;