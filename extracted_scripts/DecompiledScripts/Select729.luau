return function(v0, v1, v2) --[[ Line: 28 ]] --[[ Name: Select ]]
    local v3 = {};
    local v4 = 0;
    for v5, v6 in v0 do
        if v1 > v4 then
            if v2(v6, v5, v0) then
                v3[v5] = v6;
                v4 = v4 + 1;
            end;
        else
            break;
        end;
    end;
    return v3, v4;
end;