local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("StorageUtils");
local v4 = l_Sonar_0(v3.Get("Guidebook"));
local v5 = l_Sonar_0(v3.Get("DragonStats"));
local v6 = l_Sonar_0(v3.Get("Ailments"));
local v7 = l_Sonar_0(v3.Get("Genetics"));
local v8 = l_Sonar_0(v3.Get("Elements"));
local function v17(v9, v10, v11) --[[ Line: 21 ]] --[[ Name: addToIndex ]]
    -- upvalues: v4 (copy)
    v11 = v11 or {};
    if not v4.Index[v9] then
        warn("No index category found for " .. v9);
        v9 = "Miscellaneous";
    end;
    local v12 = v4.Index[v9];
    for v13, v14 in v10 do
        for _, v16 in v4.Index do
            if v16.Entries[v13] then

            end;
        end;
        v12.Entries[v13] = {
            Name = v14.Name or v13, 
            Title = v14.Title, 
            DisplayName = not v11.DisplayNameAsForcedDisplayName and v14.DisplayName or v11.NameAsDisplayName and v14.Name, 
            ForcedDisplayName = v11.DisplayNameAsForcedDisplayName and v14.DisplayName or v14.ForcedDisplayName or v11.NameAsForcedDisplayName and v14.Name, 
            Image = v11.Image and v11.Image(v14) or v14.Image or v14.Icon, 
            Description = v14.GuidebookDescription or v14.Description
        };
    end;
end;
v0.GetGuidebook = function() --[[ Line: 50 ]] --[[ Name: GetGuidebook ]]
    -- upvalues: v4 (copy)
    return v4;
end;
v0.Init = function(_) --[[ Line: 54 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy), v17 (copy), v5 (copy), v7 (copy), v8 (copy), v6 (copy)
    for _, v20 in v4.Index do
        v20.Entries = v20.Entries or {};
    end;
    v17("IndexDragonStats", v5, {
        DisplayNameAsForcedDisplayName = true
    });
    v17("StatTraits", v7.StatTraits, {
        NameAsForcedDisplayName = true
    });
    v17("CosmeticTraits", v7.CosmeticTraits, {
        NameAsForcedDisplayName = true
    });
    v17("IndexElements", v8, {
        Image = function(v21) --[[ Line: 69 ]] --[[ Name: Image ]]
            return v21.Eyes.Textures.Empty;
        end
    });
    v17("IndexAilments", v6);
end;
v0:Init();
return v0;