local v17 = {
    map = function(v0, v1, v2, v3, v4) --[[ Line: 5 ]] --[[ Name: map ]]
        assert(v1 ~= v2, "Out of range");
        return (v0 - v1) * (v4 - v3) / (v2 - v1) + v3;
    end, 
    lerp = function(v5, v6, v7) --[[ Line: 11 ]] --[[ Name: lerp ]]
        return v5 + (v6 - v5) * v7;
    end, 
    round = function(v8, v9) --[[ Line: 15 ]] --[[ Name: round ]]
        if v9 then
            return math.floor(v8 / v9 + 0.5) * v9;
        else
            return (math.floor(v8 + 0.5));
        end;
    end, 
    roundToDecimal = function(v10, v11) --[[ Line: 23 ]] --[[ Name: roundToDecimal ]]
        local v12 = 10 ^ v11;
        return math.floor(v10 * v12 + 0.5) / v12;
    end, 
    roundUp = function(v13, v14) --[[ Line: 28 ]] --[[ Name: roundUp ]]
        return math.ceil(v13 / v14) * v14;
    end, 
    roundDown = function(v15, v16) --[[ Line: 32 ]] --[[ Name: roundDown ]]
        return math.floor(v15 / v16) * v16;
    end
};
v17.IsNAN = function(v18) --[[ Line: 36 ]] --[[ Name: IsNAN ]]
    -- upvalues: v17 (copy)
    if typeof(v18) == "Vector3" then
        local v19 = v17.IsNAN(v18.X);
        local v20 = v17.IsNAN(v18.Y);
        local v21 = v17.IsNAN(v18.Z);
        if v19 or v20 or v21 then
            return true;
        else
            return false;
        end;
    elseif typeof(v18) == "CFrame" then
        if v17.IsNAN(v18.p) then
            return true;
        else
            return v17.IsNAN(v18.LookVector);
        end;
    else
        local v22 = math.abs(v18);
        if not v22 then
            return true;
        elseif 1e999 <= v22 then
            return true;
        else
            return v18 ~= v18;
        end;
    end;
end;
v17.clampVector = function(v23, v24, v25) --[[ Line: 68 ]] --[[ Name: clampVector ]]
    return (Vector3.new(math.clamp(v23.X, v24, v25), math.clamp(v23.Y, v24, v25), (math.clamp(v23.Z, v24, v25))));
end;
v17.normalizeAngles = function(v26, v27) --[[ Line: 72 ]] --[[ Name: normalizeAngles ]]
    local v28 = (v26 - v27) % 6.2831853071796;
    return v28 > 3.1415926535898 and v28 - 6.2831853071796 or v28;
end;
v17.normalizeAngle = function(v29) --[[ Line: 77 ]] --[[ Name: normalizeAngle ]]
    local v30 = v29 % 6.2831853071796;
    return v30 > 3.14 and v30 - 6.2831853071796 or v30;
end;
v17.isEven = function(v31) --[[ Line: 82 ]] --[[ Name: isEven ]]
    return v31 % 2 == 0;
end;
v17.roundVector = function(v32) --[[ Line: 86 ]] --[[ Name: roundVector ]]
    return (Vector3.new(math.floor(v32.X), math.floor(v32.Y), (math.floor(v32.Z))));
end;
v17.getPointsOnSphere = function(v33, v34, v35) --[[ Line: 90 ]] --[[ Name: getPointsOnSphere ]]
    local v36 = {};
    for _ = 1, v33 do
        local v38 = math.acos(math.random() * 2 - 1);
        local v39 = math.rad(math.random() * 360);
        table.insert(v36, (Vector3.new(v34.X + v35 * math.sin(v38) * math.cos(v39), v34.Y + v35 * math.cos(v38), v34.Z + v35 * math.sin(v38) * math.sin(v39))));
    end;
    return v36;
end;
v17.avgVector = function(v40) --[[ Line: 104 ]] --[[ Name: avgVector ]]
    return (v40.X + v40.Y + v40.Z) / 3;
end;
v17.scaleParticle = function(v41, v42) --[[ Line: 108 ]] --[[ Name: scaleParticle ]]
    local l_Keypoints_0 = v41.Size.Keypoints;
    for v44 = 1, #l_Keypoints_0 do
        l_Keypoints_0[v44] = NumberSequenceKeypoint.new(l_Keypoints_0[v44].Time, l_Keypoints_0[v44].Value * v42, l_Keypoints_0[v44].Envelope);
    end;
    v41.Size = NumberSequence.new(l_Keypoints_0);
