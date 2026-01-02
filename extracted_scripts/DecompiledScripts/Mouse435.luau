local l_CurrentCamera_0 = game:GetService("Workspace").CurrentCamera;
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Draw");
local v8 = l_Sonar_0(script.Parent:WaitForChild("Raycast"));
local function v17(v9) --[[ Line: 95 ]] --[[ Name: copyArray ]]
    local v10 = {};
    local v11 = #v9;
    local v12 = 1;
    local l_v11_0 = v11;
    while v12 < l_v11_0 do
        local v14 = v9[v12];
        local v15 = v9[l_v11_0];
        v10[v12] = v14;
        v10[l_v11_0] = v15;
        v12 = v12 + 1;
        l_v11_0 = l_v11_0 - 1;
    end;
    if v11 % 2 == 1 then
        local v16 = math.ceil(v11 / 2);
        v10[v16] = v9[v16];
    end;
    return v10;
end;
local function _(v18, v19, v20, v21) --[[ Line: 109 ]] --[[ Name: planeIntersect ]]
    local v22 = -(v18 - v20):Dot(v21) / v19:Dot(v21);
    return v18 + v22 * v19, v22;
end;
local function v39(v24, v25, v26, v27) --[[ Line: 115 ]] --[[ Name: planeSideCheck ]]
    local v28 = v26:pointToObjectSpace(v24);
    local v29 = v26:vectorToObjectSpace(v25);
    for v30, v31 in next, Enum.NormalId:GetEnumItems() do
        local v32 = Vector3.FromNormalId(v31);
        local v33 = v32 * v27;
        local v34 = v28 + -(v28 - v33):Dot(v32) / v29:Dot(v32) * v29 + v32;
        if (v34 - v33):Dot(v32) > 0 and v32:Dot(v29) <= 0 then
            local v35 = true;
            for v36, v37 in next, Enum.NormalId:GetEnumItems() do
                if v30 ~= v36 then
                    local v38 = Vector3.FromNormalId(v37);
                    if (v34 - v38 * v27):Dot(v38) > 0 then
                        v35 = false;
                        break;
                    end;
                end;
            end;
            if v35 then
                return v31;
            end;
        end;
    end;
end;
local function v40() --[[ Line: 144 ]] --[[ Name: getMouseScreenPos ]]
    -- upvalues: l_Players_0 (copy), l_UserInputService_0 (copy)
    if l_Players_0.LocalPlayer then
        return l_UserInputService_0:GetMouseLocation() - Vector2.new(0, 36);
    else
        return l_UserInputService_0:GetMouseLocation();
    end;
end;
local function _() --[[ Line: 151 ]] --[[ Name: getScreenSize ]]
    -- upvalues: l_Players_0 (copy), l_CurrentCamera_0 (copy)
    if l_Players_0.LocalPlayer then
        return l_CurrentCamera_0.ViewportSize - Vector2.new(0, 72);
    else
        return l_CurrentCamera_0.ViewportSize;
    end;
end;
local function v60(v42) --[[ Line: 158 ]] --[[ Name: castMouseRay ]]
    -- upvalues: l_Players_0 (copy), v17 (copy), l_UserInputService_0 (copy), l_CurrentCamera_0 (copy), v8 (copy), l_Workspace_0 (copy)
    local l_TargetFilter_0 = v42.TargetFilter;
    if type(l_TargetFilter_0) ~= "table" then
        l_TargetFilter_0 = {
            l_TargetFilter_0
        };
    end;
    local l_TargetBlackList_0 = v42.TargetBlackList;
    if type(l_TargetBlackList_0) ~= "table" then
        l_TargetBlackList_0 = {
            l_TargetBlackList_0
        };
    end;
    if v42.IgnoreCharacter and l_Players_0.LocalPlayer and l_Players_0.LocalPlayer.Character then
        l_TargetBlackList_0 = #l_TargetBlackList_0 > 0 and v17(l_TargetBlackList_0) or {};
        table.insert(l_TargetBlackList_0, l_Players_0.LocalPlayer.Character);
    end;
    local v45 = v42.OverridePosition and v42.OverridePosition.Magnitude > 0 and v42.OverridePosition or l_UserInputService_0:GetMouseLocation();
    local v46 = l_CurrentCamera_0:ViewportPointToRay(v45.x, v45.y, 0);
    local v47 = Ray.new(v46.Origin, v46.Direction.Unit * v42.MaxDistance);
    local v48 = nil;
    local v49 = nil;
    local v50 = nil;
    local v51 = nil;
    if next(l_TargetBlackList_0) then
        local v52, v53, v54, v55 = v8.FindPartOnRayWithBlackAndWhiteList(v47, l_TargetBlackList_0, l_TargetFilter_0, true, v42.KeepDescendants);
        v48 = v52;
        v49 = v53;
        v50 = v54;
        v51 = v55;
    else
        local l_l_Workspace_0_PartOnRayWithWhitelist_0, v57, v58, v59 = l_Workspace_0:FindPartOnRayWithWhitelist(v47, l_TargetFilter_0, true);
        v48 = l_l_Workspace_0_PartOnRayWithWhitelist_0;
        v49 = v57;
        v50 = v58;
        v51 = v59;
    end;
    return v48, v49, v50, v51, v46;
