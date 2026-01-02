return function(v0, v1) --[[ Line: 8 ]] --[[ Name: debounce ]]
    assert(type(v0) == "number");
    assert(type(v1) == "function");
    local v2 = 1;
    return function(...) --[[ Line: 13 ]]
        -- upvalues: v2 (ref), v0 (copy), v1 (copy)
        v2 = v2 + 1;
        local l_v2_0 = v2;
        local v4 = {
            ...
        };
        delay(v0, function() --[[ Line: 18 ]]
            -- upvalues: v2 (ref), l_v2_0 (copy), v1 (ref), v4 (copy)
            if v2 == l_v2_0 then
                v1(unpack(v4));
            end;
        end);
    end;
end;