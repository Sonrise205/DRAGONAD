local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"))("Sprite");
local v1 = {
    ClassName = "Spritesheet"
};
v1.__index = v1;
v1.new = function(v2) --[[ Line: 12 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v3 = setmetatable({}, v1);
    v3._texture = v2 or error("no texture");
    v3._sprites = {};
    return v3;
end;
v1.AddSprite = function(v4, v5, v6, v7) --[[ Line: 21 ]] --[[ Name: AddSprite ]]
    -- upvalues: v0 (copy)
    assert(not v4._sprites[v5]);
    local v8 = v0.new({
        Texture = v4._texture, 
        Position = v6, 
        Size = v7, 
        Name = tostring(v5)
    });
    v4._sprites[v5] = v8;
end;
v1.GetSprite = function(v9, v10) --[[ Line: 34 ]] --[[ Name: GetSprite ]]
    if not v10 then
        warn("[Spritesheet.GetSprite] - Image name cannot be nil");
        return nil;
    else
        local v11 = v9._sprites[v10];
        if v11 then
            return v11;
        else
            if typeof(v10) == "EnumItem" then
                v11 = v9._sprites[v10.Name];
            end;
            return v11;
        end;
    end;
end;
v1.HasSprite = function(v12, v13) --[[ Line: 52 ]] --[[ Name: HasSprite ]]
    return v12:GetSprite(v13) ~= nil;
end;
return v1;