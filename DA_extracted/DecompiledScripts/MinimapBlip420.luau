local l_Players_0 = game:GetService("Players");
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(game.ReplicatedStorage.Sonar);
local v4 = v3("MathUtils");
local v5 = v3("Maid");
local v6 = v3("Button");
local v7 = v3("ToolTipClient");
local v8 = v3("PlayerUtils");
local v9 = v3("spr");
local v10 = v3("Table");
local v11 = v3("ColorUtils");
local l_BlipData_0 = v3("Constants").BlipData;
local v13 = v3("Constants");
local v14 = {};
v14.__index = v14;
local l_MiniMapAssets_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("MiniMapAssets");
local v16 = {};
v14.new = function(v17, v18, v19, v20) --[[ Line: 26 ]] --[[ Name: new ]]
    -- upvalues: v14 (copy), v5 (copy), l_BlipData_0 (copy), v10 (copy), l_MiniMapAssets_0 (copy), v6 (copy), v7 (copy), l_Players_0 (copy), v8 (copy), l_CollectionService_0 (copy), v16 (copy)
    local v21 = setmetatable(v20 or {}, v14);
    v21.Maid = v5.new();
    v21.Minimap = v17;
    v21.BlipData = l_BlipData_0[v19] and v10.DeepCopy(l_BlipData_0[v19]) or {};
    v21.Type = v19;
    v21.MapRotation = v20.MapRotation or 0;
    v21.Enabled = true;
    local v22 = nil;
    local v23 = table.find({
        "Character", 
        "Party", 
        "Friend"
    }, v19);
    v22 = if v17.CenterCamera then l_MiniMapAssets_0.BlipTemplate else l_MiniMapAssets_0.BlipTemplatePart;
    local v24 = typeof(v18) == "Vector3";
    v21.IsPosition = v24;
    v21.LastPosition = Vector3.new(0, 0, 0, 0);
    v21.LastUpdate = 0;
    local v25 = nil;
    if v22:IsA("BasePart") then
        v25 = v22:Clone();
        v25.Name = v24 and v19 or v18.Name;
        v25.Size = (v21.BlipData.PartSize or v25.Size) * math.min(v21.Minimap.CameraHeight / 20, 2.5);
        v25.Size = v25.Size * v17.IconSize;
        v21.Decal = v25:FindFirstChildOfClass("Decal");
        v25.Parent = v17.MapPart.Parent;
    else
        v25 = v22:Clone();
        v25.Size = v21.BlipData.Size;
        v25.Name = v24 and v19 or v18.Name;
        v25.ZIndex = v17.ImageMap.ZIndex + (v21.BlipData.ZIndex or 1);
        v25.Size = UDim2.fromScale(v25.Size.X.Scale * v17.IconSize, v25.Size.Y.Scale * v17.IconSize);
        v25.UIAspectRatioConstraint.AspectRatio = v21.BlipData.ImageAspectRatio or 1;
        v25.Parent = v17.ImageMap or v17.ViewportFrame;
        if v21.Minimap.CenterCamera and (v21.BlipData.ToolTip or v23) then
            local v26 = v6.new(v25);
            v21.Button = v26;
            v7.AddToolTip(v26, {
                Type = "String", 
                Get = function() --[[ Line: 78 ]] --[[ Name: Get ]]
                    -- upvalues: v23 (copy), l_Players_0 (ref), v18 (copy), v8 (ref), v21 (copy)
                    local v27 = v23 and l_Players_0:FindFirstChild(v18.Name);
                    if v27 then
                        return v8.GetPlayerName(v27, "DisplayName");
                    elseif typeof(v21.BlipData.ToolTip) == "function" then
                        return v21.BlipData.ToolTip(v21);
                    else
                        return v21.BlipData.ToolTip or "";
                    end;
                end
            });
            v26:RegisterClickDown(v25, function() --[[ Line: 92 ]]
                -- upvalues: v21 (copy)
                if not v21.OnClick then
                    return;
                else
                    v21.OnClick();
                    return;
                end;
            end);
        end;
        if v21.BlipData.DropShadow then
            local l_ImageLabel_0 = Instance.new("ImageLabel");
            l_ImageLabel_0.Name = "DropShadow";
            l_ImageLabel_0.Image = v25.Image;
            local l_l_ImageLabel_0_0 = l_ImageLabel_0 --[[ copy: 9 -> 10 ]];
            v21.Maid:GiveTask(v25:GetPropertyChangedSignal("Image"):Connect(function() --[[ Line: 104 ]]
                -- upvalues: l_l_ImageLabel_0_0 (copy), v25 (ref)
                l_l_ImageLabel_0_0.Image = v25.Image;
            end));
            l_ImageLabel_0.ImageColor3 = Color3.fromRGB(0, 0, 0);
            l_ImageLabel_0.Size = UDim2.fromScale(1, 1);
            l_ImageLabel_0.ZIndex = v25.ZIndex - 1;
            l_ImageLabel_0.BackgroundTransparency = 1;
            l_ImageLabel_0.AnchorPoint = Vector2.new(0.5, 0.5);
            l_ImageLabel_0.Position = UDim2.fromScale(0.55, 0.55);
            l_ImageLabel_0.Parent = v25;
            v21.Maid:GiveTask(l_ImageLabel_0);
        end;
    end;
    v21.MarkerObject = v25;
    v21.IsImageBlip = v21.MarkerObject:IsA("ImageButton");
    v21:SetImage(v21.BlipData.Texture);
    v21.Object = v18;
    v21:SetColor(v21.BlipData.Color or Color3.new(1, 1, 1));
    v21.Maid:GiveTask(v25);
    local v30 = not v24 and v18:IsA("BasePart");
    v21.IsPart = v30;
    v21.Position = v30 and v18.Position or v24 and v18 or v18:GetPivot().p;
    v21.ScaleFactor = 1;
    v21.IsCharacter = v23 or not v24 and l_CollectionService_0:HasTag(v18, "Character");
    v21.IsLocalCharacter = v20.IsLocalCharacter;
    if not v24 then
        v18.Destroying:Connect(function() --[[ Line: 139 ]]
            -- upvalues: v21 (copy)
            if v21.Destroy then
                v21:Destroy();
            end;
        end);
    end;
    v21.Key = #v16 + 1;
    v16[v21.Key] = v21;
    return v21;
