local v0 = {};
local v1 = {
    "January", 
    "February", 
    "March", 
    "April", 
    "May", 
    "June", 
    "July", 
    "August", 
    "September", 
    "October", 
    "November", 
    "December"
};
local v2 = {
    "Jan", 
    "Feb", 
    "Mar", 
    "Apr", 
    "May", 
    "Jun", 
    "Jul", 
    "Aug", 
    "Sep", 
    "Oct", 
    "Nov", 
    "Dec"
};
local v3 = {
    31, 
    28, 
    31, 
    30, 
    31, 
    30, 
    31, 
    31, 
    30, 
    31, 
    30, 
    31
};
local v4 = {
    "Sunday", 
    "Monday", 
    "Tuesday", 
    "Wednesday", 
    "Thursday", 
    "Friday", 
    "Saturday"
};
local v5 = {
    "Sun", 
    "Mon", 
    "Tues", 
    "Weds", 
    "Thurs", 
    "Fri", 
    "Sat"
};
local function v10(v6) --[[ Line: 13 ]] --[[ Name: GetDaysMonth ]]
    -- upvalues: v3 (copy)
    local v7 = {};
    for v8, v9 in pairs(v3) do
        v7[v8] = v9;
    end;
    if v6 % 4 == 0 and (v6 % 100 ~= 0 or v6 % 400 == 0) then
        v7[2] = 29;
        return v7;
    else
        v7[2] = 28;
        return v7;
    end;
end;
v0.GetSecond = function(v11) --[[ Line: 28 ]] --[[ Name: GetSecond ]]
    return (math.floor(v11 % 60));
end;
v0.GetMinute = function(v12) --[[ Line: 32 ]] --[[ Name: GetMinute ]]
    return (math.floor(v12 / 60 % 60));
end;
v0.GetHour = function(v13) --[[ Line: 36 ]] --[[ Name: GetHour ]]
    return (math.floor(v13 / 3600 % 24));
end;
v0.GetDay = function(v14) --[[ Line: 40 ]] --[[ Name: GetDay ]]
    return (math.ceil(v14 / 60 / 60 / 24 % 365.25));
end;
v0.GetYear = function(v15) --[[ Line: 45 ]] --[[ Name: GetYear ]]
    return (math.floor(v15 / 60 / 60 / 24 / 365.25 + 1970));
end;
v0.GetYearShort = function(v16) --[[ Line: 51 ]] --[[ Name: GetYearShort ]]
    -- upvalues: v0 (copy)
    return v0.GetYear(v16) % 100;
end;
v0.GetYearShortFormatted = function(v17) --[[ Line: 56 ]] --[[ Name: GetYearShortFormatted ]]
    -- upvalues: v0 (copy)
    local v18 = v0.GetYearShort(v17);
    if v18 < 10 then
        v18 = "0" .. v18;
    end;
    return v18;
end;
v0.GetMonth = function(v19) --[[ Line: 64 ]] --[[ Name: GetMonth ]]
    -- upvalues: v0 (copy), v10 (copy)
    local v20 = v0.GetYear(v19);
    local v21 = v0.GetDay(v19);
    local v22 = v10(v20);
    for v23 = 1, #v22 do
        if v22[v23] < v21 then
            v21 = v21 - v22[v23];
        else
            return v23;
        end;
    end;
    return 12;
end;
v0.GetFormattedMonth = function(v24) --[[ Line: 82 ]] --[[ Name: GetFormattedMonth ]]
    -- upvalues: v0 (copy)
    local v25 = v0.GetMonth(v24);
    if v25 < 10 then
        v25 = "0" .. v25;
    end;
    return v25;
end;
v0.GetDayOfTheMonth = function(v26) --[[ Line: 91 ]] --[[ Name: GetDayOfTheMonth ]]
    -- upvalues: v0 (copy), v10 (copy)
    local v27 = v0.GetYear(v26);
    local v28 = v0.GetDay(v26);
    local v29 = v10(v27);
    for v30 = 1, #v29 do
        if v29[v30] < v28 then
            v28 = v28 - v29[v30];
        else
            return v28;
        end;
    end;
    return v29[12];
