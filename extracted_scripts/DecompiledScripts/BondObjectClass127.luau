local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("ParticleUtils");
local v8 = l_Sonar_0("Signal");
local v9 = CFrame.Angles(0, -1.5707963267948966, 0);
local l_Objects_0 = l_ReplicatedStorage_0.Storage.Dragons.Bonding.Objects;
local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
v0.new = function(v12) --[[ Line: 28 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), l_Objects_0 (copy), l_CurrentCamera_0 (copy), v8 (copy), l_Mouse_0 (copy)
    local v13 = setmetatable(v12, v0);
    v13.Maid = v6.new();
    if v13.ScreenRayDistance then
        v13.ScreenRayDistance = v13.ScreenRayDistance - 3;
    end;
    v13.LookAt = Vector3.new();
    if v12.Type then
        v13.Model = l_Objects_0[v13.Type]:Clone();
        v13.Model.Parent = l_CurrentCamera_0;
        v13.Maid:GiveTask(v13.Model);
        v13:_scaleModelWithDistance();
    end;
    v13.MovingState = v8.new();
    v13.Maid:GiveTask(v13.MovingState);
    if not v12.Static then
        l_Mouse_0.TargetFilter = v13.Model;
    end;
    if v12.MouseIcon then
        l_Mouse_0.Icon = type(v12.MouseIcon) == "string" and v12.MouseIcon or "rbxassetid://9715418418";
    end;
    if v12.PlayEffectsOnMove then
        v13.Maid:GiveTask(v13.MovingState:Connect(function(v14) --[[ Line: 57 ]]
            -- upvalues: v13 (copy)
            v13:_setParticles(v14);
            v13:_setSounds(v14);
        end));
        v13:_setParticles(false);
        v13:_setSounds(false);
    elseif v12.PlayEffects then
        v13:_setParticles(true);
        v13:_setSounds(true);
    end;
    if not v12.Static then
        v13.Maid:GiveTask(l_Mouse_0.Move:Connect(function(_) --[[ Line: 71 ]]
            -- upvalues: v13 (copy)
            if not v13.Bound then
                return;
            else
                local v16 = tick();
                v13.LastMove = v16;
                v13:_setMoving(true);
                task.delay(0.5, function() --[[ Line: 79 ]]
                    -- upvalues: v13 (ref), v16 (copy)
                    if v13.LastMove ~= v16 then
                        return;
                    elseif not v13._setMoving then
                        return;
                    else
                        v13:_setMoving(false);
                        return;
                    end;
                end);
                return;
            end;
        end));
    end;
    if v12.Static then
        v13:_setStatic();
    end;
    if not v12.Static and not v12.DontBind then
        v13:BindToMouse();
    end;
    return v13;
end;
v0.Destroy = function(v17) --[[ Line: 103 ]] --[[ Name: Destroy ]]
    -- upvalues: l_Mouse_0 (copy)
    if v17.MouseIcon then
        l_Mouse_0.Icon = "";
    end;
    v17.Maid:Destroy();
    setmetatable(v17, nil);
end;
v0.BindToMouse = function(v18) --[[ Line: 113 ]] --[[ Name: BindToMouse ]]
    -- upvalues: l_RunService_0 (copy)
    v18.Bound = true;
    v18.BindConnection = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 115 ]]
        -- upvalues: v18 (copy)
        if not v18.Bound then
            return;
        else
            v18:SetMousePosition();
            if v18.MoveWithMouse ~= false and v18.Model then
                v18:SetScreenCFrame();
            end;
            return;
        end;
    end);
    v18.Maid:GiveTask(v18.BindConnection);
    v18:SetMousePosition();
    return function() --[[ Line: 130 ]]
        -- upvalues: v18 (copy)
        v18:Unbind();
    end;
end;
v0.Unbind = function(v19) --[[ Line: 136 ]] --[[ Name: Unbind ]]
    v19.Bound = false;
    v19.BindConnection:Disconnect();
end;
v0.SetMousePosition = function(v20) --[[ Line: 142 ]] --[[ Name: SetMousePosition ]]
    -- upvalues: l_UserInputService_0 (copy)
    local l_l_UserInputService_0_MouseLocation_0 = l_UserInputService_0:GetMouseLocation();
    v20.MousePosition = Vector2.new(l_l_UserInputService_0_MouseLocation_0.X, l_l_UserInputService_0_MouseLocation_0.Y);
end;
v0.SetScreenCFrame = function(v22, v23, v24) --[[ Line: 148 ]] --[[ Name: SetScreenCFrame ]]
    -- upvalues: l_CurrentCamera_0 (copy), v9 (copy)
    local v25 = v23 or v22.MousePosition;
    local v26 = l_CurrentCamera_0:ScreenPointToRay(v25.X, v25.Y, v22.ScreenRayDistance or 13);
    v22.LookAt = v22.LookAt:lerp(v26.Origin + v26.Direction, v24 or 0.4);
    v22:SetCFrame(CFrame.new(v26.Origin, v22.LookAt) * (v22.Offset or v9));
end;
v0.SetCFrame = function(v27, v28) --[[ Line: 159 ]] --[[ Name: SetCFrame ]]
    if v27.Model:IsA("Model") then
        v27.Model:SetPrimaryPartCFrame(v28);
        return;
    else
        v27.Model.CFrame = v28;
        return;
    end;
