local function _(v0) --[[ Line: 1 ]] --[[ Name: round ]]
    return (math.floor(v0 + 0.5));
end;
return (setmetatable({
    fromHex = function(v2) --[[ Line: 6 ]] --[[ Name: fromHex ]]
        v2 = v2:gsub("#", "");
        return Color3.fromRGB(tonumber("0x" .. v2:sub(1, 2)), tonumber("0x" .. v2:sub(3, 4)), (tonumber("0x" .. v2:sub(5, 6))));
    end, 
    toHex = function(v3) --[[ Line: 15 ]] --[[ Name: toHex ]]
        local v4 = {};
        for v5 in (math.floor(v3.r * 255 + 0.5) .. "," .. math.floor(v3.g * 255 + 0.5) .. "," .. math.floor(v3.b * 255 + 0.5)):gmatch("%d+") do
            table.insert(v4, ("%02X"):format((tonumber(v5))));
        end;
        return table.concat(v4);
    end
}, {
    __index = Color3
}));