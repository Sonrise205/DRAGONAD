return function(v0, v1) --[[ Line: 65 ]] --[[ Name: Throttle ]]
    local l_Wait_0 = v1.Wait;
    local v3 = v1.Leading == nil or v1.Leading;
    local v4 = v1.Trailing == nil or v1.Trailing;
    local v5 = nil;
    local v6 = nil;
    local v7 = nil;
    local v8 = 0;
    local function _() --[[ Line: 76 ]] --[[ Name: invokeCallback ]]
        -- upvalues: v6 (ref), v8 (ref), v0 (copy)
        if not v6 then
            return;
        else
            v8 = tick();
            v0(unpack(v6));
            v6 = nil;
            return;
        end;
    end;
    local function v10() --[[ Line: 87 ]] --[[ Name: cancel ]]
        -- upvalues: v7 (ref), v6 (ref)
        if v7 then
            task.cancel(v7);
            v7 = nil;
        end;
        v6 = nil;
    end;
    local function v11() --[[ Line: 97 ]] --[[ Name: flush ]]
        -- upvalues: v7 (ref), v6 (ref), v8 (ref), v0 (copy)
        if not v7 then
            return;
        else
            if v7 then
                task.cancel(v7);
                v7 = nil;
            end;
            v6 = nil;
            if not v6 then
                return;
            else
                v8 = tick();
                v0(unpack(v6));
                v6 = nil;
                return;
            end;
        end;
    end;
    local function v12() --[[ Line: 107 ]] --[[ Name: pending ]]
        -- upvalues: v7 (ref)
        return v7 ~= nil;
    end;
    return {
        Run = function(...) --[[ Line: 112 ]] --[[ Name: run ]]
            -- upvalues: v5 (ref), v6 (ref), v3 (copy), v8 (ref), v0 (copy), l_Wait_0 (copy), v7 (ref), v4 (copy)
            local v13 = tick();
            local v14 = v5 == nil;
            v5 = v13;
            v6 = {
                ...
            };
            if v14 then
                if v3 then
                    if not v6 then
                        return;
                    else
                        v8 = tick();
                        v0(unpack(v6));
                        v6 = nil;
                        return;
                    end;
                end;
            elseif v13 - v8 >= l_Wait_0 and v3 then
                if not v6 then
                    return;
                else
                    v8 = tick();
                    v0(unpack(v6));
                    v6 = nil;
                    return;
                end;
            end;
            if v7 then
                task.cancel(v7);
            end;
            if v4 then
                v7 = task.delay(l_Wait_0, function() --[[ Line: 144 ]]
                    -- upvalues: v7 (ref), v6 (ref), v8 (ref), v0 (ref)
                    v7 = nil;
                    if not v6 then
                        return;
                    else
                        v8 = tick();
                        v0(unpack(v6));
                        v6 = nil;
                        return;
                    end;
                end);
            end;
        end, 
        Cancel = v10, 
        Flush = v11, 
        Pending = v12
    };
end;