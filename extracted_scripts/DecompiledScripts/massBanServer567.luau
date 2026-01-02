local l_Players_0 = game:GetService("Players");
local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("BanService");
local function v5(v2) --[[ Line: 9 ]] --[[ Name: textToTable ]]
    local v3 = {};
    for v4 in string.gmatch(v2, "[^,]+") do
        table.insert(v3, v4:match("^%s*(.-)%s*$"));
    end;
    return v3;
end;
local function _(v6, v7, v8) --[[ Line: 17 ]] --[[ Name: ban ]]
    -- upvalues: v1 (copy)
    if v1.Ban(v6, true, nil, (("%* - %*"):format(v8, v7))) then
        return true;
    else
        return false;
    end;
end;
return function(v10, v11, v12) --[[ Line: 24 ]]
    -- upvalues: v5 (copy), l_Players_0 (copy), v1 (copy)
    local v13 = v5(v12) or {};
    if #v13 == 0 then
        return "No players to ban specified";
    else
        v10:Reply((("Attempting to ban %* players"):format(#v13)));
        local v14 = 0;
        for _, v16 in v13 do
            local v17 = nil;
            local l_status_0, _ = pcall(function() --[[ Line: 38 ]]
                -- upvalues: v17 (ref), l_Players_0 (ref), v16 (copy)
                v17 = l_Players_0:GetUserIdFromNameAsync(v16);
            end);
            if not l_status_0 then
                v10:Reply((("[!!!] Failed to get UserId for %*. Are you sure this is a real username?"):format(v16)));
                --[[ close >= 10 ]]
            else
                print("Attempting ban of", v16, "-", v17, "by", v10.Executor.Name, "-", v11);
                if v17 then
                    local v20 = tostring(v17);
                    local l_Name_0 = v10.Executor.Name;
                    if v1.Ban(v20, true, nil, (("%* - %*"):format(l_Name_0, v11))) and true or false then
                        v14 = v14 + 1;
                        v10:Reply((("Banned %* (%*)"):format(v16, v17)));
                    else
                        v10:Reply((("[!!!] Failed to ban %* (%*)"):format(v16, v17)));
                    end;
                else
                    v10:Reply((("[!!!] Failed to get UserId for %*. Are you sure this is a real username?"):format(v16)));
                end;
                task.wait(0.05);
                --[[ close >= 10 ]]
            end;
        end;
        return (("Finished banning %*/%* players"):format(v14, #v13));
    end;
end;