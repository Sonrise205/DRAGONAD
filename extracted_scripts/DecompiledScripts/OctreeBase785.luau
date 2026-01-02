local v0 = require(script.OctreeNode);
local v1 = require(script.OctreeRegionUtils);
local v2 = {
    ClassName = "Octree"
};
v2.__index = v2;
v2.Node = script.OctreeNode;
v2.RegionUtils = script.OctreeRegionUtils;
v2.new = function(v3, v4) --[[ Line: 52 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy)
    local v5 = setmetatable({}, v2);
    v5._maxRegionSize = if v4 then {
        v4, 
        v4, 
        v4
    } else {
        512, 
        512, 
        512
    };
    v5._maxDepth = v3 or 4;
    v5._regionHashMap = {};
    return v5;
end;
v2.GetAllNodes = function(v6) --[[ Line: 76 ]] --[[ Name: GetAllNodes ]]
    local v7 = {};
    for _, v9 in pairs(v6._regionHashMap) do
        for _, v11 in pairs(v9) do
            for v12, _ in pairs(v11.nodes) do
                v7[#v7 + 1] = v12;
            end;
        end;
    end;
    return v7;
end;
v2.CreateNode = function(v14, v15, v16) --[[ Line: 105 ]] --[[ Name: CreateNode ]]
    -- upvalues: v0 (copy)
    assert(typeof(v15) == "Vector3", "Bad position value");
    assert(v16, "Bad object value");
    local v17 = v0.new(v14, v16);
    v17:SetPosition(v15);
    return v17;
end;
v2.RadiusSearch = function(v18, v19, v20) --[[ Line: 131 ]] --[[ Name: RadiusSearch ]]
    assert(typeof(v19) == "Vector3", "Bad position");
    assert(type(v20) == "number", "Bad radius");
    return v18:_radiusSearch(v19.x, v19.y, v19.z, v20);
end;
v2.KNearestNeighborsSearch = function(v21, v22, v23, v24) --[[ Line: 149 ]] --[[ Name: KNearestNeighborsSearch ]]
    assert(typeof(v22) == "Vector3", "Bad position");
    assert(type(v24) == "number", "Bad radius");
    local v25, v26 = v21:_radiusSearch(v22.x, v22.y, v22.z, v24);
    local v27 = {};
    for v28, v29 in pairs(v26) do
        table.insert(v27, {
            dist2 = v29, 
            index = v28
        });
    end;
    table.sort(v27, function(v30, v31) --[[ Line: 164 ]]
        return v30.dist2 < v31.dist2;
    end);
    local v32 = {};
    local v33 = {};
    for v34 = 1, math.min(#v27, v23) do
        local v35 = v27[v34];
        v33[#v33 + 1] = v35.dist2;
        v32[#v32 + 1] = v25[v35.index];
    end;
    return v32, v33;
end;
v2.GetOrCreateLowestSubRegion = function(v36, v37, v38, v39) --[[ Line: 187 ]] --[[ Name: GetOrCreateLowestSubRegion ]]
    -- upvalues: v1 (copy)
    local v40 = v36:_getOrCreateRegion(v37, v38, v39);
    return v1.getOrCreateSubRegionAtDepth(v40, v37, v38, v39, v36._maxDepth);
end;
v2._radiusSearch = function(v41, v42, v43, v44, v45) --[[ Line: 192 ]] --[[ Name: _radiusSearch ]]
    -- upvalues: v1 (copy)
    local v46 = {};
    local v47 = {};
    local v48 = v41._maxRegionSize[1];
    local v49 = v1.getSearchRadiusSquared(v45, v48, 1.0E-9);
    for _, v51 in pairs(v41._regionHashMap) do
        for _, v53 in pairs(v51) do
            local l_position_0 = v53.position;
            local v55 = l_position_0[1];
            local v56 = l_position_0[2];
            local v57 = l_position_0[3];
            local v58 = v42 - v55;
            local v59 = v43 - v56;
            local v60 = v44 - v57;
            if v58 * v58 + v59 * v59 + v60 * v60 <= v49 then
                v1.getNeighborsWithinRadius(v53, v45, v42, v43, v44, v46, v47, v41._maxDepth);
            end;
        end;
    end;
    return v46, v47;
end;
v2._getRegion = function(v61, v62, v63, v64) --[[ Line: 224 ]] --[[ Name: _getRegion ]]
    -- upvalues: v1 (copy)
    return v1.findRegion(v61._regionHashMap, v61._maxRegionSize, v62, v63, v64);
end;
v2._getOrCreateRegion = function(v65, v66, v67, v68) --[[ Line: 228 ]] --[[ Name: _getOrCreateRegion ]]
    -- upvalues: v1 (copy)
    return v1.getOrCreateRegion(v65._regionHashMap, v65._maxRegionSize, v66, v67, v68);
end;
return v2;