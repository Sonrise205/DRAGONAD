local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Button");
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("DisplayUtils");
local v6 = l_Sonar_0("DragonflightsService");
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("Signal");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("ViewportUtils");
local v12 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v15 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ScrollingFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("DragonflightsGui"):WaitForChild("ContainerFrame"):WaitForChild("ListBG").ScrollingFrame;
local l_Default_0 = l_ScrollingFrame_0.Default;
l_Default_0.Visible = false;
v0.new = function(v18) --[[ Line: 39 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v7 (copy), v15 (copy), v12 (copy), l_Default_0 (copy), v11 (copy), l_LocalPlayer_0 (copy), v10 (copy), l_ScrollingFrame_0 (copy)
    local v19 = setmetatable({}, v0);
    v19.Maid = v7.new();
    v19.ActiveDragonflightValue = v18;
    v19.DragonValue = v15.DragonData:WaitForChild(v19.ActiveDragonflightValue:WaitForChild("Dragon").Value);
    v19.WorldData = v12.GetWorldFromName(v19.ActiveDragonflightValue:WaitForChild("World").Value);
    v19.IsRare = v19.ActiveDragonflightValue:WaitForChild("Rare").Value;
    v19.DragonflightData = v15.DragonflightsWrapper:GetDragonflightData(v19.ActiveDragonflightValue.Value);
    v19.Frame = l_Default_0:Clone();
    v19.Maid:GiveTask(v19.Frame);
    v19.Frame.Name = v19.ActiveDragonflightValue.Name;
    v19.Frame.TaskLabel.Text = v19.DragonflightData.Name;
    v19.Frame.WorldImage.Image = v19.WorldData.WorldIcon;
    v19.Frame.TaskLabel.RareVariant.Enabled = v19.IsRare;
    v19.Frame.TaskLabel.UIGradient.Enabled = not v19.IsRare;
    v19.CompletedOverlay = v19.Frame.CompletedOverlay;
    v19.ClaimButton = v19.CompletedOverlay.ClaimButton;
    v19.TeleportButton = v19.CompletedOverlay.TeleportButton;
    v19.SkipButton = v19.Frame.SkipButton;
    v19:SetButtons();
    v19.Maid:GiveTask(v11.CreateDragonViewport(v19.Frame.DragonLabel, {
        DragonValue = v19.DragonValue, 
        DragonOwner = l_LocalPlayer_0, 
        Accessories = true, 
        Cosmetics = true
    }));
    v19.Maid:GiveTask(v10.AttachToTime(function() --[[ Line: 71 ]]
        -- upvalues: v19 (copy)
        v19:Update();
    end));
    v19:Update();
    v19.Frame.Visible = true;
    v19.Frame.Parent = l_ScrollingFrame_0;
    return v19;
end;
v0.Destroy = function(v20) --[[ Line: 82 ]] --[[ Name: Destroy ]]
    v20.Maid:Destroy();
    setmetatable(v20, nil);
end;
v0.SetButtons = function(v21) --[[ Line: 87 ]] --[[ Name: SetButtons ]]
    -- upvalues: v12 (copy), v4 (copy), v15 (copy), v8 (copy), v5 (copy), v6 (copy)
    local v22 = v21.ActiveDragonflightValue.World.Value == v12.GetWorldName();
    local v23 = v22 and v21.ClaimButton or v21.TeleportButton;
    v21.Maid:GiveTask(v4.new(v23));
    v4:RegisterClick(v23, function() --[[ Line: 93 ]]
        -- upvalues: v21 (copy), v22 (copy), v15 (ref), v8 (ref)
        if v21.Busy then
            return;
        else
            v21.Busy = true;
            if v22 then
                v15.DragonflightsWrapper:Claim(v21.ActiveDragonflightValue);
            else
                v8.GetRemoteFunction("WorldTeleportRemote"):InvokeServer(v21.WorldData.GameId);
            end;
            v21.Busy = false;
            return;
        end;
    end);
    v21.Maid:GiveTask(v4.new(v21.SkipButton));
    v4:RegisterClick(v21.SkipButton, function() --[[ Line: 107 ]]
        -- upvalues: v21 (copy), v15 (ref)
        if v21.Busy then
            return;
        else
            v21.Busy = true;
            v15.DragonflightsWrapper:SetSkipValue(v21.ActiveDragonflightValue);
            v21.Busy = false;
            return;
        end;
    end);
    v21.ClaimButton.Visible = v22;
    v21.TeleportButton.Visible = not v22;
    local v24 = v12.GetWorldFromName(v21.ActiveDragonflightValue.World.Value);
    local v25 = v24 and v5.GetDisplayName(v21.ActiveDragonflightValue.World.Value, v24) or v21.ActiveDragonflightValue.World.Value;
    v21.TeleportButton.UpperLabel.TextLabel.Text = string.format("Teleport %s", v25);
    local v26, v27 = v6.WillSucceed(v21.ActiveDragonflightValue.Seed.Value, v21.DragonflightData, v21.DragonValue);
    v21.CompletedOverlay.CriticalSuccessLabel.Visible = v26 and v27;
    v21.CompletedOverlay.SuccessLabel.Visible = v26 and not v27;
    v21.CompletedOverlay.FailLabel.Visible = not v26;
end;
v0.Update = function(v28) --[[ Line: 134 ]] --[[ Name: Update ]]
    -- upvalues: v6 (copy), v10 (copy)
    local v29 = v6.GetRemainingTime(v28.ActiveDragonflightValue);
    v28.SkipButton.Visible = v29 > 120;
    if v29 > 0 then
        v28.Frame.TimeLabel.Text = v10.FormatString(v29);
        v28.Frame.TimeLabel.Visible = true;
        v28.CompletedOverlay.Visible = false;
        return;
    else
        v28.Frame.TimeLabel.Visible = false;
        v28.CompletedOverlay.Visible = true;
        return;
    end;
end;
return v0;