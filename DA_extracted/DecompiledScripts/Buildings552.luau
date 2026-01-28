local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("WorldService");
local v5 = l_Sonar_0("Constants");
local l_AlwaysTouchAttribute_0 = v5.AlwaysTouchAttribute;
local l_AlwaysQueryAttribute_0 = v5.AlwaysQueryAttribute;
local _ = v4.KeepBuildingModels();
local v9 = v4.IsLobbyWorld();
local v10 = game:GetService("RunService"):IsServer();
local v11 = v10 and l_ServerStorage_0:WaitForChild("ObjectModels"):WaitForChild("Buildings");
for _, v13 in pairs(script:GetChildren()) do
    if v13:IsA("ModuleScript") then
        local v14 = l_Sonar_0(v13);
        for _, v16 in pairs(v13:GetChildren()) do
            if v16:IsA("ModuleScript") then
                for v17, v18 in pairs(l_Sonar_0(v16)) do
                    v14[v17] = v18;
                end;
            end;
        end;
        for v19, v20 in pairs(v14) do
            v20.BuildingCategory = v20.BuildingCategory or v13.Name;
            v20.IsFarmablePlant = v20.BuildingCategory == "FarmablePlants";
            v20.IsIncubator = v20.BuildingCategory == "Incubators";
            v20.IsHatchPartyIncubator = v20.IsHatchPartyIncubator;
            v20.MaxBuildingCount = v20.MaxBuildingCount or v20.MaxPlaced;
            if not v20.Crafting and v20.RecipeRequired then
                v20.RecipeRequired = false;
            end;
            if v10 then
                v20.Model = v11[v13.Name]:FindFirstChild(v19, true);
                if v20.Model then
                    v20.Model.PrimaryPart = v20.Model.PrimaryPart or v20.Model:FindFirstChild("Base");
                end;
                if v20.Model and not v20.Model.PrimaryPart then
                    warn("No Primary Part found for building", v19);
                elseif v20.Model and v20.Model.PrimaryPart and v9 and v10 then
                    local v21 = v20.Model.PrimaryPart:Clone();
                    v21.Size = v21.Size * 0.9;
                    v21.Name = "CollisionPart";
                    v21.CanTouch = true;
                    v21.Parent = v20.Model;
                    v21:SetAttribute(l_AlwaysTouchAttribute_0, true);
                    v20.Model.PrimaryPart:SetAttribute(l_AlwaysTouchAttribute_0, true);
                    for _, v23 in pairs(v20.Model:GetDescendants()) do
                        if v23:IsA("BasePart") then
                            if v13.Name == "FarmablePlants" then
                                v23.CanQuery = false;
                            else
                                v23.CanQuery = true;
                                v23:SetAttribute(l_AlwaysQueryAttribute_0, true);
                            end;
                            v23.CollisionGroup = v23.CollisionGroup == "Default" and "NoDragonCollision" or v23.CollisionGroup;
                        end;
                    end;
                end;
            elseif v20.Model then
                v20.Model:Destroy();
            end;
            v0[v19] = v20;
        end;
    end;
end;
return v0;