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
v5.WeldModel = function(_, v7) --[[ Line: 12 ]] --[[ Name: WeldModel ]]
    -- upvalues: v5 (copy)
    local l_PrimaryPart_0 = v7.PrimaryPart;
    local l_PrimaryPart_1 = v7.PrimaryPart;
    assert(l_PrimaryPart_1, "Model needs a PrimaryPart to weld!");
    for _, v11 in pairs(v7:GetDescendants()) do
        if v11:IsA("BasePart") and v11 ~= l_PrimaryPart_0 then
            v5:Weld(l_PrimaryPart_1, v11);
        end;
    end;
    for _, v13 in pairs(v7:GetDescendants()) do
        if v13:IsA("BasePart") and v13 ~= l_PrimaryPart_0 then
            v13.Anchored = false;
        end;
    end;
    l_PrimaryPart_0.Anchored = true;
    l_PrimaryPart_0.CanCollide = false;
end;
v5.WeldConstraintModel = function(_, v15) --[[ Line: 32 ]] --[[ Name: WeldConstraintModel ]]
    local l_PrimaryPart_2 = v15.PrimaryPart;
    for _, v18 in pairs(v15:GetChildren()) do
        if v18:IsA("BasePart") and v18 ~= l_PrimaryPart_2 then
            local l_WeldConstraint_0 = Instance.new("WeldConstraint");
            l_WeldConstraint_0.Part0 = v18;
            l_WeldConstraint_0.Part1 = l_PrimaryPart_2;
            l_WeldConstraint_0.Parent = l_WeldConstraint_0.Part0;
        end;
    end;
    for _, v21 in pairs(v15:GetChildren()) do
        if v21:IsA("BasePart") and v21 ~= l_PrimaryPart_2 then
            v21.Anchored = false;
        end;
    end;
    l_PrimaryPart_2.Anchored = true;
    l_PrimaryPart_2.CanCollide = false;
end;
v5.WeldAttachments = function(_, v23, v24) --[[ Line: 53 ]] --[[ Name: WeldAttachments ]]
    local l_Weld_1 = Instance.new("Weld");
    l_Weld_1.Part0 = v23.Parent;
    l_Weld_1.Part1 = v24.Parent;
    l_Weld_1.C0 = v23.CFrame;
    l_Weld_1.C1 = v24.CFrame;
    l_Weld_1.Parent = v23.Parent;
    return l_Weld_1;
end;
v5.AnchorModel = function(_, v27) --[[ Line: 65 ]] --[[ Name: AnchorModel ]]
    for _, v29 in pairs(v27:GetDescendants()) do
        if v29:IsA("BasePart") then
            v29.Anchored = true;
        end;
    end;
end;
return v5;