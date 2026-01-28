local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Binder");
local v4 = l_Sonar_0("BossService");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GameUtils");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("ViewportUtils");
local l_PresetAmountsByCategory_0 = l_Sonar_0("Constants").PresetAmountsByCategory;
local v12 = v4.GetWorldBossData();
local v13 = {
    "Common", 
    "Uncommon", 
    "Rare", 
    "Epic", 
    "Legendary"
};
local function _(v14) --[[ Line: 34 ]] --[[ Name: getAmountForItem ]]
    -- upvalues: l_PresetAmountsByCategory_0 (copy)
    return l_PresetAmountsByCategory_0[v14.Category] or v14.Rarity.Bosses.Amount or 1;
end;
local function _(v16) --[[ Line: 40 ]] --[[ Name: getAmountTextForItem ]]
    -- upvalues: v6 (copy)
    if type(v16) == "number" then
        return "x" .. v6.splice(v16);
    else
        return "x" .. v6.splice(v16.Min) .. " > " .. "x" .. v6.splice(v16.Max);
    end;
end;
v0.new = function(v18) --[[ Line: 48 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), l_ReplicatedStorage_0 (copy), v8 (copy), v12 (copy), v7 (copy), v5 (copy), l_PresetAmountsByCategory_0 (copy), v6 (copy), v10 (copy)
    local v19 = setmetatable({}, v0);
    v19.Maid = v9.new();
    v19.RewardsGui = l_ReplicatedStorage_0.Assets.BillboardGuis.Boss.BossRewardsGui:Clone();
    v19.RewardsGui.Adornee = v18;
    v8.ParentToWorkspaceGui(v19.RewardsGui);
    v19.Maid:GiveTask(v19.RewardsGui);
    v19.ContainerFrame = v19.RewardsGui:WaitForChild("ContainerFrame");
    v19.CategoryFrame = v19.ContainerFrame:WaitForChild("CategoryFrame");
    for v20, v21 in pairs(v12.Drops) do
        local v22 = v19.CategoryFrame.Default:Clone();
        v19.CategoryFrame.Default.Visible = false;
        v22.Name = v20;
        local v23 = v7.GetRarityFromName(v20);
        v22.RarityLabel.Text = v23.Name;
        v22.RarityLabel.TextColor3 = v23.TextColor;
        v22.RarityLabel.TextStrokeColor3 = v23.TextStrokeColor;
        for v24, v25 in pairs(v21.Items) do
            local v26 = v7.GetObjectNameFromData(v25);
            local v27 = v7.GetObjectFromName(v26);
            local l_v22_FirstChild_0 = v22:FindFirstChild(tostring(v24), true);
            l_v22_FirstChild_0.ItemLabel.Text = v5.GetDisplayName(v26, v27, v27.Category == "Accessories");
            l_v22_FirstChild_0.ChanceLabel.Text = ("%.3g"):format(v21.P / #v21.Items) .. "%";
            local v29 = type(v25) == "table" and v25.Amount or l_PresetAmountsByCategory_0[v27.Category] or v27.Rarity.Bosses.Amount or 1;
            l_v22_FirstChild_0.AmountLabel.Text = if type(v29) == "number" then "x" .. v6.splice(v29) else "x" .. v6.splice(v29.Min) .. " > " .. "x" .. v6.splice(v29.Max);
            l_v22_FirstChild_0.Visible = true;
            local v30 = nil;
            v30 = if v27.ItemType == "Dragons" then v10.CreateDragonViewport(l_v22_FirstChild_0.ItemFrame, {
                Species = v26, 
                Age = "Elder"
            }) else v10.CreateItemImage(l_v22_FirstChild_0.ItemFrame, v26, true);
            v19.Maid:GiveTask(v30);
        end;
        for _, v32 in pairs(v22:GetDescendants()) do
            if v32:FindFirstChild("ShadowLabel") then
                v19.Maid:GiveTask(v8.CreateDropShadowLabel(v32));
            end;
        end;
        v22.Visible = v20 == "Common";
        v22.Parent = v19.CategoryFrame;
        v19.Maid:GiveTask(v22);
    end;
    task.spawn(v0._run, v19);
    return v19;
end;
v0.Destroy = function(v33) --[[ Line: 114 ]] --[[ Name: Destroy ]]
    v33.Maid:Destroy();
    setmetatable(v33, nil);
end;
v0._run = function(v34) --[[ Line: 120 ]] --[[ Name: _run ]]
    -- upvalues: v13 (copy)
    v34.n = 1;
    while v34.Destroy do
        v34:_setVisiblity();
        wait(5);
        v34.n = v34.n + 1;
        if v34.n > #v13 then
            v34.n = 1;
        end;
    end;
end;
v0._setVisiblity = function(v35) --[[ Line: 134 ]] --[[ Name: _setVisiblity ]]
    -- upvalues: v13 (copy)
    for _, v37 in pairs(v35.CategoryFrame:GetChildren()) do
        if v37 ~= v35.CategoryFrame.Visible then
            v37.Visible = v37.Name == v13[v35.n];
        end;
    end;
end;
v3.new("BossRewardSign", v0):Init();
return v0;