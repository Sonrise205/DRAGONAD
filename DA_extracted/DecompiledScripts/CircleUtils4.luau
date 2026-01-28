return {
    updatePositionToSmallestDistOnCircle = function(v0, v1, v2) --[[ Line: 9 ]] --[[ Name: updatePositionToSmallestDistOnCircle ]]
        local v3 = false;
        if v1 >= 0 then
            v3 = v1 <= v2;
        end;
        assert(v3, "Target must be between 0 and circumference");
        if math.abs(v0 - v1) <= 3.141592653589793 then
            return v0;
        else
            local v4 = v0 % v2;
            v3 = v1 - v4;
            local v5 = v1 - v4 + v2;
            local v6 = v1 - v4 - v2;
            local v7 = math.abs(v3);
            local v8 = math.abs(v5);
            local v9 = math.abs(v6);
            if v7 < v8 and v7 < v9 then
                return v4;
            elseif v8 < v9 then
                return v4 - v2;
            else
                return v4 + v2;
            end;
        end;
    end
};