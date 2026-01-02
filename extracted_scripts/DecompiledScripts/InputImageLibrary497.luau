local l_Nevermore_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"));
local v1 = {
    ClassName = "InputImageLibrary"
};
v1.__index = v1;
v1.new = function(v2) --[[ Line: 9 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v3 = setmetatable({}, v1);
    v3._spritesheets = {};
    v3:_loadSpriteSheets(v2);
    return v3;
end;
v1.GetPreloadAssetIds = function(v4) --[[ Line: 18 ]] --[[ Name: GetPreloadAssetIds ]]
    local v5 = {};
    for _, v7 in pairs(v4._spritesheets) do
        for _, v9 in pairs(v7) do
            table.insert(v5, v9:GetPreloadAssetId());
        end;
    end;
    return v5;
end;
v1._loadSpriteSheets = function(v10, v11) --[[ Line: 28 ]] --[[ Name: _loadSpriteSheets ]]
    -- upvalues: l_Nevermore_0 (copy)
    for _, v13 in pairs(v11:GetChildren()) do
        v10._spritesheets[v13.Name] = {};
        for _, v15 in pairs(v13:GetChildren()) do
            if v15:IsA("ModuleScript") then
                v10._spritesheets[v13.Name][v15.Name] = l_Nevermore_0(v15).new();
            end;
        end;
    end;
end;
InterceptPlayStation = function(v16) --[[ Line: 40 ]] --[[ Name: InterceptPlayStation ]]
    if v16 == "Gamepad" and game:GetService("UserInputService"):GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" then
        v16 = "GamepadPlayStation";
    end;
    return v16;
end;
v1.GetSprite = function(v17, v18, v19, v20) --[[ Line: 51 ]] --[[ Name: GetSprite ]]
    local v21 = v17:_pickSheet(v18, v19, (InterceptPlayStation(v20)));
    if v21 then
        return v21:GetSprite(v18);
    else
        return nil;
    end;
end;
v1.GetScaledImageLabel = function(v22, v23, v24, v25) --[[ Line: 61 ]] --[[ Name: GetScaledImageLabel ]]
    v25 = InterceptPlayStation(v25);
    local v26 = v22:_getImageInstance("ImageLabel", v23, v24 or "Dark", v25);
    if not v26 then
        return nil;
    else
        local l_Size_0 = v26.Size;
        local v28 = l_Size_0.Y.Offset / l_Size_0.X.Offset;
        local l_UIAspectRatioConstraint_0 = Instance.new("UIAspectRatioConstraint");
        l_UIAspectRatioConstraint_0.DominantAxis = Enum.DominantAxis.Height;
        l_UIAspectRatioConstraint_0.AspectRatio = v28;
        l_UIAspectRatioConstraint_0.Parent = v26;
        v26.Size = UDim2.new(1, 0, 1, 0);
        return v26;
    end;
end;
v1._pickSheet = function(v30, v31, v32, v33) --[[ Line: 81 ]] --[[ Name: _pickSheet ]]
    v33 = InterceptPlayStation(v33);
    local function v38(v34) --[[ Line: 83 ]] --[[ Name: findSheet ]]
        -- upvalues: v32 (copy), v31 (copy)
        local v35 = v34[v32];
        if v35 and v35:HasSprite(v31) then
            return v35;
        else
            for _, v37 in pairs(v34) do
                if v37:HasSprite(v31) then
                    return v37;
                end;
            end;
            return;
        end;
    end;
    local v39 = v30._spritesheets[v33];
    local v40 = v39 and v38(v39);
    if v40 then
        return v40;
    else
        for _, v42 in pairs(v30._spritesheets) do
            local v43 = v38(v42);
            if v43 then
                return v43;
            end;
        end;
        return nil;
    end;
end;
v1._getImageInstance = function(v44, v45, v46, v47, v48) --[[ Line: 119 ]] --[[ Name: _getImageInstance ]]
    local v49 = v44:_pickSheet(v46, v47, v48);
    if v49 then
        return v49:GetSprite(v46):Get(v45);
    else
        return nil;
    end;
end;
return v1.new(script:WaitForChild("Spritesheets"));