return function(v0) --[[ Line: 14 ]] --[[ Name: Shuffle ]]
    local v1 = Random.new(os.time() * #v0);
    local v2 = table.clone(v0);
    for v3 = #v2, 2, -1 do
        local v4 = v1:NextInteger(1, v3);
        local v5 = v2[v4];
        local v6 = v2[v3];
        v2[v3] = v5;
        v2[v4] = v6;
    end;
    return v2;
end;