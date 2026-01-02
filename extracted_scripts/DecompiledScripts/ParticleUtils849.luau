return {
    GetParticleSize = function(v0, v1) --[[ Line: 3 ]] --[[ Name: GetParticleSize ]]
        local v2 = {};
        for v3, v4 in pairs(v0.Size.Keypoints) do
            v2[v3] = NumberSequenceKeypoint.new(v4.Time, v4.Value * v1);
        end;
        return NumberSequence.new(v2);
    end, 
    GetParticleSpeed = function(v5, v6, _) --[[ Line: 11 ]] --[[ Name: GetParticleSpeed ]]
        return NumberRange.new(v5.Speed.Min * v6, v5.Speed.Max * v6);
    end, 
    GetWidthScale = function(v8, v9) --[[ Line: 15 ]] --[[ Name: GetWidthScale ]]
        local v10 = {};
        for v11, v12 in pairs(v8.WidthScale.Keypoints) do
            v10[v11] = NumberSequenceKeypoint.new(v12.Time, v12.Value * v9);
        end;
        return NumberSequence.new(v10);
    end
};