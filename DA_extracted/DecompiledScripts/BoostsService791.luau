local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Dictionary");
local v5 = l_Sonar_0("MarketplaceService");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("TimeUtils");
local v8 = l_Sonar_0("Constants");
local v9 = l_Sonar_0(v6.Get("Boosts"));
local v10 = v4.Merge(v9, {});
local l_PlayerWrappers_0 = v8.PlayerWrappers;
local v12 = l_RunService_0:IsServer();
v0.GetBoostValue = function(v13, v14) --[[ Line: 26 ]] --[[ Name: GetBoostValue ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v15 = l_PlayerWrappers_0[v13];
    if not v15 then
        return nil;
    else
        if v15.EventData ~= nil then
            local l_FirstChild_0 = v15.EventData:FindFirstChild(v14, true);
            if l_FirstChild_0 then
                return l_FirstChild_0, "Event";
            end;
        end;
        return v15.BoostsData:FindFirstChild(v14), "Standard";
    end;
end;
v0.GetRemainingTime = function(v17) --[[ Line: 43 ]] --[[ Name: GetRemainingTime ]]
    -- upvalues: v7 (copy)
    assert(v17, "Boost value is required");
    local l_End_0 = v17:FindFirstChild("End");
    if l_End_0 ~= nil then
        return (math.clamp(l_End_0.Value - v7.Get(), 0, 1e999));
    else
        return v17.Value;
    end;
end;
v0.IsBoostActive = function(v19, v20) --[[ Line: 56 ]] --[[ Name: IsBoostActive ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v21, v22 = v0.GetBoostValue(v19, v20);
    if not v21 then
        return false;
    elseif v22 == "Event" then
        local v23 = false;
        if v21.End.Value > 0 then
            v23 = v7.Get() < v21.End.Value;
        end;
        return v23;
    else
        return v21.Value > 0;
    end;
end;
v0.GetBoostFromName = function(v24) --[[ Line: 71 ]] --[[ Name: GetBoostFromName ]]
    -- upvalues: v9 (copy)
    return v9[v24];
end;
v0.GetAllBoosts = function() --[[ Line: 76 ]] --[[ Name: GetAllBoosts ]]
    -- upvalues: v10 (copy)
    return v10;
end;
if v12 then
    v5.AddProductHandler("Boosts", function(v25, v26) --[[ Line: 82 ]]
        -- upvalues: v7 (copy)
        local v27 = v26.GetBoostDuration and v26.GetBoostDuration(table.find(v26.Products, v26.ProductId)) or table.find(v26.Products, v26.ProductId) * v7.Cycles.Hour;
        v25:GiveItem("Boosts", v26.BoostName, v27);
        return {
            ItemType = v26.BoostName, 
            ItemId = v27
        };
    end);
end;
return v0;