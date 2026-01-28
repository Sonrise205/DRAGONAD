local function v3(v0, v1, ...) --[[ Line: 10 ]] --[[ Name: ResultHandler ]]
    if not v1 then
        local v2 = ...;
        if typeof(v2) == "string" then
            error(debug.traceback(v0, v2), 2);
        else
            error(tostring(v2), 2);
        end;
    end;
    if coroutine.status(v0) ~= "dead" then
        error(debug.traceback(v0, "Attempted to yield inside changed event!"), 2);
    end;
    return ...;
end;
return function(v4, ...) --[[ Line: 30 ]] --[[ Name: NoYield ]]
    -- upvalues: v3 (copy)
    local v5 = coroutine.create(v4);
    return v3(v5, coroutine.resume(v5, ...));
end;