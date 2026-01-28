local v0 = {};
local v1 = nil;
local l_setmetatable_0 = setmetatable;
local l_tostring_0 = tostring;
local l_tonumber_0 = tonumber;
local l_concat_0 = table.concat;
local l_gsub_0 = string.gsub;
local l_sub_0 = string.sub;
local l_match_0 = string.match;
local l_typeof_0 = typeof;
local l_new_0 = Color3.new;
local l_new_1 = Vector3.new;
local l_new_2 = CFrame.new;
local l_new_3 = Ray.new;
local l_new_4 = BrickColor.new;
local v15 = {};
local v16 = {};
local v17 = {
    {
        "\b", 
        "\\b"
    }, 
    {
        "\t", 
        "\\t"
    }, 
    {
        "\n", 
        "\\n"
    }, 
    {
        "\f", 
        "\\f"
    }, 
    {
        "\r", 
        "\\r"
    }, 
    {
        "\"", 
        "\\\""
    }, 
    {
        "\\", 
        "\\\\"
    }
};
for v18 = 1, #v17 do
    local v19 = v17[v18];
    v15[v19[1]] = v19[2];
    v16[v19[2]] = v19[1];
end;
v17 = nil;
local v23 = {
    __index = function(v20, v21) --[[ Line: 40 ]] --[[ Name: __index ]]
        -- upvalues: l_match_0 (copy)
        local v22 = l_match_0(v20[1], v21);
        v20[2] = v22;
        return v22;
    end
};
local function _(v24, v25) --[[ Line: 49 ]] --[[ Name: SafeString ]]
    -- upvalues: l_gsub_0 (copy), v15 (copy), v16 (copy)
    if v25 then
        return (l_gsub_0(v24, "[\b\t\n\f\r\\\"]", v15));
    else
        return (l_gsub_0(v24, "\\.", v16));
    end;
end;
v1 = function(v27) --[[ Line: 57 ]] --[[ Name: Extract ]]
    -- upvalues: v23 (copy), l_setmetatable_0 (copy), l_gsub_0 (copy), v16 (copy), l_new_4 (copy), l_match_0 (copy), l_new_3 (copy), l_new_1 (copy), l_new_2 (copy), l_new_0 (copy), l_tonumber_0 (copy)
    local v28 = l_setmetatable_0({
        v27
    }, v23);
    if v28["^%[.-%]$"] then
        return Decode(v28[2]);
    elseif v28["^\"(.-)\"$"] then
        local v29 = v28[2];
        return (l_gsub_0(v29, "\\.", v16));
    elseif v28["^true$"] then
        return true;
    elseif v28["^false$"] then
        return false;
    elseif v28["^B%[(%d+)%]$"] then
        return l_new_4(v28[2]);
    elseif v28["^R%[(.+)%]$"] then
        local v30, v31, v32, v33, v34, v35 = l_match_0(v28[2], "(.+),(.+),(.+),(.+),(.+),(.+)");
        return l_new_3(l_new_1(v30, v31, v32), (l_new_1(v33, v34, v35)));
    elseif v28["^CF%[(.+)%]$"] then
        return l_new_2(l_match_0(v28[2], "(.+),(.+),(.+),(.+),(.+),(.+),(.+),(.+),(.+),(.+),(.+),(.+)"));
    elseif v28["^V3%[(.+)%]$"] then
        return (l_new_1(l_match_0(v28[2], "(.+),(.+),(.+)")));
    elseif v28["^C3%[(.+)%]$"] then
        return l_new_0(l_match_0(v28[2], "(.+),(.+),(.+)"));
    else
        return (l_tonumber_0(v27));
    end;
end;
Round = function(v36, v37) --[[ Line: 85 ]] --[[ Name: Round ]]
    local v38 = v37 and 10 ^ v37 or 1;
    return (v36 * v38 + 0.5 - (v36 * v38 + 0.5) % 1) / v38;
