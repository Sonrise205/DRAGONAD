local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DuelingService");
local v4 = l_Sonar_0("GuiUtils");
local v5 = l_Sonar_0("InputTypeDetector");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("WorldspaceGuiUtils");
local l_MaxFightDistance_0 = v3.MaxFightDistance;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
v0.new = function(v11) --[[ Line: 22 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), l_ReplicatedStorage_0 (copy), l_MaxFightDistance_0 (copy), v4 (copy), v7 (copy), l_LocalPlayer_0 (copy), v5 (copy)
    local v12 = setmetatable({}, v0);
    v12.Maid = v6.new();
    v12.Attachment = v11.Attachment;
    v12.CountdownValue = v12.Attachment:WaitForChild("Countdown");
    v12.EndValue = v12.Attachment:WaitForChild("FightEnd");
    v12.DisplayGui = l_ReplicatedStorage_0.Assets.BillboardGuis.Dueling.DuelingGui:Clone();
    v12.DisplayGui.Name = v11.Attachment.Name .. "_DuelingGui";
    v12.DisplayGui.Enabled = true;
    v12.DisplayGui.MaxDistance = l_MaxFightDistance_0;
    v4.ParentToWorkspaceGui(v12.DisplayGui);
    v7.AddWorldspaceGui(v12.DisplayGui);
    v12.Maid:GiveTask(v12.DisplayGui);
    v12.DisplayGui.Adornee = v12.Attachment;
    v12.CountdownTimeLabel = v12.DisplayGui:WaitForChild("TimeLabel");
    v12.CountdownImageLabel = v12.DisplayGui:WaitForChild("CountdownLabel");
    v12.FightImageLabel = v12.DisplayGui:WaitForChild("FightLabel");
    v12.TimeLeftLabel = v12.DisplayGui:WaitForChild("TimeLeftLabel");
    v12.WinnerLabel = v12.DisplayGui:WaitForChild("WinnerLabel");
    v12.WinnerPromptLabel = v12.DisplayGui:WaitForChild("WinnerPromptLabel");
    for _, v14 in pairs({
        v12.TimeLeftLabel, 
        v12.CountdownTimeLabel, 
        v12.WinnerLabel
    }) do
        v12.Maid:GiveTask(v4.CreateDropShadowLabel(v14));
    end;
    for _, v16 in pairs(v11.Dragons) do
        if v16[1].Name ~= l_LocalPlayer_0.Name then
            v12.OverheadGui = l_ReplicatedStorage_0.Assets.BillboardGuis.Dueling.DuelingPlayerGui:Clone();
            v12.OverheadGui.Name = v11.Attachment.Name .. "_OverheadGui";
            v12.OverheadGui.MaxDistance = l_MaxFightDistance_0;
            v12.OverheadGui.Enabled = true;
            v4.ParentToWorkspaceGui(v12.OverheadGui);
            v7.AddWorldspaceGui(v12.OverheadGui);
            v12.Maid:GiveTask(v12.OverheadGui);
            v12.OverheadGui.Adornee = v16[2];
        end;
    end;
    v12.Maid:GiveTask(v5.InputTypeChanged:Connect(function() --[[ Line: 68 ]]
        -- upvalues: v12 (copy)
        v12:_setGuiSize();
    end));
    v12:_setGuiSize();
    return v12;
end;
v0.Destroy = function(v17) --[[ Line: 76 ]] --[[ Name: Destroy ]]
    v17.Maid:Destroy();
    setmetatable(v17, nil);
end;
v0._setGuiSize = function(v18) --[[ Line: 81 ]] --[[ Name: _setGuiSize ]]
    -- upvalues: v5 (copy)
    v18.DisplayGui.Size = v5.IsMobileInputType() and UDim2.new(0, 97.5, 0, 97.5) or UDim2.new(0, 195, 0, 195);
    v18.OverheadGui.Size = v5.IsMobileInputType() and UDim2.new(0, 85, 0, 85) or UDim2.new(0, 150, 0, 150);
end;
return v0;