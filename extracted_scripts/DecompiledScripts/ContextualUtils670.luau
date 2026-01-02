local v0 = {};
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("MathUtils");
local v11 = l_Sonar_0("BeamService");
local v12 = l_Sonar_0("InputTypeDetector");
local v13 = l_Sonar_0("Constants");
local v14 = CFrame.Angles(0, -1.5707963267948966, 0);
local v15 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1, true);
local v16 = 5 + v15.Time * v15.RepeatCount;
local v17 = {
    Mounted = 12, 
    Dismounted = 5
};
local l_Neon_0 = Enum.Material.Neon;
local v19 = {
    Up = 0, 
    Right = 90, 
    Down = 180, 
    Left = 270
};
local v20 = {
    Up = Vector2.new(0.5, 0), 
    Right = Vector2.new(1, 0.5), 
    Down = Vector2.new(0.5, 1), 
    Left = Vector2.new(0, 0.5)
};
local v21 = Color3.fromRGB(76, 139, 33);
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v23 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContextualGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ContextualGui");
local l_ViewportFrame_0 = l_ContextualGui_0:WaitForChild("ArrowFrame"):WaitForChild("ViewportFrame");
local l_Position_0 = l_ContextualGui_0.ArrowFrame.Position;
local l_Camera_0 = Instance.new("Camera");
l_Camera_0.FieldOfView = 35;
l_Camera_0.Parent = l_ViewportFrame_0;
l_ViewportFrame_0.CurrentCamera = l_Camera_0;
local v28 = v9.new();
local v29 = v9.new();
local l_WorldspaceArrow_0 = l_ReplicatedStorage_0.Assets.Models.WorldspaceArrow;
local l_Size_0 = l_WorldspaceArrow_0.Size;
local l_NumberValue_0 = Instance.new("NumberValue");
local v33 = nil;
local v34 = nil;
local l_DefaultArrow_0 = l_ContextualGui_0.DefaultArrow;
local function v36(v37) --[[ Line: 82 ]] --[[ Name: isActuallyVisible ]]
    -- upvalues: l_LocalPlayer_0 (copy), v36 (copy)
    if v37 == nil then
        return false;
    elseif v37.ClassName == "PlayerGui" or v37.ClassName == "Folder" and v37.Parent and v37.Parent == l_LocalPlayer_0.PlayerGui then
        return true;
    elseif v37:IsA("LayerCollector") and v37.Enabled then
        return v36(v37.Parent);
    elseif v37:IsA("GuiObject") and v37.Visible then
        return v36(v37.Parent);
    else
        return false;
    end;
end;
local function _(v38) --[[ Line: 102 ]] --[[ Name: getPositionFromPointTo ]]
    if typeof(v38) == "Instance" then
        if v38:IsA("Attachment") then
            return v38.WorldPosition;
        else
            return v38.Position;
        end;
    else
        return v38;
    end;
end;
local function v45(v40, v41) --[[ Line: 115 ]] --[[ Name: createBeam ]]
    -- upvalues: l_CurrentCamera_0 (copy), v23 (copy)
    local l_Beam_0 = Instance.new("Beam");
    l_Beam_0.Enabled = true;
    l_Beam_0.Texture = "rbxassetid://11588708283";
    l_Beam_0.TextureMode = Enum.TextureMode.Static;
    l_Beam_0.LightEmission = 1;
    l_Beam_0.LightInfluence = 0;
    l_Beam_0.Transparency = NumberSequence.new(0.5);
    l_Beam_0.FaceCamera = true;
    l_Beam_0.Parent = l_CurrentCamera_0;
    v41:GiveTask(l_Beam_0);
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Parent = v23.PrimaryPart;
    v41:GiveTask(l_Attachment_0);
    local l_Attachment_1 = Instance.new("Attachment");
    v41:GiveTask(l_Attachment_1);
    if typeof(v40) == "Instance" then
        l_Attachment_1.Parent = v40;
    elseif typeof(v40) == "Vector3" then
        l_Attachment_1.Parent = workspace.Terrain;
        l_Attachment_1.WorldPosition = v40;
    elseif typeof(v40.Beam) == "Instance" then
        l_Attachment_1.Parent = v40.Beam;
    elseif typeof(v40.Beam) == "Vector3" then
        l_Attachment_1.Parent = workspace.Terrain;
        l_Attachment_1.WorldPosition = v40.Beam;
    else
        l_Attachment_1.Parent = workspace.Terrain;
        l_Attachment_1.WorldPosition = if typeof(v40) == "Instance" then if v40:IsA("Attachment") then v40.WorldPosition else v40.Position else v40;
    end;
    l_Beam_0.Attachment0 = l_Attachment_0;
    l_Beam_0.Attachment1 = l_Attachment_1;
    return l_Beam_0;