end;
v0.Encode = function(_, v40, v41) --[[ Line: 90 ]] --[[ Name: Encode ]]
    -- upvalues: l_typeof_0 (copy), l_concat_0 (copy), l_gsub_0 (copy), v15 (copy), l_tostring_0 (copy), v0 (copy)
    local v42 = {};
    local v43 = v41 or {};
    for v44, v45 in next, v40 do
        local v46 = "";
        local v47 = "null";
        local v48 = l_typeof_0(v45);
        if l_typeof_0(v44) == "string" then
            v46 = l_concat_0({
                "\"", 
                l_gsub_0(v44, "[\b\t\n\f\r\\\"]", v15), 
                "\":"
            });
        end;
        if v48 == "number" or v48 == "boolean" then
            v47 = l_tostring_0(v45);
        elseif v48 == "string" then
            v47 = l_concat_0({
                "\"", 
                l_gsub_0(v45, "[\b\t\n\f\r\\\"]", v15), 
                "\""
            });
        elseif v48 == "table" and not v43[v45] then
            v43[v45] = true;
            v47 = v0:Encode(v45, v43);
        elseif v48 == "BrickColor" then
            v47 = l_concat_0({
                "B[", 
                v45.Number, 
                "]"
            });
        elseif v48 == "Ray" then
            local l_Origin_0 = v45.Origin;
            local l_Direction_0 = v45.Direction;
            v47 = l_concat_0({
                "R[", 
                l_concat_0({
                    l_Origin_0.X, 
                    l_Origin_0.Y, 
                    l_Origin_0.Z, 
                    l_Direction_0.X, 
                    l_Direction_0.Y, 
                    l_Direction_0.Z
                }, ","), 
                "]"
            });
        elseif v48 == "CFrame" then
            v47 = l_concat_0({
                "CF[", 
                l_concat_0({
                    v45:components()
                }, ","), 
                "]"
            });
        elseif v48 == "Vector3" then
            v47 = l_concat_0({
                "V3[", 
                l_concat_0({
                    v45.X, 
                    v45.Y, 
                    v45.Z
                }, ","), 
                "]"
            });
        elseif v48 == "Color3" then
            v47 = l_concat_0({
                "C3[", 
                l_concat_0({
                    Round(v45.r, 3), 
                    Round(v45.g, 3), 
                    Round(v45.b, 3)
                }, ","), 
                "]"
            });
        end;
        v42[#v42 + 1] = v46 .. v47;
    end;
    return l_concat_0({
        "[", 
        l_concat_0(v42, ";"), 
        "]"
    });
end;
v0.Decode = function(_, v52) --[[ Line: 130 ]] --[[ Name: Decode ]]
    -- upvalues: l_sub_0 (copy), l_concat_0 (copy), l_match_0 (copy), l_gsub_0 (copy), v16 (copy), v1 (ref)
    local v53 = {};
    local v54 = 0;
    local v55 = #v52;
    local v56 = nil;
    local v57 = nil;
    local v58 = nil;
    for v59 = 1, v55 do
        local v60 = l_sub_0(v52, v59, v59);
        if v58 then
            v58[#v58 + 1] = v60;
        elseif not v58 and v59 ~= 1 then
            v58 = {
                v60
            };
        end;
        if not v56 then
            if v60 == "\\" then
                v56 = true;
            elseif v60 == "\"" then
                v57 = not v57;
            elseif not v57 and v60 == ";" and v54 == 1 or v59 == v55 then
                local v61 = l_concat_0(v58);
                if l_match_0(l_gsub_0(v61, "\\\"", ""), "^\".-\":.+$") then
                    local v62 = false;
                    for v63 = 2, #v58 do
                        local v64 = v58[v63];
                        if not v62 then
                            if v64 == "\"" then
                                v62 = v63 - 1;
                                break;
                            elseif v64 ~= "\\" then
                                v62 = false;
                            else
                                v62 = true;
                            end;
                        else
                            v62 = false;
                        end;
                    end;
                    local v65 = l_sub_0(v61, 2, v62);
                    v53[l_gsub_0(v65, "\\.", v16)] = v1((l_sub_0(v61, v62 + 3, -2)));
                else
                    v53[#v53 + 1] = v1((l_sub_0(v61, 1, -2)));
                end;
                v58 = nil;
            elseif not v57 then
                if v60 == "[" then
                    v54 = v54 + 1;
                elseif v60 == "]" then
                    v54 = v54 - 1;
                end;
            end;
        else
            v56 = false;
        end;
    end;
    return v53;
end;
return v0;