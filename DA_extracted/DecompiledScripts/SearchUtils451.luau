local v0 = {};
local function v6(v1) --[[ Line: 4 ]] --[[ Name: CalculateCharacterFrequency ]]
    if type(v1) ~= "string" then
        return {};
    else
        local v2 = {};
        local v3 = string.lower(v1);
        for v4 = 1, #v3 do
            local v5 = string.sub(v3, v4, v4);
            v2[v5] = (v2[v5] or 0) + 1;
        end;
        return v2;
    end;
end;
local function v17(v7, v8) --[[ Line: 22 ]] --[[ Name: CalculateSequenceMatch ]]
    if type(v7) ~= "string" or type(v8) ~= "string" then
        return 0;
    else
        local v9 = string.lower(v7);
        local v10 = string.lower(v8);
        local v11 = #v9;
        local v12 = #v10;
        if v11 == 0 or v12 == 0 then
            return 0;
        else
            local v13 = 0;
            local v14 = 0;
            local v15 = 1;
            for v16 = 1, v12 do
                if v15 <= v11 and string.sub(v10, v16, v16) == string.sub(v9, v15, v15) then
                    v14 = v14 + 1;
                    v15 = v15 + 1;
                    v13 = math.max(v13, v14);
                else
                    v14 = 0;
                end;
            end;
            return v13 / v11;
        end;
    end;
end;
local function v28(v18, v19) --[[ Line: 58 ]] --[[ Name: CalculateWordBoundaryMatch ]]
    if type(v18) ~= "string" or type(v19) ~= "string" then
        return 0;
    else
        local v20 = string.lower(v18);
        local v21 = string.lower(v19);
        local v22 = {};
        for v23 in string.gmatch(v21, "[%w]+") do
            table.insert(v22, v23);
        end;
        local v24 = 0;
        local v25 = #v22;
        if v25 == 0 then
            return 0;
        else
            for _, v27 in v22 do
                if string.sub(v27, 1, #v20) == v20 then
                    v24 = v24 + 1;
                elseif string.find(v27, "^" .. v20) then
                    v24 = v24 + 0.8;
                elseif string.find(v27, v20, 1, true) then
                    v24 = v24 + 0.5;
                end;
            end;
            return v24 / v25;
        end;
    end;
end;
v0.CalculateSimilarity = function(v29, v30) --[[ Line: 102 ]] --[[ Name: CalculateSimilarity ]]
    -- upvalues: v17 (copy), v28 (copy), v6 (copy)
    if not v29 or not v30 or v29 == "" then
        return 0;
    elseif type(v29) ~= "string" or type(v30) ~= "string" then
        return 0;
    else
        local v31 = string.lower(v29);
        local v32 = string.lower(v30);
        local v33 = #v31;
        local v34 = #v32;
        if v31 == v32 then
            return 1;
        elseif string.find(v32, v31, 1, true) then
            return v33 / v34 * 0.1 + 0.9;
        else
            local v35 = v17(v29, v30);
            local v36 = v28(v29, v30);
            local v37 = v6(v29);
            local v38 = v6(v30);
            local v39 = 0;
            local v40 = 0;
            for v41, v42 in v37 do
                v40 = v40 + v42;
                v39 = v39 + math.min(v42, v38[v41] or 0);
            end;
            local v43 = if v40 > 0 then v39 / v40 else 0;
            local v44 = math.abs(v33 - v34);
            local v45 = math.max(v33, v34);
            local v46 = if v45 > 0 then v44 / v45 else 0;
            return (math.max(0, (math.min(1, (v35 * 0.4 + v36 * 0.4 + v43 * 0.2) * (1 - v46 * 0.3)))));
        end;
    end;
end;
v0.FuzzySearch = function(v47, v48, v49) --[[ Line: 167 ]] --[[ Name: FuzzySearch ]]
    -- upvalues: v0 (copy)
    if not v47 or not v48 or not v49 then
        return {};
    elseif type(v48) ~= "table" then
        return {};
    elseif v47 == "" then
        return v48;
    else
        local v50 = {};
        for _, v52 in v48 do
            local v53 = v49(v52);
            if v53 and v53 ~= "" then
                local v54 = v0.CalculateSimilarity(v47, v53);
                if v54 >= 0.4 then
                    table.insert(v50, {
                        Item = v52, 
                        Score = v54, 
                        Text = v53
                    });
                end;
            end;
        end;
        table.sort(v50, function(v55, v56) --[[ Line: 201 ]]
            return v55.Score > v56.Score;
        end);
        local v57 = {};
        for _, v59 in v50 do
            table.insert(v57, v59.Item);
        end;
        return v57;
    end;
end;
return v0;