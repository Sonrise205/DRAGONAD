local v0 = require(script.Parent.FindWhere);
return function(v1, v2, v3) --[[ Line: 20 ]] --[[ Name: FindEntryWhere ]]
    -- upvalues: v0 (copy)
    local v4 = v0(v1, v2, v3);
    if v4 then
        return v1[v4];
    else
        return nil;
    end;
end;