local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Maid");
local _ = l_Sonar_0("Binder");
local v7 = l_Sonar_0("ViewportUtils");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("AssemblyUtils");
local v10 = l_Sonar_0("FormatNumber");
local v11 = l_Sonar_0("GuiUtils");
local v12 = l_Sonar_0("Octree");
local v13 = l_Sonar_0("EventUtils");
local v14 = l_Sonar_0("InputTypeDetector");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("MathUtils");
local v17 = v14.IsMobileInputType() and 200 or 400;
local v18 = l_Sonar_0(v15.Get("ItemRarity"));
local _ = game:GetService("Players").LocalPlayer;
local v20 = l_Sonar_0("PlayerWrapper").GetClient();
local v21 = v12.new("Drops", 4, 512);
local function v31(v22) --[[ Line: 36 ]] --[[ Name: createDropModel ]]
    -- upvalues: v18 (copy), v7 (copy), l_ReplicatedStorage_0 (copy), v16 (copy), v9 (copy)
    if v22.RaceDropModel then
        return v22.RaceDropModel;
    else
        local v23 = v18[v22.Rarity] or v22.Rarity or v18.Common;
        local v24 = v7.CreateViewportModelForItem(v22):Clone();
        v24:ScaleTo(4);
        v24.PrimaryPart.Anchored = true;
        v24.PrimaryPart.CanTouch = true;
        v24.PrimaryPart.CanQuery = false;
        local l_Part_0 = Instance.new("Part");
        l_Part_0.Name = "Hitbox";
        l_Part_0.Size = Vector3.new(20, 20, 20, 0);
        l_Part_0.Position = v24.PrimaryPart.Position;
        l_Part_0.Anchored = false;
        l_Part_0.CanTouch = true;
        l_Part_0.CanQuery = false;
        l_Part_0.CanCollide = false;
        l_Part_0.Transparency = 1;
        l_Part_0.Parent = v24;
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.Parent = v24.PrimaryPart;
        for _, v28 in pairs(l_ReplicatedStorage_0.Assets.Races.DropParticles:GetChildren()) do
            local v29 = v28:Clone();
            v29.Enabled = true;
            v29.Color = v23 and ColorSequence.new(v23.TextColor) or v28.Color;
            v16.scaleParticle(v29, 4);
            v29:Clone().Parent = l_Attachment_0;
        end;
        local v30 = l_ReplicatedStorage_0.Assets.Races.SparkleParticle:Clone();
        v16.scaleParticle(v30, 4);
        v30.Enabled = true;
        v30.Parent = v24.PrimaryPart;
        v9.weldConstraintModel(v24);
        v24.PrimaryPart.Anchored = true;
        v22.RaceDropModel = v24;
        return v24;
    end;
