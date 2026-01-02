local v34 = {
    Append = function(v0, v1) --[[ Line: 10 ]] --[[ Name: Append ]]
        for _, v3 in pairs(v1) do
            v0[#v0 + 1] = v3;
        end;
        return v0;
    end, 
    Merge = function(v4, v5) --[[ Line: 22 ]] --[[ Name: Merge ]]
        local v6 = {};
        for v7, v8 in pairs(v4) do
            v6[v7] = v8;
        end;
        for v9, v10 in pairs(v5) do
            v6[v9] = v10;
        end;
        return v6;
    end, 
    MergeLists = function(v11, v12) --[[ Line: 37 ]] --[[ Name: MergeLists ]]
        local v13 = {};
        for _, v15 in pairs(v11) do
            table.insert(v13, v15);
        end;
        for _, v17 in pairs(v12) do
            table.insert(v13, v17);
        end;
        return v13;
    end, 
    SwapKeyValue = function(v18) --[[ Line: 51 ]] --[[ Name: SwapKeyValue ]]
        local v19 = {};
        for v20, v21 in pairs(v18) do
            v19[v21] = v20;
        end;
        return v19;
    end, 
    ToList = function(v22) --[[ Line: 62 ]] --[[ Name: ToList ]]
        local v23 = {};
        for _, v25 in pairs(v22) do
            table.insert(v23, v25);
        end;
        return v23;
    end, 
    Count = function(v26) --[[ Line: 74 ]] --[[ Name: Count ]]
        local v27 = 0;
        for _, _ in pairs(v26) do
            v27 = v27 + 1;
        end;
        return v27;
    end, 
    Copy = function(v30) --[[ Line: 85 ]] --[[ Name: Copy ]]
        local v31 = {};
        for v32, v33 in pairs(v30) do
            v31[v32] = v33;
        end;
        return v31;
    end
};
local function v35(v36) --[[ Line: 97 ]] --[[ Name: DeepCopy ]]
    -- upvalues: v35 (copy)
    if type(v36) == "table" then
        local v37 = {};
        for v38, v39 in pairs(v36) do
            v37[v35(v38)] = v35(v39);
        end;
        return (setmetatable(v37, v35((getmetatable(v36)))));
    else
        return v36;
    end;
end;
v34.DeepCopy = v35;
local function v40(v41, v42) --[[ Line: 115 ]] --[[ Name: DeepOverwrite ]]
    -- upvalues: v40 (copy)
    for v43, v44 in pairs(v42) do
        if type(v41[v43]) == "table" and type(v44) == "table" then
            v41[v43] = v40(v41[v43], v44);
        else
            v41[v43] = v44;
        end;
    end;
    return v41;
end;
v34.DeepOverwrite = v40;
v34.GetIndex = function(v45, v46) --[[ Line: 132 ]] --[[ Name: GetIndex ]]
    for v47, v48 in pairs(v45) do
        if v46 == v48 then
            return v47;
        end;
    end;
    return nil;
end;
local function v49(v50, v51, v52) --[[ Line: 147 ]] --[[ Name: Stringify ]]
    -- upvalues: v49 (copy)
    v52 = v52 or tostring(v50);
    v51 = v51 or 0;
    for v53, v54 in pairs(v50) do
        local v55 = "\n" .. string.rep("  ", v51) .. tostring(v53) .. ": ";
        if type(v54) == "table" then
            v52 = v52 .. v55;
            v52 = v49(v54, v53 + 1, v52);
        else
            v52 = v52 .. v55 .. tostring(v54);
        end;
    end;
    return v52;
end;
v34.Stringify = v49;
v34.Contains = function(v56, v57) --[[ Line: 167 ]] --[[ Name: Contains ]]
    for _, v59 in pairs(v56) do
        if v59 == v57 then
            return true;
        end;
    end;
    return false;
end;
v34.Overwrite = function(v60, v61) --[[ Line: 181 ]] --[[ Name: Overwrite ]]
    for v62, v63 in pairs(v61) do
        v60[v62] = v63;
    end;
    return v60;
end;
v34.ReadOnly = function(v64) --[[ Line: 193 ]] --[[ Name: ReadOnly ]]
    return (setmetatable(v64, {
        __index = function(_, v66) --[[ Line: 195 ]] --[[ Name: __index ]]
            error(("Bad index %q"):format((tostring(v66))), 2);
        end, 
        __newindex = function(_, v68, _) --[[ Line: 198 ]] --[[ Name: __newindex ]]
            error(("Bad index %q"):format((tostring(v68))), 2);
        end
    }));
end;
v34.DeepReadOnly = function(v70) --[[ Line: 207 ]] --[[ Name: DeepReadOnly ]]
    -- upvalues: v34 (copy)
    for _, v72 in pairs(v70) do
        if type(v72) == "table" then
            v34.DeepReadOnly(v72);
        end;
    end;
    return v34.ReadOnly(v70);
end;
return v34;