local v0 = {};
local v1 = {
    ExtraData = "e", 
    FromSpeaker = "f", 
    ID = "I", 
    IsFiltered = "if", 
    IsFilterResult = "ifr", 
    Message = "m", 
    MessageLength = "ml", 
    MessageLengthUtf8 = "ml8", 
    MessageType = "mt", 
    OriginalChannel = "o", 
    SpeakerDisplayName = "sn", 
    SpeakerUserId = "su", 
    Time = "t", 
    All = "a", 
    System = "sy", 
    Tags = "ta", 
    TagText = "tt", 
    TagColor = "tc", 
    NameColor = "nc", 
    Developer = "dt", 
    Tester = "ttt", 
    Staff = "stt", 
    ["Content Creator"] = "cct", 
    Artist = "art"
};
local v12 = {
    number = {
        compress = function(v2) --[[ Line: 32 ]] --[[ Name: compress ]]
            if v2 >= 4294967295 then
                return v2;
            elseif v2 < 0 then
                return v2;
            else
                return string.pack("I", v2);
            end;
        end, 
        decompress = function(v3) --[[ Line: 41 ]] --[[ Name: decompress ]]
            if tonumber(v3) then
                return v3;
            else
                return string.unpack("I", v3);
            end;
        end
    }, 
    Color3 = {
        compress = function(v4) --[[ Line: 49 ]] --[[ Name: compress ]]
            local v5 = math.floor(v4.r * 255 + 0.5);
            local v6 = math.floor(v4.g * 255 + 0.5);
            local v7 = math.floor(v4.b * 255 + 0.5);
            return string.pack("I", v5 * 65536 + v6 * 256 + v7);
        end, 
        decompress = function(v8) --[[ Line: 57 ]] --[[ Name: decompress ]]
            v8 = string.unpack("I", v8);
            local v9 = math.floor(v8 / 65536) % 256;
            local v10 = math.floor(v8 / 256) % 256;
            local v11 = v8 % 256;
            return Color3.new(v9 / 255, v10 / 255, v11 / 255);
        end
    }
};
local v13 = {
    NameColor = v12.Color3, 
    SpeakerUserId = v12.number, 
    ID = v12.number, 
    MessageLength = v12.number, 
    MessageLengthUtf8 = v12.number, 
    Time = v12.number, 
    TagColor = v12.Color3
};
local v14 = {};
for v15, v16 in pairs(v1) do
    if v14[v16] then
        warn(v15, "has compression for", v16, "and is not unique");
    end;
    v14[v16] = true;
end;
local v17 = {};
for v18, v19 in pairs(v1) do
    v17[v19] = v18;
end;
v0._decompress = function(_, v21, v22) --[[ Line: 92 ]] --[[ Name: _decompress ]]
    -- upvalues: v17 (copy)
    local _ = typeof(v21);
    if v22 then
        return v22.decompress(v21);
    else
        return v17[v21] or v21;
    end;
end;
v0._compress = function(_, v25) --[[ Line: 100 ]] --[[ Name: _compress ]]
    -- upvalues: v12 (copy), v1 (copy)
    local v26 = typeof(v25);
    if v12[v26] then
        return v12[v26].compress(v25);
    else
        return v1[v25] or v25;
    end;
end;
v0.Compress = function(v27, v28) --[[ Line: 108 ]] --[[ Name: Compress ]]
    -- upvalues: v0 (copy)
    local v29 = {};
    for v30, v31 in pairs(v28) do
        local v32 = v0:_compress(v30);
        local l_v31_0 = v31;
        if typeof(l_v31_0) == "table" then
            l_v31_0 = v27:Compress(l_v31_0);
        elseif v32 ~= "Message" then
            l_v31_0 = v0:_compress(l_v31_0);
        end;
        v29[v32] = l_v31_0;
    end;
    return v29;
end;
v0.Decompress = function(v34, v35) --[[ Line: 124 ]] --[[ Name: Decompress ]]
    -- upvalues: v0 (copy), v13 (copy)
    local v36 = {};
    for v37, v38 in pairs(v35) do
        local v39 = v0:_decompress(v37);
        local l_v38_0 = v38;
        if typeof(l_v38_0) == "table" then
            l_v38_0 = v34:Decompress(l_v38_0);
        elseif v39 ~= "Message" then
            l_v38_0 = v0:_decompress(l_v38_0, v13[v39] or nil);
        end;
        v36[v39] = l_v38_0;
    end;
    return v36;
end;
return v0;