local l_RunService_0 = game:GetService("RunService");
local v1 = l_RunService_0:IsClient() and script:WaitForChild("Remotes") or Instance.new("Folder", script);
v1.Name = "Remotes";
local v2 = l_RunService_0:IsServer();
return function(v3, v4) --[[ Line: 40 ]]
    -- upvalues: v2 (copy), v1 (copy)
    local v5 = if v2 then v1:FindFirstChild(v3 .. v4) else v1:WaitForChild(v3 .. v4);
    if not v5 then
        v5 = Instance.new("Remote" .. v3, v1);
        v5.Name = v3 .. v4;
    end;
    return v5;
end;