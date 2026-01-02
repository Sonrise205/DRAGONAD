local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local v2 = game:GetService("RunService"):IsServer();
v0.Create = function(v3, v4, v5) --[[ Line: 11 ]] --[[ Name: Create ]]
    -- upvalues: v2 (copy), v0 (copy)
    if v5 and not v2 then
        assert(v4.Name, "Instance must have a Name property");
        assert(v4.Parent, "Instance must have a Parent property if clientYieldsForInstance is true");
        return v4.Parent:WaitForChild(v4.Name);
    else
        local v6 = Instance.new(v3);
        for v7, v8 in v4 do
            if v7 ~= "Parent" and v7 ~= "Children" then
                v6[v7] = v8;
            end;
        end;
        if v4.Children then
            for _, v10 in v4.Children do
                local l_ClassName_0 = v10.ClassName;
                v10.ClassName = nil;
                v10.Parent = v6;
                v0.Create(l_ClassName_0, v10);
            end;
        end;
        if v4.Parent then
            v6.Parent = v4.Parent;
        end;
        return v6;
    end;
end;
v0.GetIndexedInstancesWithTag = function(v12, v13, v14) --[[ Line: 47 ]] --[[ Name: GetIndexedInstancesWithTag ]]
    -- upvalues: l_CollectionService_0 (copy), v0 (copy)
    local v17 = {
        l_CollectionService_0:GetInstanceAddedSignal(v12):Connect(function(v15) --[[ Line: 49 ]]
            -- upvalues: v14 (copy), v0 (ref), v13 (copy)
            if v14 and v15:HasTag(v14) then
                return;
            else
                v0.InstanceAdded(v13, v15);
                return;
            end;
        end), 
        l_CollectionService_0:GetInstanceRemovedSignal(v12):Connect(function(v16) --[[ Line: 55 ]]
            -- upvalues: v14 (copy), v0 (ref), v13 (copy)
            if v14 and v16:HasTag(v14) then
                return;
            else
                v0.InstanceRemoved(v13, v16);
                return;
            end;
        end)
    };
    for _, v19 in pairs(l_CollectionService_0:GetTagged(v12)) do
        if not v14 or not v19:HasTag(v14) then
            v0.InstanceAdded(v13, v19);
        end;
    end;
    return v13, v17;
end;
v0.GetInstancesWithTag = function(v20, v21) --[[ Line: 74 ]] --[[ Name: GetInstancesWithTag ]]
    local v22 = {};
    for _, v24 in v20:GetDescendants() do
        if v24:HasTag(v21) then
            table.insert(v22, v24);
        end;
    end;
    return v22;
end;
v0.InstanceAdded = function(v25, v26) --[[ Line: 87 ]] --[[ Name: InstanceAdded ]]
    if table.find(v25, v26) then
        return;
    else
        v25[#v25 + 1] = v26;
        return;
    end;
end;
v0.InstanceRemoved = function(v27, v28) --[[ Line: 95 ]] --[[ Name: InstanceRemoved ]]
    local v29 = table.find(v27, v28);
    if not v29 then
        return;
    else
        table.remove(v27, v29);
        return;
    end;
end;
v0.WaitForPrimaryPart = function(v30) --[[ Line: 104 ]] --[[ Name: WaitForPrimaryPart ]]
    if not v30.PrimaryPart then
        v30:GetPropertyChangedSignal("PrimaryPart"):Wait();
    end;
end;
v0.WaitForChildWhichIsA = function(v31, v32, v33) --[[ Line: 111 ]] --[[ Name: WaitForChildWhichIsA ]]
    local l_workspace_FirstChild_0 = workspace:FindFirstChild(v32);
    if l_workspace_FirstChild_0 and l_workspace_FirstChild_0:IsA(v33) then
        return l_workspace_FirstChild_0;
    else
        while v31 and v31.Parent do
            local l_v31_Children_0 = v31:GetChildren();
            for _, v37 in ipairs(l_v31_Children_0) do
                if v37:IsA(v33) and v37.Name == v32 then
                    l_workspace_FirstChild_0 = v37;
                end;
            end;
            if not l_workspace_FirstChild_0 then
                task.wait();
            end;
            if l_workspace_FirstChild_0 then
                break;
            end;
        end;
        return l_workspace_FirstChild_0;
    end;
end;
return v0;