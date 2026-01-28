local v0 = {};
v0.__index = v0;
local l_HttpService_0 = game:GetService("HttpService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("LoreStoneQuestHandler");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("Constants");
local v8 = l_Sonar_0("PlayerWrapper").GetClient();
v0.new = function(v9, v10, v11) --[[ Line: 20 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v4 (copy), v8 (copy)
    local v12 = setmetatable({}, v0);
    v12.StoneData = v9;
    v12.OnSelectCallback = v11;
    v12.Maid = v6.new();
    v12.Selected = false;
    v12.Button = v10:Clone();
    v12.Maid:GiveTask(v12.Button);
    v12.Button.Name = v9.Id;
    v12.Button.Visible = true;
    v12.ClickButton = v4.new(v12.Button, {
        AutoDarkenOnHover = true
    });
    v12.Maid:GiveTask(v12.ClickButton);
    v4:RegisterClick(v12.Button, function() --[[ Line: 41 ]]
        -- upvalues: v12 (copy)
        v12:Select();
    end);
    v12.Maid:GiveTask(v8.PlayerData.LoreStones.CompletedStones:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 47 ]]
        -- upvalues: v12 (copy)
        v12:_updateButton();
    end));
    v12:_updateButton();
    return v12;
end;
v0.Destroy = function(v13) --[[ Line: 58 ]] --[[ Name: Destroy ]]
    v13.Maid:Destroy();
    setmetatable(v13, nil);
end;
v0._isUnlocked = function(v14) --[[ Line: 63 ]] --[[ Name: _isUnlocked ]]
    -- upvalues: v8 (copy), l_HttpService_0 (copy)
    local l_CompletedStones_0 = v8.PlayerData.LoreStones.CompletedStones;
    if not l_CompletedStones_0 or not l_CompletedStones_0.Value or l_CompletedStones_0.Value == "" then
        return false;
    else
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 70 ]]
            -- upvalues: l_HttpService_0 (ref), l_CompletedStones_0 (copy)
            return l_HttpService_0:JSONDecode(l_CompletedStones_0.Value);
        end);
        if l_status_0 and type(l_result_0) == "table" then
            for _, v19 in l_result_0 do
                if v19 == v14.StoneData.Id then
                    return true;
                end;
            end;
        end;
        return false;
    end;
end;
v0._isAvailable = function(v20) --[[ Line: 85 ]] --[[ Name: _isAvailable ]]
    -- upvalues: v5 (copy)
    local v21 = v5.GetCurrentContentWeek();
    return v5.IsStoneAvailable(v20.StoneData.Id, v21);
end;
v0._getDisplayState = function(v22) --[[ Line: 91 ]] --[[ Name: _getDisplayState ]]
    local v23 = v22:_isUnlocked();
    local v24 = v22:_isAvailable();
    if v23 then
        return "unlocked", v22.StoneData.Name or "Unknown Stone";
    elseif v24 then
        return "locked", "???";
    else
        return "coming_soon", "Coming Soon";
    end;
end;
v0._updateButton = function(v25) --[[ Line: 106 ]] --[[ Name: _updateButton ]]
    -- upvalues: v7 (copy)
    local v26, v27 = v25:_getDisplayState();
    v25.Button.TitleLabel.Text = v27;
    v25.Button.HiddenOverlay.Visible = v26 ~= "unlocked";
    if v25.Selected then
        v25.Button.ImageColor3 = Color3.fromRGB(255, 193, 49);
        v25.Button:SetAttribute(v7.SelectedAttribute, true);
    else
        if v26 == "unlocked" then
            v25.Button.ImageColor3 = Color3.fromRGB(255, 255, 255);
        elseif v26 == "locked" then
            v25.Button.ImageColor3 = Color3.fromRGB(181, 171, 198);
        else
            v25.Button.ImageColor3 = Color3.fromRGB(150, 150, 200);
        end;
        v25.Button:SetAttribute(v7.SelectedAttribute, false);
    end;
    v25.ClickButton.OriginalColor = v25.Button.ImageColor3;
end;
v0.Select = function(v28) --[[ Line: 132 ]] --[[ Name: Select ]]
    if v28.Selected then
        return;
    else
        v28.Selected = true;
        v28:_updateButton();
        v28:OnSelectCallback();
        return;
    end;
end;
v0.Deselect = function(v29) --[[ Line: 141 ]] --[[ Name: Deselect ]]
    if not v29.Selected then
        return;
    else
        v29.Selected = false;
        v29:_updateButton();
        return;
    end;
end;
return v0;