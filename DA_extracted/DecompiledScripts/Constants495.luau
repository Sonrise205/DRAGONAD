local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_RunService_0:IsServer();
local v4 = {
    SW = {
        Id = "SW", 
        Title = "Spinner Wheel", 
        NameColor = Color3.fromRGB(170, 0, 255)
    }, 
    AD = {
        Id = "AD", 
        Title = "ADMIN", 
        NameColor = Color3.fromRGB(255, 115, 21)
    }, 
    SV = {
        Id = "SV", 
        Title = "Server", 
        NameColor = Color3.fromRGB(85, 150, 255), 
        ChatColor = Color3.fromRGB(255, 208, 66)
    }, 
    HC = {
        Id = "HC", 
        Title = "Hatching", 
        NameColor = Color3.fromRGB(255, 115, 21)
    }, 
    QU = {
        Id = "QU", 
        Title = "Quest", 
        NameColor = Color3.fromRGB(170, 255, 255), 
        ChatColor = Color3.fromRGB(170, 255, 255)
    }, 
    DF = {
        Id = "DF", 
        Title = "Dragonflight", 
        NameColor = Color3.fromRGB(255, 255, 255)
    }, 
    FT = {
        Id = "FT", 
        Title = "Fish Trader", 
        NameColor = Color3.fromRGB(0, 229, 255)
    }, 
    DS = {
        Id = "DS", 
        Title = "Dragon Season", 
        NameColor = Color3.fromRGB(255, 30, 82), 
        ChatColor = Color3.fromRGB(255, 208, 66)
    }, 
    FM = {
        Id = "FM", 
        Title = "Farm Merchant", 
        NameColor = Color3.fromRGB(255, 89, 89)
    }, 
    GW = {
        Id = "GW", 
        Title = "Guild Wars", 
        NameColor = Color3.fromRGB(255, 170, 0)
    }, 
    BS = {
        Id = "BS", 
        Title = "Boss", 
        NameColor = Color3.fromRGB(255, 30, 82)
    }, 
    FS = {
        Id = "FS", 
        Title = "Fishing", 
        NameColor = Color3.fromRGB(52, 255, 242)
    }, 
    TR = {
        Id = "TR", 
        Title = "Time Race", 
        NameColor = Color3.fromRGB(255, 169, 248)
    }, 
    SA = {
        Id = "SA", 
        Title = "Shadow Altar", 
        NameColor = Color3.fromRGB(170, 0, 255)
    }, 
    AST = {
        Id = "AST", 
        Title = "Ancient Sakura Tree", 
        NameColor = Color3.fromRGB(255, 130, 184)
    }, 
    SDS = {
        Id = "SDS", 
        Title = "Dragon Statues", 
        NameColor = Color3.fromRGB(255, 130, 184)
    }, 
    EBS = {
        Id = "EBS", 
        Title = "Boss", 
        NameColor = Color3.fromRGB(186, 97, 231)
    }, 
    SE = {
        Id = "SE", 
        Title = "SOLSTICE EVENT", 
        NameColor = Color3.fromRGB(255, 170, 0)
    }, 
    HW = {
        Id = "HW", 
        Title = "HALLOWEEN EVENT", 
        NameColor = Color3.fromRGB(255, 170, 0)
    }, 
    EMM = {
        Id = "EMM", 
        Title = "Mecha Meteor", 
        NameColor = Color3.fromRGB(186, 152, 48), 
        ChatColor = Color3.fromRGB(255, 208, 66)
    }, 
    ADP = {
        Id = "ADP", 
        Title = "Aranga Drop Party", 
        NameColor = Color3.fromRGB(100, 179, 175), 
        ChatColor = Color3.fromRGB(148, 255, 251)
    }, 
    IFS = {
        Id = "IFS", 
        Title = "Ice Fishing", 
        NameColor = Color3.fromRGB(120, 237, 255)
    }, 
    AC = {
        Id = "AC", 
        Title = "Advent Calendar", 
        NameColor = Color3.fromRGB(20, 255, 59)
    }, 
    WE = {
        Id = "WE", 
        Title = "WINTER EVENT", 
        NameColor = Color3.fromRGB(199, 245, 255)
    }
};
local v5 = {};
local v6 = l_Sonar_0("MathUtils");
local v29 = {
    Nutcrackers = {}, 
    EventSetting = "", 
    EventWorlds = {
        "Easter"
    }, 
    MobileInput = 3, 
    InteractFocusedOrder = -1, 
    InteractUnfocusedOrder = -3, 
    InteractOpenOrder = -2, 
    TriggerInputs = {
        [Enum.UserInputType.MouseButton1] = true, 
        [Enum.UserInputType.Touch] = true, 
        [Enum.KeyCode.X] = true
    }, 
    WhitelistedPlayers = {}, 
    TestAdminPlayers = {}, 
    LiveDeveloperAdminUse = {
        7764425, 
        51645737, 
        792733, 
        20447902, 
        207070054, 
        6891908, 
        7304793932, 
        568252372
    }, 
    EventTutorialSkipPlayers = {}, 
    GroupId = 2919215, 
    GamePlaceId = 3475397644, 
    TestGamePlaceId = 6782499449, 
    LiveTestGamePlaceId = 13411993968, 
    TestOdysseyPlaceId = 96480941847839, 
    DeveloperGroupId = 4946097, 
    DeveloperRankId = 253, 
    ModeratorRankId = 85, 
    CodeRoles = {
        "ContentCreator", 
        "RecognizedCreator", 
        "Tester", 
        "Translator", 
        "Staff"
    }, 
    DragonCombatMovement = {
        SafeAngle = 65, 
        MaxAngle = 90, 
        SlowD = 700, 
        FastD = 200
    }, 
    MaxLevel = 50, 
    ExperiencePerSkillLevelUp = 250, 
    LevelExperienceRequired = 1000, 
    MaxSkillLevel = 50, 
    SkillXPBase = 30, 
    SkillXPExponent = 1, 
    DamageCooldown = 0.25, 
    ExperienceSources = {
        Mob = {
            LowerLevel = 2, 
            SameLevel = 3, 
            AboveLevel = 4, 
            HigherLevel = 5
        }, 
        HitObject = 3, 
        Boss = 5, 
        Rings = 3, 
        BondAction = 13, 
        BondActionCompleted = 50, 
        BondActionWhileFull = 1, 
        BondFishing = 20, 
        TreasureChest = 40, 
        NestEgg = 40, 
        ClueNode = 5, 
        ClueNodeDoubleZone = 7, 
        DiscoverIndicator = 5, 
        FeedDragon = function(v7) --[[ Line: 260 ]] --[[ Name: FeedDragon ]]
            return (math.max(1, (math.floor(v7 / 2))));
        end
    }, 
    StatusExperienceMultipliers = {
        NotLonely = 1.05, 
        NotHungry = 1.05
    }, 
    Bonding = {
        Max = 100, 
        GainPerRequest = 5, 
        LossPerSecond = 0.08333333333333333, 
        LossPerSecondUnequipped = 0.0027777777777778, 
        LossLoopTime = 30, 
        LonelyStart = 20, 
        LonelyEnd = 40, 
        BondingTick = 0.35, 
        CompleteBonusEligiblePercentage = 0.8, 
        HeartTick = 0.15, 
        LonelyIcon = "rbxassetid://104158664990113", 
        NotLonelyIcon = "rbxassetid://96498832292604"
    }, 
    MaxHunger = 100, 
    Hunger = {
        HungryStart = 20, 
        HungryEnd = 40, 
        HungryIcon = "rbxassetid://135283162752623", 
        NotHungryIcon = "rbxassetid://17494748338"
    }, 
    Health = {
        HealthIcon = "rbxassetid://100754385956098", 
        DeadIcon = "rbxassetid://7122285170"
    }, 
    MaxCoins = 100000000, 
    MaxItems = {
        Gamepass = {
            Eggs = 15, 
            Resources = 15000, 
            Potions = 150, 
            Tools = 1
        }, 
        NoGamepass = {
            Eggs = 10, 
            Resources = 10000, 
            Potions = 100, 
            Tools = 1
        }
    }, 
    MaxEquippedDragons = {
        Gamepass = 3, 
        NoGamepass = 2
    }, 
    MaxEquippedAccessories = {
        Gamepass = 3, 
        NoGamepass = 2
    }, 
    MaxBuildings = {
        Gamepass = {
            Placement = 750, 
            Crafting = 1250
        }, 
        NoGamepass = {
            Placement = 500, 
            Crafting = 750
        }
    }, 
    AlwaysTouchAttribute = "AlwaysCanTouch", 
    AlwaysQueryAttribute = "AlwaysCanQuery", 
    CameraMaxZoomDistance = 130, 
    MaxTools = 50, 
    HealRate = 1, 
    DamagePreventHealingTime = 10, 
    HungerRate = 30, 
    RequestTimeout = 30, 
    ProductHandlers = {}, 
    GamepassHandlers = {}, 
    AssetHandlers = {}, 
    GamepassHatchMultiplier = 0.2, 
    PlotBuildingTag = "PlotBuilding", 
    PlayerTag = "Player", 
    PlayerInitTag = "ClientPlayerInit", 
    LoadedPlayerTag = "ClientLoadedPlayer", 
    AlivePlayerTag = "AlivePlayer", 
    TeleportPlayerTag = "TeleportingPlayer", 
    HarvestNodeTag = "HarvestNode", 
    RemoteStorageName = "Remotes", 
    WorkspaceStorageName = "WorkspaceModels", 
    DeadEntityTag = "DeadEntity", 
    CharacterTag = "Character", 
    Characters = {}, 
    RainbowLabelTag = "RainbowLabel", 
    DontNotifyAttribute = "DontNotify", 
    DefaultGamepadCamera = {
        0, 
        15, 
        30
    }, 
    WorkspaceGuiClasses = {
        SurfaceGui = true, 
        BillboardGui = true
    }, 
    Dragons = {}, 
    DragonTag = "PlayerDragon", 
    DragonWithCosmeticsTag = "CosmeticDragon", 
    DragonWithAccessoriesTag = "AccessoryDragon", 
    CreatedAccessoryTag = "CreatedDragonAccessory", 
    AFK_TIME = 10, 
    MobTag = "Mob", 
    Mobs = {}, 
    MobRoots = {}, 
    MobDamageReceivedDampenerMultiplier = 0.25, 
    MobDamageReceivedLevelOffset = 10, 
    CalculateMobDamageReceivedDampener = function(v8, v9, v10) --[[ Line: 402 ]] --[[ Name: CalculateMobDamageReceivedDampener ]]
        -- upvalues: v6 (copy), v5 (ref)
        return v6.round(v8 * (1 / (1 + v5.MobDamageReceivedDampenerMultiplier * math.max(v10 - v9 - v5.MobDamageReceivedLevelOffset, 0))));
    end, 
    MobHealthScaleMultiplier = 0.0975, 
    MobHealth = 100, 
    CalculateMobHealth = function(v11, v12) --[[ Line: 408 ]] --[[ Name: CalculateMobHealth ]]
        -- upvalues: v5 (ref), v6 (copy)
        local v13 = v12 or v5.MobHealth;
        return v6.round(v13 * (1 + v5.MobHealthScaleMultiplier) ^ (v11 - 1));
    end, 
    MobDamage = 8, 
    MobDamageScaleMultiplier = 0.0975, 
    CalculateMobDamage = function(v14, v15) --[[ Line: 415 ]] --[[ Name: CalculateMobDamage ]]
        -- upvalues: v5 (ref), v6 (copy)
        local v16 = v15 or v5.MobDamage;
        return v6.round(v16 * (1 + v5.MobDamageScaleMultiplier) ^ (v14 - 1));
    end, 
    MobEliteMultipliers = {
        Health = 2, 
        Damage = 2
    }, 
    DamageDeviationMultiplier = 0.01, 
    CalculateDamageDeviation = function(v17) --[[ Line: 426 ]] --[[ Name: CalculateDamageDeviation ]]
        -- upvalues: v6 (copy)
        local v18 = math.ceil(v17 * 0.01);
        return v6.round(v17 + Random.new():NextInteger(-1, 1) * v18);
    end, 
    MinimumFishingWait = 4, 
    MaximumFishingWait = 12, 
    FasterFishingMultiplier = 0.5, 
    DoubleCatchChance = 0.25, 
    RareFishLuckPotionWeight = 6, 
    Bosses = {}, 
    BossRoots = {}, 
    EventBossComponents = {}, 
    FarmablePlantRoots = {}, 
    LargeNodeTag = "LargeHarvestNode", 
    DestructibleTag = "Destructible", 
    DestructiblesRoots = {}, 
    PlayerAddedSignal = l_Sonar_0("Signal").new(), 
    PlayerRemovedSignal = l_Sonar_0("Signal").new(), 
    ItemPickedUpSignal = l_Sonar_0("Signal").new(), 
    NodeHarvestedSignal = l_Sonar_0("Signal").new(), 
    EnteredFishingZoneSignal = l_Sonar_0("Signal").new(), 
    StoppedChattingSignal = l_Sonar_0("Signal").new(), 
    PlotTeleportSignal = l_Sonar_0("Signal").new(), 
    PlotChangedSignal = l_Sonar_0("Signal").new(), 
    PlotOutlinesVisibleSignal = l_Sonar_0("Signal").new(), 
    BuildingModeSignal = l_Sonar_0("Signal").new(), 
    FarmingModeSignal = l_Sonar_0("Signal").new(), 
    FarmingZoneSignal = l_Sonar_0("Signal").new(), 
    CameraModeSignal = l_Sonar_0("Signal").new(), 
    BondingModeSignal = l_Sonar_0("Signal").new(), 
    UnequipZoneChangedSignal = l_Sonar_0("Signal").new(), 
    DisableMarkersSignal = l_Sonar_0("Signal").new(), 
    FirstPersonChangedSignal = l_Sonar_0("Signal").new(), 
    TimeTrialChangedSignal = l_Sonar_0("Signal").new(), 
    FoodFarmedSignal = l_Sonar_0("Signal").new(), 
    MinigameSignal = l_Sonar_0("Signal").new(), 
    BossFightSignal = l_Sonar_0("Signal").new(), 
    EnteredBossSignal = l_Sonar_0("Signal").new(), 
    CreateNotificationSignal = l_Sonar_0("Signal").new(), 
    FarmPlotSoilSignal = l_Sonar_0("Signal").new(), 
    UpdateJumpPowerSignal = l_Sonar_0("Signal").new(), 
    ToHomeTeleportsSignal = l_Sonar_0("Signal").new(), 
    CustomiseModeSignal = l_Sonar_0("Signal").new(), 
    CustomiseFreezeAnimations = false, 
    CustomiseFreezeAnimationsSignal = l_Sonar_0("Signal").new(), 
    DragonAges = {
        "Elder", 
        "Adult", 
        "Juvenile", 
        "Young"
    }, 
    BreedableDragonAges = {
        "Elder", 
        "Adult"
    }, 
    RequestSettings = {
        "NoOne", 
        "Friends", 
        "Everyone"
    }, 
    RoarDebounce = 2, 
    RoarPitches = {
        Elder = 1, 
        Adult = 1.3
    }, 
    PlayerHits = 4, 
    PlayerHitCooldown = 4, 
    PlayerHealCooldown = 30, 
    TimeSyncStart = 1622419200, 
    AccessoriesMaxLimit = 200, 
    DragonSlotMaxLimit = 200, 
    MaxAge = 100, 
    AgeRate = 20, 
    PlayerWrappers = {}, 
    TeleportHandlers = {}, 
    DragonAttachments = {
        HeadAttachment = "Head", 
        NoseAttachment = "Snout", 
        UpperBodyAttachment = "Body", 
        NeckAttachment = "Neck", 
        LeftWingAttachment = "Left Wing", 
        RightWingAttachment = "Right Wing", 
        EndTailAttachment = "Tail"
    }, 
    AttachmentNames = {
        HeadAttachment = "Head", 
        NoseAttachment = "Snout", 
        UpperBodyAttachment = "Body", 
        NeckAttachment = "Neck", 
        LeftWingAttachment = "Left Wing", 
        RightWingAttachment = "Right Wing", 
        EndTailAttachment = "Tail", 
        Head = "Head", 
        Body = "Body", 
        Wings = "Wings", 
        Tail = "Tail"
    }, 
    VIPGradient = script:WaitForChild("VIPGradient"), 
    DefaultGradient = script:WaitForChild("DefaultGradient"), 
    IntroSignal = l_Sonar_0("Signal").new(), 
    HadIntroSignal = l_Sonar_0("Signal").new(), 
    HadIntro = false, 
    TabSelectedAttribute = "TabSelected", 
    SelectedAttribute = "HeldSelected", 
    FailedProductImage = "rbxassetid://", 
    DespawnTime = 20, 
    RequiredHarvestBoosts = 3, 
    CurrencySpawnData = {
        Coins = {
            Currency = "Coins", 
            Amount = 2, 
            WaitTimeToSpawn = 60
        }, 
        MegaCoins = {
            Currency = "Coins", 
            Amount = 25, 
            WaitTimeToSpawn = 120
        }, 
        Experience = {
            Currency = "RandomExperience", 
            Amount = 9, 
            WaitTimeToSpawn = 60, 
            RequiresDragonRiding = true, 
            Drops = {
                Tracking = {
                    P = 1, 
                    Amount = 1
                }, 
                Combat = {
                    P = 1, 
                    Amount = 1
                }, 
                Bond = {
                    P = 1, 
                    Amount = 1
                }, 
                Riding = {
                    P = 1, 
                    Amount = 1
                }
            }
        }, 
        MegaExperience = {
            Currency = "RandomExperience", 
            Amount = 30, 
            WaitTimeToSpawn = 120, 
            RequiresDragonRiding = true, 
            Drops = {
                Tracking = {
                    P = 1, 
                    Amount = 5
                }, 
                Combat = {
                    P = 1, 
                    Amount = 5
                }, 
                Bond = {
                    P = 1, 
                    Amount = 5
                }, 
                Riding = {
                    P = 1, 
                    Amount = 5
                }
            }
        }, 
        CloverCoin = {
            Currency = "GuildCoin", 
            Amount = 0, 
            WaitTimeToSpawn = 60
        }
    }, 
    FocusedDragon = nil, 
    FocusedDragonSignal = l_Sonar_0("Signal").new(), 
    DragonLeveledSignal = l_Sonar_0("Signal").new(), 
    DragonEquippedSignal = l_Sonar_0("Signal").new(), 
    SeatChangedSignal = l_Sonar_0("Signal").new(), 
    CurrentDragonChangedSignal = l_Sonar_0("Signal").new(), 
    ExpiredCodes = {}, 
    PresetAmountsByCategory = {
        Chests = 1, 
        Eggs = 1, 
        Potions = 1, 
        Tools = 1, 
        Accessories = 1
    }, 
    AmountErrorColor = Color3.fromRGB(227, 50, 66), 
    AmountCorrectColor = Color3.fromRGB(189, 178, 217), 
    GreyButtonColor = Color3.fromRGB(55, 44, 67), 
    GreyButtonUpperColor = Color3.fromRGB(171, 174, 185), 
    GreyTextColor = Color3.fromRGB(53, 44, 67), 
    GreyButtonImage = "rbxassetid://85432931178171", 
    GreyButtonUpperImage = "rbxassetid://85432931178171", 
    GreyButtonSquareImage = "rbxassetid://85432931178171", 
    GreyButtonSquareUpperImage = "rbxassetid://85432931178171", 
    GenderImages = {
        Male = "rbxassetid://7122257039", 
        Female = "rbxassetid://7122257109"
    }, 
    WildImages = {
        Wild = "rbxassetid://7122293936", 
        Tamed = "rbxassetid://7122294090"
    }, 
    AgeImages = {
        Elder = "rbxassetid://7664200323", 
        Adult = "rbxassetid://7664200622", 
        Juvenile = "rbxassetid://7664198891", 
        Young = "rbxassetid://7664200500"
    }, 
    RedGradient = script:WaitForChild("RedGradient"), 
    GreenGradient = script:WaitForChild("GreenGradient"), 
    BlueGradient = script:WaitForChild("BlueGradient"), 
    PresetColors = {
        Default = {
            TextColor = Color3.fromRGB(189, 178, 217), 
            TextStrokeColor = Color3.fromRGB(48, 31, 84)
        }, 
        White = {
            TextColor = Color3.fromRGB(255, 255, 255), 
            TextStrokeColor = Color3.fromRGB(23, 5, 59)
        }, 
        Green = {
            TextColor = Color3.fromRGB(102, 192, 47), 
            TextStrokeColor = Color3.fromRGB(0, 56, 37)
        }, 
        Red = {
            TextColor = Color3.fromRGB(187, 52, 57), 
            TextStrokeColor = Color3.fromRGB(92, 17, 13)
        }, 
        Yellow = {
            TextColor = Color3.fromRGB(255, 171, 14), 
            TextStrokeColor = Color3.fromRGB(150, 54, 0)
        }, 
        Purple = {
            TextColor = Color3.fromRGB(183, 52, 218), 
            TextStrokeColor = Color3.fromRGB(52, 18, 100)
        }, 
        Blue = {
            TextColor = Color3.fromRGB(18, 165, 228), 
            TextStrokeColor = Color3.fromRGB(13, 11, 105)
        }, 
        Pink = {
            TextColor = Color3.fromRGB(255, 111, 195), 
            TextStrokeColor = Color3.fromRGB(185, 81, 141)
        }
    }, 
    ShowTimeForNewBundle = 72, 
    ComingSoonBundleTime = 42, 
    Dash3TimeUseReset = 0.5, 
    ImageString = "rbxassetid://%s", 
    AssetString = "rbxthumb://type=Asset&id=%s&w=150&h=150", 
    VariableWorldspaceGuiTag = "VariableWorldspaceGui", 
    WorldspaceGuiTag = "ConstantWorldspaceGui", 
    ShadowViewportTag = "ShadowViewport", 
    EventTitleOnJoinAttribute = "EventTitleOnJoin", 
    FlairChangedSignal = l_Sonar_0("Signal").new(), 
    DuelFightSignal = l_Sonar_0("Signal").new(), 
    FireDistance = 60, 
    FireBreathDistanceWhileFlyingMultiplier = 0.25, 
    StartedMinigameSignal = l_Sonar_0("Signal").new(), 
    UpdateTargetFilterSignal = l_Sonar_0("Signal").new(), 
    GuiStates = {}, 
    GuiStateChangedSignal = l_Sonar_0("Signal").new(), 
    MaxTutorialStep = 10, 
    TutorialChangedSignal = l_Sonar_0("Signal").new(), 
    ResetHUDSignal = l_Sonar_0("Signal").new(), 
    ControlsImageChangedSignal = l_Sonar_0("Signal").new(), 
    MaxPinned = 4, 
    AllPinned = {
        Mobile = {}, 
        Other = {}
    }, 
    GroundedSignal = l_Sonar_0("Signal").new(), 
    FlyingSignal = l_Sonar_0("Signal").new(), 
    MoveCharacterToPositionSignal = l_Sonar_0("Signal").new(), 
    TeleportToPuzzleSignal = l_Sonar_0("Signal").new(), 
    NearFlowerSignal = l_Sonar_0("Signal").new(), 
    RoarSignal = l_Sonar_0("Signal").new(), 
    ModelTypes = {
        "Advanced", 
        "Legacy"
    }, 
    EquippedIdleSoundCooldown = 5, 
    GetSizeMultiplierToSize = function(v19) --[[ Line: 774 ]] --[[ Name: GetSizeMultiplierToSize ]]
        if v19 < 2.25 then
            return "Small";
        elseif v19 < 4 then
            return "Medium";
        else
            return "Large";
        end;
    end, 
    Ores = {}, 
    RaceBoostSignal = l_Sonar_0("Signal").new(), 
    DragonAFK = {
        AFKMood = 2, 
        Normal = 3
    }, 
    RidingRingRenderDistance = 550, 
    RidingRingCooldown = 5, 
    RidingRingTouchEffects = {
        FoV = {
            DecayRate = 0.05, 
            DecayRateNotMoving = 1, 
            MaxModifier = 35, 
            PerRing = 0.4
        }, 
        SpeedBoost = {
            DecayRate = 0.1, 
            DecayRateNotMoving = 1, 
            MaxMultiplier = 0.65, 
            PerRing = 0.35
        }
    }, 
    Dragonpedia = {
        ViewRotationSpeed = 30, 
        ViewStartFoV = 40, 
        ViewMaxFoV = 60, 
        ViewMinFoV = 15, 
        FoVChangePerClick = 10, 
        FoVTweenSpeed = 0.1, 
        FaceHeadDefault = false
    }, 
    UGCDisplay = {
        Tag = "UGCDisplay", 
        ItemRotationTime = 5, 
        ItemRotationSpeed = 30, 
        ItemFloatSpeed = 1, 
        ItemFloatHeight = 1.5, 
        ItemScale = 2, 
        IsRandomOrder = false, 
        TeleportPartName = "TeleportToUGCShopPart"
    }, 
    UGCShop = {
        StampsReward = "AccessoryEgg", 
        RewardAmount = 1, 
        StampsForReward = 5, 
        PreviewRotationSpeed = 2, 
        ClaimRaysRotationSpeed = 30, 
        AccessoryCategories = {
            Head = {
                LayoutOrder = 1, 
                Color = Color3.fromRGB(69, 255, 56), 
                AccessoryTypes = {
                    "Unknown", 
                    "Hat", 
                    "HairAccessory", 
                    "Face", 
                    "EyebrowAccessory", 
                    "EyelashAccessory", 
                    "EarAccessory", 
                    "EyeAccessory"
                }
            }, 
            Front = {
                LayoutOrder = 3, 
                Color = Color3.fromRGB(255, 190, 33), 
                AccessoryTypes = {
                    "FrontAccessory", 
                    "ShoulderAccessory", 
                    "NeckAccessory", 
                    "TShirt", 
                    "Shirt", 
                    "Pants", 
                    "ShirtAccessory", 
                    "PantsAccessory", 
                    "JacketAccessory", 
                    "SweaterAccessory", 
                    "ShortsAccessory", 
                    "LeftShoeAccessory", 
                    "RightShoeAccessory", 
                    "DressSkirtAccessory"
                }
            }, 
            Back = {
                LayoutOrder = 4, 
                Color = Color3.fromRGB(32, 196, 255), 
                AccessoryTypes = {
                    "BackAccessory"
                }
            }, 
            Waist = {
                LayoutOrder = 2, 
                Color = Color3.fromRGB(226, 80, 255), 
                AccessoryTypes = {
                    "WaistAccessory"
                }
            }
        }
    }, 
    UGCModifiersDisplay = {
        Health = {
            DisplayText = "Health"
        }, 
        BreathCapacity = {
            DisplayText = "Breath Capacity", 
            GetToolTipText = function(v20) --[[ Line: 874 ]] --[[ Name: GetToolTipText ]]
                if v20 > 0 then
                    v20 = "+" .. v20;
                end;
                return v20 .. "s";
            end
        }, 
        BreathDamage = {
            DisplayText = "Breath Damage"
        }, 
        BiteCooldown = {
            DisplayText = "Bite Cooldown", 
            GetToolTipText = function(v21) --[[ Line: 884 ]] --[[ Name: GetToolTipText ]]
                if v21 > 0 then
                    v21 = "+" .. v21;
                end;
                return v21 .. "s";
            end
        }, 
        BiteDamage = {
            DisplayText = "Bite Damage"
        }, 
        GrowthTime = {
            DisplayText = "Growth Time", 
            GetToolTipText = function(v22) --[[ Line: 894 ]] --[[ Name: GetToolTipText ]]
                if v22 > 0 then
                    v22 = "+" .. v22;
                end;
                return v22 .. "s";
            end
        }, 
        HungerRate = {
            DisplayText = "Hunger Rate"
        }, 
        BreedTime = {
            DisplayText = "Breed Time", 
            GetToolTipText = function(v23) --[[ Line: 904 ]] --[[ Name: GetToolTipText ]]
                if v23 > 0 then
                    v23 = "+" .. v23;
                end;
                return v23 .. "s";
            end
        }, 
        ExpBoost = {
            DisplayText = "Exp. Boost", 
            GetToolTipText = function(v24) --[[ Line: 911 ]] --[[ Name: GetToolTipText ]]
                if v24 > 0 then
                    v24 = "+" .. v24;
                end;
                return v24 .. "%";
            end
        }, 
        FlySpeed = {
            DisplayText = "Fly Speed"
        }, 
        WalkSpeed = {
            DisplayText = "Walk Speed"
        }
    }, 
    NotifyTypes = {}, 
    TreasureChestOpenedSignal = l_Sonar_0("Signal").new(), 
    LocalDestructibleDestroyed = l_Sonar_0("Signal").new(), 
    MIN_WORLD_Y = l_ReplicatedStorage_0:WaitForChild("Boundary").Position.Y - l_ReplicatedStorage_0.Boundary:WaitForChild("Radius").Value / 2, 
    DEFAULT_BITE_STATS = {
        MaxHitsPerBite = 3, 
        BiteRadius = function(v25) --[[ Line: 934 ]] --[[ Name: BiteRadius ]]
            -- upvalues: v3 (copy)
            local v26 = v25.Models.Advanced and v25.Models.Advanced.Ages.Elder.Model;
            local v27 = v26 and v26:FindFirstChild("Head");
            local v28 = 50;
            if v27 and v26.PrimaryPart then
                v28 = math.clamp(math.round(math.log(math.clamp(math.min(v27.Size.Z, v27.Size.Y), 0, v26.PrimaryPart.Size.Z * 0.5) + 1) * 55), 20, 100);
            end;
            if v3 then
                v25.Models.Advanced.Ages.Elder.ViewportModel:SetAttribute("BiteRadius", v28);
                return v28;
            else
                return v25.Models.Advanced.Ages.Elder.ViewportModel:GetAttribute("BiteRadius") or v28;
            end;
        end
    }, 
    SituationFrameOpen = false, 
    SituationFrameStateSignal = l_Sonar_0("Signal").new(), 
    UseClueNodeSignal = l_Sonar_0("Signal").new(), 
    HarvestNodeChangedSignal = l_Sonar_0("Signal").new(), 
    PinImages = {
        Pin = "rbxassetid://112457495404791", 
        Unpin = "rbxassetid://136312502261067"
    }, 
    DynamicThumbstickModifierIsWalking = 1.5, 
    TextChatData = v4, 
    TextChatThemes = {
        SpinnerWheel = v4.SW, 
        Server = v4.SV, 
        Quests = v4.QU, 
        Dragonflight = v4.DF, 
        FishTrader = v4.FT, 
        DragonSeason = v4.DS, 
        FarmMerchant = v4.FM, 
        GuildWars = v4.GW, 
        Boss = v4.BS, 
        Fishing = v4.FS, 
        Hatching = v4.HC, 
        TimeRace = v4.TR, 
        ShadowAltar = v4.SA, 
        AncientSakuraTree = v4.AST, 
        TheKiriFog = v4.AST, 
        DragonStatues = v4.SDS, 
        EventBoss = v4.EBS, 
        MechaMeteor = v4.EMM, 
        Solstice = v4.SE, 
        Halloween = v4.HW, 
        Winter = v4.WE, 
        IceFishing = v4.IFS, 
        AdventCalendar = v4.AC, 
        ArangaDropParty = v4.SA
    }, 
    KirinFogWeatherDuration = NumberRange.new(30, 45), 
    KirinFogCooldownWeatherDuration = NumberRange.new(30, 45), 
    MinimapDisabled = false, 
    DisableMiniMapSignal = l_Sonar_0("Signal").new(), 
    WorldDropRewards = {
        Default = {
            Limits = {
                Mobs = 100, 
                Resources = 30
            }, 
            ScaledDrops = {}
        }
    }, 
    RodgerPosition = Vector3.new(-344.75299072265625, 126.15399932861328, 107.84700012207031, 0), 
    EventIntroSignal = l_Sonar_0("Signal").new(), 
    InCutsceneSignal = l_Sonar_0("Signal").new()
};
v5 = v29;
v29.SetInCutscene = function(v30) --[[ Line: 1024 ]]
    -- upvalues: v29 (copy)
    v29.InCutscene = v30;
    v29.InCutsceneSignal:Fire();
end;
v29.SetMinimapDisabled = function(v31) --[[ Line: 1029 ]]
    -- upvalues: v29 (copy)
    v29.MinimapDisabled = v31;
    v29.DisableMiniMapSignal:Fire();
end;
v29.SetMarkersDisabled = function(v32) --[[ Line: 1034 ]]
    -- upvalues: v29 (copy)
    v29.MarkersDisabled = v32;
    v29.DisableMarkersSignal:Fire();
end;
for _, v34 in script:GetChildren() do
    if v34.ClassName == "ModuleScript" then
        v29[v34.Name] = require(v34);
    end;
end;
return v29;