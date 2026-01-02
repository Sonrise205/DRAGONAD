local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("EventUtils");
local v5 = l_Sonar_0("EventService");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("Constants");
local v8 = game:GetService("RunService"):IsServer();
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v10 = {
    {
        DataModel = "Shared", 
        Modules = {
            "AlertsWrapper", 
            "BondingWrapper", 
            "PlayerCombatWrapper", 
            "LoyaltyWrapper", 
            "ItemsWrapper", 
            "DragonpediaHelperWrapper", 
            "DailyLoginWrapper", 
            "HotbarWrapper", 
            "AchievementsWrapper", 
            "QuestsWrapper", 
            "DragonflightsWrapper", 
            "PostTutorialAnalyticsWrapper", 
            v5.IsActiveEvent("EventValentines") and "EventPassWrapper" or nil
        }
    }, 
    {
        DataModel = "Server", 
        Modules = {
            v5.IsActiveEvent("EventChristmas") and "AdventTreeWrapper" or nil, 
            "DragonpediaWrapper", 
            "CoHatchWrapper", 
            "TradingWrapper", 
            "DuelingWrapper", 
            "DragonWrapper", 
            "PartyWrapper", 
            "BoostsWrapper", 
            "TeleportWrapper", 
            "TitlesWrapper", 
            "LoginStreakWrapper", 
            "MissionsWrapper", 
            "GuildWarsWrapper", 
            v5.IsActiveEvent("EventHalloween") and "TrickOrTreatWrapper" or nil
        }
    }
};
local v11 = {};
local l_Modules_0 = v10[1].Modules;
local function v18(v13) --[[ Line: 73 ]] --[[ Name: initWrappers ]]
    -- upvalues: v6 (copy), v11 (copy), v8 (copy), l_Modules_0 (copy), l_CollectionService_0 (copy), v7 (copy)
    local v14 = v6.getWrapperWithYield(v13, true);
    if not v14 then
        return;
    elseif v14.InitWrappers then
        return;
    else
        v14.InitWrappers = true;
        for v15, v16 in ipairs(v11) do
            local v17 = v16.new(v14);
            if not v8 and #l_Modules_0 <= v15 then
                v13:SetAttribute("InitialWrappers", true);
            end;
            if v17.Destroy then
                v14.Maid:GiveTask(v17);
            end;
        end;
        print(v13, "-", "Loaded all Wrappers");
        if v8 then
            l_CollectionService_0:AddTag(v13, v7.LoadedPlayerTag);
        else
            v13:SetAttribute("LoadedWrappers", true);
        end;
        v14.Loaded = true;
        v14.PlayerAdded:Fire(v13);
        return;
    end;
end;
for _, v20 in ipairs(v10) do
    if v20.DataModel ~= "Server" or v8 then
        for _, v22 in pairs(v20.Modules) do
            v11[#v11 + 1] = l_Sonar_0(v22);
        end;
    end;
end;
v4.bindToTag(v7.PlayerInitTag, v18);
if not v8 then
    v4.yieldForAttribute(l_LocalPlayer_0, "InitialWrappers");
end;
return v0;