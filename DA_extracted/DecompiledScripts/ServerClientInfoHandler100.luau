local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("GetRemote");
local v3 = shared.GBMod("Signal");
local _ = shared.GBMod("GBRequests");
local _ = shared.GBMod("SignalTimeout");
local v6 = shared.GBMod("Schema");
local v7 = v2("Event", "ClientInfoChanged");
local v8 = v2("Function", "GetProductPrice");
local v9 = v3.new();
local v10 = v3.new();
local v11 = v6.new({
    inputType = {
        default = "unknown", 
        type = "string"
    }, 
    device = {
        default = "unknown", 
        type = "string"
    }, 
    deviceSubType = {
        default = "unknown", 
        type = "string"
    }, 
    sessionId = {
        default = nil, 
        type = "string"
    }, 
    joinTime = {
        default = nil, 
        type = "number"
    }, 
    totalFriendPlaytime = {
        default = 0, 
        type = "number"
    }, 
    hasFriendsOnline = {
        default = false, 
        type = "boolean"
    }
});
local v12 = {};
local function v18(v13, v14) --[[ Line: 78 ]] --[[ Name: UpdateClientInfoCache ]]
    -- upvalues: v12 (copy), v11 (copy), v10 (copy), v9 (copy)
    local v15 = false;
    if not v12[v13] then
        v12[v13] = v11:GetDefault();
        v15 = true;
    end;
    for v16, v17 in pairs(v14) do
        if not v11:HasKey(v16) then
            return;
        elseif v12[v13][v16] ~= v17 then
            v12[v13][v16] = v17;
            v10:Fire(v13, v16, v17);
        end;
    end;
    if v15 then
        v9:Fire(v13, v12[v13]);
    end;
end;
v0.GetClientInfo = function(_, v20, v21) --[[ Line: 106 ]] --[[ Name: GetClientInfo ]]
    -- upvalues: l_Players_0 (copy), v12 (copy), v11 (copy)
    if typeof(v20) == "number" then
        v20 = l_Players_0:GetPlayerByUserId(v20);
    end;
    if not v20 or not v12[v20] or v12[v20][v21] == nil then
        return v11:GetDefaultForKey(v21);
    else
        return v12[v20][v21];
    end;
end;
v0.OnClientInfoResolved = function(v22, v23, v24) --[[ Line: 118 ]] --[[ Name: OnClientInfoResolved ]]
    -- upvalues: v12 (copy), v9 (copy)
    if v22:IsClientInfoResolved(v23) then
        v24(table.clone(v12[v23]));
        return;
    else
        local v25 = nil;
        v25 = v9:Connect(function(v26, v27) --[[ Line: 125 ]]
            -- upvalues: v23 (copy), v25 (ref), v24 (copy)
            if v26 == v23 then
                v25:Disconnect();
                if v27 then
                    v24(table.clone(v27));
                end;
            end;
        end);
        return v25;
    end;
end;
v0.OnClientInfoChanged = function(_, v29, v30) --[[ Line: 138 ]] --[[ Name: OnClientInfoChanged ]]
    -- upvalues: v10 (copy)
    return v10:Connect(function(v31, v32, v33) --[[ Line: 139 ]]
        -- upvalues: v29 (copy), v30 (copy)
        if v31 == v29 then
            v30(v32, v33);
        end;
    end);
end;
v0.IsClientInfoResolved = function(_, v35) --[[ Line: 147 ]] --[[ Name: IsClientInfoResolved ]]
    -- upvalues: l_Players_0 (copy), v12 (copy)
    assert(v35, "Player must be provided to check client info resolution.");
    if typeof(v35) == "number" then
        v35 = l_Players_0:GetPlayerByUserId(v35);
    end;
    return v12[v35] ~= nil;
end;
v0.WaitUntilClientInfoResolved = function(v36, v37, v38) --[[ Line: 163 ]] --[[ Name: WaitUntilClientInfoResolved ]]
    -- upvalues: v0 (copy)
    if v0:IsClientInfoResolved(v37) then
        return;
    else
        local v39 = coroutine.running();
        local v40 = nil;
        local v41 = false;
        local v42 = v36:OnClientInfoResolved(v37, function() --[[ Line: 173 ]]
            -- upvalues: v41 (ref), v39 (copy)
            if not v41 then
                v41 = true;
                coroutine.resume(v39);
            end;
        end);
        if v38 then
            v40 = task.delay(v38, function() --[[ Line: 182 ]]
                -- upvalues: v41 (ref), v40 (ref), v39 (copy)
                if not v41 then
                    v40 = nil;
                    v41 = true;
                    coroutine.resume(v39);
                end;
            end);
        end;
        coroutine.yield();
        v42:Disconnect();
        if v40 then
            task.cancel(v40);
        end;
        return;
    end;
end;
v0.GetProductPriceForPlayer = function(v43, v44, v45, v46) --[[ Line: 201 ]] --[[ Name: GetProductPriceForPlayer ]]
    -- upvalues: l_Players_0 (copy), v8 (copy)
    if typeof(v44) == "number" then
        v44 = l_Players_0:GetPlayerByUserId(v44);
    end;
    if not v43:IsClientInfoResolved(v44) then
        return nil;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 210 ]]
            -- upvalues: v8 (ref), v44 (ref), v45 (copy), v46 (copy)
            local v47 = v8:InvokeClient(v44, v45, v46);
            local v48 = false;
            if typeof(v47) == "number" then
                v48 = v47 >= 0;
            end;
            assert(v48, "Invalid price from client");
            return v47;
        end);
        if not l_status_0 then
            return nil;
        else
            return l_result_0;
        end;
    end;
end;
v0.UpdateClientData = function(v51, v52, v53, v54) --[[ Line: 223 ]] --[[ Name: UpdateClientData ]]
    -- upvalues: l_Players_0 (copy), v7 (copy)
    if typeof(v52) == "number" then
        v52 = l_Players_0:GetPlayerByUserId(v52);
    end;
    v51:OnClientInfoResolved(v52, function() --[[ Line: 228 ]]
        -- upvalues: v52 (ref), v7 (ref), v53 (copy), v54 (copy)
        if not v52.Parent then
            return;
        else
            v7:FireClient(v52, v53, v54);
            return;
        end;
    end);
end;
v0.Init = function(_) --[[ Line: 239 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy), v9 (copy), v12 (copy), v7 (copy), v18 (copy)
    l_Players_0.PlayerRemoving:Connect(function(v56) --[[ Line: 240 ]]
        -- upvalues: v9 (ref), v12 (ref)
        v9:Fire(v56, nil);
        task.defer(function() --[[ Line: 242 ]]
            -- upvalues: v12 (ref), v56 (copy)
            v12[v56] = nil;
        end);
    end);
    v7.OnServerEvent:Connect(v18);
end;
return v0;