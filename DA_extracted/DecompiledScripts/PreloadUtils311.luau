local l_ContentProvider_0 = game:GetService("ContentProvider");
local v1 = {};
local function _(v2) --[[ Line: 6 ]] --[[ Name: createPreloadImage ]]
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Image = v2;
    return l_ImageLabel_0;
end;
v1.PreloadImageIdAsync = function(v5) --[[ Line: 13 ]] --[[ Name: PreloadImageIdAsync ]]
    -- upvalues: l_ContentProvider_0 (copy)
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Image = v5;
    local l_l_ImageLabel_1_0 = l_ImageLabel_1;
    pcall(function() --[[ Line: 17 ]]
        -- upvalues: l_ContentProvider_0 (ref), l_l_ImageLabel_1_0 (copy)
        l_ContentProvider_0:PreloadAsync({
            l_l_ImageLabel_1_0
        });
    end);
    l_l_ImageLabel_1_0:Destroy();
end;
v1.PreloadImageIdsAsync = function(v8) --[[ Line: 24 ]] --[[ Name: PreloadImageIdsAsync ]]
    -- upvalues: l_ContentProvider_0 (copy)
    local v9 = {};
    for _, v11 in v8 do
        local l_ImageLabel_2 = Instance.new("ImageLabel");
        l_ImageLabel_2.Image = v11;
        table.insert(v9, l_ImageLabel_2);
    end;
    pcall(function() --[[ Line: 30 ]]
        -- upvalues: l_ContentProvider_0 (ref), v9 (copy)
        l_ContentProvider_0:PreloadAsync(v9);
    end);
    for _, v14 in v9 do
        v14:Destroy();
    end;
end;
return v1;