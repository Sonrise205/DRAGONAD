return function(v0) --[[ Line: 1 ]]
    if v0:IsA("BasePart") then
        v0.Material = "SmoothPlastic";
        v0.Reflectance = 0.6;
        return;
    else
        if v0:IsA("Beam") then
            v0.LightInfluence = 1;
        end;
        return;
    end;
end;