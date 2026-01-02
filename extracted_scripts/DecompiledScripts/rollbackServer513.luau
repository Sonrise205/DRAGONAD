local l_DataStoreService_0 = game:GetService("DataStoreService");
local l_Players_0 = game:GetService("Players");
local _ = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function(_, v4, v5) --[[ Line: 17 ]]
    -- upvalues: l_Players_0 (copy), l_DataStoreService_0 (copy)
    local l_l_Players_0_UserIdFromNameAsync_0 = l_Players_0:GetUserIdFromNameAsync(v4);
    if not l_l_Players_0_UserIdFromNameAsync_0 then
        return "Failed to get player";
    else
        local l_l_DataStoreService_0_OrderedDataStore_0 = l_DataStoreService_0:GetOrderedDataStore("keys/live" .. l_l_Players_0_UserIdFromNameAsync_0);
        local l_l_DataStoreService_0_DataStore_0 = l_DataStoreService_0:GetDataStore("data/live" .. l_l_Players_0_UserIdFromNameAsync_0);
        local v9 = nil;
        local v10 = nil;
        repeat
            v9 = pcall(function() --[[ Line: 28 ]]
                -- upvalues: v10 (ref), l_l_DataStoreService_0_OrderedDataStore_0 (copy), v5 (copy)
                v10 = l_l_DataStoreService_0_OrderedDataStore_0:GetSortedAsync(false, 100, nil, v5):GetCurrentPage();
            end);
            wait(0);
        until v9;
        if not v10 or not v10[1] then
            return "Error pulling their data from " .. v5;
        else
            local l_UnixTimestamp_0 = DateTime.now().UnixTimestamp;
            local l_l_l_DataStoreService_0_DataStore_0_Async_0 = l_l_DataStoreService_0_DataStore_0:GetAsync(v10[1].value);
            l_l_DataStoreService_0_OrderedDataStore_0:SetAsync(l_UnixTimestamp_0, l_UnixTimestamp_0);
            l_l_DataStoreService_0_DataStore_0:SetAsync(l_UnixTimestamp_0, l_l_l_DataStoreService_0_DataStore_0_Async_0);
            return string.format("Data rolled back to %*", DateTime.fromUnixTimestamp(v10[1].value):ToIsoDate());
        end;
    end;
end;