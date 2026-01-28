local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Signal");
local v6 = l_Sonar_0("TimeSeedClass");
local v7 = l_Sonar_0("TimeUtils");
local v8 = l_Sonar_0("WorldService");
local v9 = not v3 and l_Sonar_0("NotificationsClient");
local _ = l_Sonar_0("DragonService");
local v11 = l_Sonar_0("GameUtils");
local v12 = l_Sonar_0("Constants");
local v13 = v8.GetWorldName() == "Lobby";
local v14 = {
    "ValentinesCaramelChocolate", 
    "ValentinesCherryChocolate", 
    "ValentinesCoconutChocolate", 
    "ValentinesDarkChocolate", 
    "ValentinesWhiteChocolate"
};
local v19 = {
    NotEquipped = function(_) --[[ Line: 38 ]]
        return "Dragon must be equipped";
    end, 
    NotEnoughChocolate = function(v16) --[[ Line: 41 ]]
        return string.format("You do not have enough %s", v16);
    end, 
    IncorrectChocolate = function(v17) --[[ Line: 44 ]]
        return string.format("This dragon does not want %s", v17);
    end, 
    NotHungry = function(_) --[[ Line: 47 ]]
        return "This dragon is not hungry right now.";
    end, 
    Cooldown = function() --[[ Line: 50 ]]
        return "Your dragon has had enough chocolates for now.";
    end, 
    Error = function() --[[ Line: 53 ]]
        return "You are unable to do that right now.";
    end
};
local v23 = {
    CantAfford = function(_) --[[ Line: 59 ]]
        return "You can't afford to infuse this nest.";
    end, 
    AlreadyActive = function(_) --[[ Line: 62 ]]
        return "You already have an actively infused nest.";
    end, 
    MaxEggs = function(_) --[[ Line: 65 ]]
        return "You cannot hold any more Sakura Eggs.";
    end
};
local v24 = {
    CantAfford = "Can't Afford", 
    AlreadyActive = "Already Active"
};
local l_EventReleaseTime_0 = l_ReplicatedStorage_0:WaitForChild("EventReleaseTime");
local v26 = v5.new();
local v27 = false;
local v28 = false;
v0.CanInfuseNest = function(v29) --[[ Line: 83 ]] --[[ Name: CanInfuseNest ]]
    if not v29:CanAffordItem(100, "Hearts") then
        return "CantAfford";
    elseif v29.EventDataValentines.InfusedNestActive.Value then
        return "AlreadyActive";
    elseif not v29:CanGiveValueItem(v29:_getItemIntValue("SakuraEgg")) then
        return "MaxEggs";
    else
        return true;
    end;
end;
v0.InfuseIssue = function(v30, ...) --[[ Line: 97 ]] --[[ Name: InfuseIssue ]]
    -- upvalues: v23 (copy), v9 (copy)
    if not v23[v30] then
        return;
    else
        v9.Notify({
            Message = v23[v30](...), 
            Type = "ValentinesInfuseIssue", 
            Preset = "Red"
        });
        return;
    end;
end;
v0.GetInfuseButtonIssue = function(v31) --[[ Line: 109 ]] --[[ Name: GetInfuseButtonIssue ]]
    -- upvalues: v24 (copy)
    return v24[v31] or "";
end;
v0.CanFeedChocolate = function(v32, v33, v34) --[[ Line: 114 ]] --[[ Name: CanFeedChocolate ]]
    -- upvalues: v11 (copy)
    if not v32.DragonData:FindFirstChild((tostring(v34))) then
        return;
    elseif v32.EventDataValentines.DesiredChocolate.Cooldown.Value ~= 0 then
        return "Cooldown";
    else
        local l_Value_0 = v32.EventDataValentines.DesiredChocolate.Value;
        local l_FirstChild_0 = v32.PlayerData.Resources:FindFirstChild(v33);
        if not l_FirstChild_0 or l_FirstChild_0.Value <= 0 then
            return "NotEnoughChocolate";
        else
            local v37 = v11.GetObjectFromName(v33);
            if not v37 or not v37.ValentinesChocolate then
                return "Error";
            elseif v32.EventDataValentines.DesiredChocolate.FeedRemaining.Value <= 0 then
                return "Error";
            else
                return true, v33 == l_Value_0;
            end;
        end;
    end;
