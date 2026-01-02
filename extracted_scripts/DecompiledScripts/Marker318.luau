local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("MathUtils");
local v9 = {};
v9.__index = v9;
local v10 = l_ReplicatedStorage_0.Assets.BillboardGuis.Marker.MarkerGui:Clone();
local l_ContainerFrame_0 = v10.ContainerFrame;
v10.Parent = l_Players_0.LocalPlayer.PlayerGui;
local v12 = l_Sonar_0("PlayerWrapper").GetClient();
local l_HUDGui_0 = l_Players_0.LocalPlayer.PlayerGui:WaitForChild("HUDGui");
local v14 = {};
v9.new = function(v15) --[[ Line: 24 ]] --[[ Name: new ]]
    -- upvalues: v9 (copy), v14 (copy), v7 (copy), l_ReplicatedStorage_0 (copy), l_ContainerFrame_0 (copy)
    local v16 = setmetatable({}, v9);
    if not v15 then
        return {};
    else
        v16.Data = v15;
        v16.Root = v15.Root;
        if not v16.Root or v14[v16.Root] then
            return;
        else
            v16.Maid = v7.new();
            v16.Frame = l_ReplicatedStorage_0.Assets.BillboardGuis.Marker.Default:Clone();
            v16.Frame.Name = v15.Root:GetFullName();
            v16.Frame.UIScale.Scale = 0;
            v16.Frame.ImageLabel.Image = v16.Data.Image or "";
            v16.Frame.ImageLabel.ImageColor3 = v16.Data.Color or Color3.new(1, 1, 1);
            v16.Frame.ImageLabel.Size = v16.Data.ImageSize or UDim2.new(0.6, 0, 0.6, 0);
            v16.Frame.Parent = l_ContainerFrame_0;
            if v16.Data.Refreshes then
                v16.Position = nil;
            else
                v16.Position = v16.Root:GetPivot().p;
            end;
            if v16.Data.NameText then
                local l_NameText_0 = v16.Data.NameText;
                if v16.Data.PrefixText then
                    l_NameText_0 = v16.Data.PrefixText .. "\n" .. l_NameText_0;
                end;
                v16.Frame.RotateLabel.NameLabel.Text = l_NameText_0;
            end;
            if v16.Data.IconColor then
                v16.Frame.ImageLabel.ImageColor3 = v16.Data.IconColor;
            end;
            if v16.Data.Username then
                v16.Frame.RotateLabel.UsernameLabel.Text = v16.Data.Username;
            end;
            v16.Maid:GiveTask(v16.Frame);
            v14[v16.Root] = v16;
            v16:_fadeIn();
            if not v16.Data.IgnoreAutoDestroy and (type(v16.Data.Duration) ~= "boolean" or v16.Data.Duration) then
                task.delay(v16.Data.Duration or 8, function() --[[ Line: 78 ]]
                    -- upvalues: v16 (copy)
                    if v16.Destroyed then
                        return;
                    else
                        v16:_fadeOut();
                        return;
                    end;
                end);
            end;
            return v16;
        end;
    end;
end;
v9.Destroy = function(v18) --[[ Line: 90 ]] --[[ Name: Destroy ]]
    -- upvalues: v14 (copy)
    if v18.Data.FadeOutOnDestroy and not v18.FadedOut then
        v18:_fadeOut();
        return;
    else
        v18.Maid:Destroy();
        v18.Destroyed = true;
        v14[v18.Root] = nil;
        setmetatable(v18, nil);
        return;
    end;