end;
v0.GetFormattedDayOfTheMonth = function(v31) --[[ Line: 111 ]] --[[ Name: GetFormattedDayOfTheMonth ]]
    -- upvalues: v0 (copy)
    local v32 = v0.GetDayOfTheMonth(v31);
    if v32 < 10 then
        v32 = "0" .. v32;
    end;
    return v32;
end;
v0.GetMonthName = function(v33) --[[ Line: 121 ]] --[[ Name: GetMonthName ]]
    -- upvalues: v1 (copy), v0 (copy)
    return v1[v0.GetMonth(v33)];
end;
v0.GetMonthNameShort = function(v34) --[[ Line: 125 ]] --[[ Name: GetMonthNameShort ]]
    -- upvalues: v2 (copy), v0 (copy)
    return v2[v0.GetMonth(v34)];
end;
v0.GetJulianDate = function(v35) --[[ Line: 129 ]] --[[ Name: GetJulianDate ]]
    -- upvalues: v0 (copy)
    local v36 = v0.GetMonth(v35);
    local v37 = v0.GetYear(v35);
    local v38 = v0.GetDay(v35);
    local v39 = (14 - v36) / 12;
    local v40 = v37 + 4800 - v39;
    return v38 + (153 * (v36 + 12 * v39 - 3) + 2) / 5 + 365 * v40 + v40 / 4 - v40 / 100 + v40 / 400 - 32045;
end;
v0.GetDayOfTheWeek = function(v41) --[[ Line: 151 ]] --[[ Name: GetDayOfTheWeek ]]
    -- upvalues: v0 (copy)
    return math.floor((v0.GetJulianDate(v41))) % 7;
end;
v0.GetDayOfTheWeekName = function(v42) --[[ Line: 158 ]] --[[ Name: GetDayOfTheWeekName ]]
    -- upvalues: v0 (copy), v4 (copy)
    return v4[v0.GetDayOfTheWeek(v42)];
end;
v0.GetDayOfTheWeekNameShort = function(v43) --[[ Line: 165 ]] --[[ Name: GetDayOfTheWeekNameShort ]]
    -- upvalues: v0 (copy), v5 (copy)
    return v5[v0.GetDayOfTheWeek(v43)];
end;
v0.GetOrdinalOfNumber = function(v44) --[[ Line: 174 ]] --[[ Name: GetOrdinalOfNumber ]]
    local v45 = v44 % 10;
    local v46 = v44 % 100;
    if v46 >= 10 and v46 <= 20 then
        return "th";
    elseif v45 == 1 then
        return "st";
    elseif v45 == 2 then
        return "nd";
    elseif v45 == 3 then
        return "rd";
    else
        return "th";
    end;
end;
v0.GetDayOfTheMonthOrdinal = function(v47) --[[ Line: 193 ]] --[[ Name: GetDayOfTheMonthOrdinal ]]
    -- upvalues: v0 (copy)
    local v48 = v0.GetDayOfTheMonth(v47);
    return v0.GetOrdinalOfNumber(v48);
end;
v0.GetFormattedSecond = function(v49) --[[ Line: 199 ]] --[[ Name: GetFormattedSecond ]]
    -- upvalues: v0 (copy)
    local v50 = v0.GetSecond(v49);
    if v50 < 10 then
        v50 = "0" .. v50;
    end;
    return v50;
end;
v0.GetFormattedMinute = function(v51) --[[ Line: 207 ]] --[[ Name: GetFormattedMinute ]]
    -- upvalues: v0 (copy)
    local v52 = v0.GetMinute(v51);
    if v52 < 10 then
        v52 = "0" .. v52;
    end;
    return v52;
end;
v0.GetRegularHour = function(v53) --[[ Line: 217 ]] --[[ Name: GetRegularHour ]]
    -- upvalues: v0 (copy)
    local v54 = v0.GetHour(v53);
    if v54 > 12 then
        v54 = v54 - 12;
    end;
    return v54;
