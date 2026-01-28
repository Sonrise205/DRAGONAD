local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("MathUtils");
local v6 = l_Sonar_0("ModuleInit");
task.spawn(function() --[[ Line: 14 ]]
    -- upvalues: l_Sonar_0 (copy)
    l_Sonar_0("GameAnalytics"):initClient();
end);
task.spawn(function() --[[ Line: 19 ]]
    -- upvalues: l_Sonar_0 (copy), l_ReplicatedStorage_0 (copy)
    l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):Setup();
end);
local l_Require_0 = v6.Require;
local v8 = os.clock();
l_Require_0("WrapperInit");
l_Require_0("CharacterClass");
l_Require_0("UnequipZoneClass");
l_Require_0("AtmosphereZoneClass");
l_Require_0("InteractZoneClass");
l_Require_0("PotionUtils");
l_Require_0("SpecialAttackUtils");
l_Require_0("TutorialClient");
l_Require_0("CurrencyNodeClient");
l_Require_0("CurrencyNodeClass");
l_Require_0("LargeNodeClass");
l_Require_0("HarvestNodeClassClient");
l_Require_0("TreasureChestsClient");
l_Require_0("ClueClassClient");
l_Require_0("CosmeticsClass");
l_Require_0("AccessoriesClass");
l_Require_0("DragonClassClient");
l_Require_0("IncubatorNotificationsClient");
l_Require_0("ModeDetailClient");
l_Require_0("GiftingGui");
l_Require_0("UpdateLogGui");
l_Require_0("UpcomingEventsGui");
l_Require_0("TeleportClient");
l_Require_0("TransitionClient");
l_Require_0("SocialGui");
l_Require_0("PremiumShopUtils");
l_Require_0("PremiumShopGui");
l_Require_0("PremiumShopState");
l_Require_0("DragonRotationClient");
l_Require_0("BundleService");
l_Require_0("MissionsGui");
l_Require_0("DragonflightsGui");
l_Require_0("WorldTeleportGui");
l_Require_0("SettingsGui");
l_Require_0("GuidebookGui");
l_Require_0("GuidebookService");
l_Require_0("GuidebookStand");
l_Require_0("GuidebookHelpButton");
l_Require_0("CodesGui");
l_Require_0("MyDragonsGui");
l_Require_0("BreedGui");
l_Require_0("WorldShopGui");
l_Require_0("TradeGui");
l_Require_0("CoHatchGui");
l_Require_0("DragonControlsClient");
l_Require_0("NotificationsClient");
l_Require_0("GamepadClient");
l_Require_0("BossClient");
l_Require_0("DuelingClient");
l_Require_0("RidingRing");
l_Require_0("DiscoverIndicator");
l_Require_0("EggsClient");
l_Require_0("WanderingFishTraderGui");
l_Require_0("RewardsGui");
l_Require_0("DailyLoginGui");
l_Require_0("AchievementsGui");
l_Require_0("TeleportAdventureGui");
l_Require_0("BossClient");
l_Require_0("CameraGui");
l_Require_0("TextChatClient");
l_Require_0("InventoryGui");
l_Require_0("FishingClient");
l_Require_0("ToolInit");
l_Require_0("MobRootClass");
l_Require_0("MobClassClient");
l_Require_0("MobAnimator");
l_Require_0("GuildWarsGui");
l_Require_0("HUDGui");
l_Require_0("DragonpediaGui");
l_Require_0("UGCShopGui");
l_Require_0("DragonAutoEquipClient");
l_Require_0("TestingGui");
l_Require_0("UGCDisplayClass");
l_Require_0("MerchDisplayClass");
l_Require_0("VideoScreenClass");
l_Require_0("SpinningDisplayClass");
l_Require_0("GlobalShadowsClient");
l_Require_0("BloomReducerClient");
l_Require_0("HatchPartyCrossServerInvites");
l_Require_0("DestructiblesClassClient");
l_Require_0("LightingTracker");
l_Require_0("TestWorldFreeCamClient");
l_Require_0("PlayerMarkersClient");
l_Require_0("HotbarClient");
l_Require_0("Disasters");
l_Require_0("PushNotificationsService");
l_Require_0("BlockListService");
l_Require_0("EventEggRewardClient");
l_Require_0("ScreenCelebrationGui");
l_Require_0("DynamicNPC");
l_Require_0("LoreStoneInteractionService");
l_Require_0("BroadcastMessageNotificationClient");
l_Require_0("EventSettingModuleClientLoader");
l_Require_0("MiniMightMobClassClient");
task.spawn(function() --[[ Line: 154 ]]
    -- upvalues: l_Sonar_0 (copy), l_ReplicatedStorage_0 (copy)
    l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("DeveloperTools"):WaitForChild("InitDeveloperTools"));
    l_Sonar_0("CmdrSetupClient");
end);
local v9 = {
    "EventGalaxy", 
    "Undercity", 
    "Shinrin"
};
local v10 = l_Sonar_0("WorldService");
local l_EventName_0 = l_Workspace_0:FindFirstChild("WorldSettings"):FindFirstChild("EventName");
local v12 = if l_EventName_0 ~= nil then l_EventName_0.Value else v10.GetWorldName();
if table.find(v9, v12) then
    l_Require_0((("%*WorldClientInit"):format(v12)));
else
    l_Require_0("WorldClientInit");
end;
local v13 = l_Sonar_0("EventConstants");
if table.find(v13.CURRENT_EVENTS, "EventStPatricks") then
    l_Require_0("StPatricksEventManager");
end;
if l_RunService_0:IsStudio() then
    local v14 = v5.round(os.clock() - v8, 0.01);
    warn("Client took", v14, "to initialize. This includes initializing World Client.");
end;
return v0;