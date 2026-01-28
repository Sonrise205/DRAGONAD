local l_RunService_0 = game:GetService("RunService");
local l_TextService_0 = game:GetService("TextService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Terrain_0 = l_Workspace_0.Terrain;
local v4 = Color3.new(1, 0, 0);
local v5 = {
    _defaultColor = v4
};
v5.setColor = function(v6) --[[ Line: 17 ]] --[[ Name: setColor ]]
    -- upvalues: v5 (copy)
    v5._defaultColor = v6;
end;
v5.resetColor = function() --[[ Line: 21 ]] --[[ Name: resetColor ]]
    -- upvalues: v5 (copy), v4 (copy)
    v5._defaultColor = v4;
end;
v5.setRandomColor = function() --[[ Line: 26 ]] --[[ Name: setRandomColor ]]
    -- upvalues: v5 (copy)
    v5.setColor(Color3.fromHSV(math.random(), 0.5 + 0.5 * math.random(), 1));
end;
v5.ray = function(v7, v8, v9, v10, v11) --[[ Line: 36 ]] --[[ Name: ray ]]
    -- upvalues: v5 (copy)
    assert(typeof(v7) == "Ray");
    v8 = v8 or v5._defaultColor;
    v9 = v9 or v5.getDefaultParent();
    v10 = v10 or 0.2;
    v11 = v11 or 0.2;
    local v12 = v7.Origin + v7.Direction / 2;
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Material = Enum.Material.ForceField;
    l_Part_0.Anchored = true;
    l_Part_0.Archivable = false;
    l_Part_0.CanCollide = false;
    l_Part_0.CastShadow = false;
    l_Part_0.CFrame = CFrame.new(v12, v7.Origin + v7.Direction) * CFrame.Angles(1.5707963267948966, 0, 0);
    l_Part_0.Color = v8;
    l_Part_0.Name = "DebugRay";
    l_Part_0.Shape = Enum.PartType.Cylinder;
    l_Part_0.Size = Vector3.new(v11, v7.Direction.Magnitude, v11);
    l_Part_0.TopSurface = Enum.SurfaceType.Smooth;
    l_Part_0.Transparency = 0.5;
    local l_Part_1 = Instance.new("Part");
    l_Part_1.Anchored = true;
    l_Part_1.Archivable = false;
    l_Part_1.CanCollide = false;
    l_Part_1.CastShadow = false;
    l_Part_1.CFrame = CFrame.new(v7.Origin, v7.Origin + v7.Direction);
    l_Part_1.Transparency = 1;
    l_Part_1.Size = Vector3.new(1, 1, 1, 0);
    l_Part_1.Parent = l_Part_0;
    local l_LineHandleAdornment_0 = Instance.new("LineHandleAdornment");
    l_LineHandleAdornment_0.Length = v7.Direction.Magnitude;
    l_LineHandleAdornment_0.Thickness = 5 * v11;
    l_LineHandleAdornment_0.ZIndex = 3;
    l_LineHandleAdornment_0.Color3 = v8;
    l_LineHandleAdornment_0.AlwaysOnTop = true;
    l_LineHandleAdornment_0.Transparency = 0;
    l_LineHandleAdornment_0.Adornee = l_Part_1;
    l_LineHandleAdornment_0.Parent = l_Part_1;
    local l_SpecialMesh_0 = Instance.new("SpecialMesh");
    l_SpecialMesh_0.Scale = Vector3.new(0, 1, 0, 0) + Vector3.new(v10, 0, v10) / v11;
    l_SpecialMesh_0.Parent = l_Part_0;
    l_Part_0.Parent = v9;
    return l_Part_0;
end;
v5.text = function(v17, v18, v19) --[[ Line: 89 ]] --[[ Name: text ]]
    -- upvalues: l_Terrain_0 (copy), v5 (copy)
    if typeof(v17) == "Vector3" then
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.WorldPosition = v17;
        l_Attachment_0.Parent = l_Terrain_0;
        l_Attachment_0.Name = "DebugTextAttachment";
        v5._textOnAdornee(l_Attachment_0, v18, v19);
        return l_Attachment_0;
    elseif typeof(v17) == "Instance" then
        return v5._textOnAdornee(v17, v18, v19);
    else
        error("Bad adornee");
        return;
    end;
end;
v5._textOnAdornee = function(v21, v22, v23) --[[ Line: 106 ]] --[[ Name: _textOnAdornee ]]
    -- upvalues: v5 (copy), l_TextService_0 (copy)
    local l_BillboardGui_0 = Instance.new("BillboardGui");
    l_BillboardGui_0.Name = "DebugBillboardGui";
    l_BillboardGui_0.SizeOffset = Vector2.new(0, 0.5);
    l_BillboardGui_0.ExtentsOffset = Vector3.new(0, 1, 0, 0);
    l_BillboardGui_0.AlwaysOnTop = true;
    l_BillboardGui_0.Adornee = v21;
    l_BillboardGui_0.StudsOffset = Vector3.new(0, 0, 0.009999999776482582, 0);
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "Background";
    l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_0.Position = UDim2.new(0.5, 0, 1, 0);
    l_Frame_0.AnchorPoint = Vector2.new(0.5, 1);
    l_Frame_0.BackgroundTransparency = 0.3;
    l_Frame_0.BorderSizePixel = 0;
    l_Frame_0.BackgroundColor3 = v23 or v5._defaultColor;
    l_Frame_0.Parent = l_BillboardGui_0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Text = tostring(v22);
    l_TextLabel_0.TextScaled = true;
    l_TextLabel_0.TextSize = 32;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_0.Size = UDim2.new(1, 0, 1, 0);
    l_TextLabel_0.Parent = l_Frame_0;
    if tonumber(v22) then
        l_TextLabel_0.Font = Enum.Font.Code;
    else
        l_TextLabel_0.Font = Enum.Font.GothamSemibold;
    end;
    local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(l_TextLabel_0.Text, l_TextLabel_0.TextSize, l_TextLabel_0.Font, Vector2.new(1024, 1000000));
    local v28 = l_l_TextService_0_TextSize_0.y / l_TextLabel_0.TextSize;
    local v29 = l_TextLabel_0.TextSize * 0.5;
    local v30 = l_l_TextService_0_TextSize_0.y + 2 * v29;
    local v31 = l_l_TextService_0_TextSize_0.x + 2 * v29;
    local v32 = v31 / v30;
    local l_UIAspectRatioConstraint_0 = Instance.new("UIAspectRatioConstraint");
    l_UIAspectRatioConstraint_0.AspectRatio = v32;
    l_UIAspectRatioConstraint_0.Parent = l_Frame_0;
    local l_UIPadding_0 = Instance.new("UIPadding");
    l_UIPadding_0.PaddingBottom = UDim.new(v29 / v30, 0);
    l_UIPadding_0.PaddingTop = UDim.new(v29 / v30, 0);
    l_UIPadding_0.PaddingLeft = UDim.new(v29 / v31, 0);
    l_UIPadding_0.PaddingRight = UDim.new(v29 / v31, 0);
    l_UIPadding_0.Parent = l_Frame_0;
    local l_UICorner_0 = Instance.new("UICorner");
    l_UICorner_0.CornerRadius = UDim.new(v29 / v30 / 2, 0);
    l_UICorner_0.Parent = l_Frame_0;
    local v36 = v28 * 2 * 2 * 0.5;
    l_BillboardGui_0.Size = UDim2.new(v36 * v32, 0, v36, 0);
    l_BillboardGui_0.Parent = v21;
    return l_BillboardGui_0;
end;
v5.point = function(v37, v38, v39, v40) --[[ Line: 181 ]] --[[ Name: point ]]
    -- upvalues: v5 (copy)
    assert(typeof(v37) == "Vector3");
    if typeof(v37) == "CFrame" then
        v37 = v37.p;
    end;
    v38 = v38 or v5._defaultColor;
    v39 = v39 or v5.getDefaultParent();
    v40 = v40 or 1;
    local l_Part_2 = Instance.new("Part");
    l_Part_2.Material = Enum.Material.ForceField;
    l_Part_2.Anchored = true;
    l_Part_2.Archivable = false;
    l_Part_2.BottomSurface = Enum.SurfaceType.Smooth;
    l_Part_2.CanCollide = false;
    l_Part_2.CastShadow = false;
    l_Part_2.CFrame = CFrame.new(v37);
    l_Part_2.Color = v38;
    l_Part_2.Name = "DebugPoint";
    l_Part_2.Shape = Enum.PartType.Ball;
    l_Part_2.Size = Vector3.new(v40, v40, v40);
    l_Part_2.TopSurface = Enum.SurfaceType.Smooth;
    l_Part_2.Transparency = 0.5;
    local l_SphereHandleAdornment_0 = Instance.new("SphereHandleAdornment");
    l_SphereHandleAdornment_0.Archivable = false;
    l_SphereHandleAdornment_0.Radius = v40 / 4;
    l_SphereHandleAdornment_0.Color3 = v38;
    l_SphereHandleAdornment_0.AlwaysOnTop = true;
    l_SphereHandleAdornment_0.Adornee = l_Part_2;
    l_SphereHandleAdornment_0.ZIndex = 2;
    l_SphereHandleAdornment_0.Parent = l_Part_2;
    l_Part_2.Parent = v39;
    return l_Part_2;
end;
v5.cframe = function(v43) --[[ Line: 221 ]] --[[ Name: cframe ]]
    -- upvalues: v5 (copy)
    local l_Model_0 = Instance.new("Model");
    l_Model_0.Name = "DebugCFrame";
    local l_Position_0 = v43.Position;
    v5.point(l_Position_0, nil, l_Model_0, 0.1);
    v5.ray(Ray.new(l_Position_0, v43.XVector), Color3.new(0.75, 0.25, 0.25), l_Model_0, 0.1).Name = "XVector";
    v5.ray(Ray.new(l_Position_0, v43.YVector), Color3.new(0.25, 0.75, 0.25), l_Model_0, 0.1).Name = "YVector";
    v5.ray(Ray.new(l_Position_0, v43.ZVector), Color3.new(0.25, 0.25, 0.75), l_Model_0, 0.1).Name = "ZVector";
    l_Model_0.Parent = v5.getDefaultParent();
    return l_Model_0;
end;
v5.box = function(v46, v47, v48) --[[ Line: 242 ]] --[[ Name: box ]]
    -- upvalues: v5 (copy)
    assert(typeof(v47) == "Vector3");
    v48 = v48 or v5._defaultColor;
    v46 = typeof(v46) == "Vector3" and CFrame.new(v46) or v46;
    local l_Part_3 = Instance.new("Part");
    l_Part_3.Color = v48;
    l_Part_3.Material = Enum.Material.ForceField;
    l_Part_3.Name = "DebugPart";
    l_Part_3.Anchored = true;
    l_Part_3.CanCollide = false;
    l_Part_3.CastShadow = false;
    l_Part_3.Archivable = false;
    l_Part_3.BottomSurface = Enum.SurfaceType.Smooth;
    l_Part_3.TopSurface = Enum.SurfaceType.Smooth;
    l_Part_3.Transparency = 0.75;
    l_Part_3.Size = v47;
    l_Part_3.CFrame = v46;
    local l_BoxHandleAdornment_0 = Instance.new("BoxHandleAdornment");
    l_BoxHandleAdornment_0.Adornee = l_Part_3;
    l_BoxHandleAdornment_0.Size = v47;
    l_BoxHandleAdornment_0.Color3 = v48;
    l_BoxHandleAdornment_0.AlwaysOnTop = true;
    l_BoxHandleAdornment_0.Transparency = 0.75;
    l_BoxHandleAdornment_0.ZIndex = 1;
    l_BoxHandleAdornment_0.Parent = l_Part_3;
    l_Part_3.Parent = v5.getDefaultParent();
    return l_Part_3;
end;
v5.region3 = function(v51, v52) --[[ Line: 276 ]] --[[ Name: region3 ]]
    -- upvalues: v5 (copy)
    return v5.box(v51.CFrame, v51.Size, v52);
end;
v5.terrainCell = function(v53, v54) --[[ Line: 280 ]] --[[ Name: terrainCell ]]
    -- upvalues: l_Terrain_0 (copy), v5 (copy)
    local v55 = l_Terrain_0:WorldToCell(v53);
    local v56 = l_Terrain_0:CellCenterToWorld(v55.x, v55.y, v55.z);
    local v57 = v5.box(CFrame.new(v56), Vector3.new(4, 4, 4, 0), v54);
    v57.Name = "DebugTerrainCell";
    return v57;
end;
v5.vector = function(v58, v59, v60) --[[ Line: 292 ]] --[[ Name: vector ]]
    -- upvalues: v5 (copy)
    return v5.ray(Ray.new(v58, v59), v60);
end;
v5.getDefaultParent = function() --[[ Line: 296 ]] --[[ Name: getDefaultParent ]]
    -- upvalues: l_RunService_0 (copy), l_Workspace_0 (copy)
    if not l_RunService_0:IsRunning() then
        return l_Workspace_0.CurrentCamera;
    else
        return l_RunService_0:IsServer() and l_Workspace_0 or l_Workspace_0.CurrentCamera;
    end;
end;
return v5;