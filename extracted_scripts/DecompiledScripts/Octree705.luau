local v0 = require(script.OctreeBase);
local v1 = Random.new(os.clock() * os.time());
local v2 = {};
local v3 = {
    Depth = 4, 
    Size = 512
};
local v4 = {};
v4.__index = v4;
v4.GetAllNodes = function(v5) --[[ Line: 21 ]] --[[ Name: GetAllNodes ]]
    return v5.Tree:GetAllNodes();
end;
v4.RadiusSearch = function(v6, v7, v8) --[[ Line: 25 ]] --[[ Name: RadiusSearch ]]
    return v6.Tree:RadiusSearch(v7, v8);
end;
v4.AddStatic = function(v9, v10, v11) --[[ Line: 32 ]] --[[ Name: AddStatic ]]
    table.insert(v9._trash, v9.Tree:CreateNode(v11 or Vector3.new(0, 0, 0, 0), v10));
end;
v4.Add = function(v12, v13, v14) --[[ Line: 36 ]] --[[ Name: Add ]]
    v12.Entries[v13] = v12.Tree:CreateNode(v14 or Vector3.new(0, 0, 0, 0), v13);
end;
v4.Track = function(_, v16, _) --[[ Line: 40 ]] --[[ Name: Track ]]
    assert(typeof(v16) == "Instance", "Object must be an instance");
end;
v4.Remove = function(v18, v19) --[[ Line: 44 ]] --[[ Name: Remove ]]
    if v18.Entries[v19] then
        v18.Entries[v19]:Destroy();
    end;
    v18.Entries[v19] = nil;
end;
v4.UpdateFor = function(v20, v21, v22) --[[ Line: 51 ]] --[[ Name: UpdateFor ]]
    v20:Remove(v21);
    v20:Add(v21, v22);
end;
v4.Destroy = function(v23) --[[ Line: 57 ]] --[[ Name: Destroy ]]
    v23.Update = false;
    for _, v25 in v23._trash do
        v25:Destroy();
    end;
    for _, v27 in v23.Entries do
        v27:Destroy();
    end;
    v23.Tree = nil;
end;
v4._init = function(v28) --[[ Line: 71 ]] --[[ Name: _init ]]
    v28.Update = true;
end;
v2.new = function(v29, v30, v31) --[[ Line: 86 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v0 (copy), v3 (copy), v4 (copy)
    local v32 = setmetatable({
        Name = v29 or "Unnamed DOS Grid ~~" .. v1:NextInteger(1000, 9999), 
        Tree = v0.new(v30 or v3.Depth, v31 or v3.Size), 
        Update = false, 
        Entries = {}, 
        Tracked = {}, 
        _trash = {}
    }, v4);
    v32:_init();
    return v32;
end;
return v2;