end;
v0.GetHourFormatted = function(v55) --[[ Line: 227 ]] --[[ Name: GetHourFormatted ]]
    -- upvalues: v0 (copy)
    local v56 = v0.GetHour(v55);
    if v56 < 10 then
        v56 = "0" .. v56;
    end;
    return v56;
end;
v0.GetRegularHourFormatted = function(v57) --[[ Line: 237 ]] --[[ Name: GetRegularHourFormatted ]]
    -- upvalues: v0 (copy)
    local v58 = v0.GetRegularHour(v57);
    if v58 < 10 then
        v58 = "0" .. v58;
    end;
    return v58;
end;
v0.GetamOrpm = function(v59) --[[ Line: 247 ]] --[[ Name: GetamOrpm ]]
    -- upvalues: v0 (copy)
    if v0.GetHour(v59) > 12 then
        return "pm";
    else
        return "am";
    end;
end;
v0.GetAMorPM = function(v60) --[[ Line: 257 ]] --[[ Name: GetAMorPM ]]
    -- upvalues: v0 (copy)
    if v0.GetHour(v60) > 12 then
        return "PM";
    else
        return "AM";
    end;
end;
v0.GetMilitaryHour = function(v61) --[[ Line: 267 ]] --[[ Name: GetMilitaryHour ]]
    -- upvalues: v0 (copy)
    local v62 = v0.GetHour(v61);
    if v62 < 10 then
        v62 = "0" .. v62;
    end;
end;
v0.LeapYear = function(v63) --[[ Line: 275 ]] --[[ Name: LeapYear ]]
    -- upvalues: v0 (copy)
    local v64 = v0.GetYear(v63);
    if v64 % 4 == 0 and (v64 % 100 ~= 0 or v64 % 400 == 0) then
        return 1;
    else
        return 0;
    end;
end;
v0.GetDaysInMonth = function(v65) --[[ Line: 285 ]] --[[ Name: GetDaysInMonth ]]
    -- upvalues: v0 (copy), v10 (copy)
    local v66 = v0.GetMonth(v65);
    local v67 = v0.GetYear(v65);
    return v10(v67)[v66];
end;
local v68 = {
    d = v0.GetFormattedDayOfTheMonth, 
    D = v0.GetDayOfTheWeekNameShort, 
    j = v0.GetDayOfTheMonth, 
    l = v0.GetDayOfTheWeekName, 
    N = v0.GetDayOfTheWeek, 
    S = v0.GetDayOfTheMonthOrdinal, 
    W = v0.GetDayOfTheWeek, 
    Z = v0.GetDay, 
    F = v0.GetMonthName, 
    m = v0.GetFormattedMonth, 
    M = v0.GetMonthNameShort, 
    n = v0.GetMonth, 
    t = v0.GetDaysInMonth, 
    L = v0.LeapYear, 
    o = v0.GetYear, 
    Y = v0.GetYear, 
    y = v0.GetYearShortFormatted, 
    a = v0.GetamOrpm, 
    A = v0.GetAMorPM, 
    g = v0.GetRegularHour, 
    G = v0.GetHour, 
    h = v0.GetRegularHourFormatted, 
    H = v0.GetHourFormatted, 
    i = v0.GetFormattedMinute, 
    s = v0.GetFormattedSecond, 
    X = v0.GetJulianDate, 
    U = time
};
local v69 = "[";
for v70, _ in pairs(v68) do
    v69 = v69 .. v70;
end;
v69 = v69 .. "]";
v0.GetFormattedTime = function(v72, v73) --[[ Line: 346 ]] --[[ Name: GetFormattedTime ]]
    -- upvalues: v69 (ref), v68 (copy)
    v73 = v73 or tick();
    local l_v72_0 = v72;
    local v75 = {};
    for v76 in string.gmatch(v72, v69) do
        v75[#v75 + 1] = v76;
    end;
    for _, v78 in pairs(v75) do
        l_v72_0 = l_v72_0:gsub(v78, v78:rep(3));
    end;
    for _, v80 in pairs(v75) do
        local v81 = v68[v80](v73);
        l_v72_0 = l_v72_0:gsub(v80:rep(3), v81);
    end;
    return l_v72_0;
end;
return v0;