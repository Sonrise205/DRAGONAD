local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Result");
local v6 = l_Sonar_0("Signal");
local l_wait_0 = wait;
if l_RunService_0:IsClient() then
    l_wait_0 = function(v8) --[[ Line: 15 ]]
        -- upvalues: l_RunService_0 (copy)
        v8 = v8 or 0.016666666666666666;
        local v9 = 0;
        repeat
            v9 = v9 + l_RunService_0.Heartbeat:Wait();
        until v8 <= v9;
        return v9;
    end;
end;
v0.wait = l_wait_0;
v0.AddEventCallback = function(v10, v11, v12, ...) --[[ Line: 33 ]] --[[ Name: AddEventCallback ]]
    local v13 = ...;
    v10[v11]:Connect(function(v14) --[[ Line: 36 ]] --[[ Name: fire ]]
        -- upvalues: v12 (copy), v13 (copy)
        v12(v14, v13);
    end);
    for _, v16 in v10:GetChildren() do
        v12(v16, v13);
    end;
end;
v0.addEventCallback = v0.AddEventCallback;
v0.spawn = function(v17, ...) --[[ Line: 49 ]] --[[ Name: spawn ]]
    task.spawn(v17, ...);
end;
v0.SpawnLoop = function(v18, v19, v20) --[[ Line: 65 ]] --[[ Name: SpawnLoop ]]
    -- upvalues: l_wait_0 (ref)
    v19 = v19 or 0;
    local v21 = true;
    task.spawn(function() --[[ Line: 68 ]]
        -- upvalues: v20 (copy), l_wait_0 (ref), v19 (ref), v18 (copy), v21 (ref)
        repeat
            if not v20 then
                l_wait_0(v19);
            end;
            local l_status_0, l_result_0 = pcall(v18, v21);
            if not l_status_0 then
                warn(l_result_0);
            end;
            v21 = false;
            if v20 then
                l_wait_0(v19);
            end;
        until l_result_0 and l_result_0 == "Break";
    end);
end;
v0.spawnLoop = v0.SpawnLoop;
v0.spawnLoopWithoutYielding = function(v24, v25) --[[ Line: 93 ]] --[[ Name: spawnLoopWithoutYielding ]]
    -- upvalues: v6 (copy)
    v25 = v25 or 0;
    task.spawn(function() --[[ Line: 95 ]]
        -- upvalues: v6 (ref), v24 (copy), v25 (ref)
        local v26 = v6.new();
        v26:Connect(v24);
        local function v27() --[[ Line: 98 ]] --[[ Name: startLoop ]]
            -- upvalues: v25 (ref), v26 (copy), v27 (copy)
            local l_status_1, l_result_1 = pcall(function() --[[ Line: 99 ]]
                -- upvalues: v25 (ref), v26 (ref)
                while task.wait(v25) do
                    v26:Fire();
                end;
            end);
            if not l_status_1 then
                warn("Tick Error:", l_result_1);
            end;
            v27();
        end;
        local l_status_2, l_result_2 = pcall(function() --[[ Line: 99 ]]
            -- upvalues: v25 (ref), v26 (copy)
            while task.wait(v25) do
                v26:Fire();
            end;
        end);
        if not l_status_2 then
            warn("Tick Error:", l_result_2);
        end;
        v27();
    end);
end;
v0.BindToTag = function(v32, v33, v34, v35) --[[ Line: 114 ]] --[[ Name: BindToTag ]]
    -- upvalues: l_CollectionService_0 (copy)
    local v36 = {};
    local function _(v37) --[[ Line: 122 ]] --[[ Name: handleInstance ]]
        -- upvalues: v35 (copy), v32 (copy)
        if v35 == nil or v35(v37) then
            return true;
        else
            warn((("EventUtils.bindToTag: Instance %* does not match the instance guard for tag %*"):format(v37:GetFullName(), v32)));
            return false;
        end;
    end;
    if v34 ~= nil then
        table.insert(v36, l_CollectionService_0:GetInstanceRemovedSignal(v32):Connect(function(v39) --[[ Line: 136 ]]
            -- upvalues: v35 (copy), v32 (copy), v34 (copy)
            local v40;
            if v35 == nil or v35(v39) then
                v40 = true;
            else
                warn((("EventUtils.bindToTag: Instance %* does not match the instance guard for tag %*"):format(v39:GetFullName(), v32)));
                v40 = false;
            end;
            if v40 then
                v34(v39);
            end;
        end));
    end;
    local function v43(v41) --[[ Line: 144 ]] --[[ Name: handleInstanceOnAdded ]]
        -- upvalues: v35 (copy), v32 (copy), v33 (copy)
        local v42;
        if v35 == nil or v35(v41) then
            v42 = true;
        else
            warn((("EventUtils.bindToTag: Instance %* does not match the instance guard for tag %*"):format(v41:GetFullName(), v32)));
            v42 = false;
        end;
        if v42 then
            v33(v41);
        end;
    end;
    table.insert(v36, l_CollectionService_0:GetInstanceAddedSignal(v32):Connect(v43));
    for _, v45 in l_CollectionService_0:GetTagged(v32) do
        task.spawn(v43, v45);
    end;
    return v36;
end;
v0.bindToTag = v0.BindToTag;
v0.waitForFirstChild = function(v46) --[[ Line: 161 ]] --[[ Name: waitForFirstChild ]]
    -- upvalues: l_RunService_0 (copy), l_wait_0 (ref)
    if #v46:GetChildren() > 0 then
        return;
    else
        repeat
            l_RunService_0.Heartbeat:Wait();
        until #v46:GetChildren() > 0;
        l_wait_0();
        return;
    end;
end;
v0.removeAllTags = function(v47, v48) --[[ Line: 171 ]] --[[ Name: removeAllTags ]]
    -- upvalues: l_CollectionService_0 (copy)
    for _, v50 in ipairs(l_CollectionService_0:GetTags(v47)) do
        if v50 ~= v48 then
            l_CollectionService_0:RemoveTag(v47, v50);
        end;
    end;
end;
v0.yieldForAttribute = function(v51, v52) --[[ Line: 180 ]] --[[ Name: yieldForAttribute ]]
    if v51:GetAttribute(v52) ~= true then
        v51:GetAttributeChangedSignal(v52):Wait();
    end;
end;
v0.safeCall = function(v53, ...) --[[ Line: 186 ]] --[[ Name: safeCall ]]
    -- upvalues: v5 (copy)
    local v54 = v5.pcall(v53, ...);
    if v54.Success == false then
        warn((("Err: %*, %*"):format(v54.Err, v54.Traceback)));
        return false;
    else
        return v54.Success and v54.Value;
    end;
end;
return v0;