end;
v0.SetWorldspacePointTo = function(v46, v47) --[[ Line: 156 ]] --[[ Name: SetWorldspacePointTo ]]
    -- upvalues: v28 (copy), v33 (ref), l_WorldspaceArrow_0 (copy), v45 (copy), v29 (copy), v21 (copy), l_Neon_0 (copy), l_CurrentCamera_0 (copy), l_RunService_0 (copy), v23 (copy), v16 (copy), l_TweenService_0 (copy), l_NumberValue_0 (copy), v15 (copy), v10 (copy), v13 (copy), v17 (copy), l_Size_0 (copy), v14 (copy), v0 (copy)
    v28:DoCleaning();
    if not v46 then
        v33 = nil;
        l_WorldspaceArrow_0.Parent = script;
        return;
    else
        v47 = v47 or {};
        v33 = v46;
        local v48 = v47.Beam and v45(v46, v29);
        local v49 = 0;
        l_WorldspaceArrow_0.Color = v47.Color or v21;
        l_WorldspaceArrow_0.Material = v47.Material or l_Neon_0;
        l_WorldspaceArrow_0.Transparency = 0;
        l_WorldspaceArrow_0.Parent = l_CurrentCamera_0;
        v28:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 177 ]]
            -- upvalues: v23 (ref), v46 (copy), v49 (ref), v16 (ref), l_TweenService_0 (ref), l_NumberValue_0 (ref), v15 (ref), v47 (ref), l_WorldspaceArrow_0 (ref), v10 (ref), v48 (copy), v13 (ref), v17 (ref), l_Size_0 (ref), v14 (ref)
            if not v23.PrimaryPart then
                return;
            else
                local l_v46_0 = v46;
                local v51 = if typeof(l_v46_0) == "Instance" then if l_v46_0:IsA("Attachment") then l_v46_0.WorldPosition else l_v46_0.Position else l_v46_0;
                if tick() - v49 >= v16 then
                    v49 = tick();
                    l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(), {
                        Value = 0
                    }):Play();
                    l_TweenService_0:Create(l_NumberValue_0, v15, {
                        Value = 1.5
                    }):Play();
                end;
                if not v47.AlwaysVisible then
                    l_v46_0 = (v51 - l_WorldspaceArrow_0.CFrame.p).Magnitude + 0.25;
                    l_v46_0 = v10.map(l_v46_0, v47.MinRange or 5, v47.MaxRange or 20, v47.MaxTransparency or 0, 1);
                    l_WorldspaceArrow_0.Transparency = math.clamp(1 - l_v46_0, 0, 1);
                    if v48 then
                        v48.Transparency = NumberSequence.new((math.clamp(1 - l_v46_0, 0.5, 1)));
                    end;
                end;
                l_v46_0 = v47.DistanceFromCharacter or v13.GetMountedEntity() and v17.Mounted or v17.Dismounted;
                l_WorldspaceArrow_0.Size = v47.Size and l_Size_0 * v47.Size or v13.GetMountedEntity() and l_Size_0 * 2 or l_Size_0;
                l_WorldspaceArrow_0.CFrame = CFrame.new(v23.PrimaryPart.CFrame.p, v51) * CFrame.new(0, v47.YOffset or -3, -(l_v46_0 + l_NumberValue_0.Value)) * v14;
                return;
            end;
        end));
        if v47.Wait then
            task.delay(v47.Wait, function() --[[ Line: 222 ]]
                -- upvalues: v0 (ref), v46 (copy)
                if v0.IsWorldspacePointTo(v46) then
                    v0.SetWorldspacePointTo();
                end;
            end);
        end;
        return;
    end;
