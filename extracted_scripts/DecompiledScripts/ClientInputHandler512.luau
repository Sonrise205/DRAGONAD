local v0 = {};
local l_UserInputService_0 = game:GetService("UserInputService");
local l_VRService_0 = game:GetService("VRService");
local v3 = shared.GBMod("ClientInfoHandler");
local v4 = shared.GBMod("Signal").new();
local v5 = nil;
local function _(v6) --[[ Line: 40 ]] --[[ Name: DetermineInputTypeString ]]
    if v6 == Enum.UserInputType.Keyboard then
        return "keyboard";
    elseif v6 == Enum.UserInputType.Touch then
        return "touch";
    elseif string.match(tostring(v6), "Gamepad") then
        return "gamepad";
    else
        return;
    end;
end;
v0.GetDeviceType = function(_) --[[ Line: 53 ]] --[[ Name: GetDeviceType ]]
    -- upvalues: l_UserInputService_0 (copy), l_VRService_0 (copy)
    local v9 = "unknown";
    if l_UserInputService_0.VREnabled or l_VRService_0.VREnabled then
        v9 = "vr";
    elseif l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled then
        v9 = "mobile";
    elseif l_UserInputService_0.GamepadEnabled and not l_UserInputService_0.KeyboardEnabled then
        v9 = "console";
    elseif l_UserInputService_0.KeyboardEnabled then
        v9 = "pc";
    end;
    local v10 = "unknown";
    if v9 == "mobile" then
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if l_CurrentCamera_0 then
            local v12 = math.max(l_CurrentCamera_0.ViewportSize.X, l_CurrentCamera_0.ViewportSize.Y) / math.min(l_CurrentCamera_0.ViewportSize.X, l_CurrentCamera_0.ViewportSize.Y);
            if v12 > 1.8 then
                return v9, "phone";
            elseif v12 <= 1.7 then
                return v9, "tablet";
            else
                return v9, "phone";
            end;
        end;
    elseif v9 == "console" then
        local l_l_UserInputService_0_ImageForKeyCode_0 = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonX);
        if string.find(l_l_UserInputService_0_ImageForKeyCode_0, "Xbox") then
            return v9, "xbox";
        elseif string.find(l_l_UserInputService_0_ImageForKeyCode_0, "PlayStation") then
            return v9, "playstation";
        else
            return v9, "unknown";
        end;
    elseif v9 == "vr" then
        return v9, "unknown";
    elseif v9 == "pc" then
        v10 = "unknown";
    end;
    return v9, v10;
end;
v0.OnInputTypeChanged = function(_, v15) --[[ Line: 100 ]] --[[ Name: OnInputTypeChanged ]]
    -- upvalues: v4 (copy)
    return v4:Connect(v15);
end;
v0.GetCurrentInputType = function(_) --[[ Line: 104 ]] --[[ Name: GetCurrentInputType ]]
    -- upvalues: v5 (ref), l_UserInputService_0 (copy)
    if not v5 then
        if l_UserInputService_0.GamepadEnabled then
            v5 = "gamepad";
        elseif l_UserInputService_0.TouchEnabled then
            v5 = "touch";
        else
            v5 = "keyboard";
        end;
    end;
    return v5;
end;
v0.Init = function(v17) --[[ Line: 118 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref), v4 (copy), v3 (copy), v0 (copy), l_UserInputService_0 (copy)
    local function _(v18) --[[ Line: 119 ]] --[[ Name: inputTypeChanged ]]
        -- upvalues: v5 (ref), v4 (ref), v3 (ref)
        if v5 ~= v18 then
            v5 = v18;
            v4:Fire(v5);
            v3:UpdateClientInfo("inputType", v5);
        end;
    end;
    local l_v17_DeviceType_0, v21 = v17:GetDeviceType();
    v3:UpdateClientInfo("inputType", v0:GetCurrentInputType());
    v3:UpdateClientInfo("deviceSubType", v21);
    v3:UpdateClientInfo("device", l_v17_DeviceType_0);
    l_UserInputService_0.LastInputTypeChanged:Connect(function(v22) --[[ Line: 133 ]]
        -- upvalues: v5 (ref), v4 (ref), v3 (ref)
        local v23 = v22 == Enum.UserInputType.Keyboard and "keyboard" or v22 == Enum.UserInputType.Touch and "touch" or string.match(tostring(v22), "Gamepad") and "gamepad" or nil;
        if v23 and v23 ~= v5 and v5 ~= v23 then
            v5 = v23;
            v4:Fire(v5);
            v3:UpdateClientInfo("inputType", v5);
        end;
    end);
    l_UserInputService_0.InputChanged:Connect(function(v24) --[[ Line: 140 ]]
        -- upvalues: v5 (ref), v4 (ref), v3 (ref)
        if v24.UserInputType == Enum.UserInputType.MouseMovement and v5 ~= "keyboard" then
            v5 = "keyboard";
            v4:Fire(v5);
            v3:UpdateClientInfo("inputType", v5);
        end;
    end);
end;
return v0;