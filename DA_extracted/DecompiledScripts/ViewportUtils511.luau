local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("ItemReplicationUtils");
local v7 = l_Sonar_0("Module3D");
local v8 = l_Sonar_0("InputTypeDetector");
local v9 = l_Sonar_0("Constants");
local v19 = {
    Tool = function(v10) --[[ Line: 22 ]] --[[ Name: Tool ]]
        local l_Model_0 = Instance.new("Model");
        for _, v13 in pairs(v10:GetChildren()) do
            if v13:IsA("BasePart") then
                v13.Parent = l_Model_0;
            end;
        end;
        l_Model_0.Name = v10.Name;
        v10:Destroy();
        return l_Model_0;
    end, 
    MeshPart = function(v14) --[[ Line: 33 ]] --[[ Name: MeshPart ]]
        local l_Model_1 = Instance.new("Model");
        l_Model_1.Name = l_Model_1.Name;
        v14.Parent = l_Model_1;
        return l_Model_1;
    end, 
    Part = function(v16) --[[ Line: 39 ]] --[[ Name: Part ]]
        local l_Model_2 = Instance.new("Model");
        l_Model_2.Name = l_Model_2.Name;
        v16.Parent = l_Model_2;
        return l_Model_2;
    end, 
    Model = function(v18) --[[ Line: 45 ]] --[[ Name: Model ]]
        return v18;
    end
};
local function v26(v20, v21, v22, v23) --[[ Line: 51 ]] --[[ Name: setViewportAdornFrame ]]
    -- upvalues: v8 (copy), l_CollectionService_0 (copy), v9 (copy)
    local l_AdornFrame_0 = v20.AdornFrame;
    l_AdornFrame_0.Visible = true;
    l_AdornFrame_0.Size = UDim2.new(1, 0, 1, 0);
    l_AdornFrame_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_AdornFrame_0.Position = UDim2.new(0.5, 0, 0.5, 0);
    l_AdornFrame_0.BackgroundColor3 = v21.BackgroundColor3;
    l_AdornFrame_0.ClipsDescendants = false;
    l_AdornFrame_0.ZIndex = v21.ZIndex + 1;
    if v23 then
        local l_UICorner_0 = Instance.new("UICorner");
        l_UICorner_0.CornerRadius = v23;
        l_UICorner_0.Parent = l_AdornFrame_0;
    end;
    if not v22 then

    end;
    return nil;
end;
local function _(v27) --[[ Line: 90 ]] --[[ Name: getPrimaryPartOfViewportModel ]]
    if v27:FindFirstChild("ViewportPart") then
        return v27.ViewportPart, true;
    else
        return v27.PrimaryPart or v27:FindFirstChildWhichIsA("BasePart");
    end;
end;
v0.GetMinimumDistanceForViewport = function(v29, v30, v31, v32) --[[ Line: 99 ]] --[[ Name: GetMinimumDistanceForViewport ]]
    local l_v29_BoundingBox_0, v34 = v29:GetBoundingBox();
    if v31 then
        l_v29_BoundingBox_0 = v31.CFrame:lerp(l_v29_BoundingBox_0, 0.35);
    end;
    local v35 = (l_v29_BoundingBox_0 - l_v29_BoundingBox_0.p):inverse();
    l_v29_BoundingBox_0 = l_v29_BoundingBox_0 * v35;
    v34 = v35 * v34;
    v34 = Vector3.new(math.abs(v34.x), math.abs(v34.y), (math.abs(v34.z)));
    local v36 = 0;
    local v37 = math.max(v34.x, v34.y, v34.z);
    local v38 = math.tan((math.rad(v32 or v30.FieldOfView / 2)));
    v36 = if v37 == v34.x then math.sqrt(v34.y * v34.y + v34.z * v34.z) / 2 else if v37 == v34.y then math.sqrt(v34.x * v34.x + v34.z * v34.z) / 2 else math.sqrt(v34.x * v34.x + v34.y * v34.y) / 2;
    return v37 / 2 / v38 + v36, l_v29_BoundingBox_0;
end;
v0.CreateDragonViewport = function(v39, v40) --[[ Line: 129 ]] --[[ Name: CreateDragonViewport ]]
    -- upvalues: v4 (copy), v6 (copy), v7 (copy), v0 (copy), v26 (copy)
    if v40.DragonValue then
        v40.Species = v40.Species or v40.DragonValue.Value;
        v40.Age = v40.Age or v4.GetAge(v40.DragonValue:WaitForChild("Age", 5).Value);
        v40.ModelType = v40.ModelType or v4.GetModelType(v40.DragonValue);
    end;
    v40.ModelType = v40.ModelType or "Advanced";
    local v41 = v6.Get(v40.Species, {
        "Models", 
        v40.ModelType, 
        "Ages", 
        v40.Age, 
        "ViewportModel"
    }):Clone();
    local l_Model_3 = Instance.new("Model");
    local v43 = v41.PrimaryPart:Clone();
    l_Model_3.PrimaryPart = v43;
    v43:ClearAllChildren();
    v43.Transparency = 1;
    v43.Parent = l_Model_3;
    l_Model_3.Parent = v41;
    local v44 = v7:Attach3D(v39, v41);
    local v45 = CFrame.fromEulerAnglesYXZ(0.075, 0.6, 0);
    v44.Camera.FieldOfView = 40;
    local v46, v47 = v0.GetMinimumDistanceForViewport(l_Model_3, v44.Camera, l_Model_3.PrimaryPart);
    v44.Camera.CFrame = v47 * v45 * CFrame.new(0, 0, v46);
    local v48 = v26(v44, v39, not v40.NoShadow and UDim2.new(0.51, 0, 0.51, 0), UDim.new(0.1, 0));
    v44.Models = {};
    v44.Frames = {
        v44.AdornFrame, 
        v44.AdornFrame:FindFirstChild("ViewportFrame")
    };
    if v40.Cosmetics then
        for _, v50 in pairs({
            v41, 
            v48
        }) do
            if v50 then
                table.insert(v44.Models, v50);
                v4.TagCosmeticsForDragon(v50, v40);
            end;
        end;
    end;
    return v44;
