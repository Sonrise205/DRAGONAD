local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GameUtils");
local v3 = l_Sonar_0("DisplayUtils");
local v4 = {};
for _, v6 in script:GetChildren() do
    local v7 = l_Sonar_0(v6);
    for v8, v9 in v7.Items do
        v9.Currency = v9.Currency or "QuestToken";
        local v10 = v2.GetObjectFromName(v8);
        if not v10 then
            error(string.format("DynamicShop NPC Invalid Item, %s.%s", v6.Name, v8), 0);
        end;
        if v9.Price == -1 then
            if v10.ProductId then
                v9.Price = nil;
                v9.ProductId = v10.ProductId;
            else
                if not v10.Buy then
                    error(string.format("DynamicShop NPC unable to find price, %s.%s", v6.Name, v8), 0);
                end;
                v9.Price = v10.Buy;
            end;
        end;
        if v10.TreasureMap then
            v9.TreasureMap = v10.TreasureMap;
            v9.TreasureMapDisplayName = v3.GetDisplayName(v8, v10);
        end;
    end;
    v4[v6.Name] = v7;
end;
return v4;