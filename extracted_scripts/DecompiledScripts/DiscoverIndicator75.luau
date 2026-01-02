local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_SoundService_0 = game:GetService("SoundService");
local l_CurrentCamera_0 = workspace.CurrentCamera;
local _ = game:GetService("Players");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("spr");
local v9 = l_Sonar_0("Octree");
local v10 = l_Sonar_0("EventUtils");
local v11 = l_Sonar_0("Binder");
local v12 = l_Sonar_0("GuiUtils");
local v13 = l_Sonar_0("DragonControlsClient");
local v14 = l_Sonar_0("RemoteUtils");
local v15 = l_Sonar_0("Marker");
local v16 = l_Sonar_0("Constants");
local v17 = l_Sonar_0("PlayerWrapper").GetClient();
local l_DiscoverIndicator_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("BillboardGuis"):WaitForChild("DiscoverIndicator");
local v19 = v9.new("DiscoverIndicator", 4, 512);
local v20 = nil;
local v21 = nil;
local function v24(v22) --[[ Line: 38 ]] --[[ Name: getPositionPart ]]
    if v22:IsA("BasePart") then
        return v22;
    elseif v22:IsA("Model") and v22.PrimaryPart then
        return v22.PrimaryPart;
    else
        local v23 = nil;
        repeat
            v23 = v22:FindFirstChildWhichIsA("BasePart");
            task.wait();
        until v23;
        return v23;
    end;
end;
v0._init = function(v25) --[[ Line: 58 ]] --[[ Name: _init ]]
    -- upvalues: v7 (copy), v24 (copy), v19 (copy)
    v25.Maid = v7.new();
    v25.EffectMaid = v7.new();
    v25.Maid:GiveTask(v25.EffectMaid);
    v25.PositionPart = v24(v25.Object);
    v25.Maid:GiveTask(v25.PositionPart:GetPropertyChangedSignal("Position"):Connect(function() --[[ Line: 65 ]]
        -- upvalues: v25 (copy), v19 (ref)
        if not v25.LastPositionUpdate then
            v25.LastPositionUpdate = tick();
        end;
        if tick() - v25.LastPositionUpdate > 1 then
            v19:UpdateFor(v25, v25.PositionPart.Position);
        end;
    end));
    v19:Add(v25, v25.PositionPart.Position);
    v25.Maid:GiveTask(function() --[[ Line: 75 ]]
        -- upvalues: v19 (ref), v25 (copy)
        v19:Remove(v25);
    end);
