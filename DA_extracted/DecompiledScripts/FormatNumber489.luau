local v0 = {};
local v1 = {
    "K", 
    "M", 
    "B", 
    "T", 
    "QD", 
    "QT", 
    "SXT", 
    "SEPT", 
    "OCT", 
    "NON", 
    "DEC", 
    "UDEC", 
    "DDEC"
};
v0.splice = function(v2) --[[ Line: 22 ]] --[[ Name: splice ]]
    if type(v2) == "number" then
        v2 = tostring(v2);
    end;
    local v3 = -1;
    while v3 ~= 0 do
        local v4, v5 = string.gsub(v2, "^(-?%d+)(%d%d%d)", "%1,%2");
        v2 = v4;
        v3 = v5;
    end;
    return v2;
end;
local v6 = {
    "K", 
    "M", 
    "B", 
    "T", 
    "Q", 
    "Qu", 
    "S", 
    "Se", 
    "O", 
    "N", 
    "D"
};
v0.suffix = function(v7, v8) --[[ Line: 38 ]] --[[ Name: suffix ]]
    -- upvalues: v6 (copy)
    for v9 = #v6, 1, -1 do
        local v10 = math.pow(10, v9 * 3);
        if v10 <= v7 then
            return v8 and ("%." .. v8 .. "f"):format(v7 / v10) .. v6[v9] or ("%.2f"):format(v7 / v10) .. v6[v9];
        end;
    end;
    return (tostring(v7));
end;
local function v19(v11, v12) --[[ Line: 50 ]] --[[ Name: _backend ]]
    -- upvalues: v1 (copy)
    if v12 == nil then
        v12 = 0;
    end;
    local v13 = math.floor((math.log10(v11))) + 1;
    local v14 = math.min(#v1, (math.floor((v13 - 1) / 3)));
    local v15 = v11 / math.pow(10, v14 * 3 - v12);
    local v16 = v1[v14];
    local v17 = v15 / math.pow(10, v12);
    local v18 = v15 % math.pow(10, v12);
    if v12 > 0 and v18 > 0 then
        return string.format("%i.%0." .. tostring(v12) .. "i%s", v17, v18, v16);
    else
        return string.format("%i%s", v17, v16);
    end;
end;
v0.suffix2 = function(v20, v21) --[[ Line: 69 ]] --[[ Name: suffix2 ]]
    -- upvalues: v19 (copy)
    if v20 < 1000 then
        return (tostring(v20));
    else
        return v19(v20, v21 or 2);
    end;
end;
v0.round = function(v22, v23) --[[ Line: 77 ]] --[[ Name: round ]]
    v23 = v23 or 1;
    return math.floor(v22 / v23 + 0.5) * v23;
end;
v0.decimalPlace = function(v24, v25) --[[ Line: 82 ]] --[[ Name: decimalPlace ]]
    v25 = math.pow(10, v25 or 0);
    v24 = v24 * v25;
    return (if v24 >= 0 then math.floor(v24 + 0.5) else math.ceil(v24 - 0.5)) / v25;
end;
v0.SanitiseInput = function(v26) --[[ Line: 95 ]] --[[ Name: SanitiseInput ]]
    -- upvalues: v0 (copy)
    return (math.abs((math.floor(tonumber((v0.PositiveIntegerMask((tostring(v26))))) or 0))));
end;
v0.SanitizeInput = v0.SanitiseInput;
v0.PositiveIntegerMask = function(v27) --[[ Line: 105 ]] --[[ Name: PositiveIntegerMask ]]
    return v27:gsub("%D+", "");
end;
v0.GetOrdinalOfNumber = function(v28) --[[ Line: 109 ]] --[[ Name: GetOrdinalOfNumber ]]
    local v29 = v28 % 10;
    local v30 = v28 % 100;
    if v30 >= 10 and v30 <= 20 then
        return v28 .. "th";
    elseif v29 == 1 then
        return v28 .. "st";
    elseif v29 == 2 then
        return v28 .. "nd";
    elseif v29 == 3 then
        return v28 .. "rd";
    else
        return v28 .. "th";
    end;
end;
return v0;