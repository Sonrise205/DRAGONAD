local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 36 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v2 = setmetatable({}, v0);
    v2.Connected = v1 ~= nil;
    v2._callback = v1;
    return v2;
end;
v0.Disconnect = function(v3) --[[ Line: 47 ]] --[[ Name: Disconnect ]]
    if v3.Connected then
        task.spawn(v3._callback);
    end;
    v3.Connected = false;
end;
v0.Destroy = v0.Disconnect;
return v0;