end;
v0.CreateViewportModelForItem = function(v51) --[[ Line: 185 ]] --[[ Name: CreateViewportModelForItem ]]
    -- upvalues: v6 (copy), v0 (copy)
    if v51.ViewportModel then
        return v51.ViewportModel;
    else
        local v52 = nil;
        if v51.GetViewportRender then
            v52 = v6.Get(v51.GetViewportRender.ModelName);
            if v52 then
                v51.GetViewportRender.Set(v52);
            end;
        else
            v52 = v6.Get(v51.Name);
        end;
        return v0.CreateViewportFromModel(v52);
    end;
end;
v0.CreateViewportFromModel = function(v53) --[[ Line: 204 ]] --[[ Name: CreateViewportFromModel ]]
    -- upvalues: v19 (copy)
    local v54 = v19[v53.ClassName];
    local l_v53_0 = v53;
    if v54 then
        l_v53_0 = v54((v53:Clone()));
    end;
    local l_l_v53_0_0 = l_v53_0;
    local v57, v58;
    if l_l_v53_0_0:FindFirstChild("ViewportPart") then
        v57 = l_l_v53_0_0.ViewportPart;
        v58 = true;
    else
        v57 = l_l_v53_0_0.PrimaryPart or l_l_v53_0_0:FindFirstChildWhichIsA("BasePart");
        v58 = nil;
    end;
    l_v53_0.PrimaryPart = v57;
    return l_v53_0, v58;
end;
v0.CreateItemViewport = function(v59, v60, v61) --[[ Line: 218 ]] --[[ Name: CreateItemViewport ]]
    -- upvalues: v5 (copy), v0 (copy)
    local v62 = typeof(v60) == "string" and v5.GetObjectFromName(v60) or v60;
    assert(v62, "Item Data cannot be found for " .. typeof(v60) == "string" and v60 or v60.Name);
    local l_ViewportModel_0 = v62.ViewportModel;
    local v64 = false;
    if not l_ViewportModel_0 then
        local v65, v66 = v0.CreateViewportModelForItem(v62);
        l_ViewportModel_0 = v65;
        v64 = v66;
        v62.ViewportModel = l_ViewportModel_0;
    end;
    return v0.CreateViewport(v59, l_ViewportModel_0, v61, v64);
end;
v0.CreateItemImage = function(v67, v68, v69) --[[ Line: 238 ]] --[[ Name: CreateItemImage ]]
    -- upvalues: v5 (copy), v0 (copy)
    local v70 = type(v68) == "table" and v68 or v5.GetObjectFromName(v68);
    return v0.CreateImage(v67, v70, v69);
end;
v0.CreateImage = function(v71, v72, v73) --[[ Line: 245 ]] --[[ Name: CreateImage ]]
    -- upvalues: v0 (copy), v9 (copy)
    if typeof(v72) == "string" then
        v72 = {
            Image = v72
        };
    end;
    if v72.GetViewportRender then
        return (v0.CreateItemViewport(v71, v72, v73));
    else
        local l_ImageLabel_0 = Instance.new("ImageLabel");
        l_ImageLabel_0.AnchorPoint = Vector2.new(0.5, 0.5);
        l_ImageLabel_0.Size = UDim2.new(1, 0, 1, 0);
        l_ImageLabel_0.SizeConstraint = Enum.SizeConstraint.RelativeXX;
        l_ImageLabel_0.Position = UDim2.new(0.5, 0, 0.5, 0);
        l_ImageLabel_0.ScaleType = Enum.ScaleType.Fit;
        local l_Image_0 = v72.Image;
        if v72.ItemType == "Dragons" then
            l_Image_0 = string.format(v9.AssetString, v72.Image);
        elseif tonumber(v72.Image) then
            l_Image_0 = string.format(v9.ImageString, v72.Image);
        end;
        l_ImageLabel_0.Image = l_Image_0 or "rbxassetid://7122284879";
        l_ImageLabel_0.ZIndex = v71.ZIndex + 1;
        l_ImageLabel_0.BackgroundTransparency = 1;
        l_ImageLabel_0.Parent = v71;
        if v73 then
            local v76 = type(v73) == "boolean" and UDim2.new(0.49, 0, 0.51, 0) or v73;
            local v77 = l_ImageLabel_0:Clone();
            v77.ImageColor3 = Color3.fromRGB(44, 9, 115);
            v77.Position = v76;
            v77.Size = UDim2.new(1.02, 0, 1.02, 0);
            v77.ZIndex = l_ImageLabel_0.ZIndex - 1;
            v77.Parent = l_ImageLabel_0;
        end;
        return l_ImageLabel_0;
    end;
end;
v0.CreateViewport = function(v78, v79, v80, v81) --[[ Line: 292 ]] --[[ Name: CreateViewport ]]
    -- upvalues: v7 (copy), v0 (copy), v26 (copy)
    v79 = v79:Clone();
    local v82 = v7:Attach3D(v78, v79);
    local v83 = CFrame.fromEulerAnglesYXZ(-0.1, 1.35, 0);
    v82.Camera.FieldOfView = 40;
    local v84, v85 = v0.GetMinimumDistanceForViewport(v79, v82.Camera, v81 and v79.PrimaryPart);
    v82.Camera.CFrame = v85 * v83 * CFrame.new(0, 0, v84);
    v26(v82, v78, v80);
    return v82;
end;
return v0;