end;
v17.scaleBeam = function(v45, v46) --[[ Line: 119 ]] --[[ Name: scaleBeam ]]
    v45.Width0 = v45.Width0 * v46;
    v45.Width1 = v45.Width1 * v46;
    v45.TextureLength = v45.TextureLength * v46;
    v45.TextureSpeed = v45.TextureSpeed * v46;
end;
v17.getRotationBetween = function(v47, v48, v49, v50) --[[ Line: 126 ]] --[[ Name: getRotationBetween ]]
    local v51 = v47:Dot(v48);
    if v51 > 0.99999 then
        return CFrame.new();
    elseif v51 < -0.99999 then
        return CFrame.fromAxisAngle(v49, v50);
    else
        return CFrame.fromAxisAngle(v47:Cross(v48), (math.acos(v51)));
    end;
end;
v17.interpolateNumberSequences = function(v52, v53, v54) --[[ Line: 136 ]] --[[ Name: interpolateNumberSequences ]]
    -- upvalues: v17 (copy)
    local l_Keypoints_1 = v52.Keypoints;
    local l_Keypoints_2 = v53.Keypoints;
    if #l_Keypoints_1 ~= #l_Keypoints_2 then
        error("NumberSequences must have the same number of keypoints!");
        return;
    else
        local v57 = {};
        for v58 = 1, #l_Keypoints_1 do
            local v59 = l_Keypoints_1[v58];
            local v60 = l_Keypoints_2[v58];
            if v59.Time ~= v60.Time then
                error("Keypoints at same index must have the same Time!");
                return;
            else
                local v61 = v17.lerp(v59.Value, v60.Value, v54);
                local v62 = v17.lerp(v59.Envelope, v60.Envelope, v54);
                table.insert(v57, NumberSequenceKeypoint.new(v59.Time, v61, v62));
            end;
        end;
        return NumberSequence.new(v57);
    end;
end;
v17.scaleNumberSequence = function(v63, v64) --[[ Line: 171 ]] --[[ Name: scaleNumberSequence ]]
    local l_Keypoints_3 = v63.Keypoints;
    for v66 = 1, #l_Keypoints_3 do
        l_Keypoints_3[v66] = NumberSequenceKeypoint.new(l_Keypoints_3[v66].Time, l_Keypoints_3[v66].Value * v64, l_Keypoints_3[v66].Envelope);
    end;
    return NumberSequence.new(l_Keypoints_3);
end;
v17.interpolateColorSequences = function(v67, v68, v69) --[[ Line: 186 ]] --[[ Name: interpolateColorSequences ]]
    -- upvalues: v17 (copy)
    local l_Keypoints_4 = v67.Keypoints;
    local l_Keypoints_5 = v68.Keypoints;
    if #l_Keypoints_4 ~= #l_Keypoints_5 then
        error("ColorSequences must have the same number of keypoints!");
        return;
    else
        local v72 = {};
        for v73 = 1, #l_Keypoints_4 do
            local v74 = l_Keypoints_4[v73];
            local v75 = l_Keypoints_5[v73];
            if v74.Time ~= v75.Time then
                error("Keypoints at same index must have the same Time!");
                return;
            else
                local l_Value_0 = v74.Value;
                local l_Value_1 = v75.Value;
                local v78 = Color3.new(v17.lerp(l_Value_0.R, l_Value_1.R, v69), v17.lerp(l_Value_0.G, l_Value_1.G, v69), v17.lerp(l_Value_0.B, l_Value_1.B, v69));
                table.insert(v72, ColorSequenceKeypoint.new(v74.Time, v78));
            end;
        end;
        return ColorSequence.new(v72);
    end;
end;
v17.normalizeToConstant = function(v79, v80) --[[ Line: 223 ]] --[[ Name: normalizeToConstant ]]
    local l_Keypoints_6 = v79.Keypoints;
    local v82 = {};
    for _, v84 in ipairs(l_Keypoints_6) do
        table.insert(v82, NumberSequenceKeypoint.new(v84.Time, v80));
    end;
    return NumberSequence.new(v82);
end;
return v17;