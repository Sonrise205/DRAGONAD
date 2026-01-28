return function(...) --[[ Line: 25 ]] --[[ Name: Chain ]]
    assert(select("#", ...) > 0, "Must supply at least 1 dictionary");
    local v0 = {
        ...
    };
    local v1 = #v0;
    local v2 = 1;
    local v3 = nil;
    local v4 = v0[1];
    return function() --[[ Line: 34 ]]
        -- upvalues: v2 (ref), v1 (copy), v4 (ref), v0 (copy), v3 (ref)
        while true do
            if v2 <= v1 then
                v4 = v0[v2];
                if v4 then
                    v3 = next(v4, v3);
                    if v3 ~= nil then
                        return v3, v4[v3];
                    else
                        v2 = v2 + 1;
                        v3 = nil;
                    end;
                else
                    v2 = v2 + 1;
                    v3 = nil;
                end;
            else
                return nil, nil;
            end;
        end;
    end;
end;