local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button");
local _ = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("DragonflightsService");
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("Signal");
local _ = l_Sonar_0("TimeUtils");
local v10 = l_Sonar_0("ViewportUtils");
local _ = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v13 = l_Sonar_0("PlayerWrapper").GetClient();
local l_DragonsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("DragonflightsGui"):WaitForChild("ContainerFrame"):WaitForChild("MainBG").DetailsFrame.Dragons.DragonsFrame;
local l_Default_0 = l_DragonsFrame_0.Default;
l_Default_0.Visible = false;
v0.SelectedChanged = v8.new();
local v16 = nil;
local v17 = nil;
v0.new = function(v18, v19) --[[ Line: 42 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v7 (copy), l_Default_0 (copy), v5 (copy), v10 (copy), l_LocalPlayer_0 (copy), v13 (copy), v3 (copy), v17 (ref), v16 (ref), l_DragonsFrame_0 (copy)
    local v20 = setmetatable({}, v0);
    v20.Maid = v7.new();
    v20.DragonValue = v18;
    v20.DragonflightData = v19;
    v20.Frame = l_Default_0:Clone();
    v20.Maid:GiveTask(v20.Frame);
    v20.Frame.Name = v20.DragonValue.Name;
    v20.Frame.NameLabel.Text = v5.GetNameFromDragon(v20.DragonValue);
    v20.Selected = false;
    v20.Maid:GiveTask(v10.CreateDragonViewport(v20.Frame.DragonLabel, {
        DragonValue = v20.DragonValue, 
        DragonOwner = l_LocalPlayer_0, 
        Accessories = true, 
        Cosmetics = true
    }));
    for _, v22 in {
        v13.DragonflightsWrapper.AcceptedDragonflights.ChildAdded, 
        v13.DragonflightsWrapper.AcceptedDragonflights.ChildRemoved
    } do
        v20.Maid:GiveTask(v22:Connect(function() --[[ Line: 68 ]]
            -- upvalues: v20 (copy)
            v20:UpdateIssue();
        end));
    end;
    v20:UpdateIssue();
    v20.Maid:GiveTask(v3.new(v20.Frame));
    v3:RegisterClick(v20.Frame, function() --[[ Line: 76 ]]
        -- upvalues: v20 (copy)
        v20:Select();
    end);
    if v17 and v17 == v20.DragonValue then
        v16 = nil;
        v20:Select();
    end;
    v20.Frame.Visible = true;
    v20.Frame.Parent = l_DragonsFrame_0;
    return v20;
end;
v0.Destroy = function(v23) --[[ Line: 91 ]] --[[ Name: Destroy ]]
    v23.Maid:Destroy();
    setmetatable(v23, nil);
end;
v0.Select = function(v24) --[[ Line: 96 ]] --[[ Name: Select ]]
    -- upvalues: v6 (copy), v16 (ref), v17 (ref), v0 (copy)
    if v6.CanSelectDragon(v24.DragonValue) ~= true then
        return;
    else
        if v16 then
            v16:Deselect();
            v16 = nil;
        end;
        v24.Selected = true;
        v24:UpdateIssue();
        v16 = v24;
        v17 = v24.DragonValue;
        v0.SelectedChanged:Fire();
        return;
    end;
end;
v0.Deselect = function(v25) --[[ Line: 114 ]] --[[ Name: Deselect ]]
    -- upvalues: v16 (ref), v17 (ref), v0 (copy)
    if v16 == v25 then
        v16 = nil;
        v17 = nil;
        v0.SelectedChanged:Fire();
    end;
    v25.Selected = false;
    v25:UpdateIssue();
end;
v0.UpdateIssue = function(v26) --[[ Line: 124 ]] --[[ Name: UpdateIssue ]]
    -- upvalues: v6 (copy)
    local v27 = v6.CanSelectDragon(v26.DragonValue);
    v26.SuccessChance = v6.GetSuccessChance(v26.DragonflightData, v26.DragonValue);
    v26.Frame.SuccessLabel.Text = string.format("%d%%", v26.SuccessChance);
    local v28, v29 = v6.GetSuccessColor(v26.SuccessChance);
    v26.Frame.SuccessLabel.TextColor3 = v28;
    v26.Frame.SuccessLabel.TextStrokeColor3 = v29;
    if typeof(v27) == "boolean" and v27 then
        v26.Frame.DeadLabel.Visible = false;
        v26.Frame.IssueLabel.Visible = false;
        v26.Frame.SelectedLabel.Visible = v26.Selected;
        v26.Frame.SuccessLabel.Visible = true;
        v26.Frame.LayoutOrder = 99999 - v26.SuccessChance;
        return;
    else
        if typeof(v27) == "string" then
            v26.Frame.DeadLabel.Visible = v27 == "Dead";
            v26.Frame.IssueLabel.Visible = v27 ~= "Dead";
            v26.Frame.IssueLabel.ReasonLabel.Text = v6.GetIssueFromReason(v27);
            v26.Frame.SelectedLabel.Visible = false;
            v26.Frame.SuccessLabel.Visible = false;
            v26.Frame.LayoutOrder = 99999 + v26.SuccessChance;
            if v26.Selected then
                v26:Deselect();
            end;
        end;
        return;
    end;
end;
v0.GetSelected = function() --[[ Line: 156 ]] --[[ Name: GetSelected ]]
    -- upvalues: v16 (ref)
    return v16;
end;
v0.Reset = function() --[[ Line: 160 ]] --[[ Name: Reset ]]
    -- upvalues: v16 (ref), v17 (ref)
    v16 = nil;
    v17 = nil;
end;
return v0;