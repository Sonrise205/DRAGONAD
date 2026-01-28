local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Table");
local function v6(v2) --[[ Line: 44 ]] --[[ Name: isArray ]]
    if typeof(v2) ~= "table" then
        return false;
    elseif next(v2) == nil then
        return true;
    elseif #v2 == 0 then
        return false;
    else
        local v3 = 0;
        local v4 = 0;
        for v5 in v2 do
            if typeof(v5) ~= "number" then
                return false;
            elseif v5 % 1 ~= 0 or v5 < 1 then
                return false;
            else
                v3 = v3 + 1;
                v4 = v4 + v5;
            end;
        end;
        return v4 == v3 * (v3 + 1) / 2;
    end;
end;
local function _(v7) --[[ Line: 75 ]] --[[ Name: unescapeSegment ]]
    local v8 = string.gsub(v7, "~1", "/");
    return (string.gsub(v8, "~0", "~"));
end;
local function _(v10) --[[ Line: 83 ]] --[[ Name: escapeSegment ]]
    local v11 = string.gsub(v10, "~", "~0");
    return (string.gsub(v11, "/", "~1"));
end;
local function v19(v13) --[[ Line: 91 ]] --[[ Name: parsePointer ]]
    if v13 == "" then
        return {};
    else
        if string.sub(v13, 1, 1) ~= "/" then
            error("Invalid JSON pointer (must start with / or be empty)");
        end;
        local v14 = string.sub(v13, 2);
        local v15 = string.split(v14, "/");
        for v16, v17 in v15 do
            local v18 = string.gsub(v17, "~1", "/");
            v15[v16] = string.gsub(v18, "~0", "~");
        end;
        return v15;
    end;
end;
local function _(v20, v21, v22) --[[ Line: 109 ]] --[[ Name: getArrayIndexOrError ]]
    local v23 = tonumber(v20);
    if v23 == nil then
        error((("'%*' path must be a valid numeric index; got '%*'"):format(v22, v20)));
    end;
    v23 = v23 + 1;
    if v23 < 1 or v21 < v23 then
        error((("Array %* index %* out of bounds for length %*"):format(v22, v23 - 1, v21)));
    end;
    return v23;
end;
local function _(v25) --[[ Line: 121 ]] --[[ Name: isStringifiedNumberOk ]]
    if v25 == "0" then
        return true;
    else
        local v26 = tonumber(v25);
        if v26 == nil then
            return false;
        else
            return tostring(v26) == v25;
        end;
    end;
