local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("AchievementsService");
local _ = l_Sonar_0("DataUtils");
local v6 = l_Sonar_0("DataUtils");
local v7 = l_Sonar_0("EventService");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("Signal");
local _ = l_Sonar_0("StorageUtils");
local _ = l_Sonar_0("TimeUtils");
local v13 = l_Sonar_0("WorldService");
local v14 = not v2 and l_Sonar_0("NotificationsClient");
local v15 = l_Sonar_0("DragonService");
local v16 = v2 and l_Sonar_0("BreedingService");
local _ = l_Sonar_0("Constants");
local _ = v13.GetWorldName();
local v19 = {
    [1] = {
        Item = "Hearts", 
        Amount = 250, 
        PointsRequired = 40
    }, 
    [2] = {
        Item = "Fayrah", 
        Amount = 1, 
        PointsRequired = 100
    }, 
    [3] = {
        Item = "LollipopThemePotion", 
        Amount = 1, 
        PointsRequired = 175
    }, 
    [4] = {
        Item = "SugarPotion", 
        Amount = 1, 
        PointsRequired = 280
    }, 
    [5] = {
        Item = "LovePotion", 
        Amount = 1, 
        PointsRequired = 425
    }, 
    [6] = {
        Item = "BlissThemePotion", 
        Amount = 1, 
        PointsRequired = 625
    }, 
    [7] = {
        Item = "Desygual", 
        Amount = 1, 
        PointsRequired = 880
    }, 
    [8] = {
        Item = "ChocolatePotion", 
        Amount = 1, 
        PointsRequired = 1230
    }, 
    [9] = {
        Item = "BlossomingAuraTraitPotion", 
        Amount = 1, 
        PointsRequired = 1720
    }, 
    [10] = {
        Item = "Cutiepatoo", 
        Amount = 1, 
        PointsRequired = 2400
    }
};
local v37 = {
    Dragons = function(v20, v21, _) --[[ Line: 85 ]]
        -- upvalues: v15 (copy), v16 (copy)
        if not v20.PlayerWrapper:CanGiveIndexedItem("Dragons") then
            return false, "MaxDragonCapacity";
        else
            local _ = v15.GetSpeciesFromName(v21.Item);
            local v24 = {
                Species = v21.Item, 
                Age = v15.GetNearAgedFromAge("Juvenile"), 
                DefaultColors = true, 
                Tradable = true, 
                ItemType = "ValentinesEventPass"
            };
            local v25 = v16.CreateDragon(v20.PlayerWrapper, v24, true);
            v20.PlayerWrapper.DragonpediaWrapper:DragonHatched(v25);
            return true;
        end;
    end, 
    AlchemyBottles = function(v26, v27, v28) --[[ Line: 103 ]]
        v26.PlayerWrapper:GiveItem(v28.ItemType, v27.Amount or 1, "ValentinesEventPass");
        return true;
    end, 
    AlchemyElixir = function(v29, v30, v31) --[[ Line: 107 ]]
        v29.PlayerWrapper:GiveItem(v31.ItemType, v30.Amount or 1, "ValentinesEventPass");
        return true;
    end, 
    MysteryEgg = function(v32, v33, v34) --[[ Line: 111 ]]
        -- upvalues: v8 (copy)
        local l_Eggs_0 = v8.GetObjectFromName("MysteryEgg").Eggs;
        local v36 = Random.new():NextInteger(1, #l_Eggs_0);
        v32.PlayerWrapper:GiveItem(v34.ItemType, l_Eggs_0[v36], v33.Amount or 1, "ValentinesEventPass");
        return true;
    end
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v39 = v9.GetRemoteFunction("ClaimEventPassRemote");
local v40 = {};
v0.new = function(v41) --[[ Line: 127 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), l_LocalPlayer_0 (copy), v19 (copy), v40 (copy)
    local v42 = setmetatable({}, v0);
    v42.Maid = v41.Maid;
    v42.Player = v41.Player;
    v42.PlayerWrapper = v41;
    if l_LocalPlayer_0 and v42.Player ~= l_LocalPlayer_0 then
        return v42;
    else
        v42.Rewards = v19;
        v42.PlayerData = v42.PlayerWrapper.PlayerData;
        v42.Points = v42.PlayerWrapper.EventData:WaitForChild("Points");
        v42.EggsHatched = v42.PlayerWrapper.EventData:WaitForChild("EggsHatched");
        v42:Init();
        v42.PlayerWrapper.EventPassWrapper = v42;
        v40[v42.Player] = v42;
        return v42;
    end;
end;
v0.Destroy = function(v43) --[[ Line: 151 ]] --[[ Name: Destroy ]]
    -- upvalues: v40 (copy)
    v40[v43.Player] = nil;
    setmetatable(v43, nil);
end;
v0.Init = function(v44) --[[ Line: 156 ]] --[[ Name: Init ]]
    -- upvalues: v10 (copy), v2 (copy)
    v44.PointsChangedSignal = v10.new();
    v44.Maid:GiveTask(v44.PointsChangedSignal);
    v44.Maid:GiveTask(v44.Points:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 159 ]]
        -- upvalues: v44 (copy)
        v44:UpdateTier();
    end));
    v44:UpdateTier();
    if v2 then
        v44:InitServer();
        return;
    else
        v44:InitClient();
        return;
    end;
