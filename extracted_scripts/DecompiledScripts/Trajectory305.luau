return {
    model = function(v0, v1, v2, v3) --[[ Line: 3 ]] --[[ Name: model ]]
        local v4 = 0.5 * v0 * v3 * v3 + v1 * v3 + v2;
        local v5 = v4 - (v0 * v3 * v3 + v1 * v3) / 3;
        local v6 = (0.125 * v0 * v3 * v3 + 0.5 * v1 * v3 + v2 - 0.125 * (v2 + v4)) / 0.375 - v5;
        local l_magnitude_0 = (v6 - v2).magnitude;
        local l_magnitude_1 = (v5 - v4).magnitude;
        local l_unit_0 = (v2 - v4).unit;
        local l_unit_1 = (v6 - v2).unit;
        local l_unit_2 = l_unit_1:Cross(l_unit_0).unit;
        local l_unit_3 = (v5 - v4).unit;
        local l_unit_4 = l_unit_3:Cross(l_unit_0).unit;
        l_unit_0 = l_unit_2:Cross(l_unit_1).unit;
        local v14 = CFrame.new(v2.x, v2.y, v2.z, l_unit_1.x, l_unit_2.x, l_unit_0.x, l_unit_1.y, l_unit_2.y, l_unit_0.y, l_unit_1.z, l_unit_2.z, l_unit_0.z);
        local v15 = CFrame.new(v4.x, v4.y, v4.z, l_unit_3.x, l_unit_4.x, l_unit_0.x, l_unit_3.y, l_unit_4.y, l_unit_0.y, l_unit_3.z, l_unit_4.z, l_unit_0.z);
        return l_magnitude_0, -l_magnitude_1, v14, v15;
    end
};