local v5 = {
    Weld = function(_, v1, v2, v3) --[[ Line: 3 ]] --[[ Name: Weld ]]
        local l_Weld_0 = Instance.new("Weld");
        l_Weld_0.Parent = v3 or v1;
        l_Weld_0.Part0 = v1;
        l_Weld_0.Part1 = v2;
        l_Weld_0.C0 = v1.CFrame:ToObjectSpace(v2.CFrame);
        return l_Weld_0;
    end
};
v5.weldModel = function(v6) --[[ Line: 12 ]] --[[ Name: weldModel ]]
    -- upvalues: v5 (copy)
    local l_PrimaryPart_0 = v6.PrimaryPart;
    local l_PrimaryPart_1 = v6.PrimaryPart;
    assert(l_PrimaryPart_1, "Model needs a PrimaryPart to weld!");
    for _, v10 in pairs(v6:GetDescendants()) do
        if v10:IsA("BasePart") and v10 ~= l_PrimaryPart_0 then
            v5.weld(l_PrimaryPart_1, v10);
        end;
    end;
    for _, v12 in pairs(v6:GetDescendants()) do
        if v12:IsA("BasePart") and v12 ~= l_PrimaryPart_0 then
            v12.Anchored = false;
        end;
    end;
    l_PrimaryPart_0.Anchored = true;
    l_PrimaryPart_0.CanCollide = false;
end;
v5.weldConstraintModel = function(v13) --[[ Line: 32 ]] --[[ Name: weldConstraintModel ]]
    local l_PrimaryPart_2 = v13.PrimaryPart;
    for _, v16 in pairs(v13:GetChildren()) do
        if v16:IsA("BasePart") and v16 ~= l_PrimaryPart_2 then
            local l_WeldConstraint_0 = Instance.new("WeldConstraint");
            l_WeldConstraint_0.Part0 = v16;
            l_WeldConstraint_0.Part1 = l_PrimaryPart_2;
            l_WeldConstraint_0.Parent = l_WeldConstraint_0.Part0;
        end;
    end;
    for _, v19 in pairs(v13:GetChildren()) do
        if v19:IsA("BasePart") then
            v19.Anchored = false;
        end;
    end;
end;
v5.weldAttachments = function(v20, v21) --[[ Line: 51 ]] --[[ Name: weldAttachments ]]
    local l_Weld_1 = Instance.new("Weld");
    l_Weld_1.Part0 = v20.Parent;
    l_Weld_1.Part1 = v21.Parent;
    l_Weld_1.C0 = v20.CFrame;
    l_Weld_1.C1 = v21.CFrame;
    l_Weld_1.Parent = v20.Parent;
    return l_Weld_1;
end;
v5.anchorModel = function(v23) --[[ Line: 62 ]] --[[ Name: anchorModel ]]
    for _, v25 in pairs(v23:GetDescendants()) do
        if v25:IsA("BasePart") then
            v25.Anchored = true;
        end;
    end;
end;
return v5;