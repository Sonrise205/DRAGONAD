local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DragonService");
local v4 = l_Sonar_0("FormatNumber");
local v5 = l_Sonar_0("MathUtils");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("Constants");
local l_DragonAttachments_0 = v7.DragonAttachments;
local v9 = {
    Scaling = {
        Min = 0.45, 
        Max = 1.5
    }, 
    Rotation = {
        Min = -180, 
        Max = 180
    }
};
local v10 = {
    NoGamepass = 2, 
    Gamepass = 3
};
local l_Accessories_0 = l_Sonar_0(v6.Get("Items")).Accessories;
local l_AccessoriesMaxLimit_0 = v7.AccessoriesMaxLimit;
local v13 = {};
local function v18(v14) --[[ Line: 41 ]] --[[ Name: findAttachmentsInInstance ]]
    -- upvalues: l_DragonAttachments_0 (copy)
    local v15 = {};
    for _, v17 in pairs(v14:GetChildren()) do
        if l_DragonAttachments_0[v17.Name] then
            v15[v17.Name] = v17;
        end;
    end;
    return v15;
end;
v0.SetAccessoryTansformation = function(v19, v20) --[[ Line: 54 ]] --[[ Name: SetAccessoryTansformation ]]
    -- upvalues: v9 (copy), v5 (copy)
    for _, v22 in pairs(v19:GetChildren()) do
        local v23 = v20[v22.Name];
        if v23 then
            local v24 = v9[v22.Name];
            if v24 then
                v23 = v5.clampVector(v23, v24.Min, v24.Max);
            end;
            v22.Value = v23;
        end;
    end;
end;
v0.GetAttachments = function(v25) --[[ Line: 70 ]] --[[ Name: GetAttachments ]]
    -- upvalues: v18 (copy)
    local v26 = {};
    for _, v28 in pairs(v25:GetChildren()) do
        if v28:IsA("BasePart") then
            local v29 = v18(v28);
            if next(v29) then
                for v30, v31 in pairs(v29) do
                    v26[v30] = v31;
                end;
            end;
        end;
    end;
    return v26;
end;
v0.GetAttachmentsForDragon = function(v32) --[[ Line: 89 ]] --[[ Name: GetAttachmentsForDragon ]]
    -- upvalues: v3 (copy), v13 (copy), v0 (copy)
    local v33 = v3.GetModelType(v32);
    local v34 = v3.GetAge(v32.Age.Value);
    local v35 = v34 == "Young" and "Young" or v32.Value;
    if not v13[v35] then
        v13[v35] = {};
    end;
    if not v13[v35][v33] then
        v13[v35][v33] = {};
    end;
    if not v13[v35][v33][v34] then
        local v36 = v3.GetFullDragonModel(v32.Value, v3.GetAge(v32.Age.Value), v3.GetModelType(v32));
        v13[v35][v33][v34] = v0.GetAttachments(v36);
    end;
    return v13[v35][v33][v34];
end;
v0.GetAttachmentForDragon = function(v37, v38) --[[ Line: 117 ]] --[[ Name: GetAttachmentForDragon ]]
    -- upvalues: v0 (copy)
    return v0.GetAttachmentsForDragon(v37)[v38];
end;
v0.GetAccessoryFromDragon = function(v39, v40) --[[ Line: 124 ]] --[[ Name: GetAccessoryFromDragon ]]
    return v39.Accessories:FindFirstChild(v40);
end;
v0.GetEquippedAccessoryFromDragons = function(v41, v42, v43) --[[ Line: 130 ]] --[[ Name: GetEquippedAccessoryFromDragons ]]
    -- upvalues: v0 (copy)
    for _, v45 in pairs(v41.DragonsData:GetChildren()) do
        if not v43 or v45 == v43 then
            local v46 = v0.GetAccessoryFromDragon(v45, v42.Name);
            if v46 then
                return v46, v45;
            end;
        end;
    end;
end;
v0.GetEquippedAccessoriesOnAttachment = function(v47, v48, v49) --[[ Line: 147 ]] --[[ Name: GetEquippedAccessoriesOnAttachment ]]
    -- upvalues: l_Accessories_0 (copy)
    local v50 = {};
    for _, v52 in ipairs(v48.Accessories:GetChildren()) do
        local l_v47_FirstChild_0 = v47:FindFirstChild(v52.Name);
        if l_v47_FirstChild_0 then
            local v54 = l_Accessories_0[l_v47_FirstChild_0.Value];
            if v54 and v54.Attachment == v49 then
                table.insert(v50, v52);
            end;
        end;
    end;
    return v50;
end;
v0.DeleteAccessoryFromData = function(v55, v56) --[[ Line: 165 ]] --[[ Name: DeleteAccessoryFromData ]]
    local l_FirstChild_0 = v55.AccessoriesData:FindFirstChild(v56);
    if l_FirstChild_0 then
        l_FirstChild_0:Destroy();
    end;
    local v58 = {};
    for _, v60 in pairs(v55.DragonsData:GetChildren()) do
        local l_FirstChild_1 = v60.Accessories:FindFirstChild(v56);
        if l_FirstChild_1 then
            table.insert(v58, l_FirstChild_1);
        end;
    end;
    for _, v63 in pairs(v58) do
        v63:Destroy();
    end;
    return l_FirstChild_0.Value;
end;
v0.GetAccessoryLimitCost = function(v64) --[[ Line: 189 ]] --[[ Name: GetAccessoryLimitCost ]]
    -- upvalues: v4 (copy)
    local v65 = 20;
    local v66 = v64:GetIndexedLimit("Accessories") / 5;
    local v67 = v66 > 1 and (v65 * v66 ^ 1.8) ^ 1.8 / 10 or 500;
    return (math.max(500, v4.round(v67, 500)));
end;
v0.CanUpgradeAccessoryLimit = function(v68) --[[ Line: 197 ]] --[[ Name: CanUpgradeAccessoryLimit ]]
    -- upvalues: l_AccessoriesMaxLimit_0 (copy), v0 (copy)
    if v68:GetIndexedLimit("Accessories") >= l_AccessoriesMaxLimit_0 then
        return "MaxLimit";
    elseif not v68:CanAffordItem(v0.GetAccessoryLimitCost(v68), "Coins") then
        return "CantAfford";
    else
        return true;
    end;
end;
v0.AccessorySlotIncrement = 5;
v0.TransformConstraints = v9;
v0.Attachments = l_DragonAttachments_0;
v0.MaxAccessoryPerAttachment = v10;
return v0;