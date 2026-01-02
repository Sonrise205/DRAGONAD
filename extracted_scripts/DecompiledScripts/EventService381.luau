local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Workspace_0 = game:GetService("Workspace");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Array");
local v8 = l_Sonar_0("Dictionary");
local v9 = l_Sonar_0("EventConstants");
local v10 = l_Sonar_0("EventUtils");
local v11 = l_Sonar_0("Signal");
local _ = l_Sonar_0("Types");
local v13 = if not v5 then l_Sonar_0("NotificationSignals") else nil;
local v14 = l_Sonar_0("Table");
local l_CURRENT_EVENTS_0 = v9.CURRENT_EVENTS;
local l_EVENT_EGGS_GA_ITEM_TYPES_0 = v9.EVENT_EGGS_GA_ITEM_TYPES;
local v17 = {};
if v5 then
    v10.bindToTag("EventContent", function(v18) --[[ Line: 36 ]]
        -- upvalues: v9 (copy)
        local l_v18_Attribute_0 = v18:GetAttribute("EventName");
        assert(l_v18_Attribute_0, "Missing EventName attribute");
        if not v9.IsActiveEvent(l_v18_Attribute_0) then
            v18:Destroy();
        end;
    end);
end;
v17.IsActiveEvent = function(v20) --[[ Line: 51 ]] --[[ Name: IsActiveEvent ]]
    -- upvalues: v9 (copy)
    return v9.IsActiveEvent(v20);
end;
v17.EventEnabled = function() --[[ Line: 60 ]] --[[ Name: EventEnabled ]]
    -- upvalues: v9 (copy)
    return v9.EventEnabled();
end;
v17.GetCurrentEvents = function() --[[ Line: 69 ]] --[[ Name: GetCurrentEvents ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy)
    return l_CURRENT_EVENTS_0;
end;
local v21 = v11.new();
v17.EventStateSignal = v21;
local v22 = l_Sonar_0("TimeSeedClass");
local v23 = l_Sonar_0("TimeUtils");
local v24 = l_Sonar_0("WorldService");
local v25 = {};
for _, v27 in l_CURRENT_EVENTS_0 do
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 88 ]]
        -- upvalues: l_Sonar_0 (copy), v27 (copy)
        return l_Sonar_0((("%*Service"):format(v27)));
    end);
    if not l_status_0 then
        warn((("Failed to load %*Service: %*"):format(v27, l_result_0)));
    else
        v25[v27] = l_result_0;
    end;
