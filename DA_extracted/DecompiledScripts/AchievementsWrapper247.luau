local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_BadgeService_0 = game:GetService("BadgeService");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("AchievementsService");
local v6 = l_Sonar_0("GamepassService");
local v7 = l_Sonar_0("MissionsService");
local v8 = l_Sonar_0("Signal");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("TitlesService");
local v12 = v3 and l_Sonar_0("BadgeService");
local v13 = l_Sonar_0("DragonService");
local v14 = l_Sonar_0("GameUtils");
local v15 = l_Sonar_0("Maid");
local v16 = l_Sonar_0("RemoteUtils");
local v17 = l_Sonar_0("WorldService");
local v18 = not v3 and l_Sonar_0("NotificationsClient");
local v19 = l_Sonar_0("PlayerWrapper");
local v20 = not v3 and l_Sonar_0("GuiManager");
local _ = l_Sonar_0(v9.Get("Achievements"));
local l_RequiredPoints_0 = l_Sonar_0(v9.Get("ChallengeSeason")).RequiredPoints;
local v23 = {
    "Developer", 
    "Tester", 
    "Translator", 
    "Content Creator", 
    "Admin", 
    "Moderator"
};
local v24 = v16.GetRemoteEvent("ViewedAchievementsCategoryRemote");
local v25 = {};
local function v28(v26) --[[ Line: 51 ]] --[[ Name: getStartTime ]]
    -- upvalues: v10 (copy), v17 (copy)
    if v10.Get() - v26.LastLeaveValue.Value <= 120 then
        return v10.Get() - v26.LastLeaveValue.LastLeavePlayTime.Value;
    else
        local l_JoinData_0 = v26.Player:GetJoinData();
        if l_JoinData_0 and (l_JoinData_0.TeleportData or v17.IsPlaceIdApproved(l_JoinData_0.SourcePlaceId)) then
            return v10.Get() - v26.LastLeaveValue.LastLeavePlayTime.Value;
        else
            return v10.Get();
        end;
    end;