end;
v0.new = function(v26, v27) --[[ Line: 80 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v28 = setmetatable(v27 or {}, v0);
    v28.Object = v26;
    v28:_init();
    return v28;
end;
v0.Destroy = function(v29, v30) --[[ Line: 90 ]] --[[ Name: Destroy ]]
    if v29.Discovered and not v30 then
        return;
    else
        v29.Maid:Destroy();
        setmetatable(v29, nil);
        return;
    end;
end;
v0._canDiscover = function(v31) --[[ Line: 99 ]] --[[ Name: _canDiscover ]]
    -- upvalues: v21 (ref), v13 (copy), v17 (copy), l_CurrentCamera_0 (copy)
    if v31.Discovered then
        return;
    elseif not v21 then
        return;
    elseif tick() < v21 then
        return;
    else
        local v32 = v13.GetEntityToControl();
        if not v32 then
            return;
        elseif (v17.PrimaryPart.Position - v31.PositionPart.Position).Magnitude > v32:GetStat("TrackRadius") then
            return;
        else
            local _, v34 = l_CurrentCamera_0:WorldToScreenPoint(v31.PositionPart.Position);
            if not v34 then
                return;
            else
                return true;
            end;
        end;
    end;
end;
v0._discover = function(v35) --[[ Line: 118 ]] --[[ Name: _discover ]]
    -- upvalues: v14 (copy), v15 (copy), l_CurrentCamera_0 (copy), l_DiscoverIndicator_0 (copy), v12 (copy), l_SoundService_0 (copy), l_ReplicatedStorage_0 (copy), v8 (copy)
    v35.Discovered = true;
    if v35.ObjectType then
        v14.GetRemoteEvent("PoppedDiscoverIndicatorRemote"):FireServer(v35.ObjectType, v35.ObjectValue);
    end;
    v35.Marker = v15.new({
        Image = "rbxassetid://136373205085454", 
        Root = v35.PositionPart, 
        IgnoreAutoDestroy = true, 
        FadeOutOnDestroy = true, 
        _checkVisibility = function() --[[ Line: 130 ]] --[[ Name: _checkVisibility ]]
            -- upvalues: l_CurrentCamera_0 (ref), v35 (copy)
            local _, v37 = l_CurrentCamera_0:WorldToScreenPoint(v35.PositionPart.Position);
            return not v37;
        end
    });
    local v38 = l_DiscoverIndicator_0.Highlight:Clone();
    v38.FillTransparency = 1;
    v38.OutlineTransparency = 1;
    v38.Parent = v35.Object;
    v35.EffectMaid:GiveTask(v38);
    local v39 = l_DiscoverIndicator_0.IndicatorGui:Clone();
    v39.Enabled = true;
    v39.MobileScale:AddTag("MobileUIScale");
    v39.TextLabel.UIScale.Scale = 0;
    v39.TextLabel.Rotation = 15;
    v39.Adornee = v35.PositionPart;
    v12.ParentToWorkspaceGui(v39);
    v35.EffectMaid:GiveTask(v39);
    l_SoundService_0:PlayLocalSound(l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("Audio"):WaitForChild("DiscoverIndicatorSound"));
    v8.target(v38, 1, 3.5, {
        OutlineTransparency = 0, 
        FillTransparency = 0
    });
    v8.target(v39.TextLabel.UIScale, 0.6, 2, {
        Scale = 1
    });
    task.delay(0.15, function() --[[ Line: 156 ]]
        -- upvalues: v8 (ref), v39 (copy)
        v8.target(v39.TextLabel, 0.2, 4, {
            Rotation = 0
        });
    end);
    task.wait(0.25);
    v8.target(v38, 1, 1, {
        OutlineTransparency = 0.5, 
        FillTransparency = 0.5
    });
    task.wait(1.5);
    v8.target(v39.TextLabel, 1, 1, {
        ImageTransparency = 1
    });
    v8.target(v39.TextLabel.ShadowLabel, 1, 1, {
        ImageTransparency = 1
    });
    v8.target(v38, 1, 1, {
        OutlineTransparency = 1, 
        FillTransparency = 1
    });
    task.delay(0.5, function() --[[ Line: 170 ]]
        -- upvalues: v35 (copy)
        v35.Marker:Destroy();
    end);
    task.wait(4);
    v35:Destroy(true);
end;
v0.Init = function(_) --[[ Line: 180 ]] --[[ Name: Init ]]
    -- upvalues: v16 (copy), v21 (ref), l_RunService_0 (copy), v20 (ref), v10 (copy), v17 (copy), v13 (copy), v19 (copy), v11 (copy), v0 (copy)
    v16.IntroSignal:Connect(function() --[[ Line: 181 ]]
        -- upvalues: v21 (ref)
        v21 = tick() + 10;
    end);
    l_RunService_0.Heartbeat:Connect(function(_) --[[ Line: 185 ]]
        -- upvalues: v20 (ref)
        if not v20 then
            return;
        else
            for _, v43 in pairs(v20) do
                if v43._canDiscover and v43:_canDiscover() then
                    v43:_discover();
                end;
            end;
            return;
        end;
    end);
    v10.spawnLoopWithoutYielding(function() --[[ Line: 196 ]]
        -- upvalues: v21 (ref), v17 (ref), v13 (ref), v20 (ref), v19 (ref)
        if not v21 then
            return;
        elseif not v17.PrimaryPart then
            return;
        else
            local v44 = v13.GetEntityToControl();
            if not v44 then
                v20 = nil;
                return;
            else
                local l_v44_Stat_0 = v44:GetStat("TrackRadius");
                if not l_v44_Stat_0 then
                    return;
                else
                    v20 = v19:RadiusSearch(v17.PrimaryPart.Position, l_v44_Stat_0);
                    return;
                end;
            end;
        end;
    end, 0.5);
    v11.new("DiscoverIndicator", v0):Init();
end;
v0:Init();
return v0;