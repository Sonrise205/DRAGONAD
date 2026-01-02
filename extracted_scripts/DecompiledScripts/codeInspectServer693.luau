local l_DataStoreService_0 = game:GetService("DataStoreService");
local _ = game:GetService("Players");
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local _ = function(v3) --[[ Line: 14 ]] --[[ Name: tableToString ]]
    local v4 = "";
    for _, v6 in v3 do
        v4 = v4 .. v6 .. ", ";
    end;
    return v4:gsub(",%s*$", "");
end;
local function _(v8) --[[ Line: 22 ]] --[[ Name: dictionaryToString ]]
    local v9 = "";
    for v10, v11 in v8 do
        v9 = v9 .. v10 .. ": " .. v11 .. ", ";
    end;
    return v9:gsub(",%s*$", "");
end;
local function _(v13) --[[ Line: 30 ]] --[[ Name: returnDate ]]
    local v14 = os.date("!*t", v13);
    return ("%02i"):format(v14.month) .. "/" .. ("%02i"):format(v14.day) .. "/" .. v14.year;
end;
return function(v16, v17) --[[ Line: 37 ]]
    -- upvalues: l_Sonar_0 (copy), l_DataStoreService_0 (copy)
    v17 = string.lower(v17);
    local v18 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    local l_Async_0 = l_DataStoreService_0:GetDataStore("codes/live"):GetAsync(v17);
    local v20 = "Code does not exist?";
    print("Code " .. v17 .. " was checked by " .. v16.Executor.Name);
    if v18[v17] ~= nil then
        v20 = "Code " .. v17 .. " needs approval";
        local v21 = "";
        for v22, v23 in v18[v17] do
            if v22 == "Expire" then
                print("expire time", v23, (typeof(v23)));
                local l_v21_0 = v21;
                local v25 = "Expire: ";
                local v26 = os.time() + v23;
                local v27 = os.date("!*t", v26);
                v21 = l_v21_0 .. v25 .. (("%02i"):format(v27.month) .. "/" .. ("%02i"):format(v27.day) .. "/" .. v27.year) .. "\n";
            elseif v22 == "Reward" then
                local l_v21_1 = v21;
                local v29 = "Reward: ";
                local v30 = "";
                for v31, v32 in v23 do
                    v30 = v30 .. v31 .. ": " .. v32 .. ", ";
                end;
                v21 = l_v21_1 .. v29 .. v30:gsub(",%s*$", "") .. "\n";
            elseif v22 == "Player" then
                local l_v21_2 = v21;
                local v34 = "PlayerIds: ";
                local v35 = "";
                for _, v37 in v23 do
                    v35 = v35 .. v37 .. ", ";
                end;
                v21 = l_v21_2 .. v34 .. v35:gsub(",%s*$", "") .. "\n";
            else
                v21 = v21 .. "OnlyClaimableByRole: " .. v22 .. "\n";
            end;
        end;
        return v20 .. "\n" .. v21;
    else
        if l_Async_0 ~= nil then
            local l_Expire_0 = l_Async_0.Expire;
            local v39 = os.date("!*t", l_Expire_0);
            local v40 = ("%02i"):format(v39.month) .. "/" .. ("%02i"):format(v39.day) .. "/" .. v39.year;
            v20 = if l_Async_0.Expire <= os.time() then "Live Code " .. v17 .. " expired at " .. v40 else "Code " .. v17 .. " is a live code expiring at " .. v40;
            l_Expire_0 = "";
            for v41, v42 in l_Async_0 do
                if v41 == "Expire" then
                    l_Expire_0 = l_Expire_0 .. "Expire: " .. v40 .. "\n";
                elseif v41 == "Reward" then
                    local l_l_Expire_0_0 = l_Expire_0;
                    local v44 = "Reward: ";
                    local v45 = "";
                    for v46, v47 in v42 do
                        v45 = v45 .. v46 .. ": " .. v47 .. ", ";
                    end;
                    l_Expire_0 = l_l_Expire_0_0 .. v44 .. v45:gsub(",%s*$", "") .. "\n";
                elseif v41 == "Player" then
                    local l_l_Expire_0_1 = l_Expire_0;
                    local v49 = "PlayerIds: ";
                    local v50 = "";
                    for _, v52 in v42 do
                        v50 = v50 .. v52 .. ", ";
                    end;
                    l_Expire_0 = l_l_Expire_0_1 .. v49 .. v50:gsub(",%s*$", "") .. "\n";
                else
                    l_Expire_0 = l_Expire_0 .. "OnlyClaimableByRole: " .. v41 .. "\n";
                end;
            end;
            v20 = v20 .. "\n" .. l_Expire_0;
        end;
        return v20;
    end;
end;