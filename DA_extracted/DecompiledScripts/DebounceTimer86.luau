local v0 = {
    ClassName = "DebounceTimer"
};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 8 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v2 = setmetatable({}, v0);
    v2._length = v1 or error("No length");
    return v2;
end;
v0.SetLength = function(v3, v4) --[[ Line: 16 ]] --[[ Name: SetLength ]]
    v3._length = v4 or error("No length");
end;
v0.Restart = function(v5) --[[ Line: 20 ]] --[[ Name: Restart ]]
    v5._startTime = tick();
end;
v0.IsRunning = function(v6) --[[ Line: 24 ]] --[[ Name: IsRunning ]]
    return v6._startTime ~= nil;
end;
v0.IsDone = function(v7) --[[ Line: 28 ]] --[[ Name: IsDone ]]
    if not v7:IsRunning() then
        return true;
    else
        return tick() - v7._startTime >= v7._length;
    end;
end;
return v0;