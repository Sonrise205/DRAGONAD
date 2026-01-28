local l_StarterGui_0 = game:GetService("StarterGui");
return function(v1, v2, ...) --[[ Line: 5 ]] --[[ Name: CoreCall ]]
    -- upvalues: l_StarterGui_0 (copy)
    local v3 = {};
    for _ = 1, 20 do
        v3 = {
            pcall(l_StarterGui_0[v1], l_StarterGui_0, v2, ...)
        };
        if not v3[1] then
            task.wait();
        else
            break;
        end;
    end;
    return unpack(v3);
end;