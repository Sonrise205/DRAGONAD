local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_PolicyService_0 = game:GetService("PolicyService");
local l_RunService_0 = game:GetService("RunService");
local v4 = nil;
local v5 = false;
local v6 = false;
local l_BindableEvent_0 = Instance.new("BindableEvent");
local l_BindableEvent_1 = Instance.new("BindableEvent");
local v9 = false;
local v10 = true;
local l_BoolValue_0 = Instance.new("BoolValue");
l_BoolValue_0.Name = "DisableGroupCheck";
l_BoolValue_0:AddTag("GEP_ChinaPolicyService_DisableGroupCheck");
l_BoolValue_0.Parent = script;
local l_BoolValue_1 = Instance.new("BoolValue");
l_BoolValue_1.Name = "Forced";
l_BoolValue_1:AddTag("GEP_ChinaPolicyService_Forced");
l_BoolValue_1.Parent = script;
for _, v14 in pairs(script:GetChildren()) do
    if v14:IsA("BoolValue") then
        if v14.Name == "Forced" then
            v9 = v14.Value;
        elseif v14.Name == "DisableGroupCheck" then
            v10 = not v14.Value;
        end;
    end;
end;
local function v20(v15, v16) --[[ Line: 81 ]] --[[ Name: retry ]]
    for v17 = 1, v15 do
        local l_status_0, l_result_0 = pcall(v16);
        if l_status_0 then
            return l_result_0;
        else
            wait(v17 / 2);
        end;
    end;
end;
local v21 = {};
local v22 = {};
local function v25(v23) --[[ Line: 95 ]] --[[ Name: getPolicyActive ]]
    -- upvalues: v21 (copy), v9 (ref), v20 (copy), l_PolicyService_0 (copy), v10 (ref), l_Players_0 (copy), v22 (copy)
    if v21[v23] == nil then
        local v24 = nil;
        if v9 then
            v24 = true;
        else
            v24 = v20(3, function() --[[ Line: 105 ]]
                -- upvalues: l_PolicyService_0 (ref), v23 (copy)
                return l_PolicyService_0:GetPolicyInfoForPlayerAsync(v23).IsSubjectToChinaPolicies;
            end);
            if v10 and not v24 and v23.UserId > 0 and v20(3, function() --[[ Line: 111 ]]
                -- upvalues: v23 (copy)
                return v23:IsInGroup(9170755);
            end) then
                v24 = true;
            end;
        end;
        if v23.Parent == l_Players_0 then
            if v24 == nil then
                v21[v23] = false;
            else
                v21[v23] = v24;
            end;
            v22[v23] = v24 == nil;
        end;
    end;
    return v21[v23], v22[v23];
end;
l_Players_0.PlayerRemoving:Connect(function(v26) --[[ Line: 142 ]]
    -- upvalues: v21 (copy), v22 (copy)
    v21[v26] = nil;
    v22[v26] = nil;
end);
if l_RunService_0:IsServer() then
    v4 = v9;
    if not v4 then
        local v27 = nil;
        do
            local l_v27_0 = v27;
            local function v32(v29) --[[ Line: 154 ]] --[[ Name: onPlayerAdded ]]
                -- upvalues: l_v27_0 (ref), v4 (ref), v6 (ref), v25 (copy), v5 (ref), l_BindableEvent_0 (copy), l_BindableEvent_1 (copy)
                if not l_v27_0 then
                    return;
                else
                    l_v27_0:Disconnect();
                    l_v27_0 = nil;
                    local v30, v31 = v25(v29);
                    v4 = v30;
                    v6 = v31;
                    v5 = true;
                    if v4 then
                        l_BindableEvent_0:Fire(v4, v6);
                    end;
                    l_BindableEvent_1:Fire(v4, v6);
                    return;
                end;
            end;
            l_v27_0 = l_Players_0.PlayerAdded:Connect(v32);
            if #l_Players_0:GetPlayers() > 0 then
                coroutine.wrap(v32)(l_Players_0:GetPlayers()[1]);
            end;
        end;
    else
        v5 = true;
    end;
else
    local v33, v34 = v25(l_Players_0.LocalPlayer);
    v4 = v33;
    v6 = v34;
    v5 = true;
end;
v0.IsActive = function(_) --[[ Line: 191 ]] --[[ Name: IsActive ]]
    -- upvalues: v4 (ref), v6 (ref)
    return v4, v6;
end;
v0.IsReady = function(_) --[[ Line: 196 ]] --[[ Name: IsReady ]]
    -- upvalues: v5 (ref)
    return v5;
end;
v0.WaitForReady = function(_) --[[ Line: 201 ]] --[[ Name: WaitForReady ]]
    -- upvalues: v5 (ref), v4 (ref), v6 (ref), l_BindableEvent_1 (copy)
    if v5 then
        return v4, v6;
    else
        return l_BindableEvent_1.Event:Wait();
    end;
end;
v0.Changed = l_BindableEvent_0.Event;
v0.IsActiveForPlayer = function(_, v39) --[[ Line: 216 ]] --[[ Name: IsActiveForPlayer ]]
    -- upvalues: v25 (copy)
    if typeof(v39) ~= "Instance" or not v39:IsA("Player") then
        error("bad argument #1 to 'IsActiveForPlayer' (Player expected, got " .. typeof(v39) .. ")", 2);
    end;
    return v25(v39);
end;
return v0;