end;
v0.new = function(v32) --[[ Line: 82 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v5 (copy), v31 (copy), v8 (copy), v20 (copy), v21 (copy)
    local v33 = setmetatable(v32, v0);
    v33.Maid = v5.new();
    v33.Model = v31(v8.GetObjectFromName(v32.Name)):Clone();
    v33.LastTouch = tick();
    v33.Maid:GiveTask(v33.Model.PrimaryPart.Touched:Connect(function(v34) --[[ Line: 89 ]]
        -- upvalues: v20 (ref), v33 (copy)
        if not v20:IsLocalPlayerFromTouched(v34, true) then
            return;
        elseif tick() - v33.LastTouch < 0.25 then
            return;
        else
            v33.LastTouch = tick();
            v33:Collected();
            return;
        end;
    end));
    v33.Model:PivotTo(v33.CFrame);
    v33.Model.Parent = workspace.CurrentCamera;
    v33.Maid:GiveTask(v33.Model);
    v33.t = 0;
    v33.RotateFactor = math.random() > 0.5 and -1 or 1;
    v21:Add(v33, v33.CFrame.p);
    v33.Maid:GiveTask(function() --[[ Line: 107 ]]
        -- upvalues: v21 (ref), v33 (copy)
        v21:Remove(v33);
    end);
    return v33;
end;
v0.Destroy = function(v35) --[[ Line: 114 ]] --[[ Name: Destroy ]]
    v35.Maid:Destroy();
    setmetatable(v35, nil);
end;
v0.Collected = function(v36) --[[ Line: 119 ]] --[[ Name: Collected ]]
    if v36.HasCollected then
        return;
    else
        v36.HasCollected = true;
        v36.OnCollect();
        v36:CreateBillboard(v36.CFrame.p);
        return;
    end;
end;
v0.CreateBillboard = function(v37, v38) --[[ Line: 128 ]] --[[ Name: CreateBillboard ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v11 (copy), v10 (copy), v7 (copy), l_TweenService_0 (copy)
    v37.Model:Destroy();
    v37.GuiAttachment = Instance.new("Attachment");
    v37.GuiAttachment.WorldPosition = v38;
    v37.GuiAttachment.Parent = workspace.Terrain;
    v37.Maid:GiveTask(v37.GuiAttachment);
    v37.DropGui = l_ReplicatedStorage_0.Assets.Races.DefaultDropGui:Clone();
    v11.ParentToWorkspaceGui(v37.DropGui);
    v37.DropGui.Adornee = v37.GuiAttachment;
    v37.DropGui.Enabled = false;
    v37.Maid:GiveTask(v37.DropGui);
    local l_AmountLabel_0 = v37.DropGui.ContainerFrame.AmountLabel;
    local l_ViewportFrame_0 = l_AmountLabel_0.ViewportFrame;
    l_AmountLabel_0.Text = "+" .. v10.splice(v37.Amount);
    l_AmountLabel_0.ShadowLabel.Text = l_AmountLabel_0.Text;
    local v41 = v7.CreateItemImage(l_ViewportFrame_0, v37.Name, true);
    v37.Maid:GiveTask(v41);
    v41.Size = UDim2.new(1, 0, 1, 0);
    local l_UIScale_0 = v37.DropGui.ContainerFrame.UIScale;
    l_UIScale_0.Scale = 0.25;
    v37.DropGui.Enabled = true;
    l_TweenService_0:Create(l_UIScale_0, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Scale = 1.3
    }):Play();
    local v43 = l_TweenService_0:Create(v37.DropGui, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffset = Vector3.new(0, 1.5, 0, 0)
    });
    v43:Play();
    v43.Completed:Wait();
    wait(0.5);
    local v44 = l_TweenService_0:Create(v37.DropGui, TweenInfo.new(2.75, Enum.EasingStyle.Sine), {
        StudsOffset = Vector3.new(0, 8, 0, 0)
    });
    l_TweenService_0:Create(l_AmountLabel_0, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
        TextTransparency = 1, 
        TextStrokeTransparency = 1
    }):Play();
    l_TweenService_0:Create(l_AmountLabel_0.ShadowLabel, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
        TextTransparency = 1, 
        TextStrokeTransparency = 1
    }):Play();
    l_TweenService_0:Create(v41, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
        ImageTransparency = 1
    }):Play();
    l_TweenService_0:Create(v41.ImageLabel, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
        ImageTransparency = 1
    }):Play();
    v44:Play();
    v44.Completed:Wait();
    v37:Destroy();
end;
v0.Rotate = function(v45, v46) --[[ Line: 177 ]] --[[ Name: Rotate ]]
    if not v45.Model.PrimaryPart then
        return;
    else
        v45.t = v45.t + v46 * v45.RotateFactor;
        v45.Model:PivotTo(CFrame.new(v45.Model.PrimaryPart.CFrame.p) * CFrame.Angles(0, v45.t, 0) * CFrame.Angles(0.39269908169872414 * math.sin(v45.t), 0, 0));
        return;
    end;
end;
local v47 = nil;
l_RunService_0.Heartbeat:Connect(function(v48) --[[ Line: 185 ]]
    -- upvalues: v47 (ref)
    if not v47 then
        return;
    else
        for _, v50 in pairs(v47) do
            if v50.Rotate then
                v50:Rotate(v48);
            end;
        end;
        return;
    end;
end);
v13.spawnLoop(function() --[[ Line: 195 ]]
    -- upvalues: v47 (ref), v21 (copy), v20 (copy), v17 (copy)
    v47 = v21:RadiusSearch(v20.PrimaryPart.Position, v17);
end, 0.5);
return v0;