return function() --[[ Line: 3 ]]
    local l_ScreenGui_0 = Instance.new("ScreenGui");
    l_ScreenGui_0.Name = "SoftShutdownGui";
    l_ScreenGui_0.DisplayOrder = 600;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.BackgroundColor3 = Color3.fromRGB(22, 22, 22);
    l_Frame_0.Position = UDim2.new(-0.5, 0, -0.5, 0);
    l_Frame_0.Size = UDim2.new(2, 0, 2, 0);
    l_Frame_0.ZIndex = 9;
    l_Frame_0.Parent = l_ScreenGui_0;
    local v2 = {
        BackgroundTransparency = 1, 
        ZIndex = 10, 
        Font = "FredokaOne", 
        TextScaled = true, 
        TextColor3 = Color3.fromRGB(255, 255, 255), 
        TextStrokeColor3 = Color3.fromRGB(23, 5, 59), 
        TextStrokeTransparency = 0, 
        Parent = l_Frame_0, 
        AnchorPoint = Vector2.new(0, 0)
    };
    local function v9(v3) --[[ Line: 32 ]] --[[ Name: CreateTextLabel ]]
        -- upvalues: v2 (copy)
        local l_TextLabel_0 = Instance.new("TextLabel");
        for v5, _ in pairs(v3) do
            l_TextLabel_0[v5] = v3[v5];
        end;
        for v7, v8 in pairs(v2) do
            l_TextLabel_0[v7] = v3[v7] or v8;
        end;
        return l_TextLabel_0;
    end;
    local v10 = v9({
        Text = "ATTENTION", 
        TextColor3 = Color3.fromRGB(255, 255, 255), 
        TextStrokeColor3 = Color3.fromRGB(65, 10, 13), 
        Position = UDim2.new(0.25, 0, 0.4, 0), 
        Size = UDim2.new(0.5, 0, 0.1, 0)
    });
    v9({
        Text = "ATTENTION", 
        TextColor3 = Color3.fromRGB(65, 10, 13), 
        TextStrokeColor3 = Color3.fromRGB(65, 10, 13), 
        Position = UDim2.new(0.5, 0, 0.525, 0), 
        Size = UDim2.new(1, 0, 1, 0), 
        AnchorPoint = Vector2.new(0.5, 0.5), 
        Parent = v10, 
        ZIndex = 9
    });
    local l_UIGradient_0 = Instance.new("UIGradient");
    l_UIGradient_0.Rotation = -90;
    l_UIGradient_0.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 145, 1)), 
        ColorSequenceKeypoint.new(0.71, Color3.fromRGB(254, 207, 58)), 
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 217, 67))
    });
    l_UIGradient_0.Parent = v10;
    local v12 = v9({
        Text = "Dragon Adventures is being updated!", 
        TextColor3 = Color3.fromRGB(255, 255, 255), 
        TextStrokeColor3 = Color3.fromRGB(23, 5, 59), 
        Position = UDim2.new(0.25, 0, 0.475, 0), 
        Size = UDim2.new(0.5, 0, 0.05, 0)
    });
    v9({
        Text = "Dragon Adventures is being updated!", 
        TextColor3 = Color3.fromRGB(23, 5, 59), 
        TextStrokeColor3 = Color3.fromRGB(23, 5, 59), 
        Position = UDim2.new(0.5, 0, 0.525, 0), 
        Size = UDim2.new(1, 0, 1, 0), 
        AnchorPoint = Vector2.new(0.5, 0.5), 
        Parent = v12, 
        ZIndex = 9
    });
    local v13 = v9({
        Text = "Please wait...", 
        TextColor3 = Color3.fromRGB(255, 255, 255), 
        TextStrokeColor3 = Color3.fromRGB(23, 5, 59), 
        Position = UDim2.new(0.25, 0, 0.55, 0), 
        Size = UDim2.new(0.5, 0, 0.03, 0)
    });
    v9({
        Text = "Please wait...", 
        TextColor3 = Color3.fromRGB(23, 5, 59), 
        TextStrokeColor3 = Color3.fromRGB(23, 5, 59), 
        Position = UDim2.new(0.5, 0, 0.525, 0), 
        Size = UDim2.new(1, 0, 1, 0), 
        AnchorPoint = Vector2.new(0.5, 0.5), 
        Parent = v13, 
        ZIndex = 9
    });
    return l_ScreenGui_0, l_Frame_0;
end;