end;
v0.new = function(v29) --[[ Line: 65 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), v3 (copy), v25 (copy)
    local v30 = setmetatable({}, v0);
    v30.Maid = v29.Maid;
    v30.Player = v29.Player;
    v30.PlayerData = v29.PlayerData;
    v30.PlayerWrapper = v29;
    v30.AchievementsData = v30.PlayerData:WaitForChild("Achievements");
    v30.TitlesData = v30.PlayerData:WaitForChild("Titles");
    v30.TitleValue = v30.TitlesData.Title;
    v30.CosmeticsFolder = v30.PlayerWrapper.PlayerData:WaitForChild("Cosmetics");
    v30.BankFolder = v30.PlayerWrapper.PlayerData:WaitForChild("Bank");
    v30.BankCosmeticsFolder = v30.BankFolder:WaitForChild("Cosmetics");
    v30.BankResourcesFolder = v30.BankFolder:WaitForChild("Resources");
    v30.BankEggsFolder = v30.BankFolder:WaitForChild("Eggs");
    v30.Achievements = {};
    v30.NumberCompleted = 0;
    v30.AchievementPoints = 0;
    v30.AchievementsChanged = v8.new();
    v30.Maid:GiveTask(v30.AchievementsChanged);
    if v3 then
        v30.GrantingTitles = {};
        v30:AcquireFromTitles();
        v30.PlayTimeCounterValue = Instance.new("IntValue");
        v30.PlayTimeCounterValue.Value = 0;
        v30.PlayTimeCounterValue.Name = "PlayTimeCounterValue";
        v30.PlayTimeCounterValue.Parent = v30.Player;
        v30.Maid:GiveTask(v30.PlayTimeCounterValue);
    else
        v30.PlayTimeCounterValue = v30.Player:WaitForChild("PlayTimeCounterValue");
    end;
    task.spawn(function() --[[ Line: 104 ]]
        -- upvalues: v30 (copy)
        v30:InitTitles();
    end);
    if v3 then
        v30:InitServer();
    end;
    v30.PlayerWrapper.AchievementsWrapper = v30;
    v25[v30.PlayerWrapper.Player] = v30;
    return v30;
end;
v0.Destroy = function(v31) --[[ Line: 119 ]] --[[ Name: Destroy ]]
    -- upvalues: v25 (copy)
    v25[v31.PlayerWrapper.Player] = nil;
    setmetatable(v31, nil);
end;
v0.ViewedCategory = function(v32, v33, v34) --[[ Line: 124 ]] --[[ Name: ViewedCategory ]]
    -- upvalues: v3 (copy), v5 (copy), v24 (copy)
    if v3 then
        local v35 = v5.AchievementsByCategory[v33] or {};
        for _, v37 in v35 do
            if v5.GetAchievementFromKey(v37).Subcategory == v34 then
                local l_v32_AchievementValue_0 = v32:GetAchievementValue(v37);
                if l_v32_AchievementValue_0.Value and not l_v32_AchievementValue_0.Viewed.Value then
                    l_v32_AchievementValue_0.Viewed.Value = true;
                end;
            end;
        end;
        return;
    else
        v24:FireServer(v33, v34);
        return;
    end;
end;
v0.HandleContributorAchievements = function(v39) --[[ Line: 145 ]] --[[ Name: HandleContributorAchievements ]]
    -- upvalues: v23 (copy)
    for _, v41 in v23 do
        if v39.PlayerWrapper.GroupRoles[v41] then
            v39:GetAchievementProgressValue(v41).Value = 1;
        else
            v39:GetAchievementProgressValue(v41).Value = 0;
        end;
    end;
end;
v0.InitTitles = function(v42) --[[ Line: 155 ]] --[[ Name: InitTitles ]]
    -- upvalues: v5 (copy), v3 (copy), v11 (copy), v20 (copy), v18 (copy), v10 (copy)
    if not v42.PlayerWrapper.Loaded then
        repeat
            task.wait();
        until v42.PlayerWrapper.Loaded;
    end;
    for v43, v44 in v5.AchievementsByKey do
        local l_v42_AchievementValue_0 = v42:GetAchievementValue(v43);
        local l_Value_0 = l_v42_AchievementValue_0.Value;
        if l_Value_0 then
            v42.AchievementPoints = v42.AchievementPoints + v44.AchievementPoints;
            v42.NumberCompleted = v42.NumberCompleted + 1;
        end;
        v42.Achievements[v43] = l_v42_AchievementValue_0;
        do
            local l_l_Value_0_0 = l_Value_0;
            local function v49() --[[ Line: 172 ]] --[[ Name: updateTitleFromCompletionState ]]
                -- upvalues: v3 (ref), v44 (copy), l_l_Value_0_0 (ref), v42 (copy), v11 (ref)
                if v3 and v44.Title then
                    if l_l_Value_0_0 then
                        v42.GrantingTitles[v44.Title] = true;
                        v11:GiveTitleToPlayer(v42.PlayerWrapper.Player, v44.Title);
                        if v44.EquipTitleOnRecieve and v42.PlayerWrapper.TitlesWrapper.CurrentTitleValue.Value == "" then
                            v42.PlayerWrapper.TitlesWrapper:_setTitle(v44.Title);
                            return;
                        end;
                    elseif v44.CanBeLost then
                        local v48 = v11.DoesPlayerOwnTitle(v42.TitlesData, v44.Title);
                        if v48 then
                            v48:Destroy();
                        end;
                    end;
                end;
            end;
            v42.Maid:GiveTask(l_v42_AchievementValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 193 ]]
                -- upvalues: l_l_Value_0_0 (ref), l_v42_AchievementValue_0 (copy), v42 (copy), v44 (copy), v3 (ref), v20 (ref), v18 (ref), v49 (copy)
                l_l_Value_0_0 = l_v42_AchievementValue_0.Value;
                if l_l_Value_0_0 then
                    local l_v42_0 = v42;
                    l_v42_0.AchievementPoints = l_v42_0.AchievementPoints + v44.AchievementPoints;
                    l_v42_0 = v42;
                    l_v42_0.NumberCompleted = l_v42_0.NumberCompleted + 1;
                    if not v3 and v42.PlayerWrapper.IsLocalPlayer then
                        v20.YieldForCanShowNotification(true);
                        v18.Notify({
                            Achievement = v44, 
                            ShowInTutorial = false
                        });
                    end;
                else
                    local l_v42_1 = v42;
                    l_v42_1.AchievementPoints = l_v42_1.AchievementPoints - v44.AchievementPoints;
                    l_v42_1 = v42;
                    l_v42_1.NumberCompleted = l_v42_1.NumberCompleted - 1;
                end;
                v49();
                v42.AchievementsChanged:Fire(l_l_Value_0_0, v44.Category);
            end));
            v49();
            if v3 then
                local l_v42_AchievementProgressValue_0 = v42:GetAchievementProgressValue(v43);
                local function v54() --[[ Line: 221 ]] --[[ Name: update ]]
                    -- upvalues: l_l_Value_0_0 (ref), v44 (copy), l_v42_AchievementProgressValue_0 (copy), v42 (copy), v43 (copy)
                    if l_l_Value_0_0 and not v44.CanBeLost then
                        return;
                    else
                        local v53 = l_v42_AchievementProgressValue_0.Value >= v44.RequirementAmount;
                        if l_l_Value_0_0 == v53 then
                            return;
                        elseif v53 then
                            v42:AchievementCompleted(v43);
                            return;
                        else
                            v42:RemoveCompletion(v43, "Progress no longer completed");
                            return;
                        end;
                    end;
                end;
                v42.Maid:GiveTask(l_v42_AchievementProgressValue_0:GetPropertyChangedSignal("Value"):Connect(v54));
                if not l_l_Value_0_0 or v44.CanBeLost then
                    local v55 = l_v42_AchievementProgressValue_0.Value >= v44.RequirementAmount;
                    if l_l_Value_0_0 ~= v55 then
                        if v55 then
                            v42:AchievementCompleted(v43);
                        else
                            v42:RemoveCompletion(v43, "Progress no longer completed");
                        end;
                    end;
                end;
                if l_v42_AchievementValue_0.Value and l_v42_AchievementValue_0.CompletionTime.Value == 0 then
                    l_v42_AchievementValue_0.CompletionTime.Value = v10.Get();
                end;
            end;
        end;
    end;
