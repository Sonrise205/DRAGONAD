local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("GuiManager");
local v6 = l_Sonar_0("ItemStreamClass");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("TitlesService");
local v10 = l_Sonar_0("TutorialService");
local v11 = l_Sonar_0("Constants");
local v12 = l_Sonar_0(v8.Get("Currency"));
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v14 = v7.GetClient();
local l_HUDGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui");
local v16 = {};
local v17 = false;
local v18 = {};
local v19 = {};
local function _() --[[ Line: 36 ]] --[[ Name: isItemStreamDisabled ]]
    -- upvalues: v11 (copy)
    return v11.DisableAutoItemStream or v11.IncubatorHatchingEgg;
end;
local function v21() --[[ Line: 42 ]] --[[ Name: runQueue ]]
    -- upvalues: v17 (ref), v5 (copy), v16 (copy)
    if v17 then
        return;
    else
        v17 = true;
        v5.YieldForCanShowNotification();
        repeat
            if v16[3] then
                v16[3]:_tweenIn(true, #v16 <= 3);
            end;
            v16[1]:_delayTweenOut(#v16 > 10 and "Massive" or #v16 > 3 and "Max");
            v16[1]:_waitForTweenOut();
            table.remove(v16, 1);
        until #v16 == 0;
        v17 = false;
        return;
    end;
end;
local function v25(v22) --[[ Line: 66 ]] --[[ Name: addToQueue ]]
    -- upvalues: v16 (copy), v21 (copy)
    v16[#v16 + 1] = v22;
    local v23 = table.find(v16, v22);
    if v23 <= 3 then
        local v24 = true;
        if v23 ~= 1 then
            v24 = v16[v23 - 1] and v16[v23 - 1].TweenedIn;
        end;
        v22:_tweenIn(v24, true);
    end;
    if v23 == 4 and v16[1].TweenedIn then
        v16[1].TweenOutValue.Value = true;
    end;
    task.spawn(v21);
end;
local function v33(v26, v27, v28) --[[ Line: 89 ]] --[[ Name: trackValueObject ]]
    -- upvalues: v19 (copy), v11 (copy), v18 (copy), v6 (copy), v25 (copy)
    if v19[v26] then
        return;
    elseif v27.NoItemStream then
        return;
    else
        v19[v26] = true;
        local l_Value_0 = v26.Value;
        return v26:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 102 ]]
            -- upvalues: v26 (copy), l_Value_0 (ref), v11 (ref), v27 (copy), v18 (ref), v6 (ref), v28 (copy), v25 (ref)
            local v30 = v26.Value - l_Value_0;
            l_Value_0 = v26.Value;
            if v30 <= 0 then
                return;
            elseif v11.DisableAutoItemStream or v11.IncubatorHatchingEgg then
                return;
            else
                local v31 = v27.ItemType .. "_" .. v27.Name;
                if not (v18[v31] and v18[v31]:_adjust(v30)) then
                    local v32 = v6.new(v27, v30, v28, nil, function() --[[ Line: 118 ]]
                        -- upvalues: v18 (ref), v31 (copy)
                        v18[v31] = nil;
                    end);
                    v18[v31] = v32;
                    v25(v32);
                end;
                return;
            end;
        end);
    end;
