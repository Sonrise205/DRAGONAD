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
local function _(v6) --[[ Line: 36 ]] --[[ Name: GetDaysMonth ]]
    -- upvalues: v3 (copy)
    local v7 = table.clone(v3);
    if v6 % 4 == 0 and (v6 % 100 ~= 0 or v6 % 400 == 0) then
        v7[2] = 29;
        return v7;
    else
        v7[2] = 28;
        return v7;
    end;
end;
v0.GetSecond = function(v9) --[[ Line: 48 ]] --[[ Name: GetSecond ]]
    return (math.floor(v9 % 60));
end;
v0.GetMinute = function(v10) --[[ Line: 52 ]] --[[ Name: GetMinute ]]
    return (math.floor(v10 / 60 % 60));
end;
v0.GetHour = function(v11) --[[ Line: 56 ]] --[[ Name: GetHour ]]
    return (math.floor(v11 / 3600 % 24));
end;
v0.GetDay = function(v12) --[[ Line: 60 ]] --[[ Name: GetDay ]]
    -- upvalues: v0 (copy)
    local v13 = v0.GetYear(v12);
    local v14 = 0;
    for v15 = 1970, v13 - 1 do
        local v16 = 365;
        if v15 % 4 == 0 and (v15 % 100 ~= 0 or v15 % 400 == 0) then
            v16 = 366;
        end;
        v14 = v14 + v16 * 24 * 60 * 60;
    end;
    return math.floor((v12 - v14) / 60 / 60 / 24) + 1;
end;
v0.GetYear = function(v17) --[[ Line: 77 ]] --[[ Name: GetYear ]]
    return (math.floor(v17 / 60 / 60 / 24 / 365.25 + 1970));
end;
v0.GetYearShort = function(v18) --[[ Line: 83 ]] --[[ Name: GetYearShort ]]
    -- upvalues: v0 (copy)
    return v0.GetYear(v18) % 100;
end;
v0.GetYearShortFormatted = function(v19) --[[ Line: 88 ]] --[[ Name: GetYearShortFormatted ]]
    -- upvalues: v0 (copy)
    local v20 = v0.GetYearShort(v19);
    if v20 < 10 then
        v20 = "0" .. v20;
    end;
    return v20;
