local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("ChinaPolicyService");
local v4 = l_Sonar_0("FormatNumber");
local v5 = l_Sonar_0("FormatString");
local l_AttachmentNames_0 = l_Sonar_0("Constants").AttachmentNames;
local function v10(v7, v8) --[[ Line: 20 ]] --[[ Name: getDisplayNameFromItem ]]
    -- upvalues: v3 (copy)
    local l_v3_DisplayName_0 = v3:GetDisplayName(v7, v8);
    if l_v3_DisplayName_0 then
        return l_v3_DisplayName_0, true;
    else
        return v8.ForcedDisplayName or v8.DisplayName or v7, not v8.ForcedDisplayName;
    end;
end;
v0.GetDisplayName = function(v11, v12, v13, v14) --[[ Line: 35 ]] --[[ Name: GetDisplayName ]]
    -- upvalues: v0 (copy), v3 (copy), v5 (copy)
    assert(v12, "No item data found for " .. v11);
    if v13 or v12.Category == "Accessories" then
        local v15, v16 = v0.GetAccessoryDisplayName(v11, v12);
        if v14 then
            return v15, v16;
        else
            return (#v16 > 0 and v16 .. " " or "") .. v15;
        end;
    else
        local l_v3_DisplayName_1 = v3:GetDisplayName(v11, v12);
        local v18, v19;
        if l_v3_DisplayName_1 then
            v19 = l_v3_DisplayName_1;
            v18 = true;
        else
            v19 = v12.ForcedDisplayName or v12.DisplayName or v11;
            v18 = not v12.ForcedDisplayName;
        end;
        if v18 then
            v19 = v5.separateWordsInString(v19);
        end;
        return v19;
    end;
end;
v0.GetPluralOfName = function(v20) --[[ Line: 58 ]] --[[ Name: GetPluralOfName ]]
    local v21 = v20:sub(-1);
    local v22 = v20:sub(-2);
    if table.find({
        "x", 
        "z"
    }, v21) or table.find({
        "ch", 
        "sh", 
        "ss"
    }, v22) then
        return v20 .. "es";
    elseif v21 == "s" then
        return v20;
    else
        return v20 .. "s";
    end;
end;
v0.GetAccessoryDisplayName = function(v23, v24) --[[ Line: 72 ]] --[[ Name: GetAccessoryDisplayName ]]
    -- upvalues: v3 (copy), v5 (copy)
    assert(v24, "No accessory item data found for" .. v23);
    local l_v3_DisplayName_2 = v3:GetDisplayName(v23, v24);
    local v26, v27;
    if l_v3_DisplayName_2 then
        v26 = l_v3_DisplayName_2;
        v27 = true;
    else
        v26 = v24.ForcedDisplayName or v24.DisplayName or v23;
        v27 = not v24.ForcedDisplayName;
    end;
    if string.find(v26, "_") then
        l_v3_DisplayName_2 = string.split(v26, "_");
        return v5.separateWordsInString(l_v3_DisplayName_2[2]), l_v3_DisplayName_2[1] and v5.separateWordsInString(l_v3_DisplayName_2[1]) or "" or "";
    else
        return v27 and v5.separateWordsInString(v26) or v26, "";
    end;
end;
v0.SanitizeStringForAnalytics = function(v28) --[[ Line: 94 ]] --[[ Name: SanitizeStringForAnalytics ]]
    v28 = tostring(v28):gsub("%s+", ""):gsub("%(", ""):gsub("%)", ""):gsub("&", ""):gsub("'", "");
    return tonumber(v28) or v28;
end;
v0.SanitiseStringForAnalytics = v0.SanitizeStringForAnalytics;
v0.RemoveRichText = function(v29) --[[ Line: 110 ]] --[[ Name: RemoveRichText ]]
    return (v29:gsub("<br%s*/>", "\n"):gsub("<[^<>]->", ""));
end;
v0.GetDisplayNameWithQuantity = function(v30, v31, v32) --[[ Line: 116 ]] --[[ Name: GetDisplayNameWithQuantity ]]
    -- upvalues: v0 (copy)
    return (v32 and v32 > 1 and "x" .. v32 or "a") .. " " .. v0.GetDisplayName(v30, v31);
end;
v0.GetLimitStringFromType = function(v33, v34) --[[ Line: 122 ]] --[[ Name: GetLimitStringFromType ]]
    -- upvalues: v4 (copy)
    local l_v33_IndexedLimit_0, v36 = v33:GetIndexedLimit(v34);
    return v4.splice(#v33:GetIndexedValues(v34)) .. "/" .. v4.splice(l_v33_IndexedLimit_0 + (v36 or 0));
end;
v0.GetAttachmentDisplayName = function(v37) --[[ Line: 130 ]] --[[ Name: GetAttachmentDisplayName ]]
    -- upvalues: l_AttachmentNames_0 (copy)
    return l_AttachmentNames_0[v37] or "";
end;
v0.GetRawDisplayName = function(v38) --[[ Line: 135 ]] --[[ Name: GetRawDisplayName ]]
    -- upvalues: v10 (copy)
    return v10(v38.Name, v38);
end;
return v0;