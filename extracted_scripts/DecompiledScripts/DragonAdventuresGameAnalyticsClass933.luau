local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameAnalytics");
local v5 = l_Sonar_0("StorageUtils");
local v6 = l_Sonar_0("TimeUtils");
local v7 = {
    "Accessories", 
    "Cosmetics", 
    "Flairs", 
    "Buildables", 
    "Healing"
};
local v8 = {
    "Coconut", 
    "Coins"
};
local v9 = l_RunService_0:IsServer();
local v10 = l_Sonar_0(v5.Get("Quests"));
local v11 = l_Sonar_0(v5.Get("Skills"));
v0.new = function(v12) --[[ Line: 34 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v8 (copy), v11 (copy)
    local v13 = setmetatable({}, v0);
    v13.PlayerWrapper = v12;
    v13.UserId = v13.PlayerWrapper.Player.UserId;
    table.insert(v13.PlayerWrapper.OnRemoved, function() --[[ Line: 40 ]]
        -- upvalues: v13 (copy), v6 (ref), v8 (ref)
        local l_ItemTrack_0 = v13.PlayerWrapper.PlayerData.Tracks.ItemTrack;
        local v15 = v6.Get();
        if v15 - l_ItemTrack_0.Value < v6.Cycles.Day then
            return;
        else
            l_ItemTrack_0.Value = v15;
            for _, v17 in ipairs(v8) do
                local v18 = v13.PlayerWrapper:_getItemIntValue(v17) or v13.PlayerWrapper:_getCurrencyValue(v17);
                if v18 then
                    v13:AddDesignEvent({
                        EventId = "ItemTracking:" .. v17, 
                        Value = v18.Value
                    });
                end;
            end;
            return;
        end;
    end);
    table.insert(v13.PlayerWrapper.OnRemoved, function() --[[ Line: 63 ]]
        -- upvalues: v13 (copy), v6 (ref), v11 (ref)
        local l_DragonSkillsTrack_0 = v13.PlayerWrapper.PlayerData.Tracks.DragonSkillsTrack;
        local v20 = v6.Get();
        if v20 - l_DragonSkillsTrack_0.Value < v6.Cycles.Day then
            return;
        else
            l_DragonSkillsTrack_0.Value = v20;
            local l_Children_0 = v13.PlayerWrapper.DragonData:GetChildren();
            local v22 = {};
            for v23 in v11 do
                v22[v23] = 0;
            end;
            for _, v25 in l_Children_0 do
                local l_Skills_0 = v25:FindFirstChild("Skills");
                if l_Skills_0 then
                    for _, v28 in l_Skills_0:GetChildren() do
                        if v22[v28.Name] then
                            local l_Name_0 = v28.Name;
                            v22[l_Name_0] = v22[l_Name_0] + v28.Value;
                        end;
                    end;
                end;
            end;
            for v30, v31 in v22 do
                v22[v30] = math.floor(v31 / #l_Children_0);
            end;
            for v32, v33 in v22 do
                v13:AddDesignEvent({
                    EventId = "AverageDragonSkill:" .. v32, 
                    Value = v33
                });
            end;
            return;
        end;
    end);
    return v13;
end;
v0.Destroy = function(v34) --[[ Line: 107 ]] --[[ Name: Destroy ]]
    table.clear(v34);
    setmetatable(v34, nil);
end;
if v9 then
    v0.AddBatchedResourceEvent = function(v35, v36) --[[ Line: 113 ]] --[[ Name: AddBatchedResourceEvent ]]
        v35:AddResourceEvent(v36);
    end;
    v0.AddResourceEvent = function(v37, v38) --[[ Line: 117 ]] --[[ Name: AddResourceEvent ]]
        -- upvalues: v10 (copy), v7 (copy), v4 (copy)
        if not v10[v38.ItemType] and not v38.OverrideDisabledVirtualCurrency and table.find(v7, v38.VirtualCurrency) then
            return;
        else
            v4:addResourceEvent(v37.UserId, {
                flowType = v4.EGAResourceFlowType[v38.FlowType], 
                currency = v38.VirtualCurrency, 
                amount = v38.Amount, 
                itemType = v38.ItemType, 
                itemId = v38.ItemId
            });
            return;
        end;
    end;
    v0.AddProgressionEvent = function(v39, v40) --[[ Line: 148 ]] --[[ Name: AddProgressionEvent ]]
        -- upvalues: v4 (copy)
        v4:addProgressionEvent(v39.UserId, {
            progressionStatus = v40.status, 
            progression01 = v40.progression1, 
            progression02 = v40.progression2, 
            progression03 = v40.progression3, 
            score = v40.score or v40.attempt_num
        });
    end;
    v0.AddBusinessEvent = function(v41, v42) --[[ Line: 169 ]] --[[ Name: AddBusinessEvent ]]
        -- upvalues: v4 (copy)
        v4:addBusinessEvent(v41.UserId, {
            amount = v42.Robux, 
            itemType = v42.ItemType, 
            itemId = v42.ItemId, 
            cartType = "ingame"
        });
    end;
    v0.AddDesignEvent = function(v43, v44) --[[ Line: 187 ]] --[[ Name: AddDesignEvent ]]
        -- upvalues: v4 (copy)
        v4:addDesignEvent(v43.UserId, {
            eventId = v44.EventId, 
            value = v44.Value
        });
    end;
end;
return v0;