end;
v0.SetGuiWorldspacePointTo = function(v52, v53) --[[ Line: 231 ]] --[[ Name: SetGuiWorldspacePointTo ]]
    -- upvalues: v29 (copy), v34 (ref), l_TweenService_0 (copy), l_ViewportFrame_0 (copy), v45 (copy), v8 (copy), l_ContextualGui_0 (copy), l_Position_0 (copy), v21 (copy), l_Neon_0 (copy), l_RunService_0 (copy), l_Camera_0 (copy), l_CurrentCamera_0 (copy)
    v29:DoCleaning();
    if not v52 then
        v34 = nil;
        l_TweenService_0:Create(l_ViewportFrame_0, TweenInfo.new(0.5), {
            Size = UDim2.new(0, 0, 0, 0)
        }):Play();
        return;
    else
        v34 = v52;
        v53 = v53 or {};
        if v53.Beam then
            v45(v52, v29);
        end;
        l_ViewportFrame_0.Size = UDim2.new(0, 0, 0, 0);
        local v54 = v8.getFrameFromInstance(l_ContextualGui_0.ArrowFrame);
        v54.OpenPosition = v53.GuiPosition or l_Position_0;
        l_ContextualGui_0.ArrowFrame.Position = v54.OpenPosition;
        l_ViewportFrame_0.Visible = true;
        l_TweenService_0:Create(l_ViewportFrame_0, TweenInfo.new(0.75, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, 0, 1, 0)
        }):Play();
        l_ViewportFrame_0.Arrow.Color = v53.Color or v21;
        l_ViewportFrame_0.Arrow.Material = v53.Material or l_Neon_0;
        l_ViewportFrame_0.Parent.TextLabel.Text = v53.Text or "";
        l_ViewportFrame_0.Parent.TextLabel.TextColor3 = l_ViewportFrame_0.Arrow.Color;
        l_ViewportFrame_0.Parent.TextLabel.Visible = v53.Text ~= nil;
        v29:GiveTask(function() --[[ Line: 267 ]]
            -- upvalues: l_ViewportFrame_0 (ref)
            l_ViewportFrame_0.Parent.TextLabel.Visible = false;
        end);
        v29:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 271 ]]
            -- upvalues: v52 (copy), l_Camera_0 (ref), l_CurrentCamera_0 (ref), l_ViewportFrame_0 (ref)
            local l_v52_0 = v52;
            local v56 = if typeof(l_v52_0) == "Instance" then if l_v52_0:IsA("Attachment") then l_v52_0.WorldPosition else l_v52_0.Position else l_v52_0;
            l_Camera_0.CFrame = l_CurrentCamera_0.CFrame;
            l_ViewportFrame_0.Arrow.CFrame = CFrame.new((l_CurrentCamera_0.CFrame * CFrame.new(0, 0, -10)).p, v56) * CFrame.Angles(0, -1.5707963267948966, 0);
        end));
        return;
    end;
end;
v0.SetVerticalWorldspaceArrow = function(v57) --[[ Line: 281 ]] --[[ Name: SetVerticalWorldspaceArrow ]]
    -- upvalues: v9 (copy), v45 (copy), l_WorldspaceArrow_0 (copy), v21 (copy), l_Neon_0 (copy), l_CurrentCamera_0 (copy), l_TweenService_0 (copy)
    local v58 = v9.new();
    if v57.Beam then
        v45(v57, v58);
    end;
    local v59 = l_WorldspaceArrow_0:Clone();
    v59.Color = v57.Color or v21;
    v59.Material = v57.Material or l_Neon_0;
    v59.Size = v57.Size or v59.Size;
    v59.Position = v57.StartPosition;
    v59.Orientation = v57.StartOrientation;
    v59.Parent = l_CurrentCamera_0;
    l_TweenService_0:Create(v59, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Position = v57.StartPosition - v57.DownPosition
    }):Play();
    l_TweenService_0:Create(v59, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Orientation = v57.TargetOrientation
    }):Play();
    v58:GiveTask(v59.AncestryChanged:Once(function() --[[ Line: 308 ]]
        -- upvalues: v58 (copy)
        v58:Destroy();
    end));
    return v59;
end;
v0.HasWorldspacePointTo = function() --[[ Line: 315 ]] --[[ Name: HasWorldspacePointTo ]]
    -- upvalues: v33 (ref)
    return v33;
end;
v0.IsWorldspacePointTo = function(v60) --[[ Line: 319 ]] --[[ Name: IsWorldspacePointTo ]]
    -- upvalues: v33 (ref)
    return v33 == v60;
end;
v0.HasGuiWorldspacePointTo = function() --[[ Line: 323 ]] --[[ Name: HasGuiWorldspacePointTo ]]
    -- upvalues: v34 (ref)
    return v34;
end;
v0.IsGuiWorldspacePointTo = function(v61) --[[ Line: 327 ]] --[[ Name: IsGuiWorldspacePointTo ]]
    -- upvalues: v34 (ref)
    return v34 == v61;