end;
v0.GetMonth = function(v21) --[[ Line: 96 ]] --[[ Name: GetMonth ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v22 = v0.GetYear(v21);
    local v23 = v0.GetDay(v21);
    local v24 = table.clone(v3);
    if v22 % 4 == 0 and (v22 % 100 ~= 0 or v22 % 400 == 0) then
        v24[2] = 29;
    else
        v24[2] = 28;
    end;
    local l_v24_0 = v24;
    for v26 = 1, #l_v24_0 do
        if l_v24_0[v26] < v23 then
            v23 = v23 - l_v24_0[v26];
        else
            return v26;
        end;
    end;
    return 12;
end;
v0.GetFormattedMonth = function(v27) --[[ Line: 113 ]] --[[ Name: GetFormattedMonth ]]
    -- upvalues: v0 (copy)
    local v28 = v0.GetMonth(v27);
    if v28 < 10 then
        v28 = "0" .. v28;
    end;
    return v28;
end;
v0.GetDayOfTheMonth = function(v29) --[[ Line: 122 ]] --[[ Name: GetDayOfTheMonth ]]
    return DateTime.fromUnixTimestamp(v29):ToUniversalTime().Day;
end;
v0.GetFormattedDayOfTheMonth = function(v30) --[[ Line: 127 ]] --[[ Name: GetFormattedDayOfTheMonth ]]
    -- upvalues: v0 (copy)
    local v31 = v0.GetDayOfTheMonth(v30);
    if v31 < 10 then
        v31 = "0" .. v31;
    end;
    return v31;
end;
v0.GetMonthName = function(v32) --[[ Line: 137 ]] --[[ Name: GetMonthName ]]
    -- upvalues: v1 (copy), v0 (copy)
    return v1[v0.GetMonth(v32)];
end;
v0.GetMonthNameShort = function(v33) --[[ Line: 141 ]] --[[ Name: GetMonthNameShort ]]
    -- upvalues: v2 (copy), v0 (copy)
    return v2[v0.GetMonth(v33)];
end;
v0.GetJulianDate = function(v34) --[[ Line: 145 ]] --[[ Name: GetJulianDate ]]
    -- upvalues: v0 (copy)
    local v35 = v0.GetMonth(v34);
    local v36 = v0.GetYear(v34);
    local v37 = v0.GetDay(v34);
    local v38 = (14 - v35) / 12;
    local v39 = v36 + 4800 - v38;
    return v37 + (153 * (v35 + 12 * v38 - 3) + 2) / 5 + 365 * v39 + v39 / 4 - v39 / 100 + v39 / 400 - 32045;
end;
v0.GetDayOfTheWeek = function(v40) --[[ Line: 167 ]] --[[ Name: GetDayOfTheWeek ]]
    -- upvalues: v0 (copy)
    return math.floor((v0.GetJulianDate(v40))) % 7;
end;
v0.GetDayOfTheWeekName = function(v41) --[[ Line: 173 ]] --[[ Name: GetDayOfTheWeekName ]]
    -- upvalues: v0 (copy), v4 (copy)
    return v4[v0.GetDayOfTheWeek(v41)];
end;
v0.GetDayOfTheWeekNameShort = function(v42) --[[ Line: 180 ]] --[[ Name: GetDayOfTheWeekNameShort ]]
    -- upvalues: v0 (copy), v5 (copy)
    return v5[v0.GetDayOfTheWeek(v42)];
end;
v0.GetOrdinalOfNumber = function(v43) --[[ Line: 189 ]] --[[ Name: GetOrdinalOfNumber ]]
    local v44 = v43 % 10;
    local v45 = v43 % 100;
    if v45 >= 10 and v45 <= 20 then
        return "th";
    elseif v44 == 1 then
        return "st";
    elseif v44 == 2 then
        return "nd";
    elseif v44 == 3 then
        return "rd";
    else
        return "th";
    end;
end;
v0.GetDayOfTheMonthOrdinal = function(v46) --[[ Line: 208 ]] --[[ Name: GetDayOfTheMonthOrdinal ]]
    -- upvalues: v0 (copy)
    local v47 = v0.GetDayOfTheMonth(v46);
    return v0.GetOrdinalOfNumber(v47);
end;
v0.GetFormattedSecond = function(v48) --[[ Line: 214 ]] --[[ Name: GetFormattedSecond ]]
    -- upvalues: v0 (copy)
    local v49 = v0.GetSecond(v48);
    if v49 < 10 then
        v49 = "0" .. v49;
    end;
    return v49;
end;
v0.GetFormattedMinute = function(v50) --[[ Line: 222 ]] --[[ Name: GetFormattedMinute ]]
    -- upvalues: v0 (copy)
    local v51 = v0.GetMinute(v50);
    if v51 < 10 then
        v51 = "0" .. v51;
    end;
    return v51;
end;
v0.GetRegularHour = function(v52) --[[ Line: 232 ]] --[[ Name: GetRegularHour ]]
    -- upvalues: v0 (copy)
    local v53 = v0.GetHour(v52);
    if v53 > 12 then
        v53 = v53 - 12;
    end;
    return v53;
end;
v0.GetHourFormatted = function(v54) --[[ Line: 242 ]] --[[ Name: GetHourFormatted ]]
    -- upvalues: v0 (copy)
    local v55 = v0.GetHour(v54);
    if v55 < 10 then
        v55 = "0" .. v55;
    end;
    return v55;
end;
v0.GetRegularHourFormatted = function(v56) --[[ Line: 252 ]] --[[ Name: GetRegularHourFormatted ]]
    -- upvalues: v0 (copy)
    local v57 = v0.GetRegularHour(v56);
    if v57 < 10 then
        v57 = "0" .. v57;
    end;
    return v57;
end;
v0.GetamOrpm = function(v58) --[[ Line: 262 ]] --[[ Name: GetamOrpm ]]
    -- upvalues: v0 (copy)
    if v0.GetHour(v58) > 12 then
        return "pm";
    else
        return "am";
    end;
end;
v0.GetAMorPM = function(v59) --[[ Line: 272 ]] --[[ Name: GetAMorPM ]]
    -- upvalues: v0 (copy)
    if v0.GetHour(v59) > 12 then
        return "PM";
    else
        return "AM";
    end;
end;
v0.GetMilitaryHour = function(v60) --[[ Line: 282 ]] --[[ Name: GetMilitaryHour ]]
    -- upvalues: v0 (copy)
    local v61 = v0.GetHour(v60);
    if v61 < 10 then
        v61 = "0" .. v61;
    end;
end;
v0.LeapYear = function(v62) --[[ Line: 290 ]] --[[ Name: LeapYear ]]
    -- upvalues: v0 (copy)
    local v63 = v0.GetYear(v62);
    if v63 % 4 == 0 and (v63 % 100 ~= 0 or v63 % 400 == 0) then
        return 1;
    else
        return 0;
    end;
end;
v0.GetDaysInMonth = function(v64) --[[ Line: 300 ]] --[[ Name: GetDaysInMonth ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v65 = v0.GetMonth(v64);
    local v66 = v0.GetYear(v64);
    local v67 = table.clone(v3);
    if v66 % 4 == 0 and (v66 % 100 ~= 0 or v66 % 400 == 0) then
        v67[2] = 29;
    else
        v67[2] = 28;
    end;
    return v67[v65];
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
v0.GetFormattedTime = function(v72, v73) --[[ Line: 362 ]] --[[ Name: GetFormattedTime ]]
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
v0.GetLocalTime = function(v82) --[[ Line: 387 ]] --[[ Name: GetLocalTime ]]
    local v83 = DateTime.fromUnixTimestamp(v82):ToLocalTime();
    return DateTime.fromLocalTime(v83.Year, v83.Month, v83.Day, v83.Hour, v83.Minute, v83.Second, v83.Millisecond).UnixTimestamp;
end;
return v0;