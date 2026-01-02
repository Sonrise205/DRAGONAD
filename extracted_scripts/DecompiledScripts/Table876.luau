local v49 = {
    Append = function(v0, v1) --[[ Line: 10 ]] --[[ Name: Append ]]
        for _, v3 in v1 do
            v0[#v0 + 1] = v3;
        end;
        return v0;
    end, 
    Insert = function(v4, v5) --[[ Line: 18 ]] --[[ Name: Insert ]]
        table.insert(v4, v5);
    end, 
    GetFirst = function(v6) --[[ Line: 22 ]] --[[ Name: GetFirst ]]
        for v7, v8 in v6 do
            return v7, v8;
        end;
        return nil, nil;
    end, 
    Shuffle = function(v9, v10) --[[ Line: 30 ]] --[[ Name: Shuffle ]]
        local v11 = table.clone(v9);
        for v12 = 1, #v9 do
            v9[v12] = table.remove(v11, Random.new(v10):NextInteger(1, #v11));
        end;
        return v9;
    end, 
    Merge = function(...) --[[ Line: 42 ]] --[[ Name: Merge ]]
        local v13 = {};
        for v14 = 1, select("#", ...) do
            local v15 = select(v14, ...);
            if type(v15) == "table" then
                for v16, v17 in v15 do
                    v13[v16] = v17;
                end;
            end;
        end;
        return v13;
    end, 
    MergeOriginal = function(v18, v19) --[[ Line: 60 ]] --[[ Name: MergeOriginal ]]
        for v20, v21 in v19 do
            v18[v20] = v21;
        end;
        return v18;
    end, 
    MergeLists = function(v22, v23) --[[ Line: 72 ]] --[[ Name: MergeLists ]]
        local v24 = {};
        for _, v26 in v22 do
            table.insert(v24, v26);
        end;
        for _, v28 in v23 do
            table.insert(v24, v28);
        end;
        return v24;
    end, 
    SwapKeyValue = function(v29) --[[ Line: 88 ]] --[[ Name: SwapKeyValue ]]
        local v30 = {};
        for v31, v32 in v29 do
            v30[v32] = v31;
        end;
        return v30;
    end, 
    ToList = function(v33) --[[ Line: 100 ]] --[[ Name: ToList ]]
        local v34 = {};
        for _, v36 in v33 do
            table.insert(v34, v36);
        end;
        return v34;
    end, 
    ToListByIndex = function(v37) --[[ Line: 112 ]] --[[ Name: ToListByIndex ]]
        local v38 = {};
        for v39, _ in v37 do
            table.insert(v38, v39);
        end;
        return v38;
    end, 
    ToListByValue = function(v41, v42) --[[ Line: 124 ]] --[[ Name: ToListByValue ]]
        local v43 = {};
        for _, v45 in v41 do
            table.insert(v43, type(v45) == "table" and v45[v42] or v45);
        end;
        return v43;
    end, 
    Count = function(v46) --[[ Line: 137 ]] --[[ Name: Count ]]
        local v47 = 0;
        for _ in v46 do
            v47 = v47 + 1;
        end;
        return v47;
    end, 
    Copy = table.clone
};
local function v50(v51) --[[ Line: 156 ]] --[[ Name: DeepCopy ]]
    -- upvalues: v50 (copy)
    if type(v51) ~= "table" then
        return v51;
    else
        local v52 = {};
        for v53, v54 in v51 do
            v52[v50(v53)] = v50(v54);
        end;
        return (setmetatable(v52, v50((getmetatable(v51)))));
    end;
end;
v49.DeepCopy = v50;
local function v55(v56, v57) --[[ Line: 175 ]] --[[ Name: DeepOverwrite ]]
    -- upvalues: v55 (copy)
    for v58, v59 in v57 do
        if type(v56[v58]) == "table" and type(v59) == "table" then
            v56[v58] = v55(v56[v58], v59);
        else
            v56[v58] = v59;
        end;
    end;
    return v56;
end;
v49.DeepOverwrite = v55;
local function v60(v61, v62) --[[ Line: 188 ]] --[[ Name: EqualsDeep ]]
    -- upvalues: v60 (copy)
    if typeof(v61) ~= "table" or typeof(v62) ~= "table" then
        return v61 == v62;
    else
        for v63, v64 in v61 do
            if not v60(v64, v62[v63]) then
                return false;
            end;
        end;
        for v65, v66 in v62 do
            if not v60(v66, v61[v65]) then
                return false;
            end;
        end;
        return true;
    end;
end;
v49.EqualsDeep = v60;
v49.GetIndex = function(v67, v68) --[[ Line: 214 ]] --[[ Name: GetIndex ]]
    for v69, v70 in v67 do
        if v68 == v70 then
            return v69;
        end;
    end;
    return nil;
end;
local function v71(v72, v73, v74) --[[ Line: 230 ]] --[[ Name: Stringify ]]
    -- upvalues: v71 (copy)
    v74 = v74 or tostring(v72);
    v73 = v73 or 0;
    for v75, v76 in v72 do
        local v77 = "\n" .. string.rep("  ", v73) .. tostring(v75) .. ": ";
        if type(v76) == "table" then
            v74 = v74 .. v77;
            v74 = v71(v76, v75 + 1, v74);
        else
            v74 = v74 .. v77 .. tostring(v76);
        end;
    end;
    return v74;
end;
v49.Stringify = v71;
v49.Contains = function(v78, v79) --[[ Line: 251 ]] --[[ Name: Contains ]]
    for _, v81 in v78 do
        if v81 == v79 then
            return true;
        end;
    end;
    return false;
end;
v49.ContainsRepeats = function(v82) --[[ Line: 261 ]] --[[ Name: ContainsRepeats ]]
    for v83 in v82 do
        for v84, v85 in v82 do
            if v84 ~= v83 and v85 == v82[v83] then
                return true;
            end;
        end;
    end;
    return false;
end;
v49.Reverse = function(v86) --[[ Line: 279 ]] --[[ Name: Reverse ]]
    -- upvalues: v49 (copy)
    v86 = v49.DeepCopy(v86);
    for v87 = 1, math.floor(#v86 / 2) do
        local v88 = #v86 - v87 + 1;
        local v89 = v86[v88];
        local v90 = v86[v87];
        v86[v87] = v89;
        v86[v88] = v90;
    end;
    return v86;
end;
v49.Overwrite = function(v91, v92) --[[ Line: 294 ]] --[[ Name: Overwrite ]]
    for v93, v94 in v92 do
        v91[v93] = v94;
    end;
    return v91;
end;
v49.ReadOnly = function(v95) --[[ Line: 306 ]] --[[ Name: ReadOnly ]]
    return (setmetatable(v95, {
        __index = function(_, v97) --[[ Line: 308 ]] --[[ Name: __index ]]
            error(("Bad index %q"):format((tostring(v97))), 2);
        end, 
        __newindex = function(_, v99) --[[ Line: 311 ]] --[[ Name: __newindex ]]
            error(("Bad index %q"):format((tostring(v99))), 2);
        end
    }));
end;
v49.DeepReadOnly = function(v100) --[[ Line: 320 ]] --[[ Name: DeepReadOnly ]]
    -- upvalues: v49 (copy)
    for _, v102 in v100 do
        if type(v102) == "table" then
            v49.DeepReadOnly(v102);
        end;
    end;
    return v49.ReadOnly(v100);
end;
return v49;