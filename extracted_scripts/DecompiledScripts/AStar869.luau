local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("SetUtils");
local _ = function(v2, v3) --[[ Line: 9 ]] --[[ Name: lowestFScore ]]
    local v4 = 1e999;
    local v5 = nil;
    for v6, _ in next, v2 do
        if v6 ~= "n" then
            local v8 = v3[v6];
            if v8 < v4 then
                v4 = v8;
                v5 = v6;
            end;
        end;
    end;
    return v5;
end;
local function _(v10, v11, v12) --[[ Line: 22 ]] --[[ Name: unwindPath ]]
    while true do
        local v13 = v11[v12];
        if v13 then
            table.insert(v10, 1, v13);
            v12 = v13;
        else
            break;
        end;
    end;
    return v10;
end;
local v15 = {};
v15.__index = v15;
v15.new = function(v16) --[[ Line: 41 ]] --[[ Name: new ]]
    -- upvalues: v15 (copy)
    local v17 = setmetatable({}, v15);
    v17.Cache = {};
    v17._collision = v16 or function() --[[ Line: 45 ]]

    end;
    return v17;
end;
v15.GetNeighbors = function(v18, v19) --[[ Line: 54 ]] --[[ Name: GetNeighbors ]]
    local v20 = {};
    for _, v22 in next, v19.Neighbors do
        if not v18._collision[v22.Type] then
            table.insert(v20, v22);
        end;
    end;
    return v20;
end;
v15._Path = function(v23, v24, v25) --[[ Line: 64 ]] --[[ Name: _Path ]]
    -- upvalues: v1 (copy)
    local v26 = v1.new();
    local v27 = v1.new();
    local v28 = {};
    v27:Add(v24);
    local v29 = {};
    local v30 = {};
    v29[v24] = 0;
    v30[v24] = v24.Point:Dot(v25.Point);
    while true do
        if v27.n > 0 then
            local v31 = 1e999;
            local v32 = nil;
            for v33, _ in next, v27 do
                if v33 ~= "n" then
                    local v35 = v30[v33];
                    if v35 < v31 then
                        v31 = v35;
                        v32 = v33;
                    end;
                end;
            end;
            local l_v32_0 = v32;
            if l_v32_0 == v25 then
                v32 = {};
                local l_v25_0 = v25;
                while true do
                    local v38 = v28[l_v25_0];
                    if v38 then
                        table.insert(v32, 1, v38);
                        l_v25_0 = v38;
                    else
                        break;
                    end;
                end;
                v31 = v32;
                table.insert(v31, v25);
                return v31;
            else
                v27:Remove(l_v32_0);
                v26:Add(l_v32_0);
                v31 = v23:GetNeighbors(l_v32_0);
                for _, v40 in next, v31 do
                    if not v26[v40] then
                        local v41 = v40.Point - l_v32_0.Point;
                        local v42 = v29[l_v32_0] + v41:Dot(v41);
                        local v43 = v27[v40];
                        if not v43 or v42 < v29[v40] then
                            v28[v40] = l_v32_0;
                            v29[v40] = v42;
                            v30[v40] = v42 + v40.Point:Dot(v25.Point);
                            if not v43 then
                                v27:Add(v40);
                            end;
                        end;
                    end;
                end;
            end;
        else
            return nil;
        end;
    end;
end;
v15.GetPath = function(v44, v45, v46, v47) --[[ Line: 110 ]] --[[ Name: GetPath ]]
    local l_Cache_0 = v44.Cache;
    if v45 and v46 then
        local v49 = nil;
        if not l_Cache_0[v45] then
            l_Cache_0[v45] = {};
        elseif not v47 and l_Cache_0[v45][v46] then
            v49 = l_Cache_0[v45][v46];
        end;
        if not v49 then
            v49 = v44:_Path(v45, v46);
            l_Cache_0[v45][v46] = v49;
        end;
        return v49;
    else
        warn("Inputs need to be valid tiles on the map");
        return;
    end;
end;
return v15;