end;
v0.InitServer = function(v56) --[[ Line: 245 ]] --[[ Name: InitServer ]]
    -- upvalues: v15 (copy), v10 (copy), v28 (copy), v5 (copy), v6 (copy), v7 (copy), v14 (copy), v13 (copy)
    v56.AchievementMaids = v15.new();
    v56.LastLeaveValue = v56.PlayerData.LastLeave;
    table.insert(v56.PlayerWrapper.OnRemoved, function() --[[ Line: 249 ]]
        -- upvalues: v56 (copy), v10 (ref)
        v56.Removed = true;
        v56.AchievementMaids:Destroy();
        v56.LastLeaveValue.Value = v10.Get();
        v56.LastLeaveValue.LastLeavePlayTime.Value = v56.PlayTimeCounterValue.Value;
    end);
    v56.StartTime = v28(v56);
    v56:_loopPlayTime();
    v56:HandleContributorAchievements();
    v56.Maid:GiveTask(v56.TitlesData.ChildAdded:Connect(function(v57) --[[ Line: 260 ]]
        -- upvalues: v56 (copy), v5 (ref)
        if v56.GrantingTitles[v57.Name] then
            v56.GrantingTitles[v57.Name] = nil;
            return;
        else
            local v58 = v5.AchievementsByTitle[v57.Name];
            if not v58 then
                return;
            else
                v56:AchievementCompleted(v58);
                return;
            end;
        end;
    end));
    local v59 = v6.GetGamepassFromName(v56.Player, "VIP");
    v56.Maid:GiveTask(v59:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 276 ]]
        -- upvalues: v56 (copy)
        v56:_manageVIPAchievement();
    end));
    v56:_manageVIPAchievement();
    for _, v61 in v5.AchievementsByRequirement.VisitWorld do
        local v62 = string.split(v61, "_")[1];
        local l_Entered_0 = v56.PlayerWrapper.PlayerData.Worlds[v62].Entered;
        v56.Maid:GiveTask(l_Entered_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 286 ]] --[[ Name: update ]]
            -- upvalues: l_Entered_0 (copy), v56 (copy), v61 (copy)
            if l_Entered_0.Value then
                v56:AchievementCompleted(v61);
                return;
            else
                v56:RemoveCompletion(v61, "Hasn't Visited World");
                return;
            end;
        end));
        if l_Entered_0.Value then
            v56:AchievementCompleted(v61);
        else
            v56:RemoveCompletion(v61, "Hasn't Visited World");
        end;
    end;
    v56.SeasonCompletionAchievementGrantedIndex = v56.PlayerWrapper.PlayerData.Missions.Challenge.SeasonCompletionAchievementGrantedIndex;
    v56.SeasonPointsValue = v56.PlayerWrapper.PlayerData.Missions.Challenge.Points;
    for _, v65 in {
        v56.SeasonCompletionAchievementGrantedIndex, 
        v56.SeasonPointsValue
    } do
        v56.Maid:GiveTask(v65:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 302 ]]
            -- upvalues: v56 (copy)
            v56:_manageSeasonAchievements();
        end));
    end;
    v56.Maid:GiveTask(v7.OnSeasonChanged:Connect(function() --[[ Line: 306 ]]
        -- upvalues: v56 (copy)
        v56:_manageSeasonAchievements();
    end));
    v56:_manageSeasonAchievements();
    if not v56:GetAchievementValue("MeetDeveloper").Value then
        v56:_checkMetDeveloper();
    end;
    for _, v67 in v5.AchievementsByRequirement.OwnItems do
        local v68 = v15.new();
        v56.AchievementMaids:GiveTask(v68);
        local v69 = v5.GetAchievementFromKey(v67);
        local l_v56_AchievementValue_0 = v56:GetAchievementValue(v67);
        local v71 = {};
        local v72 = {};
        local v73 = {};
        do
            local l_v71_0 = v71;
            local function v80() --[[ Line: 328 ]] --[[ Name: updateProgress ]]
                -- upvalues: v56 (copy), l_v71_0 (ref), v73 (copy), l_v56_AchievementValue_0 (copy)
                if v56.Removed then
                    return;
                else
                    local v75 = 0;
                    for v76, v77 in l_v71_0 do
                        if v56:_getAmountOfResourceOwned(v76) >= v77 then
                            v75 = v75 + 1;
                        end;
                    end;
                    for _, v79 in v73 do
                        if v56:_ownsCosmetic(v79) then
                            v75 = v75 + 1;
                        end;
                    end;
                    l_v56_AchievementValue_0.Progress.Value = v75;
                    return;
                end;
            end;
            local function v85() --[[ Line: 349 ]] --[[ Name: updateState ]]
                -- upvalues: v68 (copy), l_v71_0 (ref), v72 (copy), l_v56_AchievementValue_0 (copy), v69 (copy), v14 (ref), v56 (copy), v80 (copy), v73 (copy), v67 (copy)
                v68:DoCleaning();
                l_v71_0 = {};
                table.clear(v72);
                if l_v56_AchievementValue_0.Value then
                    return;
                else
                    local v81 = false;
                    for _, v83 in v69.RequiredItems do
                        if v14.GetItemFromName(v83.Item).Category == "Cosmetics" then
                            if not v81 then
                                v56:AttachItemListeners(v68, v80, {
                                    Cosmetics = true
                                });
                                v81 = true;
                            end;
                            table.insert(v73, v83.Item);
                        else
                            local v84 = v56.PlayerWrapper:_getItemIntValue(v83.Item);
                            if not v84 then
                                warn("UNABLE TO GET REQUIRED ACHIEVEMENT ITEM", v67, v83.Item);
                            else
                                l_v71_0[v83.Item] = v83.Amount or 1;
                                table.insert(v72, v83.Item);
                                v68:GiveTask(v84:GetPropertyChangedSignal("Value"):Connect(v80));
                            end;
                        end;
                    end;
                    v56:AttachItemListeners(v68, v80, {
                        Items = v72
                    });
                    v80();
                    return;
                end;
            end;
            v56.Maid:GiveTask(l_v56_AchievementValue_0:GetPropertyChangedSignal("Value"):Connect(v85));
            v85();
        end;
    end;
    for _, v87 in v5.AchievementsByRequirement.OwnTotalOfItems do
        local v88 = v15.new();
        v56.AchievementMaids:GiveTask(v88);
        local v89 = v5.GetAchievementFromKey(v87);
        local l_v56_AchievementValue_1 = v56:GetAchievementValue(v87);
        local v91 = {};
        local v92 = {};
        do
            local l_v91_0 = v91;
            local function v99() --[[ Line: 395 ]] --[[ Name: updateProgress ]]
                -- upvalues: v56 (copy), l_v91_0 (ref), v92 (copy), l_v56_AchievementValue_1 (copy)
                if v56.Removed then
                    return;
                else
                    local v94 = 0;
                    for _, v96 in l_v91_0 do
                        v94 = v94 + v56:_getAmountOfResourceOwned(v96);
                    end;
                    for _, v98 in v92 do
                        if v56:_ownsCosmetic(v98) then
                            v94 = v94 + 1;
                        end;
                    end;
                    l_v56_AchievementValue_1.Progress.Value = v94;
                    return;
                end;
            end;
            local function v104() --[[ Line: 413 ]] --[[ Name: updateState ]]
                -- upvalues: v88 (copy), l_v91_0 (ref), l_v56_AchievementValue_1 (copy), v89 (copy), v14 (ref), v56 (copy), v99 (copy), v92 (copy), v87 (copy)
                v88:DoCleaning();
                l_v91_0 = {};
                if l_v56_AchievementValue_1.Value then
                    return;
                else
                    local v100 = false;
                    for _, v102 in v89.RequiredItems do
                        if v14.GetItemFromName(v102).Category == "Cosmetics" then
                            if not v100 then
                                v56:AttachItemListeners(v88, v99, {
                                    Cosmetics = true
                                });
                                v100 = true;
                            end;
                            table.insert(v92, v102);
                        else
                            local v103 = v56.PlayerWrapper:_getItemIntValue(v102);
                            if not v103 then
                                warn("UNABLE TO GET REQUIRED ACHIEVEMENT ITEM", v87, v102);
                            else
                                table.insert(l_v91_0, v102);
                                v88:GiveTask(v103:GetPropertyChangedSignal("Value"):Connect(v99));
                            end;
                        end;
                    end;
                    v56:AttachItemListeners(v88, v99, {
                        Items = l_v91_0
                    });
                    v99();
                    return;
                end;
            end;
            v56.Maid:GiveTask(l_v56_AchievementValue_1:GetPropertyChangedSignal("Value"):Connect(v104));
            v104();
        end;
    end;
    for _, v106 in v5.AchievementsByRequirement.OwnDragonOfRarity do
        local v107 = v15.new();
        v56.AchievementMaids:GiveTask(v107);
        local v108 = v5.GetAchievementFromKey(v106);
        local l_v56_AchievementValue_2 = v56:GetAchievementValue(v106);
        local function v114() --[[ Line: 454 ]] --[[ Name: updateProgress ]]
            -- upvalues: v56 (copy), v13 (ref), v108 (copy), l_v56_AchievementValue_2 (copy)
            if v56.Removed then
                return;
            else
                local v110 = 0;
                for _, v112 in v56.PlayerWrapper.DragonData:GetChildren() do
                    local v113 = v13.GetSpeciesFromName(v112.Value);
                    if v113 and v113.Rarity.Name == v108.Rarity then
                        v110 = v110 + 1;
                    end;
                end;
                l_v56_AchievementValue_2.Progress.Value = v110;
                return;
            end;
        end;
        v56.Maid:GiveTask(l_v56_AchievementValue_2:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 472 ]] --[[ Name: updateState ]]
            -- upvalues: v107 (copy), l_v56_AchievementValue_2 (copy), v56 (copy), v114 (copy)
            v107:DoCleaning();
            if l_v56_AchievementValue_2.Value then
                return;
            else
                v56:AttachItemListeners(v107, v114, {
                    Cosmetics = true
                });
                v114();
                return;
            end;
        end));
        v107:DoCleaning();
        if not l_v56_AchievementValue_2.Value then
            v56:AttachItemListeners(v107, v114, {
                Cosmetics = true
            });
            v114();
        end;
    end;
    for _, v116 in v5.AchievementsByRequirement.CustomRequirementsMet do
        local v117 = v15.new();
        v56.AchievementMaids:GiveTask(v117);
        local v118 = v5.GetAchievementFromKey(v116);
        local l_v56_AchievementValue_3 = v56:GetAchievementValue(v116);
        local function v121() --[[ Line: 494 ]] --[[ Name: updateProgress ]]
            -- upvalues: v118 (copy), v56 (copy), l_v56_AchievementValue_3 (copy)
            local v120 = v118.GetProgress(v56.PlayerWrapper);
            l_v56_AchievementValue_3.Progress.Value = v120;
        end;
        local function v125() --[[ Line: 499 ]] --[[ Name: updateState ]]
            -- upvalues: v117 (copy), l_v56_AchievementValue_3 (copy), v118 (copy), v56 (copy), v121 (copy)
            v117:DoCleaning();
            if l_v56_AchievementValue_3.Value then
                return;
            else
                for _, v123 in v118.GetProgressChangedSignals(v56.PlayerWrapper) do
                    v117:GiveTask(v123:Connect(v121));
                end;
                local v124 = v118.GetProgress(v56.PlayerWrapper);
                l_v56_AchievementValue_3.Progress.Value = v124;
                return;
            end;
        end;
        v56.Maid:GiveTask(l_v56_AchievementValue_3:GetPropertyChangedSignal("Value"):Connect(v125));
        v125();
    end;
