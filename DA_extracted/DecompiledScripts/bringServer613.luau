local l_teleportServer_0 = require(script.Parent:WaitForChild("teleportServer"));
return function(v1, v2) --[[ Line: 3 ]]
    -- upvalues: l_teleportServer_0 (copy)
    return l_teleportServer_0(v1, v2, v1.Executor);
end;