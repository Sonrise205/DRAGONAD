local v0 = {
    ClassName = "Sprite"
};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 8 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    assert(v1.Texture);
    assert(v1.Size);
    assert(v1.Position);
    assert(v1.Name);
    return (setmetatable(v1, v0));
end;
v0.Style = function(v2, v3) --[[ Line: 19 ]] --[[ Name: Style ]]
    v3.Size = UDim2.new(0, v2.Size.X, 0, v2.Size.Y);
    v3.ImageRectOffset = v2.Position;
    v3.ImageRectSize = v2.Size;
    return v3;
end;
v0.Get = function(v4, v5) --[[ Line: 27 ]] --[[ Name: Get ]]
    local v6 = Instance.new(v5);
    v6.Name = v4.Name;
    v6.BackgroundTransparency = 1;
    v6.BorderSizePixel = 1;
    v6.Image = v4.Texture;
    v4:Style(v6);
    return v6;
end;
return v0;