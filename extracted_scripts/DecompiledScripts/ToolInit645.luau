local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Binder");
local v6 = {
    FishingRod = l_Sonar_0("FishingRodClassClient"), 
    MiniMightMob = l_Sonar_0("MiniMightMobClassClient")
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local function v9(v8) --[[ Line: 24 ]] --[[ Name: toolAdded ]]
    -- upvalues: v6 (copy), l_CollectionService_0 (copy)
    if not v8:IsA("Tool") then
        return;
    elseif not v6[v8.Name] then
        return;
    else
        l_CollectionService_0:AddTag(v8, v8.Name .. "Tool");
        return;
    end;
end;
local function v13(v10) --[[ Line: 37 ]] --[[ Name: backpackAdded ]]
    -- upvalues: v9 (copy), v6 (copy), l_CollectionService_0 (copy)
    if v10.Name ~= "Backpack" then
        return;
    else
        v10.ChildAdded:Connect(v9);
        for _, v12 in v10:GetChildren() do
            if v12:IsA("Tool") and v6[v12.Name] then
                l_CollectionService_0:AddTag(v12, v12.Name .. "Tool");
            end;
        end;
        return;
    end;
end;
for v14, v15 in v6 do
    v5.new(v14 .. "Tool", v15):Init();
end;
l_LocalPlayer_0.ChildAdded:Connect(v13);
v13(l_LocalPlayer_0:WaitForChild("Backpack"));
return v0;