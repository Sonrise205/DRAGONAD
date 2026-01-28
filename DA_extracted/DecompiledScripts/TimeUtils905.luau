local v0 = {};
local v1 = {
    Minute = 60, 
    Hour = 3600, 
    Day = 86400, 
    Week = 604800
};
local l_GlobalTime_0 = workspace:WaitForChild("GlobalTime");
v0.Get = function() --[[ Line: 16 ]] --[[ Name: Get ]]
    -- upvalues: l_GlobalTime_0 (copy)
    return l_GlobalTime_0.Value;
end;
v0.AttachToTime = function(v3) --[[ Line: 21 ]] --[[ Name: AttachToTime ]]
    -- upvalues: l_GlobalTime_0 (copy)
    return l_GlobalTime_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 22 ]]
        -- upvalues: v3 (copy), l_GlobalTime_0 (ref)
        debug.profilebegin("AttachTime");
        v3(l_GlobalTime_0.Value);
        debug.profileend();
    end);
end;
v0.FormatString = function(v4) --[[ Line: 30 ]] --[[ Name: FormatString ]]
    -- upvalues: v1 (copy)
    if v4 < v1.Minute then
        return ("%02is"):format(v4 % 60);
    elseif v4 < v1.Hour then
        return ("%02im %02is"):format(v4 / 60 % 60, v4 % 60);
    elseif v4 < v1.Day then
        return ("%02ih %02im %02is"):format(v4 / 3600 % 24, v4 / 60 % 60, v4 % 60);
    elseif v4 < v1.Week then
        return ("%02id %02ih %02im %02is"):format(v4 / 86400, v4 / 3600 % 24, v4 / 60 % 60, v4 % 60);
    else
        return ("%02id %02ih %02im %02is"):format(v4 / 86400, v4 / 3600 % 24, v4 / 60 % 60, v4 % 60);
    end;
end;
v0.FormatRaw = function(v5, v6) --[[ Line: 60 ]] --[[ Name: FormatRaw ]]
    return ("%02i"):format(v5 / v6);
end;
v0.FormatDay = function(v7) --[[ Line: 64 ]] --[[ Name: FormatDay ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v8 = v0.FormatRaw(v7, v1.Day);
    if tonumber(v8) < 1 then
        local v9 = v0.FormatRaw(v7, v1.Hour);
        if tonumber(v9) < 1 then
            return v0.FormatString(v7);
        else
            return tonumber(v9) .. (tonumber(v9) == 1 and " Hour" or " Hours");
        end;
    else
        return tonumber(v8) .. (tonumber(v8) == 1 and " Day" or " Days");
    end;
end;
v0.FormatHMS = function(v10) --[[ Line: 78 ]] --[[ Name: FormatHMS ]]
    return ("%02i:%02i:%02i"):format(v10 / 3600 % 24, v10 / 60 % 60, v10 % 60);
end;
v0.FormatDHM = function(v11) --[[ Line: 82 ]] --[[ Name: FormatDHM ]]
    return ("%02i:%02i:%02i"):format(math.floor(v11 / 86400), math.floor(v11 / 3600) % 24, math.floor(v11 / 60) % 60);
end;
v0.FormatExactSeconds = function(v12) --[[ Line: 89 ]] --[[ Name: FormatExactSeconds ]]
    local v13 = math.floor(v12 % 60);
    local v14 = v12 % 1 * 100;
    return string.format("%2i.%.2ds", v13, v14);
end;
v0.FormatCooldown = function(v15) --[[ Line: 95 ]] --[[ Name: FormatCooldown ]]
    if v15 < 5 then
        return ("%.2f"):format((tostring(v15))) .. "s";
    else
        return math.floor(v15 + 0.5) .. "s";
    end;
end;
if l_GlobalTime_0.Value == 0 then
    repeat
        task.wait();
    until l_GlobalTime_0.Value > 0;
end;
v0.OnTimeChanged = l_GlobalTime_0:GetPropertyChangedSignal("Value");
v0.DayCycle = 86400;
v0.Cycles = v1;
return v0;