end;
v0.InitServer = function(v45) --[[ Line: 171 ]] --[[ Name: InitServer ]]
    -- upvalues: v7 (copy)
    v45.Maid:GiveTask(v45.PlayerWrapper.EggHatchedSignal:Connect(function(v46) --[[ Line: 172 ]]
        -- upvalues: v45 (copy), v7 (ref)
        if v46 ~= "SakuraEgg" then
            return;
        else
            local l_EggsHatched_0 = v45.EggsHatched;
            l_EggsHatched_0.Value = l_EggsHatched_0.Value + 1;
            l_EggsHatched_0 = v45.Points;
            l_EggsHatched_0.Value = l_EggsHatched_0.Value + 8;
            l_EggsHatched_0 = v7.ChocolatesValues[Random.new():NextInteger(1, #v7.ChocolatesValues)];
            v45.PlayerWrapper:GiveItem("Resources", l_EggsHatched_0, 1, "HatchEgg");
            return;
        end;
    end));
end;
v0.InitClient = function(_) --[[ Line: 187 ]] --[[ Name: InitClient ]]

end;
v0.UpdateTier = function(v49) --[[ Line: 189 ]] --[[ Name: UpdateTier ]]
    -- upvalues: v19 (copy)
    local v50 = 0;
    for v51, v52 in ipairs(v19) do
        if v49.Points.Value >= v52.PointsRequired then
            v50 = v51;
        end;
    end;
    v49.Tier = v50;
    v49.PointsChangedSignal:Fire();
end;
v0.GetPointsToNextTier = function(v53) --[[ Line: 203 ]] --[[ Name: GetPointsToNextTier ]]
    -- upvalues: v19 (copy)
    local l_Value_0 = v53.Points.Value;
    local v55 = 0;
    for _, v57 in ipairs(v19) do
        if l_Value_0 < v57.PointsRequired then
            return v57.PointsRequired - l_Value_0, v55;
        else
            v55 = v57.PointsRequired;
        end;
    end;
    return 0, 0;
end;
v0.GetTierPoints = function(v58) --[[ Line: 218 ]] --[[ Name: GetTierPoints ]]
    -- upvalues: v19 (copy)
    local v59 = 0;
    for _, v61 in ipairs(v19) do
        if v58.Points.Value < v61.PointsRequired then
            return v59, v61.PointsRequired;
        else
            v59 = v61.PointsRequired;
        end;
    end;
    return 0, 0;
end;
v0.GetTierProgress = function(v62) --[[ Line: 232 ]] --[[ Name: GetTierProgress ]]
    local l_Value_1 = v62.Points.Value;
    local l_v62_TierPoints_0, v65 = v62:GetTierPoints();
    if v65 == 0 then
        return 1;
    else
        local v66 = (l_Value_1 - l_v62_TierPoints_0) / (v65 - l_v62_TierPoints_0);
        return v62.Tier + v66;
    end;
end;
v0.CanClaimTier = function(v67, v68) --[[ Line: 248 ]] --[[ Name: CanClaimTier ]]
    local l_FirstChild_0 = v67.Points:FindFirstChild(v68);
    if not l_FirstChild_0 then
        return false;
    elseif l_FirstChild_0.Value then
        return false;
    elseif v67.Tier < v68 then
        return false;
    else
        return l_FirstChild_0;
    end;
end;
v0.Claim = function(v70, v71) --[[ Line: 263 ]] --[[ Name: Claim ]]
    -- upvalues: v8 (copy), v2 (copy), v14 (copy), v37 (copy), v39 (copy)
    local v72 = v70:CanClaimTier(v71);
    if not v72 then
        return;
    else
        local v73 = v70.Rewards[v71];
        local v74 = v8.GetObjectFromName(v73.Item);
        local _ = false;
        if not if v74.Category == "Dragons" then v70.PlayerWrapper:CanGiveIndexedItem("Dragons") else if v74.Category == "Currency" then v70.PlayerWrapper:CanGiveValueItem(v70.PlayerWrapper:_getCurrencyValue(v73.Item), "Currency") else v70.PlayerWrapper:CanGiveValueItem(v70.PlayerWrapper:_getItemIntValue(v73.Item)) then
            if not v2 then
                v14.Notify({
                    Message = "You have too many of this reward already!", 
                    Preset = "Red"
                });
            end;
            return;
        else
            local v76 = v71 == #v70.Rewards;
            if v76 then
                for v77 = 1, #v70.Rewards - 1 do
                    if not v70.Points[tostring(v77)].Value then
                        v14.Notify({
                            Message = "You must claim all prior rewards first!", 
                            Preset = "Red"
                        });
                        return;
                    end;
                end;
            end;
            if v2 then
                local v78 = v37[v73.Item] or v37[v74.ItemType];
                if v78 then
                    local v79, v80 = v78(v70, v73, v74);
                    if not v79 then
                        v70.ClaimBusy = false;
                        return false, v80;
                    end;
                else
                    v70.PlayerWrapper:GiveItem(v74.ItemType, v73.Item, v73.Amount or 1, "DailyLoginReward");
                end;
                v72.Value = true;
                if v76 then
                    v70.Points.Value = 0;
                    for v81 = 1, #v70.Rewards do
                        v70.Points[tostring(v81)].Value = false;
                    end;
                    v70.PlayerWrapper.AchievementsWrapper:AchievementCompleted("ValentinesEventPass");
                    v70.PlayerWrapper.Analytics:AddDesignEvent({
                        EventId = "ValentinesEventPassRebirth"
                    });
                end;
                return true;
            else
                return v39:InvokeServer(v71);
            end;
        end;
    end;
end;
v0.getWrapperFromPlayer = function(v82) --[[ Line: 339 ]] --[[ Name: getWrapperFromPlayer ]]
    -- upvalues: v40 (copy)
    return v40[v82];
end;
if v2 then
    for v83 in v19 do
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = tostring(v83);
        l_BoolValue_0.Parent = v6.DataTemplate.ValentinesEvent2025.Points;
    end;
    v39.OnServerInvoke = function(v85, v86) --[[ Line: 350 ]]
        -- upvalues: v0 (copy)
        local v87 = v0.getWrapperFromPlayer(v85);
        if not v87 then
            return;
        else
            return v87:Claim(v86);
        end;
    end;
end;
return v0;