end;
v0.FeedIssue = function(v38, ...) --[[ Line: 144 ]] --[[ Name: FeedIssue ]]
    -- upvalues: v19 (copy), v9 (copy)
    if not v19[v38] then
        return;
    else
        v9.Notify({
            Message = v19[v38](...), 
            Type = "ChocolateFeedIssue", 
            Preset = "Red"
        });
        return;
    end;
end;
local function v41(_, v40) --[[ Line: 156 ]] --[[ Name: setRelease ]]
    -- upvalues: v27 (ref), v7 (copy), v0 (copy), v26 (copy)
    if v27 then
        return;
    else
        v27 = v7.Get() >= v0.ReleaseTime;
        if v27 and not v40 then
            v26:Fire();
        end;
        return;
    end;
end;
local function v44(_, v43) --[[ Line: 169 ]] --[[ Name: setEnd ]]
    -- upvalues: v28 (ref), v7 (copy), v0 (copy), v26 (copy)
    if v28 then
        return;
    else
        v28 = v7.Get() >= v0.EndTime;
        if v28 and not v43 then
            v26:Fire();
        end;
        return;
    end;
end;
v0.CanShowGuiElement = function(v45) --[[ Line: 182 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v13 (copy), v0 (copy)
    if v45 and not v13 then
        return false;
    else
        return v0.EventOngoing();
    end;
end;
v0.EventStarted = function() --[[ Line: 193 ]] --[[ Name: EventStarted ]]
    -- upvalues: v27 (ref)
    return v27;
end;
v0.EventEnded = function() --[[ Line: 200 ]] --[[ Name: EventEnded ]]
    -- upvalues: v28 (ref)
    return v28;
end;
v0.EventOngoing = function() --[[ Line: 205 ]] --[[ Name: EventOngoing ]]
    -- upvalues: v0 (copy)
    if v0.EventEnded() then
        return;
    else
        return v0.EventStarted();
    end;
end;
v0.IsItemChocolate = function(v46) --[[ Line: 216 ]] --[[ Name: IsItemChocolate ]]
    -- upvalues: v14 (copy)
    return table.find(v14, v46);
end;
v0.CanPurchaseChocolateBox = function(v47) --[[ Line: 221 ]] --[[ Name: CanPurchaseChocolateBox ]]
    -- upvalues: v0 (copy)
    local l_ValentinesChocolateBoxValue_0 = v47.ValentinesChocolateBoxValue;
    if v0.DailyTimer.CurrentSeed > l_ValentinesChocolateBoxValue_0.Value then
        return true;
    elseif l_ValentinesChocolateBoxValue_0.Purchased.Value < 5 then
        return true;
    else
        return false;
    end;
end;
v0.GetFeedItemIssue = function(v49, v50) --[[ Line: 235 ]] --[[ Name: GetFeedItemIssue ]]
    -- upvalues: v14 (copy)
    if v50.Name == "ValentinesChocolateBox" then
        return true, "You must open this item first!";
    elseif table.find(v14, v50.Name) and v49.EventDataValentines.DesiredChocolate.Value ~= v50.Name then
        return true, "Your dragon does not want this chocolate!";
    else
        return;
    end;
end;
if l_EventReleaseTime_0.Value <= 0 then
    l_EventReleaseTime_0:GetPropertyChangedSignal("Value"):Wait();
end;
v0.DailyTimer = v6.new({
    Start = v12.TimeSyncStart, 
    Duration = 86400, 
    OnSeedChanged = function(_, v52, _) --[[ Line: 255 ]] --[[ Name: OnSeedChanged ]]
        -- upvalues: v3 (copy), l_Players_0 (copy)
        if v52 then
            return;
        elseif not v3 then
            return;
        else
            for _, _ in ipairs(l_Players_0:GetPlayers()) do

            end;
            return;
        end;
    end
});
v0.ReleaseTime = l_EventReleaseTime_0.Value;
v0.EndTime = l_EventReleaseTime_0.Value + v7.Cycles.Week * 3;
v0.EventStateSignal = v26;
v0.ChocolatesValues = v14;
v0.ValentinesChocolateBoxDailyStock = 5;
v0.InfuseNestCost = 100;
v0.EnteredInstanceSignal = v5.new();
v0.CurrencyName = "Hearts";
for _, v57 in pairs({
    v41, 
    v44
}) do
    v7.AttachToTime(v57);
    v57(nil, true);
end;
return v0;