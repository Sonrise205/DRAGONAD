local v0 = {};
local l_HttpService_0 = game:GetService("HttpService");
local _ = game:GetService("ReplicatedStorage");
local l_DataStoreService_0 = game:GetService("DataStoreService");
local v4 = shared.GBMod("Utilities");
local l_l_DataStoreService_0_DataStore_0 = l_DataStoreService_0:GetDataStore("GB_FailedMarkers");
local l_l_DataStoreService_0_OrderedDataStore_0 = l_DataStoreService_0:GetOrderedDataStore("GB_FailedMarkers");
local v7 = {};
local v8 = {};
local v9 = 0;
v0.CanAfford = function(_) --[[ Line: 52 ]] --[[ Name: CanAfford ]]
    -- upvalues: l_DataStoreService_0 (copy)
    local l_l_DataStoreService_0_RequestBudgetForRequestType_0 = l_DataStoreService_0:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.SetIncrementAsync);
    local l_l_DataStoreService_0_RequestBudgetForRequestType_1 = l_DataStoreService_0:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.SetIncrementSortedAsync);
    local l_l_DataStoreService_0_RequestBudgetForRequestType_2 = l_DataStoreService_0:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.GetSortedAsync);
    local v14 = false;
    if l_l_DataStoreService_0_RequestBudgetForRequestType_2 > 1 then
        v14 = false;
        if l_l_DataStoreService_0_RequestBudgetForRequestType_0 >= 30 then
            v14 = l_l_DataStoreService_0_RequestBudgetForRequestType_1 >= 12;
        end;
    end;
    return v14;
end;
v0.Save = function(v15, v16, v17) --[[ Line: 62 ]] --[[ Name: Save ]]
    -- upvalues: l_HttpService_0 (copy), v4 (copy), l_l_DataStoreService_0_OrderedDataStore_0 (copy), l_l_DataStoreService_0_DataStore_0 (copy), v7 (copy)
    local v18 = l_HttpService_0:GenerateGUID(false);
    local v19 = #v16;
    if v19 > 1000 then
        v4.GBWarn("Too many markers to save in one batch:", v19);
        return false;
    else
        local l_status_0, _ = pcall(function() --[[ Line: 70 ]]
            -- upvalues: v15 (copy), l_l_DataStoreService_0_OrderedDataStore_0 (ref), v18 (copy), v19 (copy), l_l_DataStoreService_0_DataStore_0 (ref), v16 (copy)
            if not v15:CanAfford() then
                error("Not enough budget to save markers");
            end;
            l_l_DataStoreService_0_OrderedDataStore_0:SetAsync(v18, v19);
            l_l_DataStoreService_0_DataStore_0:SetAsync(v18, v16);
        end);
        if not l_status_0 then
            if not v17 then
                if #v7 + 1 >= 400 then
                    table.remove(v7, 2);
                end;
                table.insert(v7, {
                    retryCount = 0, 
                    markers = v16
                });
            end;
            return false;
        else
            return true;
        end;
    end;
end;
v0.Get = function(v22, v23, v24) --[[ Line: 101 ]] --[[ Name: Get ]]
    -- upvalues: l_l_DataStoreService_0_OrderedDataStore_0 (copy), v4 (copy), l_l_DataStoreService_0_DataStore_0 (copy)
    if not v22:CanAfford() then
        return {};
    else
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 106 ]]
            -- upvalues: l_l_DataStoreService_0_OrderedDataStore_0 (ref)
            return l_l_DataStoreService_0_OrderedDataStore_0:GetSortedAsync(false, 10);
        end);
        if not l_status_1 then
            v4.GBWarn("Failed to retrieve keys from OrderedMarkersDataStore:", l_result_1);
            return {};
        else
            local v27 = {};
            local v28 = 0;
            local v29 = {};
            for _, v31 in pairs(l_result_1:GetCurrentPage()) do
                if v23 >= v31.value + v28 then
                    local v32 = {};
                    do
                        local l_v32_0 = v32;
                        local l_status_2, l_result_2 = pcall(function() --[[ Line: 126 ]]
                            -- upvalues: l_l_DataStoreService_0_DataStore_0 (ref), v31 (copy), l_v32_0 (ref)
                            l_l_DataStoreService_0_DataStore_0:UpdateAsync(v31.key, function(v34) --[[ Line: 127 ]]
                                -- upvalues: l_v32_0 (ref)
                                if not v34 then
                                    return nil;
                                else
                                    l_v32_0 = v34;
                                    return {};
                                end;
                            end);
                        end);
                        if l_status_2 then
                            for _, v38 in pairs(l_v32_0) do
                                table.insert(v27, v38);
                            end;
                            v28 = v28 + v31.value;
                            table.insert(v29, v31.key);
                        else
                            v4.GBWarn("Failed to retrieve markers for key:", v31.key, "Error:", l_result_2);
                        end;
                    end;
                else
                    break;
                end;
            end;
            task.spawn(function() --[[ Line: 150 ]]
                -- upvalues: v24 (copy), v27 (copy)
                v24(v27);
            end);
            for _, v40 in v29 do
                local l_status_3, l_result_3 = pcall(function() --[[ Line: 155 ]]
                    -- upvalues: l_l_DataStoreService_0_DataStore_0 (ref), v40 (copy), l_l_DataStoreService_0_OrderedDataStore_0 (ref)
                    l_l_DataStoreService_0_DataStore_0:RemoveAsync(v40);
                    l_l_DataStoreService_0_OrderedDataStore_0:RemoveAsync(v40);
                end);
                if not l_status_3 then
                    v4.GBWarn("Failed to delete key from OrderedMarkersDataStore:", v40, "Error:", l_result_3);
                end;
            end;
            return v28;
        end;
    end;
end;
v0.ForceSavePending = function(v43) --[[ Line: 168 ]] --[[ Name: ForceSavePending ]]
    -- upvalues: v9 (ref), v8 (ref)
    if v9 > 0 then
        local l_v8_0 = v8;
        v8 = {};
        v9 = 0;
        v43:Save(l_v8_0);
    end;
end;
v0.AddMarker = function(v45, v46) --[[ Line: 179 ]] --[[ Name: AddMarker ]]
    -- upvalues: v9 (ref), v8 (ref)
    v9 = v9 + 1;
    v8[v9] = v46;
    if v9 >= 1000 then
        local l_v8_1 = v8;
        v8 = {};
        v9 = 0;
        v45:Save(l_v8_1);
    end;
end;
v0.Init = function(v48) --[[ Line: 193 ]] --[[ Name: Init ]]
    -- upvalues: v7 (copy), v4 (copy)
    task.spawn(function() --[[ Line: 194 ]]
        -- upvalues: v7 (ref), v48 (copy), v4 (ref)
        while true do
            if #v7 > 0 then
                if v48:CanAfford() then
                    task.wait(5);
                    continue;
                else
                    local v49 = table.remove(v7, 1);
                    if v49.retryCount < 3 then
                        v49.retryCount = v49.retryCount + 1;
                        if not v48:Save(v49.markers, true) then
                            table.insert(v7, v49);
                            task.wait(5);
                        end;
                    else
                        v4.GBWarn("Failed to save markers after maximum retries");
                    end;
                end;
            end;
            task.wait(2);
        end;
    end);
end;
return v0;