end;
local v33 = table.freeze(v8.Map(v8.Filter(v25, function(v30) --[[ Line: 102 ]]
    local v31 = false;
    if v30.EventWorld ~= nil then
        v31 = v30.EventWorld ~= "";
    end;
    return v31;
end), function(v32) --[[ Line: 105 ]]
    return v32.EventWorld;
end));
local v37 = table.freeze(v8.Map(v8.Filter(v25, function(v34) --[[ Line: 112 ]]
    local v35 = false;
    if v34.CurrencyName ~= nil then
        v35 = v34.CurrencyName ~= "";
    end;
    return v35;
end), function(v36) --[[ Line: 115 ]]
    return v36.CurrencyName;
end));
local v39 = table.freeze(v8.Map(v25, function(v38) --[[ Line: 120 ]]
    return v38.EventFolder;
end));
local v41 = table.freeze(v8.Map(v25, function(v40) --[[ Line: 124 ]]
    return v40.MaxEggSpawn;
end));
local v43 = table.freeze(v8.Map(v25, function(v42) --[[ Line: 128 ]]
    return v42.EventDragons;
end));
local v45 = table.freeze(v8.Map(v25, function(v44) --[[ Line: 132 ]]
    return v44.EventEggs;
end));
local v46 = v24.GetWorldName();
v17.EventWorldEggFound = function(v47, v48, v49, v50) --[[ Line: 151 ]] --[[ Name: EventWorldEggFound ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy), v45 (copy), l_EVENT_EGGS_GA_ITEM_TYPES_0 (copy)
    for _, v52 in l_CURRENT_EVENTS_0 do
        if v17.InWorld(v52) and v45[v52] and table.find(v45[v52], v48) and table.find(l_EVENT_EGGS_GA_ITEM_TYPES_0, v50) then
            local l_EggsCollected_0 = v17.GetWorldValue(v52, v47):FindFirstChild("EggsCollected");
            assert(l_EggsCollected_0, (("EventService.EventWorldEggFound: Missing eggs collected value for \"%*\""):format(v48)));
            l_EggsCollected_0.Value = l_EggsCollected_0.Value + (v49 or 1);
        end;
    end;
end;
v17.GetWorldValue = function(v54, v55) --[[ Line: 189 ]] --[[ Name: GetWorldValue ]]
    -- upvalues: v33 (copy), v17 (copy)
    assert(v33[v54], (("EventService.GetEventWorldValue: Invalid event name \"%*\""):format(v54)));
    local v56 = v17.GetEventWorldName(v54);
    local l_FirstChild_0 = v55.PlayerData.Worlds:FindFirstChild(v56);
    assert(l_FirstChild_0, (("EventService.GetEventWorldValue: Missing world data for \"%*\""):format(v56)));
    return l_FirstChild_0;
end;
v17.GetFolder = function(v58) --[[ Line: 207 ]] --[[ Name: GetFolder ]]
    -- upvalues: v33 (copy), v39 (copy)
    assert(v33[v58], (("EventService.GetEventFolder: Invalid event name \"%*\""):format(v58)));
    return v39[v58];
end;
v17.GetEventFolders = function() --[[ Line: 218 ]] --[[ Name: GetEventFolders ]]
    -- upvalues: v39 (copy)
    return v39;
end;
v17.GetDragons = function(v59) --[[ Line: 231 ]] --[[ Name: GetDragons ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v59).EventDragons;
end;
v17.GetEventDragons = function() --[[ Line: 242 ]] --[[ Name: GetEventDragons ]]
    -- upvalues: v43 (copy)
    return v43;
end;
v17.GetEggs = function(v60) --[[ Line: 254 ]] --[[ Name: GetEggs ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v60).EventEggs;
end;
v17.GetEventEggs = function() --[[ Line: 265 ]] --[[ Name: GetEventEggs ]]
    -- upvalues: v45 (copy)
    return v45;
end;
v17.GetMaxEggSpawn = function(v61) --[[ Line: 280 ]] --[[ Name: GetMaxEggSpawn ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v61).MaxEggSpawn;
end;
v17.GetMaxEggSpawns = function() --[[ Line: 290 ]] --[[ Name: GetMaxEggSpawns ]]
    -- upvalues: v41 (copy)
    return v41;
end;
v17.GetEventCurrency = function(v62) --[[ Line: 305 ]] --[[ Name: GetEventCurrency ]]
    -- upvalues: v17 (copy)
    local l_CurrencyName_0 = v17.GetService(v62).CurrencyName;
    assert(l_CurrencyName_0, (("EventService.GetEventCurrency: No currency defined for event \"%*\""):format(v62)));
    return l_CurrencyName_0;
end;
v17.GetEventCurrencies = function() --[[ Line: 317 ]] --[[ Name: GetEventCurrencies ]]
    -- upvalues: v37 (copy)
    return v37;
end;
v17.HasEventCurrency = function() --[[ Line: 326 ]] --[[ Name: HasEventCurrency ]]
    -- upvalues: v8 (copy), v37 (copy)
    return not v8.IsEmpty(v37);
end;
v17.InWorld = function(v64) --[[ Line: 340 ]] --[[ Name: InWorld ]]
    -- upvalues: v17 (copy), v46 (copy)
    if v17.GetService(v64).NoWorldTeleport then
        return false;
    else
        return v17.GetEventWorldName(v64) == v46;
    end;
end;
v17.InEventWorld = function() --[[ Line: 354 ]] --[[ Name: InEventWorld ]]
    -- upvalues: v33 (copy), v46 (copy)
    for _, v66 in v33 do
        if v46 == v66 then
            return true;
        end;
    end;
    return false;
end;
v17.GetEventWorldName = function(v67) --[[ Line: 375 ]] --[[ Name: GetEventWorldName ]]
    -- upvalues: v33 (copy)
    assert(v33[v67], (("EventService.GetEventWorldName: Invalid event name \"%*\""):format(v67)));
    return v33[v67];
end;
v17.GetEventWorlds = function() --[[ Line: 387 ]] --[[ Name: GetEventWorlds ]]
    -- upvalues: v33 (copy)
    return v33;
end;
v17.HasCommunityEvent = function(v68) --[[ Line: 397 ]] --[[ Name: HasCommunityEvent ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v68).HasCommunityEvent;
end;
v17.HasActiveCommunityEvent = function() --[[ Line: 406 ]] --[[ Name: HasActiveCommunityEvent ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy)
    for _, v70 in l_CURRENT_EVENTS_0 do
        if v17.HasCommunityEvent(v70) then
            return true;
        end;
    end;
    return false;
end;
v17.CanShowGuiElement = function(v71, v72) --[[ Line: 416 ]] --[[ Name: CanShowGuiElement ]]
    -- upvalues: v17 (copy)
    if v17.InWorld(v71) then
        return true;
    elseif v72 then
        return false;
    else
        return v17.IsOngoing(v71);
    end;
end;
v17.CanShowEventGuiElement = function(v73) --[[ Line: 429 ]] --[[ Name: CanShowEventGuiElement ]]
    -- upvalues: v17 (copy)
    if v17.InEventWorld() then
        return true;
    elseif v73 then
        return false;
    else
        return v17.IsEventOngoing();
    end;
end;
v17.GetService = function(v74) --[[ Line: 453 ]] --[[ Name: GetService ]]
    -- upvalues: v25 (copy)
    assert(v25[v74], (("EventService.GetService: Invalid event name \"%*\""):format(v74)));
    return v25[v74];
end;
v17.GetEventServices = function() --[[ Line: 465 ]] --[[ Name: GetEventServices ]]
    -- upvalues: v25 (copy)
    return v25;
end;
v17.CurrencyBoostIfNeeded = function(v75, v76, v77, v78) --[[ Line: 469 ]] --[[ Name: CurrencyBoostIfNeeded ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy)
    for _, v80 in l_CURRENT_EVENTS_0 do
        local v81 = v17.GetService(v80);
        if v81.CurrencyBoostIfNeeded then
            v77 = v81.CurrencyBoostIfNeeded(v75, v76, v77, v78);
        end;
    end;
    return v77;
end;
v17.IsStarted = function(v82) --[[ Line: 486 ]] --[[ Name: IsStarted ]]
    -- upvalues: v17 (copy)
    if v17.InWorld(v82) then
        return true;
    else
        return v17.GetService(v82).Released or false;
    end;
end;
v17.IsEventStarted = function() --[[ Line: 499 ]] --[[ Name: IsEventStarted ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy)
    for _, v84 in l_CURRENT_EVENTS_0 do
        if v17.IsStarted(v84) then
            return true;
        end;
    end;
    return false;
end;
v17.IsEnded = function(v85) --[[ Line: 515 ]] --[[ Name: IsEnded ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v85).Ended or false;
end;
v17.IsEventEnded = function() --[[ Line: 524 ]] --[[ Name: IsEventEnded ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy)
    for _, v87 in l_CURRENT_EVENTS_0 do
        if not v17.IsEnded(v87) then
            return false;
        end;
    end;
    return true;
end;
v17.IsOngoing = function(v88) --[[ Line: 540 ]] --[[ Name: IsOngoing ]]
    -- upvalues: v17 (copy)
    if v17.IsEnded(v88) then
        return false;
    elseif v17.InWorld(v88) then
        return true;
    else
        return v17.IsStarted(v88);
    end;
end;
v17.IsEventOngoing = function() --[[ Line: 558 ]] --[[ Name: IsEventOngoing ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy)
    for _, v90 in l_CURRENT_EVENTS_0 do
        if v17.IsOngoing(v90) then
            return true;
        end;
    end;
    return false;
end;
v17.GetWeekStart = function(v91, v92) --[[ Line: 579 ]] --[[ Name: GetWeekStart ]]
    -- upvalues: v17 (copy), v23 (copy)
    assert(v92 > 0, (("EventService.GetWeekStart: Invalid week index \"%*\""):format(v92)));
    return v17.GetService(v91).ReleaseTime + v23.Cycles.Week * (v92 - 1);
end;
v17.IsWeekStarted = function(v93, v94) --[[ Line: 596 ]] --[[ Name: IsWeekStarted ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v93).WeeksCache[v94] or false;
end;
v17.GetStartedWeeks = function(v95) --[[ Line: 613 ]] --[[ Name: GetStartedWeeks ]]
    -- upvalues: v23 (copy), v17 (copy)
    local v96 = v23.Get();
    local v97 = {
        v17.IsActiveEvent(v95)
    };
    for v98 = 2, v17.GetService(v95).NumberOfWeeks do
        table.insert(v97, v17.GetWeekStart(v95, v98) <= v96);
    end;
    return v97;
end;
v17.GetReleaseTime = function(v99) --[[ Line: 632 ]] --[[ Name: GetReleaseTime ]]
    -- upvalues: v25 (copy), v17 (copy)
    assert(v25[v99], (("EventService.GetReleaseTime: Invalid event name \"%*\""):format(v99)));
    return v17.GetService(v99).ReleaseTime;
end;
v17.IsWeek = function(v100, v101) --[[ Line: 645 ]] --[[ Name: IsWeek ]]
    -- upvalues: v17 (copy)
    return v17.GetWeek(v100) == v101;
end;
v17.GetWeek = function(v102) --[[ Line: 655 ]] --[[ Name: GetWeek ]]
    -- upvalues: v7 (copy), v17 (copy)
    return v7.FindLast(v17.GetStartedWeeks(v102), true) or -1;
end;
v17.GetShopWorlds = function(v103) --[[ Line: 666 ]] --[[ Name: GetShopWorlds ]]
    -- upvalues: v17 (copy)
    return v17.GetService(v103).ShopItemWorlds or {};
end;
v17.GetEventShopWorlds = function() --[[ Line: 680 ]] --[[ Name: GetEventShopWorlds ]]
    -- upvalues: v8 (copy), l_CURRENT_EVENTS_0 (copy), v17 (copy)
    return v8.Map(l_CURRENT_EVENTS_0, function(v104) --[[ Line: 681 ]]
        -- upvalues: v17 (ref), v8 (ref)
        local v105 = v17.GetShopWorlds(v104);
        if v8.IsEmpty(v105) then
            return nil, nil;
        else
            return v105, v104;
        end;
    end);
end;
v17.CanInteract = function(v106) --[[ Line: 702 ]] --[[ Name: CanInteract ]]
    -- upvalues: v23 (copy), v5 (copy), v13 (copy)
    local v107 = v106.PlayerData.LastInteract.Value - v23.Get();
    if v107 <= 0 then
        return true;
    else
        if not v5 then
            assert(v13, "NotificationSignals is not available");
            v13.Notify:Fire({
                Type = "EventInteract", 
                Message = "You can't interact with this for another " .. v23.FormatString(v107) .. "!", 
                Preset = "Red"
            });
        end;
        return false;
    end;
end;
v17.IsDoubleCurrencyTime = function(v108) --[[ Line: 720 ]] --[[ Name: IsDoubleCurrencyTime ]]
    -- upvalues: v17 (copy)
    local v109 = v17.GetService(v108);
    return v109.IsDoubleCurrencyTime and v109.IsDoubleCurrencyTime() or false;
end;
v17.ApplyBoostsToItemData = function(v110, v111) --[[ Line: 725 ]] --[[ Name: ApplyBoostsToItemData ]]
    -- upvalues: v17 (copy), v14 (copy)
    if not v111.BoostedEvent then
        return v111;
    elseif not v17.IsOngoing(v111.BoostedEvent) then
        return v111;
    else
        local v112 = v17.GetService(v111.BoostedEvent);
        if not v112.ItemDataBoosts then
            return v111;
        else
            local v113 = v112.ItemDataBoosts.GetBoostStack(v110);
            if v113 == 0 then
                return v111;
            else
                local v114 = v14.DeepCopy(v111);
                if v114.Elements and v112.ItemDataBoosts.Elements then
                    local v115 = {};
                    local v116 = 100;
                    for v117, v118 in v111.Elements do
                        if v117 ~= "None" then
                            local v119 = v112.ItemDataBoosts.Elements.GetModifiedRate(v113, v117, v118);
                            v116 = v116 - v119;
                            v115[v117] = v119;
                        end;
                    end;
                    v115.None = v116;
                    v114.Elements = v115;
                end;
                if v114.CosmeticTraits and v112.ItemDataBoosts.CosmeticTraits then
                    local v120 = {};
                    local v121 = 100;
                    for v122, v123 in v111.CosmeticTraits do
                        if v122 ~= "None" then
                            local v124 = v112.ItemDataBoosts.CosmeticTraits.GetModifiedRate(v113, v122, v123);
                            v121 = v121 - v124;
                            v120[v122] = v124;
                        end;
                    end;
                    v120.None = v121;
                    v114.CosmeticTraits = v120;
                end;
                return v114;
            end;
        end;
    end;
end;
local function v129(v125) --[[ Line: 782 ]] --[[ Name: setRelease ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy), v23 (copy), v21 (copy)
    for _, v127 in l_CURRENT_EVENTS_0 do
        local v128 = v17.GetService(v127);
        if not v128.Released then
            v128.Released = v23.Get() >= v128.ReleaseTime;
            if v128.Released and not v125 then
                v21:Fire(v127);
            end;
        end;
    end;
end;
local function v138(v130) --[[ Line: 798 ]] --[[ Name: setWeeks ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy), v23 (copy), v21 (copy)
    for _, v132 in l_CURRENT_EVENTS_0 do
        local v133 = v17.GetService(v132);
        v133.WeeksCache = v133.WeeksCache or {};
        if not v17.IsEnded(v132) then
            local l_WeeksCache_0 = v133.WeeksCache;
            for v135 = 1, v133.NumberOfWeeks do
                l_WeeksCache_0[v135] = l_WeeksCache_0[v135] or false;
                local v136 = l_WeeksCache_0[v135];
                local v137 = v23.Get() >= v17.GetWeekStart(v132, v135);
                if v136 ~= v137 then
                    l_WeeksCache_0[v135] = v137;
                    if not v130 then
                        v21:Fire(v132);
                    end;
                end;
            end;
        end;
    end;
end;
local function v143(v139) --[[ Line: 828 ]] --[[ Name: setEnd ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy), v23 (copy), v21 (copy)
    for _, v141 in l_CURRENT_EVENTS_0 do
        if not v17.IsEnded(v141) then
            local v142 = v17.GetService(v141);
            v142.Ended = v23.Get() >= v142.EndTime;
            if v142.Ended and not v139 then
                v21:Fire(v141);
            end;
        end;
    end;
end;
local function v149(v144) --[[ Line: 843 ]] --[[ Name: setDoubleCurrency ]]
    -- upvalues: l_CURRENT_EVENTS_0 (copy), v17 (copy), v21 (copy)
    for _, v146 in l_CURRENT_EVENTS_0 do
        local v147 = v17.GetService(v146);
        local v148 = v17.IsDoubleCurrencyTime(v146);
        if v148 ~= (v147.DoubleCurrencyTimeOngoing or false) then
            v147.DoubleCurrencyTimeOngoing = v148;
            if not v144 then
                v21:Fire(v146);
            end;
        end;
    end;
end;
local function v171() --[[ Line: 860 ]] --[[ Name: SetupEventContents ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_CURRENT_EVENTS_0 (copy), l_ServerStorage_0 (copy), v17 (copy), l_Workspace_0 (copy), l_CollectionService_0 (copy)
    local function v157(v150, v151) --[[ Line: 861 ]] --[[ Name: FindOrCreateInstance ]]
        local v152 = string.split(v151, "/");
        local l_v150_0 = v150;
        for _, v155 in v152 do
            local l_l_v150_0_FirstChild_0 = l_v150_0:FindFirstChild(v155);
            if not l_l_v150_0_FirstChild_0 then
                l_l_v150_0_FirstChild_0 = Instance.new("Folder");
                assert(l_l_v150_0_FirstChild_0, "Luau");
                l_l_v150_0_FirstChild_0.Name = v155;
                l_l_v150_0_FirstChild_0.Parent = l_v150_0;
            end;
            l_v150_0 = l_l_v150_0_FirstChild_0;
        end;
        return l_v150_0;
    end;
    local v158 = {
        Assets = v157(l_ReplicatedStorage_0, "WorldStorage/Assets"), 
        WorldStorage = v157(l_ReplicatedStorage_0, "WorldStorage/Events"), 
        WorldStarterGui = v157(l_ReplicatedStorage_0, "WorldStarterGui")
    };
    for _, v160 in l_CURRENT_EVENTS_0 do
        local v161 = l_ServerStorage_0:FindFirstChild("EventContent") and l_ServerStorage_0.EventContent:FindFirstChild(v160);
        v17.GetService(v160).EventFolder = v161;
        if v161 then
            for _, v163 in v161:GetChildren() do
                if v163:IsA("ValueBase") then
                    v163.Name = ("%*%*"):format(v160, v163.Name);
                end;
                if v158[v163.Name] ~= nil then
                    v163.Parent = v158[v163.Name];
                    v163.Name = v160;
                else
                    local l_l_Workspace_0_FirstChild_0 = l_Workspace_0:FindFirstChild(v163.Name);
                    if not l_l_Workspace_0_FirstChild_0 then
                        v163.Parent = l_Workspace_0;
                    else
                        local l_Folder_0 = Instance.new("Folder");
                        l_Folder_0.Name = v160;
                        for _, v167 in v163:GetChildren() do
                            v167.Parent = l_Folder_0;
                        end;
                        l_Folder_0.Parent = l_l_Workspace_0_FirstChild_0;
                    end;
                end;
            end;
        end;
        local v168 = "RemoveProp_" .. v160;
        for _, v170 in l_CollectionService_0:GetTagged(v168) do
            v170:Destroy();
        end;
    end;
end;
if v5 then
    v171();
end;
for _, v173 in l_CURRENT_EVENTS_0 do
    local v174 = v17.GetService(v173);
    v174.DayTimer = v22.new({
        Duration = 86400, 
        Start = v174.ReleaseTime
    });
    v174.ReleaseTime = l_Workspace_0:FindFirstChild((("%*ReleaseTime"):format(v173))).Value;
    v174.EndTime = l_Workspace_0:FindFirstChild((("%*EndTime"):format(v173))).Value;
end;
for _, v176 in v25 do
    if v176.Init then
        v176.Init(v17);
    end;
end;
for _, v178 in {
    v129, 
    v143, 
    v138, 
    v149
} do
    v23.AttachToTime(function() --[[ Line: 952 ]]
        -- upvalues: v178 (copy)
        v178(false);
    end);
    v178(true);
end;
return v17;