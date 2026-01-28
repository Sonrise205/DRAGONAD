local v0 = {};
local v1 = game:GetService("RunService"):IsServer();
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DailyMissionsService");
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("MarketplaceService");
local v7 = l_Sonar_0("Signal");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("TimeUtils");
local v10 = {
    Item = "AncientSkriffeiEgg", 
    Amount = 1
};
local l_MissionDescriptions_0 = v4.MissionDescriptions;
local v12 = if v5.IsTestGame() then {
    [1] = {
        Type = "CompleteWinterMissions", 
        Amount = 2
    }, 
    [2] = {
        Type = "HatchWinterDragons", 
        Amount = 10
    }, 
    [3] = {
        Type = "DefeatMobsWithSnowball", 
        Amount = 10
    }, 
    [4] = {
        Type = "CompleteSnowdownMissions", 
        Amount = 1
    }
} else {
    [1] = {
        Type = "CompleteWinterMissions", 
        Amount = 5
    }, 
    [2] = {
        Type = "HatchWinterDragons", 
        Amount = 35
    }, 
    [3] = {
        Type = "DefeatMobsWithSnowball", 
        Amount = 40
    }, 
    [4] = {
        Type = "CompleteSnowdownMissions", 
        Amount = 1
    }
};
local l_AncientSkriffeiPurchase_0 = l_Sonar_0(v8.Get("OtherProducts")).AncientSkriffeiPurchase;
local v14 = v5.IsTestGame() and 0 or 1766523600;
local v15 = {};
for v16, v17 in ipairs(v12) do
    if not v15[v17.Type] then
        v15[v17.Type] = {};
    end;
    table.insert(v15[v17.Type], v16);
    v17.Description = l_MissionDescriptions_0[v17.Type](v17.Amount);
end;
local v18 = v7.new();
local v19 = false;
v0.HasStarted = function() --[[ Line: 53 ]] --[[ Name: HasStarted ]]
    -- upvalues: v9 (copy), v14 (copy)
    return v9.Get() >= v14;
end;
local function v22(_, v21) --[[ Line: 58 ]] --[[ Name: setStart ]]
    -- upvalues: v19 (ref), v9 (copy), v14 (copy), v18 (copy)
    if v19 then
        return;
    else
        v19 = v9.Get() >= v14;
        if v19 and not v21 then
            v18:Fire();
        end;
        return;
    end;
end;
v0.IsClaimable = function(v23) --[[ Line: 69 ]] --[[ Name: IsClaimable ]]
    -- upvalues: v0 (copy), v12 (copy)
    if not v0.HasStarted() then
        return false;
    elseif v0.IsClaimed(v23) then
        return false;
    else
        for v24 in ipairs(v12) do
            if not v0.IsMissionComplete(v23, v24) then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.GetClaimedValue = function(v25) --[[ Line: 87 ]] --[[ Name: GetClaimedValue ]]
    return v25.EventData.AncientSkriffeiMissions;
end;
v0.IsClaimed = function(v26) --[[ Line: 92 ]] --[[ Name: IsClaimed ]]
    -- upvalues: v0 (copy)
    return v0.GetClaimedValue(v26).Value;
end;
v0.GetMissionValue = function(v27, v28) --[[ Line: 97 ]] --[[ Name: GetMissionValue ]]
    return v27.EventData.AncientSkriffeiMissions[v28];
end;
v0.IsMissionComplete = function(v29, v30) --[[ Line: 102 ]] --[[ Name: IsMissionComplete ]]
    -- upvalues: v0 (copy), v12 (copy)
    if v29.EventData.AncientSkriffeiMissions.Value then
        return true;
    else
        v30 = tonumber(v30);
        local v31 = v0.GetMissionValue(v29, v30);
        if v31.Value then
            return true;
        elseif v31.Progress.Value >= v12[v30].Amount then
            return true;
        else
            return false;
        end;
    end;
end;
for _, v33 in pairs({
    v22
}) do
    v9.OnTimeChanged:Connect(v33);
    v33(true);
end;
if v1 then
    v6.AddProductHandler(l_AncientSkriffeiPurchase_0.ProductType, function(v34, v35) --[[ Line: 125 ]]
        -- upvalues: v5 (copy), v10 (copy), l_AncientSkriffeiPurchase_0 (copy)
        local v36 = v5.GetObjectFromName(v10.Item);
        v34:GiveItem(v36.ItemType, v36.Name, v10.Amount, l_AncientSkriffeiPurchase_0.ProductType, nil, true);
        return {
            ItemType = v35.ProductType, 
            ItemId = l_AncientSkriffeiPurchase_0.ProductId
        };
    end);
end;
v0.Reward = v10;
v0.MissionDescriptions = l_MissionDescriptions_0;
v0.Missions = v12;
v0.MissionsByType = v15;
v0.PurchaseProduct = l_AncientSkriffeiPurchase_0;
v0.StartTime = v14;
v0.StateSignal = v18;
if not v1 then
    task.spawn(function() --[[ Line: 149 ]]
        -- upvalues: v6 (copy), l_AncientSkriffeiPurchase_0 (copy), v0 (copy)
        v0.PurchaseProductInfo = v6.GetProductInfo(l_AncientSkriffeiPurchase_0.ProductId, Enum.InfoType.Product);
    end);
end;
return v0;