end;
local v102 = {
    TargetSurface = function(v61) --[[ Line: 200 ]] --[[ Name: TargetSurface ]]
        -- upvalues: v60 (copy), v39 (copy)
        local v62, _, _, _, v66 = v60(v61);
        if v62 and v62.ClassName ~= "Terrain" then
            return v39(v66.Origin, v66.Direction, v62.CFrame, v62.Size / 2);
        else
            return;
        end;
    end, 
    UnitRay = function(_) --[[ Line: 207 ]] --[[ Name: UnitRay ]]
        -- upvalues: l_UserInputService_0 (copy), l_CurrentCamera_0 (copy)
        local l_l_UserInputService_0_MouseLocation_0 = l_UserInputService_0:GetMouseLocation();
        return l_CurrentCamera_0:ViewportPointToRay(l_l_UserInputService_0_MouseLocation_0.x, l_l_UserInputService_0_MouseLocation_0.y, 0);
    end, 
    ViewSizeX = function(_) --[[ Line: 212 ]] --[[ Name: ViewSizeX ]]
        -- upvalues: l_Players_0 (copy), l_CurrentCamera_0 (copy)
        return (if l_Players_0.LocalPlayer then l_CurrentCamera_0.ViewportSize - Vector2.new(0, 72) else l_CurrentCamera_0.ViewportSize).x;
    end, 
    ViewSizeY = function(_) --[[ Line: 216 ]] --[[ Name: ViewSizeY ]]
        -- upvalues: l_Players_0 (copy), l_CurrentCamera_0 (copy)
        return (if l_Players_0.LocalPlayer then l_CurrentCamera_0.ViewportSize - Vector2.new(0, 72) else l_CurrentCamera_0.ViewportSize).y;
    end, 
    X = function(_) --[[ Line: 220 ]] --[[ Name: X ]]
        -- upvalues: l_Players_0 (copy), l_UserInputService_0 (copy)
        return (if l_Players_0.LocalPlayer then l_UserInputService_0:GetMouseLocation() - Vector2.new(0, 36) else l_UserInputService_0:GetMouseLocation()).x;
    end, 
    Y = function(_) --[[ Line: 224 ]] --[[ Name: Y ]]
        -- upvalues: l_Players_0 (copy), l_UserInputService_0 (copy)
        return (if l_Players_0.LocalPlayer then l_UserInputService_0:GetMouseLocation() - Vector2.new(0, 36) else l_UserInputService_0:GetMouseLocation()).y;
    end, 
    Target = function(v73) --[[ Line: 228 ]] --[[ Name: Target ]]
        -- upvalues: v60 (copy)
        local v74, _, _, _, _ = v60(v73);
        return v74;
    end, 
    Origin = function(_) --[[ Line: 233 ]] --[[ Name: Origin ]]
        -- upvalues: l_UserInputService_0 (copy), l_CurrentCamera_0 (copy)
        local l_l_UserInputService_0_MouseLocation_1 = l_UserInputService_0:GetMouseLocation();
        local v81 = l_CurrentCamera_0:ViewportPointToRay(l_l_UserInputService_0_MouseLocation_1.x, l_l_UserInputService_0_MouseLocation_1.y, 0);
        return CFrame.new(v81.Origin, v81.Origin + v81.Direction);
    end, 
    Hit = function(v82) --[[ Line: 239 ]] --[[ Name: Hit ]]
        -- upvalues: v60 (copy)
        local _, v84, _, _, v87 = v60(v82);
        return CFrame.new(v84, v84 + v87.Direction);
    end, 
    ViewSize = function(_) --[[ Line: 246 ]] --[[ Name: ViewSize ]]
        -- upvalues: l_Players_0 (copy), l_CurrentCamera_0 (copy)
        if l_Players_0.LocalPlayer then
            return l_CurrentCamera_0.ViewportSize - Vector2.new(0, 72);
        else
            return l_CurrentCamera_0.ViewportSize;
        end;
    end, 
    Position = function(_) --[[ Line: 250 ]] --[[ Name: Position ]]
        -- upvalues: v40 (copy)
        return v40();
    end, 
    TargetSurfaceNormal = function(v90) --[[ Line: 254 ]] --[[ Name: TargetSurfaceNormal ]]
        -- upvalues: v60 (copy)
        local _, _, v93, _, _ = v60(v90);
        return v93;
    end, 
    TargetMaterial = function(v96) --[[ Line: 259 ]] --[[ Name: TargetMaterial ]]
        -- upvalues: v60 (copy)
        local _, _, _, v100, _ = v60(v96);
        return v100;
    end
};
local v103 = {};
local v104 = {};
local v105 = setmetatable({}, {
    __mode = "k"
});
v104.__index = function(v106, v107) --[[ Line: 270 ]] --[[ Name: __index ]]
    -- upvalues: v103 (copy), v105 (copy), v102 (copy)
    v107 = v107:sub(1, 1):upper() .. v107:sub(2);
    if v103[v107] then
        return v103[v107];
    elseif v105[v106].readOnly[v107] then
        return v105[v106].readOnly[v107];
    elseif v102[v107] then
        return v102[v107](v106);
    elseif v105[v106].validKey[v107] then
        return (rawget(v106, v107));
    else
        return;
    end;
