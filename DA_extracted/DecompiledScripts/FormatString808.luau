return {
    separateWordsInString = function(v0) --[[ Line: 3 ]] --[[ Name: separateWordsInString ]]
        if string.upper(v0) == v0 then
            return v0;
        else
            local v1 = v0:sub(1, 1);
            for v2 = 2, #v0 do
                if v0:sub(v2, v2) == v0:sub(v2, v2):upper() and v0:sub(v2 + 1, v2 + 1) ~= ")" and v0:sub(v2 - 2, v2 - 2) ~= "(" then
                    v1 = v1 .. " " .. v0:sub(v2, v2);
                else
                    v1 = v1 .. v0:sub(v2, v2);
                end;
            end;
            return v1;
        end;
    end, 
    trimString = function(v3, v4) --[[ Line: 23 ]] --[[ Name: trimString ]]
        return (string.sub(v3, 1, v4));
    end, 
    separateWordsInStringWithBreak = function(v5) --[[ Line: 27 ]] --[[ Name: separateWordsInStringWithBreak ]]
        if string.upper(v5) == v5 then
            return v5;
        else
            local v6 = v5:sub(1, 1);
            for v7 = 2, #v5 do
                if v5:sub(v7, v7) == v5:sub(v7, v7):upper() and v5:sub(v7, v7) ~= ")" and v5:sub(v7, v7) ~= "(" then
                    v6 = v6 .. "<br/>" .. v5:sub(v7, v7);
                else
                    v6 = v6 .. v5:sub(v7, v7);
                end;
            end;
            return v6;
        end;
    end
};