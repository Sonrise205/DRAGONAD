return {
    new = function() --[[ Line: 8 ]] --[[ Name: new ]]
        return {
            first = 0, 
            last = -1, 
            len = 0, 
            push = function(v0, v1) --[[ Line: 15 ]] --[[ Name: push ]]
                v0.last = v0.last + 1;
                v0[v0.last] = v1;
                v0.len = v0.len + 1;
            end, 
            pop = function(v2) --[[ Line: 21 ]] --[[ Name: pop ]]
                local l_first_0 = v2.first;
                if v2.last < l_first_0 then
                    return;
                else
                    local v4 = v2[l_first_0];
                    v2[l_first_0] = nil;
                    v2.first = v2.first + 1;
                    v2.len = v2.len - 1;
                    return v4;
                end;
            end
        };
    end
};