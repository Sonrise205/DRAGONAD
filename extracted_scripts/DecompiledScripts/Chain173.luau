return function(...) --[[ Line: 27 ]] --[[ Name: Chain ]]
    assert(select("#", ...) > 0, "Must supply at least 1 array");
    local v0 = {
        ...
    };
    local v1 = #v0;
    local v2 = 1;
    local v3 = 0;
    return function() --[[ Line: 35 ]]
        -- upvalues: v2 (ref), v1 (copy), v0 (copy), v3 (ref)
        while true do
            if v2 <= v1 then
                local v4 = v0[v2];
                v3 = v3 + 1;
                if v4 and v3 <= #v4 then
                    return v3, v4[v3];
                else
                    v2 = v2 + 1;
                    v3 = 0;
                end;
            else
                return nil, nil;
            end;
        end;
    end;
end;