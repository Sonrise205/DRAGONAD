local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DataUtils");
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("DisplayUtils");
local v8 = l_Sonar_0("Constants");
local l_PlayerWrappers_0 = v8.PlayerWrappers;
local v10 = l_Sonar_0(v6.Get("Titles"));
local l_TextColor_0 = v8.PresetColors.White.TextColor;
v0.IncrementProgress = function(v12, v13) --[[ Line: 22 ]] --[[ Name: IncrementProgress ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v14 = l_PlayerWrappers_0[v12];
    if not v14 then
        return;
    elseif not v14.TitlesWrapper then
        return;
    else
        v14.TitlesWrapper:_incrementProgress(v13);
        return;
    end;
end;
v0.GiveTitleToPlayer = function(_, v16, v17) --[[ Line: 35 ]] --[[ Name: GiveTitleToPlayer ]]
    -- upvalues: v0 (copy), v4 (copy)
    local l_Titles_0 = v16.Data.Titles;
    if not v0.DoesPlayerOwnTitle(l_Titles_0, v17) then
        local v19 = v4.CreateDataValueFromType("Titles");
        v19.Name = v17;
        v19.Value = true;
        v19.Parent = l_Titles_0;
        print("Titles - Giving", v16.Name, v17);
        return true;
    else
        return;
    end;
end;
v0.DoesPlayerOwnTitle = function(v20, v21) --[[ Line: 48 ]] --[[ Name: DoesPlayerOwnTitle ]]
    return v20:FindFirstChild(v21);
end;
v0.GetTitleFromName = function(v22) --[[ Line: 53 ]] --[[ Name: GetTitleFromName ]]
    -- upvalues: v10 (copy)
    for v23, v24 in pairs(v10) do
        if v24.Name == v22 then
            return v24, v23;
        end;
    end;
end;
v0.GetTitleFromIndex = function(v25) --[[ Line: 62 ]] --[[ Name: GetTitleFromIndex ]]
    -- upvalues: v10 (copy)
    return v10[v25];
end;
v0.CheckTitleDragon = function(_, v27, v28) --[[ Line: 67 ]] --[[ Name: CheckTitleDragon ]]
    if not v28 then
        return true;
    else
        return v27.Titles:FindFirstChild(v28);
    end;
end;
v0.GetTitlesOfStatType = function(v29) --[[ Line: 75 ]] --[[ Name: GetTitlesOfStatType ]]
    -- upvalues: v10 (copy)
    local v30 = {};
    for _, v32 in pairs(v10) do
        if v32.Stat and v32.Stat.Name == v29 then
            v30[#v30 + 1] = v32;
        end;
    end;
    return v30;
end;
v0.AddTitleDataToLabel = function(v33, v34, v35, v36) --[[ Line: 90 ]] --[[ Name: AddTitleDataToLabel ]]
    -- upvalues: l_CollectionService_0 (copy), v8 (copy), v7 (copy)
    if v33:IsA("TextLabel") then
        v33.TextColor3 = v34.TextColor;
    end;
    if v34.RainbowEffect then
        l_CollectionService_0:AddTag(v33, v8.RainbowLabelTag);
    elseif v34.Gradient then
        if not v35 then
            local l_UIGradient_0 = v33:FindFirstChildWhichIsA("UIGradient");
            if l_UIGradient_0 then
                l_UIGradient_0:Destroy();
            end;
        end;
        local v38 = v34.Gradient:Clone();
        v38.Parent = v33;
        if v36 then
            v36:GiveTask(v38);
        end;
    end;
    local v39 = v33:FindFirstChildWhichIsA("UIStroke") or Instance.new("UIStroke");
    v39.Color = Color3.new(1, 1, 1);
    v39.Parent = v33;
    local l_UIGradient_1 = Instance.new("UIGradient");
    l_UIGradient_1.Color = ColorSequence.new(v34.TextStrokeColor or v33.TextStrokeColor3);
    l_UIGradient_1.Parent = v39;
    v33.TextColor3 = v34.TextColor;
    v33.TextStrokeColor3 = v34.TextStrokeColor;
    v33.Text = v7.GetDisplayName(v34.Name, v34);
    local v41 = string.match(v33.Text, "<[^>]+>") ~= nil;
    v33.RichText = v33.RichText or v41;
    if v34.UpperCase then
        v33.Text = v33.Text:upper();
    end;
    if v36 then
        v36:GiveTask(v39);
        v36:GiveTask(l_UIGradient_1);
    end;
end;
v0.GetChatMessageColor = function(v42) --[[ Line: 138 ]] --[[ Name: GetChatMessageColor ]]
    -- upvalues: l_TextColor_0 (copy), v0 (copy)
    local v43 = v42:FindFirstChild("Data") and v42.Data:FindFirstChild("Titles");
    if not v43 then
        return l_TextColor_0;
    elseif v0.DoesPlayerOwnTitle(v43, "VIP") then
        return Color3.fromRGB(255, 232, 139);
    else
        local l_Value_0 = v43.Title.Value;
        if l_Value_0 == "Moderator" or l_Value_0 == "Admin" then
            return Color3.fromRGB(170, 85, 255);
        else
            return l_TextColor_0;
        end;
    end;
end;
v0.TitleByStat = {};
v0.TitleByLevel = {};
v0.TitleByPlayTime = {};
v0.TitlesByBadge = {};
v0.TitlesByName = {};
v0.RainbowEffects = {};
local function v57(v45) --[[ Line: 166 ]] --[[ Name: AddRainbowEffect ]]
    -- upvalues: v0 (copy)
    local l_Keypoints_0 = v45.Gradient.Color.Keypoints;
    local v47 = #l_Keypoints_0 - 1;
    local v48 = 1 / v47;
    local function v56() --[[ Line: 172 ]] --[[ Name: update ]]
        -- upvalues: v48 (copy), v47 (copy), l_Keypoints_0 (copy), v0 (ref), v45 (copy)
        local v49 = tick() % 5 / 5 % 1;
        local v50 = math.floor(v49 / v48) + 1;
        local v51 = v50 % v47 + 1;
        local v52 = v49 % v48 / v48;
        local l_Value_1 = l_Keypoints_0[v50].Value;
        local l_Value_2 = l_Keypoints_0[v51].Value;
        local v55 = Color3.new(l_Value_1.R + (l_Value_2.R - l_Value_1.R) * v52, l_Value_1.G + (l_Value_2.G - l_Value_1.G) * v52, l_Value_1.B + (l_Value_2.B - l_Value_1.B) * v52);
        v0.RainbowEffects[v45.Name].Color = v55;
    end;
    v0.RainbowEffects[v45.Name] = {
        Update = v56, 
        Color = Color3.new(1, 1, 1)
    };
    v56();
end;
for _, v59 in pairs(v10) do
    if v59.RainbowEffect and v59.Gradient then
        v57(v59);
    end;
    if v59.Stat then
        local v60 = v0.TitleByStat[v59.Stat.Name];
        if not v60 then
            v0.TitleByStat[v59.Stat.Name] = {};
            v60 = v0.TitleByStat[v59.Stat.Name];
        end;
        table.insert(v60, {
            Title = v59.Name, 
            Requirement = v59.Stat.Requirement, 
            OnRecieve = v59.Stat.OnRecieve
        });
    end;
    if v59.Level then
        v0.TitleByLevel[v59.Name] = v59.Level;
    end;
    if v59.PlayTime then
        v0.TitleByPlayTime[v59.Name] = v59.PlayTime;
    end;
    if v59.Badge then
        v0.TitlesByBadge[v59.Name] = v59;
    end;
    v0.TitlesByName[v59.Name] = v59;
end;
v5.AddItemOwnershipType("Title", {
    Get = function(v61, v62) --[[ Line: 236 ]] --[[ Name: Get ]]
        -- upvalues: v0 (copy)
        return v0.DoesPlayerOwnTitle(v61.PlayerData.Titles, v62);
    end, 
    ItemFolder = "Titles"
});
return v0;