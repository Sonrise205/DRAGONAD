local l_HttpService_0 = game:GetService("HttpService");
local v1 = {};
v1.__index = v1;
v1.ClassName = "Signal";
v1.new = function() --[[ Line: 19 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v2 = setmetatable({}, v1);
    v2._bindableEvent = Instance.new("BindableEvent");
    v2._argMap = {};
    v2._source = "";
    v2._bindableEvent.Event:Connect(function(v3) --[[ Line: 29 ]]
        -- upvalues: v2 (copy)
        v2._argMap[v3] = nil;
        if not v2._bindableEvent and not next(v2._argMap) then
            v2._argMap = nil;
        end;
    end);
    return v2;
end;
v1.Fire = function(v4, ...) --[[ Line: 47 ]] --[[ Name: Fire ]]
    -- upvalues: l_HttpService_0 (copy)
    if not v4._bindableEvent then
        warn(("Signal is already destroyed. %s"):format(v4._source));
        return;
    else
        local v5 = table.pack(...);
        local v6 = l_HttpService_0:GenerateGUID(false);
        v4._argMap[v6] = v5;
        v4._bindableEvent:Fire(v6);
        return;
    end;
end;
v1.Connect = function(v7, v8) --[[ Line: 65 ]] --[[ Name: Connect ]]
    if type(v8) ~= "function" then
        error(("connect(%s)"):format((typeof(v8))), 2);
    end;
    return v7._bindableEvent.Event:Connect(function(v9) --[[ Line: 70 ]]
        -- upvalues: v7 (copy), v8 (copy)
        local v10 = v7._argMap[v9];
        if v10 then
            v8(table.unpack(v10, 1, v10.n));
            return;
        else
            error("Missing arg data, probably due to reentrance.");
            return;
        end;
    end);
end;
v1.Wait = function(v11) --[[ Line: 85 ]] --[[ Name: Wait ]]
    local v12 = v11._bindableEvent.Event:Wait();
    local v13 = v11._argMap[v12];
    if v13 then
        return table.unpack(v13, 1, v13.n);
    else
        error("Missing arg data, probably due to reentrance.");
        return nil;
    end;
end;
v1.Destroy = function(v14) --[[ Line: 98 ]] --[[ Name: Destroy ]]
    if v14._bindableEvent then
        v14._bindableEvent:Destroy();
        v14._bindableEvent = nil;
    end;
    setmetatable(v14, nil);
end;
return v1;