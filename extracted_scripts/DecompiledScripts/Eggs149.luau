local v0 = {};
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("WeightedProbability");
local v6 = l_Sonar_0("Table");
local v7 = game:GetService("RunService"):IsServer();
local v8 = v7 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("Eggs");
local function v14(v9, v10, v11) --[[ Line: 19 ]] --[[ Name: addEgg ]]
    -- upvalues: v0 (copy), v4 (copy), v5 (copy), v7 (copy), v8 (copy)
    v0[v10] = v11;
    if v11.CantTrade then
        v11.NotPurchasable = true;
    end;
    if v11.Dragons then
        for v12, _ in pairs(v11.Dragons) do
            if not v4.GetSpeciesFromName(v12) then
                warn("No Dragon found for", v12, v10);
                v11.Dragons[v12] = nil;
            end;
        end;
    end;
    if v11.Elements then
        v11.WeightedElements = v5.getWeightedItems(v11.Elements);
    end;
    if v11.CosmeticTraits then
        v11.WeightedCosmeticTraits = v5.getWeightedItems(v11.CosmeticTraits);
    end;
    if v7 then
        v11.Model = v11.Model or v8[v9.Name]:FindFirstChild(v10, true);
        if v11.Model and v11.Model.ClassName == "Folder" then
            v11.Model = v11.Model:FindFirstChild(v10);
        end;
        if v11.Model then
            v11.Model.PrimaryPart = v11.Model.PrimaryPart or v11.Model:FindFirstChild("Egg");
            if v11.Model and not v11.Model.PrimaryPart then
                warn("No Primary Part found for egg", v10);
            end;
        end;
    end;
end;
for _, v16 in pairs(script:GetChildren()) do
    if v16:IsA("ModuleScript") then
        for v17, v18 in pairs(l_Sonar_0(v16)) do
            if v18.Variants then
                for v19, v20 in v18.Variants do
                    local v21 = v17 .. v20.Variant;
                    local v22 = v6.DeepCopy(v18);
                    for v23, v24 in v20 do
                        v22[v23] = v24;
                    end;
                    v22.ModelName = v17;
                    v22.Variants = nil;
                    v22.VariantOf = v17;
                    if v19 == 1 then
                        v22.VariantFrom = v17;
                    end;
                    if v19 == #v18.Variants then
                        local v25 = v6.DeepCopy(v22);
                        v25.EggValueName = v21;
                        v14(v16, v17, v25);
                    end;
                    v14(v16, v21, v22);
                end;
            else
                v14(v16, v17, v18);
            end;
        end;
    end;
end;
for _, v27 in pairs({
    "RandomEgg", 
    "MysteryEgg"
}) do
    v0[v27].Eggs = {};
    for v28, v29 in pairs(v0) do
        if v29.InRandomEgg then
            v0[v27].Eggs[#v0[v27].Eggs + 1] = v28;
        end;
    end;
end;
return v0;