end;
v14.SetEnabled = function(v31, v32) --[[ Line: 152 ]] --[[ Name: SetEnabled ]]
    v31.Enabled = v32;
    if v31.IsImageBlip then
        v31.MarkerObject.Visible = v31.Enabled;
        return;
    else
        v31.MarkerObject.CFrame = v31.Enabled and v31.MarkerObject.CFrame or CFrame.new(0, 0, -99999);
        return;
    end;
end;
v14.SetImage = function(v33, v34) --[[ Line: 161 ]] --[[ Name: SetImage ]]
    if v33.IsImageBlip then
        v33.MarkerObject.Image = v34;
        return;
    else
        v33.Decal.Texture = v34;
        return;
    end;
end;
v14._forceUpdate = function(v35) --[[ Line: 169 ]] --[[ Name: _forceUpdate ]]
    v35.LastUpdate = 0;
    v35._ranOnce = false;
    v35:Update();
end;
v14.SetPosition = function(v36, v37) --[[ Line: 176 ]] --[[ Name: SetPosition ]]
    v36.Position = v37;
    v36:_forceUpdate();
end;
v14.SetScaleFactor = function(v38, v39) --[[ Line: 181 ]] --[[ Name: SetScaleFactor ]]
    v38.ScaleFactor = v39 or 1;
    v38:Update();
    v38:_forceUpdate();
end;
v14.SetColor = function(v40, v41) --[[ Line: 187 ]] --[[ Name: SetColor ]]
    -- upvalues: v11 (copy)
    if v40.IsImageBlip then
        v40.MarkerObject.ImageColor3 = v41;
    else
        v40.Decal.Color3 = v41;
    end;
    if v40.Button then
        v40.Button.ClickInfo.HoverColor = v11.DarkenColor(v41);
        v40.Button.OriginalColor = v41;
    end;