end;
v0.AttachItemListeners = function(v126, v127, v128, v129) --[[ Line: 514 ]] --[[ Name: AttachItemListeners ]]
    -- upvalues: v15 (copy)
    if v129.Cosmetics then
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Cosmetics.ChildAdded:Connect(v128));
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Cosmetics.ChildRemoved:Connect(v128));
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank.Cosmetics.ChildAdded:Connect(v128));
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank.Cosmetics.ChildRemoved:Connect(v128));
    end;
    if v129.Items then
        for _, v131 in {
            "Eggs", 
            "Resources"
        } do
            local v132 = {};
            v127:GiveTask(function() --[[ Line: 525 ]]
                -- upvalues: v132 (copy)
                for _, v134 in v132 do
                    v134:Destroy();
                end;
                table.clear(v132);
            end);
            local function v136(v135) --[[ Line: 532 ]] --[[ Name: bankedItemAdded ]]
                -- upvalues: v129 (copy), v132 (copy), v15 (ref), v128 (copy)
                if not table.find(v129.Items, v135.Name) then
                    return;
                else
                    v132[v135.Name] = v15.new();
                    v132[v135.Name]:GiveTask(v135:GetPropertyChangedSignal("Value"):Connect(v128));
                    v128();
                    return;
                end;
            end;
            for _, v138 in v126.PlayerWrapper.PlayerData.Bank[v131]:GetChildren() do
                v136(v138);
            end;
            v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank[v131].ChildAdded:Connect(v136));
            v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank[v131].ChildRemoved:Connect(function(v139) --[[ Line: 546 ]]
                -- upvalues: v132 (copy)
                if not v132[v139.Name] then
                    return;
                else
                    v132[v139.Name]:Destroy();
                    v132[v139.Name] = nil;
                    return;
                end;
            end));
        end;
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank.Cosmetics.ChildAdded:Connect(v128));
        v127:GiveTask(v126.PlayerWrapper.PlayerData.Bank.Cosmetics.ChildRemoved:Connect(v128));
    end;
