local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("Draw");
local v2 = {
    {
        0.25, 
        0.25, 
        -0.25
    }, 
    {
        -0.25, 
        0.25, 
        -0.25
    }, 
    {
        0.25, 
        0.25, 
        0.25
    }, 
    {
        -0.25, 
        0.25, 
        0.25
    }, 
    {
        0.25, 
        -0.25, 
        -0.25
    }, 
    {
        -0.25, 
        -0.25, 
        -0.25
    }, 
    {
        0.25, 
        -0.25, 
        0.25
    }, 
    {
        -0.25, 
        -0.25, 
        0.25
    }
};
local v16 = {
    visualize = function(v3, v4, v5, v6) --[[ Line: 37 ]] --[[ Name: visualize ]]
        -- upvalues: v1 (copy)
        local l_size_0 = v3.size;
        local l_position_0 = v3.position;
        local v9 = l_size_0[1];
        local v10 = l_size_0[2];
        local v11 = l_size_0[3];
        local v12 = l_position_0[1];
        local v13 = l_position_0[2];
        local v14 = l_position_0[3];
        local v15 = v1.box(Vector3.new(v12, v13, v14), Vector3.new(v9, v10, v11), v5, v6);
        v15.Transparency = 0.9;
        v15.BoxHandleAdornment.Transparency = v4 or 0.75;
        v15.Name = "OctreeRegion_" .. tostring(v3.depth);
        return v15;
    end
};
local _ = {};
v16.create = function(v18, v19, v20, v21, v22, v23, v24, v25) --[[ Line: 87 ]] --[[ Name: create ]]
    local v26 = v21 / 2;
    local v27 = v22 / 2;
    local v28 = v23 / 2;
    return {
        subRegions = {}, 
        lowerBounds = {
            v18 - v26, 
            v19 - v27, 
            v20 - v28
        }, 
        upperBounds = {
            v18 + v26, 
            v19 + v27, 
            v20 + v28
        }, 
        position = {
            v18, 
            v19, 
            v20
        }, 
        size = {
            v21, 
            v22, 
            v23
        }, 
        parent = v24, 
        depth = v24 and v24.depth + 1 or 1, 
        parentIndex = v25, 
        nodes = {}, 
        node_count = 0
    };
end;
v16.addNode = function(v29, v30) --[[ Line: 134 ]] --[[ Name: addNode ]]
    assert(v30, "Bad node");
    local l_v29_0 = v29;
    while l_v29_0 do
        if not l_v29_0.nodes[v30] then
            l_v29_0.nodes[v30] = v30;
            l_v29_0.node_count = l_v29_0.node_count + 1;
        end;
        l_v29_0 = l_v29_0.parent;
    end;
end;
v16.moveNode = function(v32, v33, v34) --[[ Line: 153 ]] --[[ Name: moveNode ]]
    assert(v32.depth == v33.depth, "fromLowest.depth ~= toLowest.depth");
    assert(v32 ~= v33, "fromLowest == toLowest");
    local l_v32_0 = v32;
    local l_v33_0 = v33;
    while l_v32_0 ~= l_v33_0 do
        assert(l_v32_0.nodes[v34], "Not in currentFrom");
        assert(l_v32_0.node_count > 0, "No nodes in currentFrom");
        l_v32_0.nodes[v34] = nil;
        l_v32_0.node_count = l_v32_0.node_count - 1;
        if l_v32_0.node_count <= 0 and l_v32_0.parentIndex then
            assert(l_v32_0.parent, "Bad currentFrom.parent");
            assert(l_v32_0.parent.subRegions[l_v32_0.parentIndex] == l_v32_0, "Not in subregion");
            l_v32_0.parent.subRegions[l_v32_0.parentIndex] = nil;
        end;
        assert(not l_v33_0.nodes[v34], "Failed to add");
        l_v33_0.nodes[v34] = v34;
        l_v33_0.node_count = l_v33_0.node_count + 1;
        l_v32_0 = l_v32_0.parent;
        l_v33_0 = l_v33_0.parent;
    end;
