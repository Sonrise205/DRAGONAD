local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("StorageUtils");
local v4 = l_Sonar_0("TimeUtils");
local v5 = l_Sonar_0(v3.Get("Dragons"));
local _ = l_Sonar_0("Constants");
local v7 = {
    BreedOnce = 1, 
    Other = 0.5
};
v0.GetBreedingCost = function(v8) --[[ Line: 21 ]] --[[ Name: GetBreedingCost ]]
    -- upvalues: v5 (copy), v7 (copy)
    local v9 = v5[v8.Value];
    if not v9 then
        return nil;
    else
        local l_MinAmount_0 = v9.Rarity.BreedCost.MinAmount;
        return (math.clamp(math.round(l_MinAmount_0 * (v9.BreedOnce and v7.BreedOnce or v7.Other)), 0, l_MinAmount_0));
    end;
end;
v0.GetBreedingCostForDragons = function(v11, v12) --[[ Line: 32 ]] --[[ Name: GetBreedingCostForDragons ]]
    -- upvalues: v0 (copy)
    local v13 = v11 and v0.GetBreedingCost(v11);
    local v14 = v12 and v0.GetBreedingCost(v12);
    return v13 and v14 and math.max(v13, v14) or nil;
end;
v0.PostBreedingCostAnalytics = function(v15, v16, v17) --[[ Line: 39 ]] --[[ Name: PostBreedingCostAnalytics ]]
    v15.Analytics:AddBatchedResourceEvent({
        FlowType = "Sink", 
        VirtualCurrency = "Coins", 
        ItemType = "DragonBreeding", 
        ItemId = v16 or "", 
        Amount = v17
    });
end;
v0.ResetSkillLevelTimes = function(v18) --[[ Line: 50 ]] --[[ Name: ResetSkillLevelTimes ]]
    -- upvalues: v4 (copy)
    for _, v20 in v18.Skills:GetChildren() do
        v20.LastLevel.Value = v4.Get();
    end;
end;
return v0;