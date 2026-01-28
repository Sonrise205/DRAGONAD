local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 33 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = setmetatable({}, v0);
    v1._toClean = {};
    return v1;
end;
v0.Add = function(v2, v3) --[[ Line: 43 ]] --[[ Name: Add ]]
    if typeof(v3) == "table" and typeof(v3.Destroy) ~= "function" then
        error("Object does not have a Destroy method.");
    end;
    table.insert(v2._toClean, v3);
end;
v0.Destroy = function(v4) --[[ Line: 51 ]] --[[ Name: Destroy ]]
    for _, v6 in ipairs(v4._toClean) do
        if typeof(v6) == "RBXScriptConnection" then
            v6:Disconnect();
        else
            v6:Destroy();
        end;
    end;
end;
v0.Clean = v0.Destroy;
return v0;