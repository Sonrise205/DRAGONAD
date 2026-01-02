local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = workspace.CurrentCamera;
local l_Lighting_0 = game:GetService("Lighting");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("BondingSequences");
local v7 = l_Sonar_0("EntityVisibilityUtils");
local v8 = l_Sonar_0("GuiManager");
local v9 = l_Sonar_0("InteractMenu");
local v10 = l_Sonar_0("NotificationsClient");
local v11 = l_Sonar_0("RemoteUtils");
local v12 = l_Sonar_0("WorldspaceGuiUtils");
local v13 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v15 = l_Sonar_0("PlayerWrapper").GetClient();
local l_ContainerFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("DragonBondingGui"):WaitForChild("ContainerFrame");
local v17 = v11.GetRemoteEvent("BondDragonRemote");
local l_TweenDepthOfField_0 = l_Lighting_0:WaitForChild("TweenDepthOfField");
local v19 = nil;
local v20 = nil;
local v21 = {};
local function v23(v22) --[[ Line: 43 ]] --[[ Name: setEntityVisibility ]]
    -- upvalues: v7 (copy), v19 (ref), l_TweenDepthOfField_0 (copy)
    if v22 then
        v7.SetVisibility(false, {
            Position = v19.PrimaryPart.Position, 
            Range = l_TweenDepthOfField_0.InFocusRadius, 
            Dragon = v19
        });
        return;
    else
        v7.SetVisibility(true);
        return;
    end;
end;
local function v24(v25, v26) --[[ Line: 57 ]] --[[ Name: setBondingMode ]]
    -- upvalues: v6 (copy), v13 (copy), v8 (copy), l_ContainerFrame_0 (copy), v12 (copy), v9 (copy), v10 (copy), l_RunService_0 (copy), v17 (copy), v0 (copy), v21 (copy), v15 (copy), v24 (copy), l_LocalPlayer_0 (copy), v20 (ref), v23 (copy)
    local v27 = v25 and v6.CreateSequence(v26, SelectedDragon);
    v13.BondingMode = v27 and v25;
    v13.BondingSequence = v27 or nil;
    if v13.BondingMode then
        v8.OpenHUD();
        v8.OpenFrame(l_ContainerFrame_0);
        v12.SetWorldspaceGuiVisibiliy(false);
        v9:Disable();
        v10.OpenNotificationFrame({
            Position = UDim2.new(0.5, 0, 0.65, 0)
        });
        l_RunService_0.RenderStepped:Wait();
        v17:FireServer(SelectedDragon.DragonValue);
        v27:OnCompleted(function(_, v29) --[[ Line: 79 ]]
            -- upvalues: v0 (ref), v17 (ref), v26 (copy)
            v0.BondWithDragon({
                Cleanup = v29
            });
            v17:FireServer(SelectedDragon.DragonValue, v26);
        end);
        v27.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function(v30) --[[ Line: 87 ]]
            -- upvalues: v21 (ref), v27 (copy), v13 (ref), v15 (ref), v24 (ref)
            for v31, v32 in v21 do
                if v32 then
                    v27:ToolUsed(v31, v30);
                end;
            end;
            local v33 = v13.BondingSequence and v13.BondingSequence.Dragon and v13.BondingSequence.Dragon.PrimaryPart;
            local v34 = v33 and v33.Position;
            if not (v34 and v15:IsInRange(v34, 100)) then
                v24(false);
            end;
        end));
    else
        l_LocalPlayer_0:GetMouse().Icon = "";
        v12.SetWorldspaceGuiVisibiliy(true);
        v8.CloseFrame(l_ContainerFrame_0);
        v9:Enable();
        if v8.MainFrameOpen == l_ContainerFrame_0 and v20 then
            v8.OpenMainFrame(v20);
            v20 = nil;
        end;
        v6.StopSequence();
    end;
    v23(v13.BondingMode);
    v13.BondingModeSignal:Fire();
end;
v0.BondWithDragon = function(v35) --[[ Line: 130 ]] --[[ Name: BondWithDragon ]]
    -- upvalues: v13 (copy), v19 (ref), v20 (ref), v24 (copy)
    v35 = v35 or {};
    if v35.Dragon then
        SelectedDragon = v13.getDragonFromDataValue(v35.Dragon);
        v19 = SelectedDragon.DragonModel;
        v20 = v35.ContainerFrame;
        v24(true, v35.Mood);
        return;
    else
        if v35.Cleanup then
            pcall(v35.Cleanup);
        end;
        v24(false);
        return;
    end;
end;
v0.IsBonding = function() --[[ Line: 149 ]] --[[ Name: IsBonding ]]
    -- upvalues: v13 (copy)
    if not v13.BondingMode then
        return;
    else
        return true;
    end;
end;
v0.BondingToolEnabled = function(v36) --[[ Line: 158 ]] --[[ Name: BondingToolEnabled ]]
    -- upvalues: v21 (copy)
    v21[v36.Tool.Name] = true;
end;
v0.BondingToolDisabled = function(v37) --[[ Line: 163 ]] --[[ Name: BondingToolDisabled ]]
    -- upvalues: v21 (copy)
    v21[v37.Tool.Name] = nil;
end;
v8.AddFrame(l_ContainerFrame_0, {
    TweenAnimation = false, 
    OpenPosition = UDim2.new(0.5, 0, 0.05, 0), 
    MobileOpenPosition = UDim2.new(0.5, 0, 0.05, 0)
});
v8.AddStateCallback(l_ContainerFrame_0, "OnClose", function() --[[ Line: 175 ]]
    -- upvalues: v13 (copy), v24 (copy)
    if not v13.BondingMode then
        return;
    else
        v24(false);
        return;
    end;
end);
return v0;