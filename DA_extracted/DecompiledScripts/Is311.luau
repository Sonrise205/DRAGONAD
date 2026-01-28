return function(v0) --[[ Line: 21 ]] --[[ Name: Is ]]
    if type(v0) ~= "table" then
        return false;
    elseif next(v0) == nil then
        return true;
    elseif #v0 == 0 then
        return false;
    else
        local v1 = 0;
        local v2 = 0;
        for v3 in next, v0 do
            if type(v3) ~= "number" or v3 % 1 ~= 0 or v3 < 1 then
                return false;
            else
                v1 = v1 + 1;
                v2 = v2 + v3;
            end;
        end;
        return v2 == v1 * (v1 + 1) / 2;
    end;
end;