end;
v9._fadeIn = function(v19) --[[ Line: 101 ]] --[[ Name: _fadeIn ]]
    -- upvalues: l_TweenService_0 (copy)
    v19.Visible = true;
    l_TweenService_0:Create(v19.Frame.UIScale, TweenInfo.new(0.75, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;
v9._fadeOut = function(v20) --[[ Line: 111 ]] --[[ Name: _fadeOut ]]
    -- upvalues: l_TweenService_0 (copy)
    v20.FadedOut = true;
    v20.Visible = false;
    local v21 = l_TweenService_0:Create(v20.Frame.UIScale, TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.In), {
        Scale = 0
    });
    v21:Play();
    local v22 = nil;
    v22 = v21.Completed:Connect(function() --[[ Line: 121 ]]
        -- upvalues: v20 (copy), v22 (ref)
        if v20.Destroy then
            v20:Destroy();
        end;
        v22:Disconnect();
    end);
end;
v9.GetGuiInset = function(_) --[[ Line: 129 ]] --[[ Name: GetGuiInset ]]
    -- upvalues: l_HUDGui_0 (copy)
    return l_HUDGui_0.BottomFrame.HotbarContainerFrame.AbsoluteSize.Y;
end;
v9.Update = function(v24) --[[ Line: 133 ]] --[[ Name: Update ]]
    -- upvalues: l_CurrentCamera_0 (copy), v12 (copy), v8 (copy)
    local l_ViewportSize_0 = l_CurrentCamera_0.ViewportSize;
    local v26 = v24.Position or v24.Root:GetPivot().p;
    local v27 = math.ceil(((v12.PrimaryPart and v12.PrimaryPart.Position or l_CurrentCamera_0.CFrame.p) - v26).Magnitude);
    local v28 = v27 < 100;
    local v29 = v27 < 200;
    local v30 = 1;
    if v27 < 50 then
        if not v24.Data.IgnoreAutoDestroy then
            v24:Destroy();
            return;
        end;
    else
        v30 = math.clamp(v8.map(v27, 500, 50, 0.85, 1.5), 0.85, 1.5);
    end;
    local l__checkVisibility_0 = v24.Data._checkVisibility;
    local v32 = nil;
    v32 = not l__checkVisibility_0 or l__checkVisibility_0();
    if not v32 then
        v24.Frame.Visible = false;
    elseif l__checkVisibility_0 and v32 then
        v24.Frame.Visible = true;
    end;
    local v33, v34 = l_CurrentCamera_0:WorldToScreenPoint(v26);
    local l_X_0 = v33.X;
    local l_Y_0 = v33.Y;
    if not v34 then
        local v37 = Vector2.new(l_ViewportSize_0.X / 2, l_ViewportSize_0.Y / 2);
        local v38 = Vector2.new(v33.X, v33.Y) - v37;
        v38 = v33.Z < 0 and -v38 or v38;
        local v39 = math.atan2(v38.Y, v38.X);
        local v40 = l_ViewportSize_0.X * 0.26;
        local v41 = l_ViewportSize_0.Y * 0.27;
        l_X_0 = v37.X + math.cos(v39) * v40;
        l_Y_0 = v37.Y + math.sin(v39) * v41;
        v24.Frame.Position = UDim2.fromOffset(l_X_0, l_Y_0);
        v24.Frame.RotateLabel.Rotation = math.deg(v39) + 90;
        v24.Frame.RotateLabel.Arrow.Visible = true;
        v24.Frame.RotateLabel.NameLabel.Visible = false;
        v24.Frame.RotateLabel.UsernameLabel.Visible = false;
        v24.Frame.RotateLabel.TextLabel.Text = "";
    else
        if v24.Data.NameText then
            v24.Frame.RotateLabel.NameLabel.Visible = v29;
        else
            v24.Frame.RotateLabel.TextLabel.Text = v27;
        end;
        if v24.Data.Username then
            v24.Frame.RotateLabel.UsernameLabel.Visible = v28;
        end;
        v24.Frame.RotateLabel.Arrow.Visible = false;
        v24.Frame.RotateLabel.Rotation = 0;
    end;
    if v24.Visible then
        v24.Frame.UIScale.Scale = v8.lerp(v24.Frame.UIScale.Scale, v30, 0.1);
    end;
    v24.Frame.Position = UDim2.fromOffset(l_X_0, l_Y_0);
end;
v9.Clear = function(_) --[[ Line: 207 ]] --[[ Name: Clear ]]
    -- upvalues: v14 (copy)
    for _, v44 in pairs(v14) do
        if not v44.Data.IgnoreAutoDestroy then
            v44:Destroy();
        end;
    end;
end;
v9.GetMarkers = function() --[[ Line: 216 ]] --[[ Name: GetMarkers ]]
    -- upvalues: v14 (copy)
    return v14;
end;
v9.GetMarkerFor = function(v45) --[[ Line: 220 ]] --[[ Name: GetMarkerFor ]]
    -- upvalues: v14 (copy)
    return v14[v45];
end;
l_RunService_0.RenderStepped:Connect(function() --[[ Line: 224 ]]
    -- upvalues: v14 (copy)
    for _, v47 in pairs(v14) do
        v47:Update();
    end;
end);
v6.AddFrame(l_ContainerFrame_0, {
    HUD = true, 
    TweenAnimation = false, 
    KeepPosition = true
});
return v9;