end;
v104.__newindex = function(_, _, _) --[[ Line: 284 ]] --[[ Name: __newindex ]]
    return nil;
end;
v104.__tostring = function() --[[ Line: 288 ]] --[[ Name: __tostring ]]
    return "Mouse";
end;
v104.__metatable = false;
v103.new = function(v111) --[[ Line: 296 ]] --[[ Name: new ]]
    -- upvalues: l_Workspace_0 (copy), l_UserInputService_0 (copy), l_RunService_0 (copy), v105 (copy), v104 (copy)
    local v112 = {
        TargetFilter = {
            l_Workspace_0
        }, 
        TargetBlackList = {}, 
        IgnoreCharacter = true, 
        KeepDescendants = v111 or false, 
        MaxDistance = 1000, 
        OverridePosition = Vector3.new(0, 0, 0, 0)
    };
    local v113 = {};
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    local l_BindableEvent_1 = Instance.new("BindableEvent");
    local l_BindableEvent_2 = Instance.new("BindableEvent");
    local l_BindableEvent_3 = Instance.new("BindableEvent");
    local l_BindableEvent_4 = Instance.new("BindableEvent");
    local l_BindableEvent_5 = Instance.new("BindableEvent");
    local l_BindableEvent_6 = Instance.new("BindableEvent");
    local l_BindableEvent_7 = Instance.new("BindableEvent");
    local l_BindableEvent_8 = Instance.new("BindableEvent");
    local l_BindableEvent_9 = Instance.new("BindableEvent");
    table.insert(v113, l_UserInputService_0.InputBegan:Connect(function(v124, v125) --[[ Line: 321 ]]
        -- upvalues: l_BindableEvent_0 (copy), l_BindableEvent_2 (copy), l_BindableEvent_4 (copy)
        if v125 then
            return;
        elseif v124.UserInputType == Enum.UserInputType.MouseButton1 then
            l_BindableEvent_0:Fire();
            return;
        elseif v124.UserInputType == Enum.UserInputType.MouseButton2 then
            l_BindableEvent_2:Fire();
            return;
        else
            if v124.UserInputType == Enum.UserInputType.MouseButton3 then
                l_BindableEvent_4:Fire();
            end;
            return;
        end;
    end));
    table.insert(v113, l_UserInputService_0.InputEnded:Connect(function(v126, v127) --[[ Line: 338 ]]
        -- upvalues: l_BindableEvent_1 (copy), l_BindableEvent_3 (copy), l_BindableEvent_5 (copy)
        if v127 then
            return;
        elseif v126.UserInputType == Enum.UserInputType.MouseButton1 then
            l_BindableEvent_1:Fire();
            return;
        elseif v126.UserInputType == Enum.UserInputType.MouseButton2 then
            l_BindableEvent_3:Fire();
            return;
        else
            if v126.UserInputType == Enum.UserInputType.MouseButton3 then
                l_BindableEvent_5:Fire();
            end;
            return;
        end;
    end));
    table.insert(v113, l_UserInputService_0.InputChanged:Connect(function(v128, v129) --[[ Line: 355 ]]
        -- upvalues: l_BindableEvent_7 (copy), l_BindableEvent_9 (copy), l_BindableEvent_8 (copy)
        if v129 then
            return;
        elseif v128.UserInputType == Enum.UserInputType.MouseMovement then
            l_BindableEvent_7:Fire();
            return;
        else
            if v128.UserInputType == Enum.UserInputType.MouseWheel then
                if v128.Position.z > 0 then
                    l_BindableEvent_9:Fire();
                    return;
                else
                    l_BindableEvent_8:Fire();
                end;
            end;
            return;
        end;
    end));
    local l_l_UserInputService_0_MouseLocation_2 = l_UserInputService_0:GetMouseLocation();
    table.insert(v113, l_RunService_0.Heartbeat:Connect(function() --[[ Line: 375 ]]
        -- upvalues: l_UserInputService_0 (ref), l_l_UserInputService_0_MouseLocation_2 (ref), l_BindableEvent_6 (copy)
        local l_l_UserInputService_0_MouseLocation_3 = l_UserInputService_0:GetMouseLocation();
        if l_l_UserInputService_0_MouseLocation_3 == l_l_UserInputService_0_MouseLocation_2 then
            l_BindableEvent_6:Fire();
        end;
        l_l_UserInputService_0_MouseLocation_2 = l_l_UserInputService_0_MouseLocation_3;
    end));
    v105[v112] = {
        readOnly = {
            Button1Down = l_BindableEvent_0.Event, 
            Button1Up = l_BindableEvent_1.Event, 
            Button2Down = l_BindableEvent_2.Event, 
            Button2Up = l_BindableEvent_3.Event, 
            Button3Down = l_BindableEvent_4.Event, 
            Button3Up = l_BindableEvent_5.Event, 
            Idle = l_BindableEvent_6.Event, 
            Move = l_BindableEvent_7.Event, 
            WheelBackward = l_BindableEvent_8.Event, 
            WheelForward = l_BindableEvent_9.Event
        }, 
        mouseEvents = v113, 
        validKey = {
            TargetFilter = true, 
            TargetBlackList = true, 
            IgnoreCharacter = true, 
            KeepDescendants = true, 
            OverridePosition = true
        }, 
        bindableEvents = {
            l_BindableEvent_0, 
            l_BindableEvent_1, 
            l_BindableEvent_2, 
            l_BindableEvent_3, 
            l_BindableEvent_4, 
            l_BindableEvent_5, 
            l_BindableEvent_6, 
            l_BindableEvent_7, 
            l_BindableEvent_8, 
            l_BindableEvent_9
        }
    };
    return (setmetatable(v112, v104));
end;
v103.Destroy = function(v132) --[[ Line: 423 ]] --[[ Name: Destroy ]]
    -- upvalues: v105 (copy)
    local v133 = v105[v132];
    local l_mouseEvents_0 = v133.mouseEvents;
    local l_bindableEvents_0 = v133.bindableEvents;
    for v136 = 1, #l_mouseEvents_0 do
        l_mouseEvents_0[v136]:Disconnect();
    end;
    for v137 = 1, #l_bindableEvents_0 do
        l_bindableEvents_0[v137]:Destroy();
    end;
    v105[v132] = {};
end;
return v103;