end;
v14.Update = function(v42) --[[ Line: 200 ]] --[[ Name: Update ]]
    -- upvalues: v4 (copy), v13 (copy)
    if not v42.Destroy then
        return;
    elseif not v42.Enabled then
        return;
    else
        local v43 = tick();
        if v43 - v42.LastUpdate < 0.1 then
            return;
        else
            local l_Position_0 = v42.Position;
            v42.LastUpdate = v43;
            v42.LastPosition = l_Position_0;
            if v42.Minimap.CanZoom then
                if v42.IsImageBlip then
                    local l_Size_0 = v42.BlipData.Size;
                    local v46 = v4.map(v42.Minimap.Zoom, v42.Minimap.MinZoom, v42.Minimap.MaxZoom, 1, 0.4) * v42.ScaleFactor;
                    v42.MarkerObject.Size = UDim2.fromScale(l_Size_0.X.Scale * v46, l_Size_0.Y.Scale);
                else
                    local l_PartSize_0 = v42.BlipData.PartSize;
                    local v48 = v4.map(v42.Minimap.Zoom, v42.Minimap.MinZoom, v42.Minimap.MaxZoom, 1, 0.4) * v42.ScaleFactor;
                    v42.MarkerObject.Size = Vector3.new(l_PartSize_0.X * v48, l_PartSize_0.Y, l_PartSize_0.Z * v48);
                    v42.MarkerObject.BrickColor = v42.BlipData.PartColor or v42.MarkerObject.BrickColor;
                end;
            end;
            if v42.IsPosition then
                if not v42._ranOnce then
                    v42._ranOnce = true;
                    local l_ObjectPosition_0, _ = v42.Minimap:GetObjectPosition(l_Position_0, v42.IsImageBlip);
                    if v42.IsImageBlip then
                        v42.MarkerObject.Position = l_ObjectPosition_0;
                        v42.MarkerObject.Rotation = 0;
                        return;
                    else
                        local v51 = 90 + (v42.BlipData.PartRotation or 0);
                        v42.MarkerObject.CFrame = CFrame.new(l_ObjectPosition_0) * CFrame.Angles(0, math.rad(v51), 0);
                    end;
                end;
                return;
            else
                local v52 = nil;
                if v42.IsLocalCharacter then
                    v52 = v13.CharacterToCameraPart;
                elseif v42.IsCharacter then
                    if v42.Object.PrimaryPart and not v42.Object:IsDescendantOf(game.ReplicatedStorage) then
                        v52 = v42.Object.PrimaryPart;
                    else
                        local l_PlayerFromCharacter_0 = game.Players:GetPlayerFromCharacter(v42.Object);
                        v52 = l_PlayerFromCharacter_0 and l_PlayerFromCharacter_0:GetAttribute("PlayerMarkerPosition");
                    end;
                else
                    v52 = v42.IsPart and v42.Object or v42.Object.PrimaryPart;
                end;
                if not v52 then
                    return;
                else
                    local l_ObjectPosition_1, v55 = v42.Minimap:GetObjectPosition(v52, v42.IsImageBlip);
                    v42.Position = l_ObjectPosition_1;
                    if not v55 then
                        v55 = 0;
                    end;
                    if v42.IsImageBlip then
                        v42.MarkerObject.Position = l_ObjectPosition_1;
                        v42.MarkerObject.Rotation = -v55 + v42.MapRotation;
                        v42.MarkerObject.Visible = v42.Enabled;
                    else
                        v55 = if v42.MapRotation == 0 then v55 + 90 else v55 + v42.MapRotation * 2;
                        v42.MarkerObject.CFrame = v42.Enabled and CFrame.new(l_ObjectPosition_1) * CFrame.Angles(0, math.rad(v55 or 0), 0) or CFrame.new(0, 0, -99999);
                    end;
                    v42._ranOnce = true;
                    return;
                end;
            end;
        end;
    end;
end;
v14.FadeOut = function(v56) --[[ Line: 293 ]] --[[ Name: FadeOut ]]
    -- upvalues: v9 (copy)
    if v56.IsImageBlip then
        v9.target(v56.MarkerObject, 1, 1, {
            ImageTransparency = 1
        });
    else
        v9.target(v56.Decal, 1, 1, {
            Transparency = 1
        });
    end;
    v9.completed(v56.MarkerObject, function() --[[ Line: 300 ]]
        -- upvalues: v56 (copy)
        if not v56 then
            return;
        else
            v56:Destroy();
            return;
        end;
    end);
end;
v14.Destroy = function(v57) --[[ Line: 308 ]] --[[ Name: Destroy ]]
    -- upvalues: v16 (copy)
    v57.Maid:Destroy();
    v16[v57.Key] = nil;
    v57.Object = nil;
    setmetatable(v57, nil);
end;
v14.GetAllBlips = function(_) --[[ Line: 315 ]] --[[ Name: GetAllBlips ]]
    -- upvalues: v16 (copy)
    return v16;
end;
return v14;