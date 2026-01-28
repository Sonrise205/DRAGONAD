local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("Table");
local v4 = l_Sonar_0("Color3");
local v5 = l_Sonar_0(v2.Get("Colors"));
local _ = l_Sonar_0("Constants");
local v7 = #v5;
local v8 = v4.fromRGB(0, 0, 0);
local v9 = {
    "Primary", 
    "Secondary", 
    "Tertiary"
};
local v10 = {};
local v11 = {};
local v12 = {};
local v13 = {};
local v14 = {};
v0.GetColorFromHex = function(v15) --[[ Line: 34 ]] --[[ Name: GetColorFromHex ]]
    -- upvalues: v4 (copy)
    return v4.fromHex(v15);
end;
v0.GetHexColorFromRGB = function(v16) --[[ Line: 39 ]] --[[ Name: GetHexColorFromRGB ]]
    -- upvalues: v4 (copy)
    return v4.toHex(v16);
end;
v0.GetColorDataFromRGB = function(v17) --[[ Line: 45 ]] --[[ Name: GetColorDataFromRGB ]]
    -- upvalues: v13 (copy), v0 (copy)
    return v13[v0.GetHexColorFromRGB(v17)];
end;
v0.GetIndexOfColor = function(v18) --[[ Line: 52 ]] --[[ Name: GetIndexOfColor ]]
    -- upvalues: v0 (copy)
    local v19 = v0.GetColorDataFromRGB(v18);
    return v19 and v19.Index;
end;
v0.GetColorFromIndex = function(v20) --[[ Line: 59 ]] --[[ Name: GetColorFromIndex ]]
    -- upvalues: v13 (copy), v14 (copy)
    return v13[v14[v20]];
end;
v0.GetColorName = function(v21) --[[ Line: 65 ]] --[[ Name: GetColorName ]]
    -- upvalues: v0 (copy)
    if v0.IsLegendaryColorSequence(v21) then
        return "Legendary";
    else
        local function _(v22, v23, v24) --[[ Line: 70 ]] --[[ Name: areColorsEqual ]]
            local v25 = v24 or 0.001;
            if v25 < math.abs(v22.R - v23.R) then
                return false;
            elseif v25 < math.abs(v22.G - v23.G) then
                return false;
            elseif v25 < math.abs(v22.B - v23.B) then
                return false;
            else
                return true;
            end;
        end;
        local v27 = v0.GetColorDataFromRGB(v21);
        if v27 then
            return v27.Name;
        else
            return "Error: " .. v0.GetHexColorFromRGB(v21);
        end;
    end;
end;
v0.IsLegendaryColorSequence = function(v28) --[[ Line: 98 ]] --[[ Name: IsLegendaryColorSequence ]]
    -- upvalues: v8 (copy)
    return v28 == v8;
end;
v0.GetRandomColor = function(v29) --[[ Line: 105 ]] --[[ Name: GetRandomColor ]]
    -- upvalues: v12 (copy)
    local v30 = nil;
    repeat
        v30 = v12[math.random(1, #v12)];
        if v30 == v29 then
            v30 = nil;
            task.wait();
        end;
    until v30;
    return v30;
end;
v0.GetRandomColorIndex = function() --[[ Line: 118 ]] --[[ Name: GetRandomColorIndex ]]
    -- upvalues: v7 (copy)
    return math.random(1, v7);
end;
v0.GetColorNewToColorRGB = function(v31) --[[ Line: 123 ]] --[[ Name: GetColorNewToColorRGB ]]
    -- upvalues: v4 (copy)
    return v4.fromRGB(math.clamp(math.ceil(v31.R * 255), 0, 255), math.clamp(math.ceil(v31.G * 255), 0, 255), (math.clamp(math.ceil(v31.B * 255), 0, 255)));
end;
v0.DarkenColor = function(v32) --[[ Line: 132 ]] --[[ Name: DarkenColor ]]
    -- upvalues: v4 (copy)
    return (v4.new(v32.R * 0.8, v32.G * 0.8, v32.B * 0.8));
end;
v0.CreateColorSequence = function(v33) --[[ Line: 138 ]] --[[ Name: CreateColorSequence ]]
    -- upvalues: v4 (copy)
    local v34 = {};
    for v35, _ in ipairs(v33) do
        local v37 = v35 == 1 and 0 or (v35 - 1) / (#v33 - 1);
        table.insert(v34, ColorSequenceKeypoint.new(v37, v33[v35]));
    end;
    if #v34 == 1 then
        table.insert(v34, ColorSequenceKeypoint.new(1, v33[1]));
    end;
    if #v34 < 2 then
        return ColorSequence.new(v4.new(1, 1, 1));
    else
        return ColorSequence.new(v34);
    end;
end;
for v38, v39 in ipairs(v5) do
    v39.Index = v38;
    if v14[v38] then
        warn("Duplicate Color Index for", v39.Name);
    end;
    if v11[v39.Name] then
        warn("Duplicate Color Name for", v39.Name);
    end;
    local v40 = v0.GetColorFromHex(v39.Color);
    if v13[v39.Color] then
        warn("Duplicate Color already found for", v39.Name);
    end;
    v10[v40] = v39;
    v11[v39.Name] = v39;
    v13[v39.Color] = v39;
    v12[v38] = v40;
    v14[v38] = v39.Color;
end;
v0.TotalColors = v7;
v0.ColorValues = v9;
v0.RGBColorsByIndex = v12;
v0.HexColorsByIndex = v14;
v0.HexColors = v13;
v0.LegendaryRGBColor = v8;
return v0;