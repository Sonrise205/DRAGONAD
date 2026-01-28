local v3 = {
    ok = function(v0) --[[ Line: 7 ]] --[[ Name: ok ]]
        return {
            Success = true, 
            Value = v0
        };
    end, 
    fail = function(v1) --[[ Line: 14 ]] --[[ Name: fail ]]
        local v2 = debug.traceback(nil, 2);
        return {
            Success = false, 
            Traceback = v2, 
            Err = v1
        };
    end
};
v3.pcall = function(v4, ...) --[[ Line: 25 ]] --[[ Name: pcall ]]
    -- upvalues: v3 (copy)
    local l_status_0, l_result_0 = pcall(v4, ...);
    if l_status_0 then
        return v3.ok(l_result_0);
    else
        return v3.fail(l_result_0);
    end;
end;
return v3;