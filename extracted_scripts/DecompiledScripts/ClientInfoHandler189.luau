local v0 = {};
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local v2 = shared.GBMod("GetRemote");
local v3 = shared.GBMod("ClientSessionPreservation");
local v4 = v2("Event", "ClientInfoChanged");
local v5 = v2("Function", "GetProductPrice");
local v6 = {
    device = true, 
    deviceSubType = true, 
    inputType = true
};
local v7 = {};
local v8 = {};
local v9 = false;
v0.UpdateClientInfo = function(_, v11, v12) --[[ Line: 51 ]] --[[ Name: UpdateClientInfo ]]
    -- upvalues: v8 (copy), v3 (copy), v6 (copy), v9 (ref), v4 (copy)
    if v8[v11] ~= v12 then
        v8[v11] = v12;
        v3:UpdateStoredData(v11, v12);
        for v13 in v6 do
            if not v8[v13] then
                return;
            end;
        end;
        if v9 then
            return;
        else
            v9 = true;
            task.defer(function() --[[ Line: 67 ]]
                -- upvalues: v9 (ref), v4 (ref), v8 (ref)
                v9 = false;
                v4:FireServer(v8);
            end);
        end;
    end;
end;
v0.GetClientInfo = function(_, v15) --[[ Line: 74 ]] --[[ Name: GetClientInfo ]]
    -- upvalues: v8 (copy)
    return v8[v15];
end;
for v16, v17 in v3:GetStoredData() do
    v0:UpdateClientInfo(v16, v17);
end;
v5.OnClientInvoke = function(v18, v19) --[[ Line: 85 ]]
    -- upvalues: v7 (copy), l_MarketplaceService_0 (copy)
    if v7[v18] then
        return v7[v18];
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 90 ]]
            -- upvalues: l_MarketplaceService_0 (ref), v18 (copy), v19 (copy)
            return l_MarketplaceService_0:GetProductInfo(v18, v19);
        end);
        if l_status_0 then
            v7[v18] = l_result_0;
            return l_result_0.PriceInRobux;
        else
            return nil;
        end;
    end;
end;
v4.OnClientEvent:Connect(function(v22, v23) --[[ Line: 102 ]]
    -- upvalues: v0 (copy)
    v0:UpdateClientInfo(v22, v23);
end);
return v0;