end;
local function v47(v34) --[[ Line: 129 ]] --[[ Name: trackValueFolders ]]
    -- upvalues: v4 (copy), v19 (copy), v11 (copy), v18 (copy), v6 (copy), v25 (copy)
    for _, v36 in v34 do
        for _, v38 in v36:GetChildren() do
            local v39 = v4.GetObjectFromName(v38.Name);
            if v39 and v4.VerifyItem(v39) then
                local l_Name_0 = v36.Name;
                if not v19[v38] and not v39.NoItemStream then
                    v19[v38] = true;
                    local l_Value_1 = v38.Value;
                    do
                        local l_l_Value_1_0 = l_Value_1;
                        local _ = v38:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 102 ]]
                            -- upvalues: v38 (copy), l_l_Value_1_0 (ref), v11 (ref), v39 (copy), v18 (ref), v6 (ref), l_Name_0 (copy), v25 (ref)
                            local v43 = v38.Value - l_l_Value_1_0;
                            l_l_Value_1_0 = v38.Value;
                            if v43 <= 0 then
                                return;
                            elseif v11.DisableAutoItemStream or v11.IncubatorHatchingEgg then
                                return;
                            else
                                local v44 = v39.ItemType .. "_" .. v39.Name;
                                if not (v18[v44] and v18[v44]:_adjust(v43)) then
                                    local v45 = v6.new(v39, v43, l_Name_0, nil, function() --[[ Line: 118 ]]
                                        -- upvalues: v18 (ref), v44 (copy)
                                        v18[v44] = nil;
                                    end);
                                    v18[v44] = v45;
                                    v25(v45);
                                end;
                                return;
                            end;
                        end);
                    end;
                end;
            end;
        end;
    end;
end;
local function v60(v48) --[[ Line: 147 ]] --[[ Name: trackCurrencyValue ]]
    -- upvalues: v4 (copy), v19 (copy), v11 (copy), v18 (copy), v6 (copy), v25 (copy)
    for v49, v50 in pairs(v48) do
        v49 = type(v50) == "table" and v50.Name or v49;
        v50 = type(v50) == "table" and v50.Value or v50;
        local v51 = v4.GetObjectFromName(v49);
        if v51 and v4.VerifyItem(v51) then
            local l_v50_0 = v50;
            local l_v49_0 = v49;
            if not v19[l_v50_0] and not v51.NoItemStream then
                v19[l_v50_0] = true;
                local l_Value_2 = l_v50_0.Value;
                do
                    local l_l_Value_2_0 = l_Value_2;
                    local _ = l_v50_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 102 ]]
                        -- upvalues: l_v50_0 (copy), l_l_Value_2_0 (ref), v11 (ref), v51 (copy), v18 (ref), v6 (ref), l_v49_0 (copy), v25 (ref)
                        local v56 = l_v50_0.Value - l_l_Value_2_0;
                        l_l_Value_2_0 = l_v50_0.Value;
                        if v56 <= 0 then
                            return;
                        elseif v11.DisableAutoItemStream or v11.IncubatorHatchingEgg then
                            return;
                        else
                            local v57 = v51.ItemType .. "_" .. v51.Name;
                            if not (v18[v57] and v18[v57]:_adjust(v56)) then
                                local v58 = v6.new(v51, v56, l_v49_0, nil, function() --[[ Line: 118 ]]
                                    -- upvalues: v18 (ref), v57 (copy)
                                    v18[v57] = nil;
                                end);
                                v18[v57] = v58;
                                v25(v58);
                            end;
                            return;
                        end;
                    end);
                end;
            end;
        end;
    end;
end;
local function v67(v61) --[[ Line: 166 ]] --[[ Name: trackInstanceFolders ]]
    -- upvalues: v11 (copy), v4 (copy), v9 (copy), v25 (copy), v6 (copy)
    for v62, v63 in v61 do
        v63.ChildAdded:Connect(function(v64) --[[ Line: 168 ]]
            -- upvalues: v11 (ref), v4 (ref), v9 (ref), v25 (ref), v6 (ref), v62 (copy)
            if v11.DisableAutoItemStream or v11.IncubatorHatchingEgg then
                return;
            else
                local v65 = v64:IsA("BoolValue") and v64.Name or v64.Value;
                local v66 = v4.GetObjectFromName(v65) or v9.GetTitleFromName(v65);
                if not v66 then
                    return;
                elseif not v4.VerifyItem(v66) then
                    return;
                else
                    v25(v6.new(v66, 1, v62, v64));
                    return;
                end;
            end;
        end);
    end;
