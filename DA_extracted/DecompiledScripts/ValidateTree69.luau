local _ = require(script.Parent.ValidateTypes);
local function v1(v2, v3, v4) --[[ Line: 7 ]] --[[ Name: ValidateTree ]]
    -- upvalues: v1 (copy)
    if v3.ClassName ~= nil and v2:IsA(v3.ClassName) == false then
        return false;
    else
        local v5 = true;
        if v2.ClassName == "DataModel" then
            for v6, v7 in v3 do
                if v6 ~= "className" then
                    local l_status_0, l_result_0 = pcall(function() --[[ Line: 16 ]]
                        -- upvalues: v6 (copy)
                        return game:GetService(v6);
                    end);
                    if l_status_0 == false and v4 ~= nil then
                        table.insert(v4, (("game:GetService(\"%*\")"):format(v6)));
                        return false;
                    elseif l_result_0 ~= nil and (type(v7) == "string" or v1(v2, v7, v4) == true) then
                        if l_result_0.Name ~= v6 then
                            l_result_0.Name = v6;
                        end;
                    elseif v4 == nil then
                        return false;
                    else
                        v5 = false;
                        table.insert(v4, (("game:GetService(\"%*\")"):format(v6)));
                    end;
                end;
            end;
            return v5;
        else
            local v10 = {
                ClassName = true
            };
            for _, v12 in v2:GetChildren() do
                local l_Name_0 = v12.Name;
                if l_Name_0 ~= "ClassName" then
                    local v14 = v3[l_Name_0];
                    if type(v14) == "string" and v12:IsA(v14) or type(v14) == "table" and v1(v12, v14, v4) then
                        v10[v12.Name] = true;
                    end;
                end;
            end;
            for v15 in v3 do
                if v10[v15] == nil then
                    if v4 == nil then
                        return false;
                    else
                        v5 = false;
                        table.insert(v4, v2:GetFullName() .. "." .. v15);
                    end;
                end;
            end;
            return v5;
        end;
    end;
end;
return v1;