local l_Players_0 = game:GetService("Players");
local _ = game:GetService("ReplicatedStorage");
local v2 = {
    Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157), 
    Color3.new(0.00392156862745098, 0.6352941176470588, 1), 
    Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353), 
    BrickColor.new("Bright violet").Color, 
    BrickColor.new("Bright orange").Color, 
    BrickColor.new("Bright yellow").Color, 
    BrickColor.new("Light reddish violet").Color, 
    BrickColor.new("Brick yellow").Color
};
local v3 = {};
local function v9(v4) --[[ Line: 21 ]] --[[ Name: GetClassicNameValue ]]
    local v5 = 0;
    for v6 = 1, #v4 do
        local v7 = string.byte((string.sub(v4, v6, v6)));
        local v8 = #v4 - v6 + 1;
        if #v4 % 2 == 1 then
            v8 = v8 - 1;
        end;
        if v8 % 4 >= 2 then
            v7 = -v7;
        end;
        v5 = v5 + v7;
    end;
    return v5;
end;
local function _(v10) --[[ Line: 42 ]] --[[ Name: ComputeClassicNameColor ]]
    -- upvalues: v2 (copy), v9 (copy)
    return v2[(v9(v10) + 0) % #v2 + 1];
end;
local function v15(v12) --[[ Line: 46 ]] --[[ Name: OnPlayerAdded ]]
    -- upvalues: v3 (copy), v2 (copy), v9 (copy)
    local l_v3_0 = v3;
    local l_Name_0 = v12.Name;
    l_v3_0[v12] = v2[(v9(l_Name_0) + 0) % #v2 + 1];
end;
local function v17(v16) --[[ Line: 50 ]] --[[ Name: OnPlayerRemoving ]]
    -- upvalues: v3 (copy)
    v3[v16] = nil;
end;
l_Players_0.PlayerAdded:Connect(v15);
l_Players_0.PlayerRemoving:Connect(v17);
for _, v19 in l_Players_0:GetPlayers() do
    task.spawn(v15, v19);
end;
return function(v20) --[[ Line: 61 ]] --[[ Name: ClassicNameColors ]]
    -- upvalues: v3 (copy), v2 (copy), v9 (copy)
    if not v3[v20] then
        local l_v3_1 = v3;
        local l_Name_1 = v20.Name;
        l_v3_1[v20] = v2[(v9(l_Name_1) + 0) % #v2 + 1];
    end;
    return v3[v20];
end;