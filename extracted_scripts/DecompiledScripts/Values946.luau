return function(v0, v1) --[[ Line: 18 ]] --[[ Name: Values ]]
    local v2 = {};
    if v1 == nil then
        for _, v4 in v0 do
            table.insert(v2, v4);
        end;
        return v2;
    else
        for v5, v6 in v0 do
            if v1(v6, v5, v0) then
                table.insert(v2, v6);
            end;
        end;
        return v2;
    end;
end;