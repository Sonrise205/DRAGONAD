local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = {};
local v6 = l_RunService_0:IsServer();
local v7 = string.split("abcdefghijklmnopqrstuvwxyz", "");
local v8 = v6 and l_ServerStorage_0:WaitForChild("DataTemplate");
local v15 = {
    Buildings = function(v9) --[[ Line: 21 ]] --[[ Name: Buildings ]]
        -- upvalues: l_Sonar_0 (copy)
        local v10 = l_Sonar_0("GameUtils").GetItemFromCategory(v9.Value, "Buildings");
        if not v10 then
            return;
        elseif v10.Category ~= "Buildings" then
            return;
        else
            if v10.BuildingType ~= "TextSigns" and v9:FindFirstChild("DisplayText") then
                v9.DisplayText:Destroy();
            end;
            local v11 = false;
            if v10.BuildingType ~= "Incubators" then
                v11 = v10.BuildingCategory ~= "Incubators";
            end;
            if v11 and v9:FindFirstChild("Egg") then
                v9.Egg:Destroy();
            end;
            if v11 and v10.BuildingCategory ~= "FarmablePlants" and v9:FindFirstChild("LastUse") then
                v9.LastUse:Destroy();
            end;
            if v10.BuildingType ~= "CompostBin" and v9:FindFirstChild("CompostBin") then
                v9.CompostBin:Destroy();
            end;
            return;
        end;
    end, 
    Quests = function(v12, ...) --[[ Line: 61 ]] --[[ Name: Quests ]]
        -- upvalues: l_Sonar_0 (copy)
        l_Sonar_0("QuestsService").SetUpQuestDataValue(v12, ...);
    end, 
    Tools = function(_, v14) --[[ Line: 64 ]] --[[ Name: Tools ]]
        if typeof(v14) == "boolean" then
            return 1;
        elseif typeof(v14) == "number" then
            return (math.max(v14, 1));
        else
            return;
        end;
    end
};
local function v19(v16) --[[ Line: 74 ]] --[[ Name: getIndexOfValue ]]
    local l_v16_Children_0 = v16:GetChildren();
    for v18 = 1, #l_v16_Children_0 do
        if not v16:FindFirstChild(v18) then
            return v18;
        end;
    end;
    return #l_v16_Children_0 + 1;
end;
local function v20(v21, v22) --[[ Line: 89 ]] --[[ Name: setValuesOfDataValue ]]
    -- upvalues: v20 (copy)
    if v22.Value then
        v21.Value = v22.Value;
    end;
    for v23, v24 in pairs(v22) do
        if v23 ~= "Value" then
            local l_v21_FirstChild_0 = v21:FindFirstChild(v23, true);
            if l_v21_FirstChild_0 then
                if typeof(v24) == "table" then
                    v20(l_v21_FirstChild_0, v24);
                else
                    l_v21_FirstChild_0.Value = v24;
                end;
            end;
        end;
    end;
end;
v0.SetValuesOfDataValue = v20;
v0.CreateIndexedDataValue = function(v26, v27, v28) --[[ Line: 115 ]] --[[ Name: CreateIndexedDataValue ]]
    -- upvalues: v19 (copy), v0 (copy), v20 (copy)
    local v29 = v27 and v27.DataValueName or v26.Name;
    local v30 = v19(v26);
    local v31 = v0.CreateDataValueFromType(v29);
    v31.Name = v30;
    if v27 then
        v20(v31, v27);
    end;
    v0.SetupDataValue(v26, v31);
    if v28 then
        v31.Parent = v26;
    end;
    return v31;
end;
v0.GetValuesFromDataValue = function(v32) --[[ Line: 136 ]] --[[ Name: GetValuesFromDataValue ]]
    -- upvalues: v0 (copy)
    local v33 = {
        Value = v32.Value
    };
    for _, v35 in v32:GetChildren() do
        if v0.IsValueObject(v35) then
            v33[v35.Name] = v35.Value;
        end;
    end;
    local l_Genetics_0 = v32:FindFirstChild("Genetics");
    if l_Genetics_0 then
        for _, v38 in l_Genetics_0:GetChildren() do
            if v0.IsValueObject(v38) then
                v33[v38.Name] = v38.Value;
            end;
        end;
        v33.Override = l_Genetics_0.Generation.Override.Value;
    end;
    local l_Skills_0 = v32:FindFirstChild("Skills");
    if l_Skills_0 then
        for _, v41 in l_Skills_0:GetChildren() do
            if v0.IsValueObject(v41) then
                local l_Experience_0 = v41:FindFirstChild("Experience");
                v33[v41.Name] = {
                    Value = v41.Value, 
                    Experience = l_Experience_0 and l_Experience_0.Value or 0
                };
            end;
        end;
        v33.Override = l_Genetics_0.Generation.Override.Value;
    end;
    return v33;
end;
v0.CreateDataValueFromType = function(v43) --[[ Line: 183 ]] --[[ Name: CreateDataValueFromType ]]
    -- upvalues: v5 (copy)
    return v5[v43] and v5[v43]:Clone();
end;
v0.GetDataValueFromType = function(v44) --[[ Line: 188 ]] --[[ Name: GetDataValueFromType ]]
    -- upvalues: v5 (copy)
    return v5[v44];
end;
v0.ResetDataValue = function(v45, v46) --[[ Line: 194 ]] --[[ Name: ResetDataValue ]]
    for _, v48 in pairs(v45:GetDescendants()) do
        if not v46 or not table.find(v46, v48.Name) then
            if v48:IsA("StringValue") then
                v48.Value = "";
            elseif v48:IsA("IntValue") or v48:IsA("NumberValue") then
                v48.Value = 0;
            elseif v48:IsA("BoolValue") then
                v48.Value = false;
            end;
        end;
    end;
end;
v0.SetupDataValue = function(v49, v50, ...) --[[ Line: 211 ]] --[[ Name: SetupDataValue ]]
    -- upvalues: v15 (copy)
    if not v15[v49.Name] then
        return;
    else
        return v15[v49.Name](v50, ...);
    end;
end;
v0.SetupDragonForTransfer = function(v51) --[[ Line: 220 ]] --[[ Name: SetupDragonForTransfer ]]
    v51.Tradable.Value = false;
    v51.Favourite.Value = false;
    v51.Storage.Value = false;
    v51.Accessories:ClearAllChildren();
end;
v0.IsValueObject = function(v52) --[[ Line: 228 ]] --[[ Name: IsValueObject ]]
    return v52.ClassName:match("Value$") ~= nil;
end;
v0.GetId = function(v53) --[[ Line: 233 ]] --[[ Name: GetId ]]
    -- upvalues: v0 (copy)
    return v0.GetIdFromUserId(v53.UserId);
end;
v0.GetIdFromUserId = function(v54) --[[ Line: 238 ]] --[[ Name: GetIdFromUserId ]]
    -- upvalues: v7 (copy)
    return v54 .. "_" .. tick() .. v7[math.random(1, #v7)];
end;
for _, v56 in l_ReplicatedStorage_0.Assets.DataTemplates:GetChildren() do
    if v5[v56.Name] then
        warn("Data Value Template already found for", v56.Name);
    end;
    v5[v56.Name] = v56;
end;
v0.DataTemplate = v8;
return v0;