end;
local function v79(v68) --[[ Line: 189 ]] --[[ Name: trackTools ]]
    -- upvalues: v11 (copy), v4 (copy), v25 (copy), v6 (copy), v33 (copy)
    local function v76(v69, v70) --[[ Line: 190 ]] --[[ Name: track ]]
        -- upvalues: v11 (ref), v4 (ref), v25 (ref), v6 (ref), v33 (ref)
        if v11.DisableAutoItemStream or v11.IncubatorHatchingEgg then
            return;
        else
            local l_Name_1 = v69.Name;
            local v72 = v4.GetItemFromCategory(l_Name_1, "Tools");
            if not v72 then
                return;
            elseif not v4.VerifyItem(v72) then
                return;
            else
                if not v70 then
                    v25(v6.new(v72, v69.Value, "Tools", v69));
                end;
                local v73 = {
                    v33(v69, v72, "Tools")
                };
                table.insert(v73, v69:GetPropertyChangedSignal("Parent"):Connect(function() --[[ Line: 212 ]]
                    -- upvalues: v69 (copy), v73 (copy)
                    if v69.Parent then
                        return;
                    else
                        for _, v75 in v73 do
                            v75:Disconnect();
                        end;
                        return;
                    end;
                end));
                return;
            end;
        end;
    end;
    for _, v78 in v68:GetChildren() do
        v76(v78, true);
    end;
    v68.ChildAdded:Connect(v76);
end;
v0.Stream = function(v80, v81, v82, v83) --[[ Line: 232 ]] --[[ Name: Stream ]]
    -- upvalues: v18 (copy), v6 (copy), v25 (copy)
    local v84 = (v80.ItemType or "") .. "_" .. v80.Name;
    if not (v18[v84] and v18[v84]:_adjust(v81)) then
        local v85 = v6.new(v80, v81, v82, v83, function() --[[ Line: 238 ]]
            -- upvalues: v18 (ref), v84 (copy)
            v18[v84] = nil;
        end);
        v18[v84] = v85;
        v25(v85);
    end;
end;
task.spawn(function() --[[ Line: 247 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v5 (copy), v14 (copy), v60 (copy), v12 (copy), v47 (copy), v67 (copy), v79 (copy)
    if not l_LocalPlayer_0:GetAttribute("LoadedWrappers") then
        repeat
            task.wait();
        until l_LocalPlayer_0:GetAttribute("LoadedWrappers");
    end;
    v5.YieldForCanShowNotification(true);
    local v86 = {
        AlchemyElixir = v14.PlayerData.Alchemy.Elixir, 
        AlchemyBottles = v14.PlayerData.Alchemy.Bottles, 
        CommonToken = v14.PlayerData.Currency.CommonToken, 
        SeasonPoints = v14.PlayerData.Missions.Challenge.Points, 
        GuildPoints = v14.PlayerData.Guild.PointsEarned, 
        ShinrinToken = v14.PlayerData.Currency.ShinrinToken
    };
    for v87, v88 in v14.CurrencyValues do
        if v88 and not v86[v87] then
            v86[v87] = v88;
        end;
    end;
    v60(v86);
    local v89 = {};
    for v90, v91 in v12 do
        if v91.ItemType == "Tokens" then
            v89[v90] = v14:_getCurrencyValue(v90);
        end;
    end;
    v60(v89);
    v47({
        v14.PlayerData.Resources, 
        v14.PlayerData.Eggs
    });
    v67({
        Dragons = v14.PlayerData.Dragons, 
        Accessories = v14.PlayerData.Accessories, 
        Cosmetics = v14.PlayerData.Cosmetics, 
        Buildings = v14.PlayerData.Buildings, 
        PlotThemes = v14.PlayerData.PlotThemes, 
        Flairs = v14.PlayerData.Flairs, 
        BuildingRecipes = v14.PlayerData.BuildingRecipes, 
        Title = v14.PlayerData.Titles
    });
    v79(v14.ToolsData);
end);
v5.AddFrame(l_HUDGui_0.ItemStreamFrame, {
    Overlay = true, 
    TweenAnimation = false, 
    KeepPosition = true, 
    CheckVisibility = function() --[[ Line: 314 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v11 (copy), v10 (copy)
        return v11.HadIntro and v10.GetTutorialState("ItemStream");
    end
});
return v0;