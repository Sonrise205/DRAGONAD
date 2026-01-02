local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("DataUtils");
local v3 = l_Sonar_0("MarketplaceService");
local v4 = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("T");
local _ = l_Sonar_0("Table");
local v7 = l_Sonar_0(v4.Get("Items"));
local l_Gamepasses_0 = script:WaitForChild("Gamepasses");
for _, v10 in script:GetDescendants() do
    if v10:IsA("ModuleScript") then
        v3.AddDeveloperProducts(l_Sonar_0(v10));
    end;
end;
v3.AddDeveloperProducts(v7.Potions, "ProductId", "Items");
v3.AddDeveloperProducts(v7.Accessories, "ProductId", "Items");
v3.AddDeveloperProducts(v7.Buildings, "ProductId", "Buildings");
v3.AddDeveloperProducts(v7.Flairs, "ProductId", "Flairs");
if v2.DataTemplate then
    for v11, v12 in (l_Sonar_0(l_Gamepasses_0)) do
        if v12.GiftId ~= nil then
            local v13 = v2.CreateDataValueFromType("Gift");
            v13.Name = v11;
            v13.Parent = v2.DataTemplate.Gifting.Data.GiftProducts;
        end;
    end;
end;
return {};