end;
v16.removeNode = function(v37, v38) --[[ Line: 193 ]] --[[ Name: removeNode ]]
    assert(v38, "Bad node");
    local l_v37_0 = v37;
    while l_v37_0 do
        assert(l_v37_0.nodes[v38], "Not in current");
        assert(l_v37_0.node_count > 0, "Current has bad node count");
        l_v37_0.nodes[v38] = nil;
        l_v37_0.node_count = l_v37_0.node_count - 1;
        if l_v37_0.node_count <= 0 and l_v37_0.parentIndex then
            assert(l_v37_0.parent, "No parent");
            assert(l_v37_0.parent.subRegions[l_v37_0.parentIndex] == l_v37_0, "Not in subregion");
            l_v37_0.parent.subRegions[l_v37_0.parentIndex] = nil;
        end;
        l_v37_0 = l_v37_0.parent;
    end;
end;
v16.getSearchRadiusSquared = function(v40, v41, v42) --[[ Line: 223 ]] --[[ Name: getSearchRadiusSquared ]]
    local v43 = v40 + 0.8660254037844386 * v41;
    return v43 * v43 + v42;
end;
v16.getNeighborsWithinRadius = function(v44, v45, v46, v47, v48, v49, v50, v51) --[[ Line: 243 ]] --[[ Name: getNeighborsWithinRadius ]]
    -- upvalues: v16 (copy)
    assert(v51, "Bad maxDepth");
    local v52 = v44.size[1] / 2;
    local v53 = v16.getSearchRadiusSquared(v45, v52, 1.0E-6);
    local v54 = v45 * v45;
    for _, v56 in pairs(v44.subRegions) do
        local l_position_1 = v56.position;
        local v58 = l_position_1[1];
        local v59 = l_position_1[2];
        local v60 = l_position_1[3];
        local v61 = v46 - v58;
        local v62 = v47 - v59;
        local v63 = v48 - v60;
        if v61 * v61 + v62 * v62 + v63 * v63 <= v53 then
            if v56.depth == v51 then
                for v64, _ in pairs(v56.nodes) do
                    local l_v64_RawPosition_0, v67, v68 = v64:GetRawPosition();
                    local v69 = v46 - l_v64_RawPosition_0;
                    local v70 = v47 - v67;
                    local v71 = v48 - v68;
                    local v72 = v69 * v69 + v70 * v70 + v71 * v71;
                    if v72 <= v54 then
                        v49[#v49 + 1] = v64:GetObject();
                        v50[#v50 + 1] = v72;
                    end;
                end;
            else
                v16.getNeighborsWithinRadius(v56, v45, v46, v47, v48, v49, v50, v51);
            end;
        end;
    end;
end;
v16.getOrCreateSubRegionAtDepth = function(v73, v74, v75, v76, v77) --[[ Line: 298 ]] --[[ Name: getOrCreateSubRegionAtDepth ]]
    -- upvalues: v16 (copy)
    local l_v73_0 = v73;
    for _ = v73.depth, v77 do
        local v80 = v16.getSubRegionIndex(l_v73_0, v74, v75, v76);
        local v81 = l_v73_0.subRegions[v80];
        if not v81 then
            v81 = v16.createSubRegion(l_v73_0, v80);
            l_v73_0.subRegions[v80] = v81;
        end;
        l_v73_0 = v81;
    end;
    return l_v73_0;
end;
v16.createSubRegion = function(v82, v83) --[[ Line: 322 ]] --[[ Name: createSubRegion ]]
    -- upvalues: v2 (copy), v16 (copy)
    local l_size_1 = v82.size;
    local l_position_2 = v82.position;
    local v86 = v2[v83];
    local v87 = l_position_2[1] + v86[1] * l_size_1[1];
    local v88 = l_position_2[2] + v86[2] * l_size_1[2];
    local v89 = l_position_2[3] + v86[3] * l_size_1[3];
    local v90 = l_size_1[1] / 2;
    local v91 = l_size_1[2] / 2;
    local v92 = l_size_1[3] / 2;
    return v16.create(v87, v88, v89, v90, v91, v92, v82, v83);
end;
v16.inRegionBounds = function(v93, v94, v95, v96) --[[ Line: 344 ]] --[[ Name: inRegionBounds ]]
    local l_lowerBounds_0 = v93.lowerBounds;
    local l_upperBounds_0 = v93.upperBounds;
    local v99 = false;
    if l_lowerBounds_0[1] <= v94 then
        v99 = false;
        if v94 <= l_upperBounds_0[1] then
            v99 = false;
            if l_lowerBounds_0[2] <= v95 then
                v99 = false;
                if v95 <= l_upperBounds_0[2] then
                    v99 = false;
                    if l_lowerBounds_0[3] <= v96 then
                        v99 = v96 <= l_upperBounds_0[3];
                    end;
                end;
            end;
        end;
    end;
    return v99;
end;
v16.getSubRegionIndex = function(v100, v101, v102, v103) --[[ Line: 365 ]] --[[ Name: getSubRegionIndex ]]
    local v104 = v100.position[1] < v101 and 1 or 2;
    if v102 <= v100.position[2] then
        v104 = v104 + 4;
    end;
    if v100.position[3] <= v103 then
        v104 = v104 + 2;
    end;
    return v104;
end;
v16.getTopLevelRegionHash = function(v105, v106, v107) --[[ Line: 385 ]] --[[ Name: getTopLevelRegionHash ]]
    return v105 * 73856093 + v106 * 19351301 + v107 * 83492791;
end;
v16.getTopLevelRegionCellIndex = function(v108, v109, v110, v111) --[[ Line: 400 ]] --[[ Name: getTopLevelRegionCellIndex ]]
    return math.floor(v109 / v108[1] + 0.5), math.floor(v110 / v108[2] + 0.5), (math.floor(v111 / v108[3] + 0.5));
end;
v16.getTopLevelRegionPosition = function(v112, v113, v114, v115) --[[ Line: 416 ]] --[[ Name: getTopLevelRegionPosition ]]
    return v112[1] * v113, v112[2] * v114, v112[3] * v115;
end;
v16.areEqualTopRegions = function(v116, v117, v118, v119) --[[ Line: 429 ]] --[[ Name: areEqualTopRegions ]]
    local l_position_3 = v116.position;
    local v121 = false;
    if l_position_3[1] == v117 then
        v121 = false;
        if l_position_3[2] == v118 then
            v121 = l_position_3[3] == v119;
        end;
    end;
    return v121;
end;
v16.findRegion = function(v122, v123, v124, v125, v126) --[[ Line: 443 ]] --[[ Name: findRegion ]]
    -- upvalues: v16 (copy)
    local v127, v128, v129 = v16.getTopLevelRegionCellIndex(v123, v124, v125, v126);
    local v130 = v122[v16.getTopLevelRegionHash(v127, v128, v129)];
    if not v130 then
        return nil;
    else
        local v131, v132, v133 = v16.getTopLevelRegionPosition(v123, v127, v128, v129);
        for _, v135 in pairs(v130) do
            if v16.areEqualTopRegions(v135, v131, v132, v133) then
                return v135;
            end;
        end;
        return nil;
    end;
end;
v16.getOrCreateRegion = function(v136, v137, v138, v139, v140) --[[ Line: 471 ]] --[[ Name: getOrCreateRegion ]]
    -- upvalues: v16 (copy)
    local v141, v142, v143 = v16.getTopLevelRegionCellIndex(v137, v138, v139, v140);
    local v144 = v16.getTopLevelRegionHash(v141, v142, v143);
    local v145 = v136[v144];
    if not v145 then
        v145 = {};
        v136[v144] = v145;
    end;
    local v146, v147, v148 = v16.getTopLevelRegionPosition(v137, v141, v142, v143);
    for _, v150 in pairs(v145) do
        if v16.areEqualTopRegions(v150, v146, v147, v148) then
            return v150;
        end;
    end;
    local v151 = v16.create(v146, v147, v148, v137[1], v137[2], v137[3]);
    table.insert(v145, v151);
    return v151;
end;
return v16;