local v34 = {
    new = function(v0) --[[ Line: 53 ]] --[[ Name: new ]]
        local v1 = CFrame.new();
        local v2 = 1;
        local v3 = {
            Object3D = v0, 
            Models = {}, 
            Frames = {}
        };
        if v0:IsA("BasePart") then
            local l_Model_0 = Instance.new("Model");
            l_Model_0.Name = "Model3D";
            v0.Parent = l_Model_0;
            l_Model_0.PrimaryPart = v0;
            v0 = l_Model_0;
            v3.Object3D = v0;
        end;
        local l_ViewportFrame_0 = Instance.new("ViewportFrame");
        l_ViewportFrame_0.BackgroundTransparency = 1;
        v3.AdornFrame = l_ViewportFrame_0;
        l_ViewportFrame_0.LightColor = Color3.fromRGB(138, 138, 138);
        l_ViewportFrame_0.LightDirection = Vector3.new(-1, -1, -1, 0);
        local l_Camera_0 = Instance.new("Camera");
        l_Camera_0.Parent = l_ViewportFrame_0;
        l_ViewportFrame_0.CurrentCamera = l_Camera_0;
        local l_PrimaryPart_0 = v0.PrimaryPart;
        if not l_PrimaryPart_0 then
            v0.PrimaryPart = v0:FindFirstChildWhichIsA("BasePart", true);
        end;
        if v0.PrimaryPart then
            v0:SetPrimaryPartCFrame(CFrame.new(Vector3.new(0, 10000, 0, 0) - v0.PrimaryPart.Position) * v0.PrimaryPart.CFrame);
            v0.PrimaryPart = l_PrimaryPart_0;
        end;
        v0.Parent = l_ViewportFrame_0;
        local function v14() --[[ Line: 102 ]] --[[ Name: UpdateCFrame ]]
            -- upvalues: v0 (ref), l_Camera_0 (copy), v2 (ref), v1 (ref)
            local l_v0_BoundingBox_0, v9 = v0:GetBoundingBox();
            local l_p_0 = l_v0_BoundingBox_0.p;
            local v11 = math.max(v9.X, v9.Y, v9.Z);
            local v12 = v11 / math.tan((math.rad(l_Camera_0.FieldOfView))) * v2;
            local v13 = CFrame.new(l_p_0);
            l_Camera_0.CFrame = v13 * v1 * CFrame.new(0, 0, v11 / 2 + v12);
            l_Camera_0.Focus = v13;
        end;
        v3.Update = function(_) --[[ Line: 117 ]] --[[ Name: Update ]]
            -- upvalues: v14 (copy)
            v14();
        end;
        v3.SetActive = function(_, v17) --[[ Line: 124 ]] --[[ Name: SetActive ]]
            -- upvalues: l_ViewportFrame_0 (copy)
            l_ViewportFrame_0.Visible = v17;
        end;
        v3.GetActive = function(_) --[[ Line: 131 ]] --[[ Name: GetActive ]]
            -- upvalues: l_ViewportFrame_0 (copy)
            return l_ViewportFrame_0.Visible;
        end;
        v3.SetCFrame = function(_, v20) --[[ Line: 138 ]] --[[ Name: SetCFrame ]]
            -- upvalues: v1 (ref), v14 (copy)
            v1 = v20;
            v14();
        end;
        v3.GetCFrame = function(_) --[[ Line: 146 ]] --[[ Name: GetCFrame ]]
            -- upvalues: v1 (ref)
            return v1;
        end;
        v3.SetDepthMultiplier = function(_, v23) --[[ Line: 153 ]] --[[ Name: SetDepthMultiplier ]]
            -- upvalues: v2 (ref), v14 (copy)
            v2 = v23;
            v14();
        end;
        v3.GetDepthMultiplier = function(_) --[[ Line: 161 ]] --[[ Name: GetDepthMultiplier ]]
            -- upvalues: v2 (ref)
            return v2;
        end;
        v3.Destroy = function(v25) --[[ Line: 168 ]] --[[ Name: Destroy ]]
            v25.AdornFrame:Destroy();
            v25.Object3D:Destroy();
            v25.Models = nil;
        end;
        v3.End = function(v26) --[[ Line: 177 ]] --[[ Name: End ]]
            v26:Destroy();
        end;
        local v27 = {};
        setmetatable(v3, v27);
        v27.__index = function(_, v29) --[[ Line: 184 ]]
            -- upvalues: l_ViewportFrame_0 (copy), v3 (copy)
            if v29 == "Camera" then
                return l_ViewportFrame_0.CurrentCamera;
            else
                local v30 = rawget(v3, v29);
                if v30 ~= nil then
                    return v30;
                else
                    return l_ViewportFrame_0[v29];
                end;
            end;
        end;
        v27.__newindex = function(_, v32, v33) --[[ Line: 199 ]]
            -- upvalues: l_ViewportFrame_0 (copy)
            if not pcall(function() --[[ Line: 200 ]]
                -- upvalues: l_ViewportFrame_0 (ref), v32 (copy)
                return l_ViewportFrame_0[v32];
            end) then
                return;
            else
                l_ViewportFrame_0[v32] = v33;
                return;
            end;
        end;
        v14();
        return v3;
    end
};
v34.Attach3D = function(_, v36, v37) --[[ Line: 217 ]] --[[ Name: Attach3D ]]
    -- upvalues: v34 (copy)
    local v38 = v34.new(v37);
    v38.AnchorPoint = Vector2.new(0.5, 0.5);
    v38.Position = UDim2.new(0.5, 0, 0.5, 0);
    v38.Visible = false;
    v38.Parent = v36;
    local l_Destroy_0 = v38.Destroy;
    rawset(v38, "Destroy", function(v40) --[[ Line: 238 ]] --[[ Name: NewDesstroy ]]
        -- upvalues: l_Destroy_0 (copy)
        l_Destroy_0(v40);
        if FrameChanged then
            FrameChanged:Disconnect();
            FrameChanged = nil;
        end;
    end);
    return v38;
end;
return v34;