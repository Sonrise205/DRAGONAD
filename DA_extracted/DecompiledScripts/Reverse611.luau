return function(v0) --[[ Line: 17 ]] --[[ Name: Reverse ]]
    local v1 = #v0;
    local v2 = table.create(v1);
    for v3 = v1, 1, -1 do
        table.insert(v2, v0[v3]);
    end;
    return v2;
end;