end;
v0._scaleModelWithDistance = function(v29, v30) --[[ Line: 168 ]] --[[ Name: _scaleModelWithDistance ]]
    -- upvalues: v7 (copy)
    local v31 = v29.ModelScale or (v29.ScreenRayDistance or 13) / 13;
    v30 = v30 or v29.Model;
    if v30:IsA("Model") then
        local l_p_0 = v30.PrimaryPart.CFrame.p;
        for _, v34 in pairs(v30:GetDescendants()) do
            if v34:IsA("BasePart") then
                v34.Position = l_p_0:Lerp(v34.Position, v31);
                v34.Size = v34.Size * v31;
            end;
        end;
    else
        v30.Size = v30.Size * v31;
    end;
    local l_v30_Descendants_0 = v30:GetDescendants();
    table.insert(l_v30_Descendants_0, v30);
    for _, v37 in pairs(l_v30_Descendants_0) do
        if v37:IsA("ParticleEmitter") then
            v37.Size = v7.GetParticleSize(v37, v31);
        elseif v37:IsA("Trail") then
            v37.WidthScale = v7.GetWidthScale(v37, v31);
            local l_Attachment0_0 = v37.Attachment0;
            l_Attachment0_0.Position = l_Attachment0_0.Position * v31;
            l_Attachment0_0 = v37.Attachment1;
            l_Attachment0_0.Position = l_Attachment0_0.Position * v31;
        end;
    end;
end;
v0.IsNearPosition = function(v39, v40, v41) --[[ Line: 204 ]] --[[ Name: IsNearPosition ]]
    return (v39.MousePosition - v40).Magnitude <= v41;
end;
v0._getScreenPointFromWorldPoint = function(_, v43) --[[ Line: 209 ]] --[[ Name: _getScreenPointFromWorldPoint ]]
    -- upvalues: l_CurrentCamera_0 (copy)
    local v44 = l_CurrentCamera_0:WorldToViewportPoint(v43);
    return Vector2.new(v44.X, v44.Y);
end;
v0._getOffsetPositionFromScale = function(_, v46, v47) --[[ Line: 215 ]] --[[ Name: _getOffsetPositionFromScale ]]
    -- upvalues: l_CurrentCamera_0 (copy)
    v46 = v46 * l_CurrentCamera_0.ViewportSize.X;
    v47 = v47 * l_CurrentCamera_0.ViewportSize.Y;
    return Vector2.new(v46, v47);
end;
v0._hasMoved = function(v48, v49) --[[ Line: 222 ]] --[[ Name: _hasMoved ]]
    if not v48.MousePosition then
        return;
    else
        return (v48.MousePosition - v49).Magnitude > 2;
    end;
end;
v0._setMoving = function(v50, v51) --[[ Line: 230 ]] --[[ Name: _setMoving ]]
    if v50.IsMoving == v51 then
        return;
    else
        v50.IsMoving = v51;
        v50.MovingState:Fire(v50.IsMoving);
        return;
    end;
end;
v0._setStatic = function(v52) --[[ Line: 240 ]] --[[ Name: _setStatic ]]
    v52:_setParticles(false);
    v52:_setSounds(false);
end;
v0._setParticles = function(v53, v54) --[[ Line: 246 ]] --[[ Name: _setParticles ]]
    for _, v56 in pairs(v53.Model:GetDescendants()) do
        if v56:IsA("ParticleEmitter") then
            v56.Enabled = v54;
        end;
    end;
end;
v0._setSounds = function(v57, v58) --[[ Line: 256 ]] --[[ Name: _setSounds ]]
    for _, v60 in pairs(v57.Model:GetDescendants()) do
        if v60:IsA("Sound") then
            if v58 then
                v60:Play();
            else
                v60:Stop();
            end;
        end;
    end;
end;
v0._setMaterial = function(v61, v62) --[[ Line: 270 ]] --[[ Name: _setMaterial ]]
    local l_Descendants_0 = v61.Model:GetDescendants();
    table.insert(l_Descendants_0, v61.Model);
    for _, v65 in pairs(l_Descendants_0) do
        if v65:IsA("BasePart") then
            v65.Material = v62;
        end;
    end;
end;
v0._setTextureID = function(v66, v67) --[[ Line: 283 ]] --[[ Name: _setTextureID ]]
    local l_Descendants_1 = v66.Model:GetDescendants();
    table.insert(l_Descendants_1, v66.Model);
    for _, v70 in pairs(l_Descendants_1) do
        if v70:IsA("BasePart") then
            v70.TextureID = v67;
        end;
    end;
end;
v0._setCosmeticState = function(v71, v72) --[[ Line: 296 ]] --[[ Name: _setCosmeticState ]]
    for v73, v74 in pairs(v72) do
        if v71["_set" .. v73] then
            v71["_set" .. v73](v71, v74);
        end;
    end;
end;
v0._setTransparency = function(v75, v76) --[[ Line: 306 ]] --[[ Name: _setTransparency ]]
    local l_Descendants_2 = v75.Model:GetDescendants();
    table.insert(l_Descendants_2, v75.Model);
    for _, v79 in pairs(l_Descendants_2) do
        if v79:IsA("BasePart") then
            v79.Transparency = v76;
        end;
    end;
end;
return v0;