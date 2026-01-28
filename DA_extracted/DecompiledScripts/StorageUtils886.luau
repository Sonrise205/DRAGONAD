local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = {
    Main = l_ReplicatedStorage_0:WaitForChild("Storage"), 
    World = l_ReplicatedStorage_0:FindFirstChild("WorldStorage")
};
local v3 = {};
local function v5(v4) --[[ Line: 17 ]] --[[ Name: moduleScriptAdded ]]
    -- upvalues: v3 (copy)
    if not v4:IsA("ModuleScript") then
        return;
    elseif v3[v4.Name] then
        return;
    else
        v3[v4.Name] = v4;
        return;
    end;
end;
v0.Get = function(v6) --[[ Line: 33 ]] --[[ Name: Get ]]
    -- upvalues: v3 (copy)
    local v7 = v3[v6];
    if not v7 then
        local v8 = task.delay(5, function() --[[ Line: 36 ]]
            -- upvalues: v7 (ref), v6 (copy)
            if v7 then
                return;
            else
                warn(v6, "not found in Storage!");
                return;
            end;
        end);
        repeat
            v7 = v3[v6];
            if not v7 then
                task.wait();
            end;
        until v7;
        task.cancel(v8);
    end;
    return v7;
end;
for _, v10 in v2 do
    if v10 and v10:IsA("Folder") then
        v10.DescendantAdded:Connect(v5);
        for _, v12 in v10:GetDescendants() do
            if v12:IsA("ModuleScript") and not v3[v12.Name] then
                v3[v12.Name] = v12;
            end;
        end;
    end;
end;
v0.StorageContainers = v2;
return v0;