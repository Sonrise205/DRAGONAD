local v0 = {
    301, 
    302, 
    303, 
    304, 
    305, 
    306, 
    500, 
    501, 
    502, 
    503, 
    504, 
    505
};
return function(v1) --[[ Line: 4 ]] --[[ Name: DataStoreRetry ]]
    -- upvalues: v0 (copy)
    local v2 = nil;
    for v3 = 1, 5 do
        if v3 > 1 then
            local v4 = 2 ^ (v3 - 1);
            task.wait(v4);
        end;
        local v5 = table.pack(pcall(v1));
        if v5[1] == true then
            return true, table.unpack(v5, 2);
        else
            local v6 = v5[2]:match("(%d+)");
            if v6 then
                v6 = tonumber(v6);
            else
                v6 = nil;
            end;
            if v6 ~= nil and table.find(v0, v6) then
                v2 = v5[2];
            else
                return false, v5[2];
            end;
        end;
    end;
    return false, (("DataStore error: too many retries. Last error: %*"):format(v2));
end;