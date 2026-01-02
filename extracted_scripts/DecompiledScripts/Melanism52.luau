return function(v0) --[[ Line: 1 ]]
    if v0:IsA("BasePart") then
        local v1, v2, v3 = v0.Color:ToHSV();
        v3 = v3 * 0.4;
        v0.Color = Color3.fromHSV(v1, v2, v3);
        return;
    elseif v0:IsA("Beam") then
        local v4, v5, v6 = v0.Color.Keypoints[1].Value:ToHSV();
        v6 = v6 * 0.4;
        v0.Color = ColorSequence.new(Color3.fromHSV(v4, v5, v6));
        return;
    else
        if v0:IsA("Texture") then
            local v7, v8, v9 = v0.Color3:ToHSV();
            v9 = v9 * 0.4;
            v0.Color3 = Color3.fromHSV(v7, v8, v9);
        end;
        return;
    end;
end;