end;
v0._getAmountOfResourceOwned = function(v140, v141) --[[ Line: 561 ]] --[[ Name: _getAmountOfResourceOwned ]]
    if v140.Removed then
        return 0;
    else
        local v142 = v140.PlayerWrapper:_getItemIntValue(v141);
        local v143 = v140.BankResourcesFolder:FindFirstChild(v141) or v140.BankEggsFolder:FindFirstChild(v141);
        local v144 = v142.Value or 0;
        if v143 then
            v144 = v144 + v143.Value;
        end;
        return v144;
    end;
end;
v0._ownsCosmetic = function(v145, v146) --[[ Line: 575 ]] --[[ Name: _ownsCosmetic ]]
    if v145.Removed then
        return;
    else
        return v145.CosmeticsFolder:FindFirstChild(v146) or v145.BankCosmeticsFolder:FindFirstChild(v146);
    end;
end;
v0._manageVIPAchievement = function(v147) --[[ Line: 583 ]] --[[ Name: _manageVIPAchievement ]]
    -- upvalues: v11 (copy), v6 (copy)
    local _ = v11.DoesPlayerOwnTitle(v147.TitlesData, "VIP");
    if v6.PlayerOwnsGamepass(v147.Player, "VIP") then
        v147:AchievementCompleted("VIP");
        return;
    else
        v147:RemoveCompletion("VIP", "Not VIP");
        return;
    end;