end;
v0.SetGuiPointTo = function(v62) --[[ Line: 331 ]] --[[ Name: SetGuiPointTo ]]
    -- upvalues: l_DefaultArrow_0 (copy), v19 (copy), l_CollectionService_0 (copy), v20 (copy), v45 (copy), v29 (copy), l_RunService_0 (copy), v36 (copy), l_ContextualGui_0 (copy), v12 (copy)
    local l_Direction_0 = v62.Direction;
    local l_Offset_0 = v62.Offset;
    local v65 = l_DefaultArrow_0:Clone();
    local l_Size_1 = v65.Size;
    local l_ImageLabel_0 = v65.ImageContainer.ImageLabel;
    v65.ImageContainer.Rotation = v19[l_Direction_0] + 180;
    l_CollectionService_0:AddTag(l_ImageLabel_0, "PointingArrow");
    v65.AnchorPoint = v20[l_Direction_0];
    local v68 = nil;
    if v62.Beam then
        v68 = v45(v62, v29);
    end;
    local function _() --[[ Line: 349 ]] --[[ Name: getGuiElement ]]
        -- upvalues: v62 (copy)
        if v62.ParentFrame then
            local l_FirstChild_0 = v62.ParentFrame:FindFirstChild(v62.WaitingElement);
            if l_FirstChild_0 then
                return v62.ChildElement and l_FirstChild_0:FindFirstChild(v62.ChildElement) or l_FirstChild_0;
            else
                return;
            end;
        else
            return v62.GuiElement;
        end;
    end;
    local v76 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 361 ]]
        -- upvalues: v62 (copy), l_Direction_0 (copy), v65 (copy), l_Offset_0 (copy), v36 (ref)
        local v71;
        if v62.ParentFrame then
            local l_FirstChild_1 = v62.ParentFrame:FindFirstChild(v62.WaitingElement);
            v71 = if l_FirstChild_1 then v62.ChildElement and l_FirstChild_1:FindFirstChild(v62.ChildElement) or l_FirstChild_1 else nil;
        else
            v71 = v62.GuiElement;
        end;
        if v71 then
            local l_AbsolutePosition_0 = v71.AbsolutePosition;
            local l_AbsoluteSize_0 = v71.AbsoluteSize;
            if l_Direction_0 == "Up" then
                v65.Position = UDim2.new(0, l_AbsolutePosition_0.X + l_AbsoluteSize_0.X / 2, 0, l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y - l_Offset_0);
            elseif l_Direction_0 == "Right" then
                v65.Position = UDim2.new(0, l_AbsolutePosition_0.X + l_Offset_0, 0, l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y / 2);
            elseif l_Direction_0 == "Down" then
                v65.Position = UDim2.new(0, l_AbsolutePosition_0.X + l_AbsoluteSize_0.X / 2, 0, l_AbsolutePosition_0.Y + l_Offset_0);
            elseif l_Direction_0 == "Left" then
                v65.Position = UDim2.new(0, l_AbsolutePosition_0.X + l_AbsoluteSize_0.X - l_Offset_0, 0, l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y / 2);
            end;
        end;
        if v62.NextElement then
            local v75 = type(v62.NextElement) == "function";
            if v75 and not v62.NextElement() or not v75 and v36(v62.NextElement) then
                v65.Visible = false;
                return;
            end;
        end;
        if v62.CheckVisibility then
            v65.Visible = v62.CheckVisibility();
            return;
        else
            v65.Visible = v36(v71);
            return;
        end;
    end);
    v65.Parent = l_ContextualGui_0;
    local function v77() --[[ Line: 397 ]] --[[ Name: setSize ]]
        -- upvalues: v65 (copy), v12 (ref), l_Size_1 (copy)
        v65.Size = v12.IsMobileInputType() and UDim2.new(l_Size_1.X.Scale * 0.6, l_Size_1.X.Offset * 0.6, l_Size_1.Y.Scale * 0.6, l_Size_1.Y.Offset * 0.6) or l_Size_1;
    end;
    local v78 = v12.InputTypeChanged:Connect(v77);
    v65.Size = v12.IsMobileInputType() and UDim2.new(l_Size_1.X.Scale * 0.6, l_Size_1.X.Offset * 0.6, l_Size_1.Y.Scale * 0.6, l_Size_1.Y.Offset * 0.6) or l_Size_1;
    local function v79() --[[ Line: 403 ]]
        -- upvalues: v76 (copy), v78 (copy), l_CollectionService_0 (ref), l_ImageLabel_0 (copy), v65 (copy), v68 (ref)
        v76:Disconnect();
        v78:Disconnect();
        l_CollectionService_0:RemoveTag(l_ImageLabel_0, "PointingArrow");
        v65:Destroy();
        if v68 then
            v68:Destroy();
        end;
    end;
    if v62.Delay then
        task.delay(v62.Delay, v79);
    end;
    return v79;
end;
for v80, v81 in v11 do
    if not v0[v80] then
        v0[v80] = v81;
    end;
end;
l_CollectionService_0:GetInstanceAddedSignal("PointingArrow"):Connect(function(v82) --[[ Line: 426 ]]
    -- upvalues: l_CollectionService_0 (copy), l_TweenService_0 (copy)
    while l_CollectionService_0:HasTag(v82, "PointingArrow") do
        local v83 = l_TweenService_0:Create(v82, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.5, 0, 0.25, 0)
        });
        v83:Play();
        v83.Completed:Wait();
        local v84 = l_TweenService_0:Create(v82, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Position = UDim2.new(0.5, 0, 0, 0)
        });
        v84:Play();
        v84.Completed:Wait();
    end;
end);
v8.AddFrame(l_ContextualGui_0.ArrowFrame, {
    HUD = true, 
    TweenAnimation = false, 
    KeepPosition = true
});
return v0;