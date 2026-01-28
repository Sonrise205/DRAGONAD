local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
return function() --[[ Line: 10 ]]
    -- upvalues: l_Sonar_0 (copy)
    local v1 = l_Sonar_0("CodesService"):CodeApprovalsQueue();
    local v2 = "";
    local _ = function(v3) --[[ Line: 16 ]] --[[ Name: tableToString ]]
        local v4 = "";
        for _, v6 in v3 do
            v4 = v4 .. v6 .. ", ";
        end;
        return v4:gsub(",%s*$", "");
    end;
    local function v14(v8) --[[ Line: 24 ]] --[[ Name: dictionaryToString ]]
        local v9 = "";
        for v10, v11 in v8 do
            if typeof(v11) == "table" then
                v9 = v9 .. v10 .. " [";
                for v12, v13 in pairs(v11) do
                    if typeof(v13) == "boolean" then
                        v13 = v13 and "true" or "false";
                    end;
                    v9 = v9 .. v12 .. ": " .. v13 .. ", ";
                end;
                v9 = v9 .. "] ";
            else
                v9 = v9 .. v10 .. ": " .. v11 .. ", ";
            end;
        end;
        return v9:gsub(",%s*$", "");
    end;
    local function _(v15) --[[ Line: 43 ]] --[[ Name: returnDate ]]
        local v16 = os.date("!*t", v15);
        return ("%02i"):format(v16.month) .. "/" .. ("%02i"):format(v16.day) .. "/" .. v16.year;
    end;
    for v18, v19 in v1 do
        v2 = v2 .. "Code: " .. v18 .. "\n";
        for v20, v21 in v19 do
            if v20 == "Expire" then
                local l_v2_0 = v2;
                local v23 = "Expire: ";
                local v24 = os.time() + v21;
                local v25 = os.date("!*t", v24);
                v2 = l_v2_0 .. v23 .. (("%02i"):format(v25.month) .. "/" .. ("%02i"):format(v25.day) .. "/" .. v25.year) .. "\n";
            elseif v20 == "Reward" then
                v2 = v2 .. "Reward: " .. v14(v21) .. "\n";
            elseif v20 == "Player" then
                local l_v2_1 = v2;
                local v27 = "PlayerIds: ";
                local v28 = "";
                for _, v30 in v21 do
                    v28 = v28 .. v30 .. ", ";
                end;
                v2 = l_v2_1 .. v27 .. v28:gsub(",%s*$", "") .. "\n";
            else
                v2 = v2 .. "OnlyClaimableByRole: " .. v20 .. "\n";
            end;
        end;
        v2 = v2 .. "-------------------\n";
    end;
    if v2 == "" then
        return "There are no codes in the approval queue";
    else
        return v2;
    end;
end;