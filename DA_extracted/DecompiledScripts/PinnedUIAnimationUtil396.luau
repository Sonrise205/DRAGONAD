local v0 = {};
local l_TweenService_0 = game:GetService("TweenService");
local v2 = Color3.fromRGB(136, 217, 42);
local v3 = Color3.fromRGB(0, 56, 37);
local v4 = Color3.fromRGB(90, 217, 21);
local v5 = Color3.fromRGB(53, 44, 67);
v0.animateProgressLabel = function(v6, v7) --[[ Line: 25 ]] --[[ Name: animateProgressLabel ]]
    -- upvalues: v2 (copy), v3 (copy), l_TweenService_0 (copy)
    v7 = v7 or {};
    local v8 = v7.textColor or v2;
    local v9 = v7.strokeColor or v3;
    local v10 = v7.animationTime or 0.7;
    local v11 = v6:Clone();
    v11.TextColor3 = v8;
    v11.TextStrokeColor3 = v9;
    v11.Position = UDim2.new(0.5, 0, 0.5, 0);
    v11.Size = UDim2.new(1, 0, 1, 0);
    v11.ZIndex = v6.ZIndex + 1;
    v11.Parent = v6;
    local v12 = l_TweenService_0:Create(v11, TweenInfo.new(v10), {
        Size = UDim2.new(1.5, 0, 1.5, 0), 
        TextTransparency = 1, 
        TextStrokeTransparency = 1
    });
    local v13 = v12.Completed:Once(function() --[[ Line: 47 ]]
        -- upvalues: v11 (copy)
        v11:Destroy();
    end);
    v12:Play();
    return v13;
end;
v0.animateBackgroundFlash = function(v14, v15) --[[ Line: 66 ]] --[[ Name: animateBackgroundFlash ]]
    -- upvalues: v4 (copy), v5 (copy), l_TweenService_0 (copy)
    v15 = v15 or {};
    local v16 = v15.flashColor or v4;
    local v17 = v15.returnColor or v5;
    local v18 = v15.flashTime or 0.25;
    local v19 = v15.fadeTime or 0.35;
    local v20 = l_TweenService_0:Create(v14, TweenInfo.new(v18, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        ImageColor3 = v16
    });
    v20:Play();
    return v20.Completed:Once(function() --[[ Line: 81 ]]
        -- upvalues: l_TweenService_0 (ref), v14 (copy), v19 (copy), v17 (copy)
        l_TweenService_0:Create(v14, TweenInfo.new(v19), {
            ImageColor3 = v17
        }):Play();
    end);
end;
v0.animateProgressUpdate = function(v21, v22, v23) --[[ Line: 100 ]] --[[ Name: animateProgressUpdate ]]
    -- upvalues: v0 (copy)
    v23 = v23 or {};
    local v24 = {};
    table.insert(v24, (v0.animateProgressLabel(v21, {
        textColor = v23.textColor, 
        strokeColor = v23.strokeColor, 
        animationTime = v23.animationTime
    })));
    if not v23.skipBackgroundAnimation then
        table.insert(v24, (v0.animateBackgroundFlash(v22, {
            flashColor = v23.flashColor, 
            returnColor = v23.returnColor, 
            flashTime = v23.flashTime, 
            fadeTime = v23.fadeTime
        })));
    end;
    return v24;
end;
v0.animateExpandCollapse = function(v25, v26) --[[ Line: 138 ]] --[[ Name: animateExpandCollapse ]]
    -- upvalues: l_TweenService_0 (copy)
    v26 = v26 or {};
    local v27 = v26.expanded ~= false;
    local v28 = v26.animationTime or 0.3;
    local v29 = v26.staggerDelay or 0;
    local v30 = {};
    if v27 then
        v30.BackgroundTransparency = 0;
        v30.Size = v25.Size;
    else
        v30.BackgroundTransparency = 1;
    end;
    local v31 = l_TweenService_0:Create(v25, TweenInfo.new(v28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false, v29), v30);
    v31:Play();
    return v31.Completed:Once(function() --[[ Line: 160 ]]
        -- upvalues: v25 (copy), v27 (copy)
        v25.Visible = v27;
    end);
end;
v0.animateDropdownRotation = function(v32, v33) --[[ Line: 175 ]] --[[ Name: animateDropdownRotation ]]
    -- upvalues: l_TweenService_0 (copy)
    v33 = v33 or {};
    local v34 = v33.targetRotation or 0;
    local v35 = v33.animationTime or 0.25;
    local v36 = v33.easingStyle or Enum.EasingStyle.Quart;
    local v37 = l_TweenService_0:Create(v32, TweenInfo.new(v35, v36, Enum.EasingDirection.Out), {
        Rotation = v34
    });
    v37:Play();
    return v37;
end;
v0.animateContainerSlide = function(v38, v39) --[[ Line: 202 ]] --[[ Name: animateContainerSlide ]]
    -- upvalues: l_TweenService_0 (copy)
    v39 = v39 or {};
    local v40 = v39.open ~= false;
    local v41 = v39.animationTime or 0.25;
    local v42 = v39.openPosition or UDim2.new(0, 0, 0, 0);
    local v43 = v39.closePosition or UDim2.new(0, 0, -1, 0);
    local v44 = v40 and v42 or v43;
    local v45 = l_TweenService_0:Create(v38, TweenInfo.new(v41, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Position = v44
    });
    v45:Play();
    return v45;
end;
return v0;