--!native
local v0 = nil;
return function() --[[ Line: 7 ]] --[[ Name: IsDeferred ]]
    -- upvalues: v0 (ref)
    if v0 ~= nil then
        return v0;
    else
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        local v2 = false;
        l_BindableEvent_0.Event:Once(function() --[[ Line: 14 ]]
            -- upvalues: v2 (ref)
            v2 = true;
        end);
        l_BindableEvent_0:Fire();
        l_BindableEvent_0:Destroy();
        v0 = not v2;
        return v0;
    end;
end;