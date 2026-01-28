return function(v0, v1) --[[ Line: 18 ]] --[[ Name: Count ]]
    local v2 = 0;
    if v1 == nil then
        for _ in v0 do
            v2 = v2 + 1;
        end;
        return v2;
    else
        for v4, v5 in v0 do
            if v1(v5, v4, v0) then
                v2 = v2 + 1;
            end;
        end;
        return v2;
    end;
end;