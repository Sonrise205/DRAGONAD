return function(v0, v1) --[[ Line: 17 ]] --[[ Name: Map ]]
    local v2 = table.create(#v0);
    for v3, v4 in v0 do
        table.insert(v2, v1(v4, v3, v0));
    end;
    return v2;
end;