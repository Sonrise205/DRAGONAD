local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Maid");
v0.waitForChild = function(v3, v4) --[[ Line: 10 ]] --[[ Name: waitForChild ]]
    local l_v3_FirstChild_0 = v3:FindFirstChild(v4);
    if l_v3_FirstChild_0 then
        return l_v3_FirstChild_0;
    else
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        local v7 = nil;
        local v8 = nil;
        v7 = v3.ChildAdded:Connect(function(v9) --[[ Line: 19 ]]
            -- upvalues: v4 (copy), l_BindableEvent_0 (copy)
            if v9.Name == v4 then
                l_BindableEvent_0:Fire(v9);
            end;
        end);
        v8 = v3.AncestryChanged:Connect(function() --[[ Line: 25 ]]
            -- upvalues: v3 (copy), l_BindableEvent_0 (copy)
            if not v3:IsDescendantOf(workspace) then
                l_BindableEvent_0:Fire(nil);
            end;
        end);
        l_v3_FirstChild_0 = l_BindableEvent_0.Event:Wait();
        v7:Disconnect();
        v8:Disconnect();
        l_BindableEvent_0:Destroy();
        return l_v3_FirstChild_0;
    end;
end;
v0.executeWhenFound = function(v10, v11, v12) --[[ Line: 39 ]] --[[ Name: executeWhenFound ]]
    -- upvalues: v2 (copy)
    local l_v10_FirstChild_0 = v10:FindFirstChild(v11);
    if l_v10_FirstChild_0 then
        return task.defer(v12, l_v10_FirstChild_0);
    else
        local v14 = v2.new();
        v14:GiveTask(v10.ChildAdded:Connect(function(v15) --[[ Line: 49 ]]
            -- upvalues: v11 (copy), v12 (copy), v14 (copy)
            if v15.Name == v11 then
                v12(v15);
                v14:Destroy();
            end;
        end));
        v14:GiveTask(v10.AncestryChanged:Connect(function() --[[ Line: 56 ]]
            -- upvalues: v10 (copy), v14 (copy)
            if not v10:IsDescendantOf(workspace) then
                v14:Destroy();
            end;
        end));
        return v14;
    end;
end;
return v0;