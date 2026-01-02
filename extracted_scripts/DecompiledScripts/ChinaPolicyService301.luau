local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Terrain_0 = workspace.Terrain;
local _ = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = game:GetService("RunService"):IsServer();
local function v7(v6) --[[ Line: 26 ]] --[[ Name: destroyInstance ]]
    if not v6.Destroy then
        return;
    else
        v6:Destroy();
        return;
    end;
end;
local function v9(v8) --[[ Line: 35 ]] --[[ Name: destroyTerrain ]]
    -- upvalues: l_Terrain_0 (copy)
    l_Terrain_0:FillBlock(v8.CFrame, v8.Size, Enum.Material.Air);
    v8:Destroy();
end;
local function v11(v10) --[[ Line: 42 ]] --[[ Name: changeCurrencyLabel ]]
    v10.Visible = true;
end;
v0.IsActive = function(_) --[[ Line: 49 ]] --[[ Name: IsActive ]]
    -- upvalues: v0 (copy)
    if not v0.ActiveValue then
        repeat
            wait();
        until v0.ActiveValue;
    end;
    return v0.ActiveValue.Value;
end;
v0.IsItemSuitableForChina = function(_, v14) --[[ Line: 64 ]] --[[ Name: IsItemSuitableForChina ]]
    -- upvalues: v0 (copy)
    if not v0:IsActive() then
        return true;
    elseif type(v14) == "table" then
        if v14.NotSuitableForChina then
            return false;
        else
            return true;
        end;
    elseif typeof(v14) == "Instance" then
        return not v14:FindFirstChild("NotSuitableForChina");
    else
        return;
    end;
end;
v0.GetDisplayName = function(_, _, v17) --[[ Line: 84 ]] --[[ Name: GetDisplayName ]]
    -- upvalues: v0 (copy)
    if not v0:IsActive() then
        return;
    else
        local v18 = nil;
        if type(v17) == "table" then
            return v17.ChinaDisplayName;
        else
            if typeof(v17) == "Instance" then
                v18 = v17:FindFirstChild("NotSuitableForChina");
                v18 = v18 and v18.Value;
            end;
            return v18;
        end;
    end;
end;
if v5 then
    local l_BoolValue_0 = Instance.new("BoolValue");
    l_BoolValue_0.Name = "UsingChinaPolicy";
    l_BoolValue_0.Value = false;
    l_BoolValue_0.Parent = l_ReplicatedStorage_0;
end;
v0.ActiveValue = l_ReplicatedStorage_0:WaitForChild("UsingChinaPolicy");
if v5 then

end;
if v0:IsActive() then
    l_CollectionService_0:GetInstanceAddedSignal("Remove"):Connect(v7);
    for _, v21 in pairs(l_CollectionService_0:GetTagged("Remove")) do
        task.spawn(v7, v21);
    end;
    l_CollectionService_0:GetInstanceAddedSignal("RemoveTerrain"):Connect(v9);
    for _, v23 in pairs(l_CollectionService_0:GetTagged("RemoveTerrain")) do
        task.spawn(v9, v23);
    end;
    l_CollectionService_0:GetInstanceAddedSignal("CurrencyLabel"):Connect(v11);
    for _, v25 in pairs(l_CollectionService_0:GetTagged("CurrencyLabel")) do
        v25.Visible = true;
    end;
end;
return v0;