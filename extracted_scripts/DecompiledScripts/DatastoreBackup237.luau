local v0 = {};
local l_DataStore_0 = game:GetService("DataStoreService"):GetDataStore((game:GetService("RunService"):IsStudio() and "Studio" or "") .. "_Gamebeast_Backup");
v0.Set = function(_, v3, v4) --[[ Line: 37 ]] --[[ Name: Set ]]
    -- upvalues: l_DataStore_0 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 38 ]]
        -- upvalues: l_DataStore_0 (ref), v3 (copy), v4 (copy)
        l_DataStore_0:SetAsync(v3, v4);
    end);
    if not l_status_0 then
        warn("Failed to save backup data for key '" .. v3 .. "': " .. tostring(l_result_0));
    end;
    return l_status_0;
end;
v0.Update = function(_, v8, v9) --[[ Line: 49 ]] --[[ Name: Update ]]
    -- upvalues: l_DataStore_0 (copy)
    local l_status_1, l_result_1 = pcall(function() --[[ Line: 50 ]]
        -- upvalues: l_DataStore_0 (ref), v8 (copy), v9 (copy)
        l_DataStore_0:UpdateAsync(v8, v9);
    end);
    if not l_status_1 then
        warn("Failed to update backup data for key '" .. v8 .. "': " .. tostring(l_result_1));
    end;
    return l_status_1;
end;
v0.Get = function(_, v13) --[[ Line: 61 ]] --[[ Name: Get ]]
    -- upvalues: l_DataStore_0 (copy)
    local l_status_2, l_result_2 = pcall(function() --[[ Line: 62 ]]
        -- upvalues: l_DataStore_0 (ref), v13 (copy)
        return l_DataStore_0:GetAsync(v13);
    end);
    if not l_status_2 then
        warn("Failed to retrieve backup data for key '" .. v13 .. "': " .. tostring(l_result_2));
        return nil;
    else
        return l_status_2, l_result_2;
    end;
end;
v0.Init = function(_) --[[ Line: 75 ]] --[[ Name: Init ]]

end;
return v0;