end;
local function v60(v28, v29) --[[ Line: 135 ]] --[[ Name: applyOperation ]]
    -- upvalues: v19 (copy), v6 (copy), v1 (copy)
    local l_op_0 = v29.op;
    if typeof(l_op_0) ~= "string" then
        error("'op' must be a string");
    end;
    local l_path_0 = v29.path;
    if typeof(l_path_0) ~= "string" then
        error("missing valid 'path' string");
    end;
    local v32 = v19(l_path_0);
    local l_v28_0 = v28;
    for v34 = 1, #v32 - 1 do
        local v35 = v32[v34];
        if v6(l_v28_0) then
            local l_v35_0 = v35;
            local v37;
            if l_v35_0 == "0" then
                v37 = true;
            else
                local v38 = tonumber(l_v35_0);
                v37 = v38 ~= nil and tostring(v38) == l_v35_0;
            end;
            if not v37 then
                error((("Path segment '%*' is not a valid array index"):format(v35)));
            end;
            v37 = v35;
            l_v35_0 = #l_v28_0;
            local v39 = tonumber(v37);
            if v39 == nil then
                error((("'%*' path must be a valid numeric index; got '%*'"):format(l_op_0, v37)));
            end;
            v39 = v39 + 1;
            if v39 < 1 or l_v35_0 < v39 then
                error((("Array %* index %* out of bounds for length %*"):format(l_op_0, v39 - 1, l_v35_0)));
            end;
            v35 = v39;
        end;
        if l_v28_0[v35] == nil then
            error("add to a non-existent target");
        end;
        if typeof(l_v28_0[v35]) ~= "table" then
            error("cannot 'add' into non-table parent");
        end;
        l_v28_0 = l_v28_0[v35];
    end;
    if v29.op == "add" then
        local l_value_0 = v29.value;
        if l_value_0 == nil then
            error("missing 'value' parameter");
        end;
        if #v32 == 0 then
            return v1.DeepCopy(l_value_0);
        else
            local v41 = v32[#v32];
            local v42 = v6(l_v28_0);
            local v43 = v42 and #l_v28_0 == 0 and v41 == "-";
            local v44 = v42 and #l_v28_0 > 0 and (tonumber(v41) ~= nil or v41 == "-");
            if v43 or v44 then
                if v41 == "-" then
                    table.insert(l_v28_0, v1.DeepCopy(l_value_0));
                    return v28;
                else
                    local v45;
                    if v41 == "0" then
                        v45 = true;
                    else
                        local v46 = tonumber(v41);
                        v45 = v46 ~= nil and tostring(v46) == v41;
                    end;
                    if not v45 then
                        error("add op shouldn't add to array with bad number");
                    end;
                    local v47 = #l_v28_0;
                    local v48 = tonumber(v41);
                    if v48 == nil then
                        error((("'%*' path must be a valid numeric index; got '%*'"):format(l_op_0, v41)));
                    end;
                    v48 = v48 + 1;
                    if v48 < 1 or v47 < v48 then
                        error((("Array %* index %* out of bounds for length %*"):format(l_op_0, v48 - 1, v47)));
                    end;
                    table.insert(l_v28_0, v48, v1.DeepCopy(l_value_0));
                    return v28;
                end;
            else
                if v42 and #l_v28_0 > 0 then
                    error("Object operation on array target");
                end;
                l_v28_0[v41] = v1.DeepCopy(l_value_0);
                return v28;
            end;
        end;
    elseif v29.op == "remove" then
        if #v32 == 0 then
            return nil;
        else
            local v49 = v32[#v32];
            if v6(l_v28_0) and tonumber(v49) ~= nil then
                local v50;
                if v49 == "0" then
                    v50 = true;
                else
                    local v51 = tonumber(v49);
                    v50 = v51 ~= nil and tostring(v51) == v49;
                end;
                if not v50 then
                    error("remove op shouldn't remove from array with bad number");
                end;
                local v52 = #l_v28_0;
                local v53 = tonumber(v49);
                if v53 == nil then
                    error((("'%*' path must be a valid numeric index; got '%*'"):format(l_op_0, v49)));
                end;
                v53 = v53 + 1;
                if v53 < 1 or v52 < v53 then
                    error((("Array %* index %* out of bounds for length %*"):format(l_op_0, v53 - 1, v52)));
                end;
                table.remove(l_v28_0, v53);
                return v28;
            else
                if l_v28_0[v49] == nil then
                    error((("Cannot remove non-existent key '%*'"):format(v49)));
                end;
                l_v28_0[v49] = nil;
                return v28;
            end;
        end;
    elseif v29.op == "replace" then
        local l_value_1 = v29.value;
        if l_value_1 == nil then
            error("missing 'value' parameter");
        end;
        if #v32 == 0 then
            return v1.DeepCopy(l_value_1);
        else
            local v55 = v32[#v32];
            if v6(l_v28_0) and tonumber(v55) ~= nil then
                local v56;
                if v55 == "0" then
                    v56 = true;
                else
                    local v57 = tonumber(v55);
                    v56 = v57 ~= nil and tostring(v57) == v55;
                end;
                if not v56 then
                    error("replace op shouldn't replace in array with bad number");
                end;
                local v58 = #l_v28_0;
                local v59 = tonumber(v55);
                if v59 == nil then
                    error((("'%*' path must be a valid numeric index; got '%*'"):format(l_op_0, v55)));
                end;
                v59 = v59 + 1;
                if v59 < 1 or v58 < v59 then
                    error((("Array %* index %* out of bounds for length %*"):format(l_op_0, v59 - 1, v58)));
                end;
                l_v28_0[v59] = v1.DeepCopy(l_value_1);
                return v28;
            else
                if l_v28_0[v55] == nil then
                    error(("Cannot replace non-existent path '%s'"):format(v55));
                end;
                l_v28_0[v55] = v1.DeepCopy(l_value_1);
                return v28;
            end;
        end;
    else
        error((("Unrecognized op '%*'"):format(l_op_0)));
        return;
    end;
end;
local function _(v61) --[[ Line: 275 ]] --[[ Name: keys ]]
    local v62 = {};
    for v63 in v61 do
        table.insert(v62, v63);
    end;
    return v62;
end;
local function _(v65, v66) --[[ Line: 283 ]] --[[ Name: getZeroBasedKey ]]
    if not v66 then
        local v67 = string.gsub(v65, "~", "~0");
        return (string.gsub(v67, "/", "~1"));
    else
        local v68 = tonumber(v65);
        if v68 == nil then
            local v69 = string.gsub(v65, "~", "~0");
            return (string.gsub(v69, "/", "~1"));
        else
            return (tostring(v68 - 1));
        end;
    end;
end;
local function v71(v72, v73, v74, v75) --[[ Line: 294 ]] --[[ Name: generate ]]
    -- upvalues: v6 (copy), v71 (copy), v1 (copy)
    if v72 == v73 then
        return;
    else
        local v76 = {};
        for v77 in v73 do
            table.insert(v76, v77);
        end;
        local l_v76_0 = v76;
        local v79 = {};
        for v80 in v72 do
            table.insert(v79, v80);
        end;
        v76 = v79;
        v79 = false;
        local v81 = v6(v72);
        local v82 = v6(v73);
        local v83 = v81 and #v72 or 0;
        for v84 = #v76, 1, -1 do
            local v85 = v76[v84];
            local v86 = v72[v85];
            local v87 = v73[v85] ~= nil;
            local v88 = false;
            if v73[v85] == nil then
                v88 = false;
                if v86 ~= nil then
                    v88 = not v82;
                end;
            end;
            if v87 and not v88 then
                local v89 = v73[v85];
                local v90 = false;
                if typeof(v86) == "table" then
                    v90 = typeof(v89) == "table";
                end;
                local v91 = v6(v86) == v6(v89);
                if v90 and v91 then
                    local l_v71_0 = v71;
                    local l_v86_0 = v86;
                    local l_v89_0 = v89;
                    local l_v74_0 = v74;
                    local l_v75_0 = v75;
                    local v97 = "/";
                    local v98;
                    if not v81 then
                        local v99 = string.gsub(v85, "~", "~0");
                        v98 = string.gsub(v99, "/", "~1");
                    else
                        local v100 = tonumber(v85);
                        if v100 == nil then
                            local v101 = string.gsub(v85, "~", "~0");
                            v98 = string.gsub(v101, "/", "~1");
                        else
                            v98 = tostring(v100 - 1);
                        end;
                    end;
                    l_v71_0(l_v86_0, l_v89_0, l_v74_0, l_v75_0 .. v97 .. v98);
                elseif v86 ~= v89 then
                    local v102 = {
                        op = "replace"
                    };
                    local l_v75_1 = v75;
                    local v104 = "/";
                    local v105;
                    if not v81 then
                        local v106 = string.gsub(v85, "~", "~0");
                        v105 = string.gsub(v106, "/", "~1");
                    else
                        local v107 = tonumber(v85);
                        if v107 == nil then
                            local v108 = string.gsub(v85, "~", "~0");
                            v105 = string.gsub(v108, "/", "~1");
                        else
                            v105 = tostring(v107 - 1);
                        end;
                    end;
                    v102.path = l_v75_1 .. v104 .. v105;
                    v102.value = v1.DeepCopy(v89);
                    table.insert(v74, v102);
                end;
            elseif v81 == v82 then
                local v109 = {
                    op = "remove"
                };
                local l_v75_2 = v75;
                local v111 = "/";
                local v112;
                if not v81 then
                    local v113 = string.gsub(v85, "~", "~0");
                    v112 = string.gsub(v113, "/", "~1");
                else
                    local v114 = tonumber(v85);
                    if v114 == nil then
                        local v115 = string.gsub(v85, "~", "~0");
                        v112 = string.gsub(v115, "/", "~1");
                    else
                        v112 = tostring(v114 - 1);
                    end;
                end;
                v109.path = l_v75_2 .. v111 .. v112;
                table.insert(v74, v109);
                v79 = true;
            else
                table.insert(v74, {
                    op = "replace", 
                    path = v75, 
                    value = v73
                });
            end;
        end;
        if not v79 and #l_v76_0 == #v76 then
            return;
        else
            for _, v117 in l_v76_0 do
                if v72[v117] == nil and v73[v117] ~= nil then
                    if v81 then
                        v83 = v83 + 1;
                        local v118 = tonumber(v117);
                        if v118 ~= nil and v118 == v83 then
                            table.insert(v74, {
                                op = "add", 
                                path = v75 .. "/-", 
                                value = v1.DeepCopy(v73[v117])
                            });
                            continue;
                        end;
                    end;
                    local v119 = {
                        op = "add"
                    };
                    local l_v75_3 = v75;
                    local v121 = "/";
                    local v122;
                    if not v82 then
                        local v123 = string.gsub(v117, "~", "~0");
                        v122 = string.gsub(v123, "/", "~1");
                    else
                        local v124 = tonumber(v117);
                        if v124 == nil then
                            local v125 = string.gsub(v117, "~", "~0");
                            v122 = string.gsub(v125, "/", "~1");
                        else
                            v122 = tostring(v124 - 1);
                        end;
                    end;
                    v119.path = l_v75_3 .. v121 .. v122;
                    v119.value = v1.DeepCopy(v73[v117]);
                    table.insert(v74, v119);
                end;
            end;
            return;
        end;
    end;
end;
return {
    ApplyPatch = function(v126, v127) --[[ Line: 380 ]] --[[ Name: ApplyPatch ]]
        -- upvalues: v60 (copy)
        for _, v129 in v127 do
            v126 = v60(v126, v129);
        end;
        return v126;
    end, 
    CreatePatch = function(v130, v131) --[[ Line: 388 ]] --[[ Name: CreatePatch ]]
        -- upvalues: v71 (copy)
        local v132 = {};
        v71(v130, v131, v132, "");
        return v132;
    end
};