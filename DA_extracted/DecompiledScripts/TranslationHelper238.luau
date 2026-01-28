local v0 = {};
local l_LocalizationService_0 = game:GetService("LocalizationService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v3 = nil;
local v4 = nil;
local v5 = false;
local v6 = false;
task.spawn(function() --[[ Line: 15 ]]
    -- upvalues: v5 (ref), v3 (ref), l_LocalizationService_0 (copy), l_LocalPlayer_0 (copy), v6 (ref), v4 (ref)
    v5 = pcall(function() --[[ Line: 16 ]]
        -- upvalues: v3 (ref), l_LocalizationService_0 (ref), l_LocalPlayer_0 (ref)
        v3 = l_LocalizationService_0:GetTranslatorForPlayerAsync(l_LocalPlayer_0);
    end);
    v6 = pcall(function() --[[ Line: 19 ]]
        -- upvalues: v4 (ref), l_LocalizationService_0 (ref)
        v4 = l_LocalizationService_0:GetTranslatorForLocaleAsync("en");
    end);
end);
v0.setLanguage = function(v7) --[[ Line: 25 ]] --[[ Name: setLanguage ]]
    -- upvalues: l_LocalizationService_0 (copy), v3 (ref)
    if v7 ~= "en" then
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 27 ]]
            -- upvalues: l_LocalizationService_0 (ref), v7 (copy)
            return l_LocalizationService_0:GetTranslatorForLocaleAsync(v7);
        end);
        if l_status_0 and l_result_0 then
            v3 = l_result_0;
            return true;
        end;
    end;
    return false;
end;
v0.Translate = function(v10, v11) --[[ Line: 42 ]] --[[ Name: Translate ]]
    -- upvalues: v5 (ref), v3 (ref), v6 (ref), v4 (ref)
    if not v11 then
        v11 = game;
    end;
    if v5 then
        return v3:Translate(v11, v10);
    elseif v6 then
        return v4:Translate(v11, v10);
    else
        return v10;
    end;
end;
v0.translateByKey = function(v12, v13) --[[ Line: 57 ]] --[[ Name: translateByKey ]]
    -- upvalues: v5 (ref), v3 (ref), v6 (ref), v4 (ref)
    local v14 = "";
    local v15 = false;
    if v5 then
        v15 = pcall(function() --[[ Line: 63 ]]
            -- upvalues: v14 (ref), v3 (ref), v12 (copy), v13 (copy)
            v14 = v3:FormatByKey(v12, v13);
        end);
    end;
    if v6 and not v15 then
        v15 = pcall(function() --[[ Line: 68 ]]
            -- upvalues: v14 (ref), v4 (ref), v12 (copy), v13 (copy)
            v14 = v4:FormatByKey(v12, v13);
        end);
    end;
    if v15 then
        return v14;
    else
        return false;
    end;
end;
return v0;