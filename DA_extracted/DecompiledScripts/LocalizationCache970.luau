local v0 = {};
local l_LocalizationService_0 = game:GetService("LocalizationService");
local l_Players_0 = game:GetService("Players");
local v3 = shared.GBMod("Utilities");
local v4 = {};
local function v7(v5) --[[ Line: 38 ]] --[[ Name: ConvertLocaleToISO ]]
    local v6 = string.split(v5, "-");
    return string.lower(v6[1]);
end;
v0.GetRegionId = function(_, v9) --[[ Line: 48 ]] --[[ Name: GetRegionId ]]
    -- upvalues: v3 (copy), v4 (copy), l_LocalizationService_0 (copy)
    v9 = v3.resolvePlayerObject(v9);
    if not v4[v9] then
        v4[v9] = {};
    end;
    if v4[v9].regionId then
        return v4[v9].regionId;
    else
        local v10 = v3.promiseReturn(1, function() --[[ Line: 59 ]]
            -- upvalues: l_LocalizationService_0 (ref), v9 (ref)
            return l_LocalizationService_0:GetCountryRegionForPlayerAsync(v9);
        end);
        if v4[v9] then
            v4[v9].regionId = v10;
        end;
        return v10 or "unknown";
    end;
end;
v0.GetLocaleId = function(_, v12) --[[ Line: 73 ]] --[[ Name: GetLocaleId ]]
    -- upvalues: v3 (copy), v4 (copy), v7 (copy), l_LocalizationService_0 (copy)
    v12 = v3.resolvePlayerObject(v12);
    if not v4[v12] then
        v4[v12] = {};
    end;
    if v4[v12].localeId then
        return v4[v12].localeId;
    else
        local v13 = v3.promiseReturn(1, function() --[[ Line: 84 ]]
            -- upvalues: v7 (ref), l_LocalizationService_0 (ref), v12 (ref)
            return v7(l_LocalizationService_0:GetTranslatorForPlayerAsync(v12).LocaleId);
        end);
        if v4[v12] then
            v4[v12].localeId = v13;
        end;
        return v13 or "unknown";
    end;
end;
v0.Init = function(_) --[[ Line: 96 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy), v4 (copy)
    l_Players_0.PlayerRemoving:Connect(function(v15) --[[ Line: 97 ]]
        -- upvalues: v4 (ref)
        v4[v15] = nil;
    end);
end;
return v0;