end;
v0._manageSeasonAchievements = function(v149) --[[ Line: 593 ]] --[[ Name: _manageSeasonAchievements ]]
    -- upvalues: v7 (copy), l_RequiredPoints_0 (copy)
    local v150 = v7.GetCurrentSeason();
    if not v150 then
        return;
    else
        local l_Id_0 = v150.Id;
        if v149.SeasonCompletionAchievementGrantedIndex.Value == l_Id_0 then
            return;
        elseif v149.SeasonPointsValue.Value < l_RequiredPoints_0[#l_RequiredPoints_0] then
            return;
        else
            v149.SeasonCompletionAchievementGrantedIndex.Value = l_Id_0;
            v149:_incrementStat({
                Stat = "FinishedSeasons", 
                Amount = 1
            });
            return;
        end;
    end;
end;
v0._checkMetDeveloper = function(v152) --[[ Line: 612 ]] --[[ Name: _checkMetDeveloper ]]
    -- upvalues: l_BadgeService_0 (copy), v12 (copy)
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 613 ]]
        -- upvalues: l_BadgeService_0 (ref), v152 (copy), v12 (ref)
        return l_BadgeService_0:UserHasBadgeAsync(v152.Player.UserId, v12.DeveloperBadgeId);
    end);
    if l_status_0 and l_result_0 then
        v152:AchievementCompleted("MeetDeveloper");
    end;
