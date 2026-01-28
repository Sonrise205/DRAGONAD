local v0 = {};
v0.__index = v0;
local _ = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("EventUtils");
local _ = l_Sonar_0("Maid");
local v9 = l_Sonar_0("PlayerWrapper");
local _ = l_Sonar_0("RemoteUtils");
if not v5 then
    local _ = l_Sonar_0("NotificationsClient");
end;
local v12 = not v5 and l_Sonar_0("DragonBondingClient");
if l_Players_0.LocalPlayer then
    local _ = v9.GetClient();
end;
local v14 = l_Sonar_0("Constants");
v0.new = function(v15) --[[ Line: 32 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v16 = setmetatable({}, v0);
    v16.Maid = v15.Maid;
    v16.EquippedToolClass = v15;
    v16.Tool = v16.EquippedToolClass.Tool;
    v16.ItemValue = v16.EquippedToolClass.HotbarWrapper.PlayerWrapper:_getItemIntValue(v16.Tool.Name);
    v16:Init();
    return v16;
end;
v0.Destroy = function(v17) --[[ Line: 46 ]] --[[ Name: Destroy ]]
    setmetatable(v17, nil);
end;
v0.Init = function(v18) --[[ Line: 50 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy)
    v18.Placed = false;
    if v5 then
        v18:InitServer();
        return;
    else
        v18:InitClient();
        return;
    end;
end;
v0.InitServer = function(v19) --[[ Line: 60 ]] --[[ Name: InitServer ]]
    v19.EnableRemote = Instance.new("RemoteEvent");
    v19.Maid:GiveTask(v19.EnableRemote);
    v19.EnableRemote.Name = "EnableRemote";
    v19.Maid:GiveTask(v19.EnableRemote.OnServerEvent:Connect(function(v20, v21) --[[ Line: 64 ]]
        -- upvalues: v19 (copy)
        if v20 ~= v19.EquippedToolClass.Player then
            return;
        else
            v19:SetState(v21);
            return;
        end;
    end));
    v19.EnableRemote.Parent = v19.EquippedToolClass.Slot;
end;
v0.InitClient = function(v22) --[[ Line: 74 ]] --[[ Name: InitClient ]]
    -- upvalues: l_RunService_0 (copy), v14 (copy)
    v22.Sound = v22.EquippedToolClass.Handle:WaitForChild("SoapBubbles");
    v22.Particle1 = v22.EquippedToolClass.Handle:WaitForChild("BubblesLarge");
    v22.Particle2 = v22.EquippedToolClass.Handle:WaitForChild("BubblesSmall");
    v22.Maid:GiveTask(function() --[[ Line: 79 ]]
        -- upvalues: v22 (copy)
        v22.Destroying = true;
        v22:SetState(false);
    end);
    if v22.EquippedToolClass.IsLocalPlayer then
        v22.Mouse = v22.EquippedToolClass.Player:GetMouse();
        v22.EnableRemote = v22.EquippedToolClass.Slot:WaitForChild("EnableRemote");
        v22.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function() --[[ Line: 88 ]]
            -- upvalues: v14 (ref), v22 (copy)
            local v23 = v14.BondingSequence and v14.BondingSequence.ActivateTool and v14.BondingSequence.ActivateTool == v22.Tool.Name;
            if v23 == v22.State then
                return;
            else
                v22:SetState(v23);
                return;
            end;
        end));
        return;
    else
        v22.Maid:GiveTask(v22.ItemValue:GetAttributeChangedSignal("State"):Connect(function() --[[ Line: 98 ]]
            -- upvalues: v22 (copy)
            v22:SetState(v22.ItemValue:GetAttribute("State"));
        end));
        v22:SetState(v22.ItemValue:GetAttribute("State"));
        return;
    end;
end;
v0.SetState = function(v24, v25) --[[ Line: 105 ]] --[[ Name: SetState ]]
    -- upvalues: v5 (copy)
    v24.State = v25;
    if v5 then
        v24.ItemValue:SetAttribute("State", v24.State);
    elseif v24.EquippedToolClass.IsLocalPlayer then
        v24.LocalState = v25;
        if not v24.Destroying then
            v24.EnableRemote:FireServer(v25);
        end;
    end;
    v24:Update();
end;
v0.Update = function(v26) --[[ Line: 120 ]] --[[ Name: Update ]]
    -- upvalues: v12 (copy)
    local l_State_0 = v26.State;
    if v26.EquippedToolClass.IsLocalPlayer then
        l_State_0 = v26.LocalState;
        if l_State_0 then
            v12.BondingToolEnabled(v26);
        else
            v12.BondingToolDisabled(v26);
        end;
    end;
    if v26.Sound and v26.Particle1 and v26.Particle2 then
        v26.Sound.Playing = l_State_0;
        v26.Particle1.Enabled = l_State_0;
        v26.Particle2.Enabled = l_State_0;
    end;
end;
return v0;