end;
v0._loopPlayTime = function(v155) --[[ Line: 623 ]] --[[ Name: _loopPlayTime ]]
    -- upvalues: v17 (copy), v10 (copy)
    local l_FirstChild_0 = v155.PlayerWrapper.PlayerData.Stats:FindFirstChild("SpendTime_" .. v17.GetWorldName(), true);
    v155.Maid:GiveTask(v10.AttachToTime(function() --[[ Line: 626 ]]
        -- upvalues: v155 (copy), v10 (ref), l_FirstChild_0 (copy)
        if v155.Removed then
            return;
        else
            v155.PlayTimeCounterValue.Value = v10.Get() - v155.StartTime;
            if l_FirstChild_0 then
                local l_l_FirstChild_0_0 = l_FirstChild_0;
                l_l_FirstChild_0_0.Value = l_l_FirstChild_0_0.Value + 1;
            end;
            return;
        end;
    end));
end;
v0.AchievementCompleted = function(v158, v159) --[[ Line: 637 ]] --[[ Name: AchievementCompleted ]]
    -- upvalues: v10 (copy)
    local l_v158_AchievementValue_0 = v158:GetAchievementValue(v159);
    if l_v158_AchievementValue_0.Value then
        return;
    else
        l_v158_AchievementValue_0.Value = true;
        l_v158_AchievementValue_0.CompletionTime.Value = v10.Get();
        local v161 = ("AchievementCompleted:" .. v159):gsub("[^%w_]", "");
        v158.PlayerWrapper.Analytics:AddDesignEvent({
            EventId = v161
        });
        return;
    end;
end;
v0.RemoveCompletion = function(v162, v163, _) --[[ Line: 654 ]] --[[ Name: RemoveCompletion ]]
    local l_v162_AchievementValue_0 = v162:GetAchievementValue(v163);
    if not l_v162_AchievementValue_0.Value then
        return;
    else
        l_v162_AchievementValue_0.Value = false;
        l_v162_AchievementValue_0.Viewed.Value = false;
        local l_Progress_0 = l_v162_AchievementValue_0:FindFirstChild("Progress");
        if l_Progress_0 then
            l_Progress_0.Value = 0;
        end;
        return;
    end;
end;
v0.AcquireFromTitles = function(v167) --[[ Line: 668 ]] --[[ Name: AcquireFromTitles ]]
    -- upvalues: v5 (copy)
    for _, v169 in v167.TitlesData:GetChildren() do
        if v169 ~= v167.TitleValue then
            local v170 = v5.AchievementsByTitle[v169.Name];
            if v170 then
                local v171 = v5.GetAchievementFromKey(v170);
                local l_v167_AchievementValue_0 = v167:GetAchievementValue(v170);
                v167:AchievementCompleted(v170);
                if v171.Requirement == "OwnTitle" then
                    l_v167_AchievementValue_0.Progress.Value = 1;
                end;
            end;
        end;
    end;
end;
v0.GetAchievementProgressValue = function(v173, v174) --[[ Line: 688 ]] --[[ Name: GetAchievementProgressValue ]]
    -- upvalues: v5 (copy)
    local v175 = v5.GetAchievementFromKey(v174);
    if v175.GetProgressValue then
        return v175.GetProgressValue(v173);
    elseif v175.Stat then
        if v175.Requirement == "CoinsAcquired" then
            return v173.PlayerWrapper.CoinsValue;
        elseif v175.Requirement == "GuildGemsAcquired" then
            return v173.PlayerWrapper.CurrencyValues.GuildCoins;
        else
            return v173.PlayerWrapper.PlayerData.Stats:FindFirstChild(v175.Requirement, true);
        end;
    else
        return v173:GetAchievementValue(v174).Progress;
    end;
end;
v0.IsCompleted = function(v176, v177) --[[ Line: 707 ]] --[[ Name: IsCompleted ]]
    local l_v176_AchievementValue_0 = v176:GetAchievementValue(v177);
    return l_v176_AchievementValue_0 and l_v176_AchievementValue_0.Value;
end;
v0.GetAchievementValue = function(v179, v180) --[[ Line: 712 ]] --[[ Name: GetAchievementValue ]]
    return v179.AchievementsData.Data:FindFirstChild(v180);
end;
v0._incrementStat = function(v181, v182) --[[ Line: 717 ]] --[[ Name: _incrementStat ]]
    local l_FirstChild_1 = v181.PlayerWrapper.PlayerData.Stats:FindFirstChild(v182.Stat, true);
    if not l_FirstChild_1 then
        return;
    else
        l_FirstChild_1.Value = l_FirstChild_1.Value + v182.Amount;
        return;
    end;
end;
v0._incrementTask = function(v184, v185) --[[ Line: 726 ]] --[[ Name: _incrementTask ]]
    -- upvalues: v5 (copy)
    local v186 = v5.AchievementsByRequirement[v185.Task] or {};
    for _, v188 in v186 do
        local l_v184_AchievementProgressValue_0 = v184:GetAchievementProgressValue(v188);
        l_v184_AchievementProgressValue_0.Value = l_v184_AchievementProgressValue_0.Value + v185.Amount;
    end;
end;
if v3 then
    v12.MetDeveloperSignal:Connect(function(v190) --[[ Line: 734 ]]
        -- upvalues: v19 (copy), v5 (copy)
        v19.getWrapperWithYield(v190);
        v5.IncrementProgress(v190, {
            Task = "MeetDeveloper", 
            Amount = 1
        });
    end);
    v24.OnServerEvent:Connect(function(v191, ...) --[[ Line: 738 ]]
        -- upvalues: v25 (copy)
        local v192 = v25[v191];
        if not v192 then
            return;
        else
            v192:ViewedCategory(...);
            return;
        end;
    end);
end;
return v0;