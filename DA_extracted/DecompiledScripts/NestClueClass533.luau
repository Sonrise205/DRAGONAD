local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("CombatService");
local v5 = l_Sonar_0("DragonControlsClient");
local v6 = l_Sonar_0("InputTypeDetector");
local v7 = l_Sonar_0("Maid");
local v8 = l_Sonar_0("Signal");
local v9 = l_Sonar_0("WorldspaceGuiUtils");
local _ = l_Sonar_0("Constants");
local _ = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local v13 = {};
local v14 = {};
v0.new = function(v15) --[[ Line: 28 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v7 (copy), l_CollectionService_0 (copy), v8 (copy), l_ReplicatedStorage_0 (copy), v9 (copy), v6 (copy), v14 (copy), v13 (copy)
    local v16 = setmetatable(v15, v0);
    v16.Maid = v7.new();
    v16.IsLocal = true;
    v16.Model = v16.Models.Clue:Clone();
    for _, v18 in pairs(v16.Model:GetDescendants()) do
        if v18.Name:find("Dig") and v18:IsA("ParticleEmitter") then
            v18.Enabled = false;
        end;
    end;
    v16.Model:SetPrimaryPartCFrame(v16.CFrame);
    l_CollectionService_0:AddTag(v16.Model, "Structure");
    v16.Model.Parent = v16.Parent;
    v16.Maid:GiveTask(v16.Model);
    v16.TotalHits = 0;
    v16.PrimaryPart = v16.Model.PrimaryPart;
    v16.DiggingCompletedSignal = v8.new();
    v16.Maid:GiveTask(v16.DiggingCompletedSignal);
    if v16.Index == 1 then
        v16.ControlGui = l_ReplicatedStorage_0.Assets.BillboardGuis.NestClueDefaultGui:Clone();
        v16.ControlGui.Adornee = v16.Model.PrimaryPart;
        v9.AddWorldspaceGui(v16.ControlGui);
        v16.ControlGui.Enabled = true;
        v16.ControlGui.Parent = v16.Model;
        v16.Maid:GiveTask(v16.ControlGui);
        v16.Maid:GiveTask(v6.InputTypeChanged:Connect(function() --[[ Line: 64 ]]
            -- upvalues: v16 (copy)
            v16:_setActionLabel();
        end));
        v16:_setActionLabel();
        v14[v16.ControlGui] = true;
    end;
    v13[v16.Model] = v16;
    return v16;
end;
v0.Destroy = function(v19) --[[ Line: 77 ]] --[[ Name: Destroy ]]
    -- upvalues: v13 (copy)
    v13[v19.Model] = nil;
    v19.Maid:Destroy();
    setmetatable(v19, nil);
end;
v0._setActionLabel = function(v20) --[[ Line: 84 ]] --[[ Name: _setActionLabel ]]
    -- upvalues: v5 (copy)
    local v21 = v5.GetControlImage("Fire");
    local l_ActionLabel_0 = v20.ControlGui.ActionLabel;
    if v21 then
        l_ActionLabel_0.ControlLabel.Image = v21.Image;
        l_ActionLabel_0.ControlLabel.ShadowLabel.Image = v21.Image;
        l_ActionLabel_0.ControlLabel.ImageRectOffset = v21.ImageRectOffset;
        l_ActionLabel_0.ControlLabel.ShadowLabel.ImageRectOffset = v21.ImageRectOffset;
        l_ActionLabel_0.ControlLabel.ImageRectSize = v21.ImageRectSize;
        l_ActionLabel_0.ControlLabel.ShadowLabel.ImageRectSize = v21.ImageRectSize;
        l_ActionLabel_0.ControlLabel.Visible = true;
        return;
    else
        l_ActionLabel_0.ControlLabel.Visible = false;
        return;
    end;
end;
v0._attemptToDig = function(v23, v24) --[[ Line: 104 ]] --[[ Name: _attemptToDig ]]
    if v23.Completed then
        return;
    else
        if v23.LastDig then
            if tick() - v23.LastDig < v24.Cooldown then
                return;
            end;
        else
            task.spawn(v23.OnStart);
        end;
        local v25 = tick();
        v23.LastDig = v25;
        v23.TotalHits = v23.TotalHits + 1;
        if v23.TotalHits >= 3 then
            v23:_digCompleted();
            return;
        else
            v23:_setDigParticles(true);
            task.delay(v24.Cooldown + 0.25, function() --[[ Line: 127 ]]
                -- upvalues: v25 (copy), v23 (copy)
                if v25 ~= v23.LastDig then
                    return;
                else
                    v23:_setDigParticles(false);
                    return;
                end;
            end);
            return;
        end;
    end;
end;
v0._setDigParticles = function(v26, v27) --[[ Line: 136 ]] --[[ Name: _setDigParticles ]]
    for _, v29 in pairs(v26.Model:GetDescendants()) do
        if v29.Name:find("Dig") and v29:IsA("ParticleEmitter") then
            v29.Enabled = v27;
            if v27 and v29:GetAttribute("Emit") then
                v29:Emit(v29:GetAttribute("Emit"));
            end;
        end;
    end;
end;
v0._digCompleted = function(v30) --[[ Line: 153 ]] --[[ Name: _digCompleted ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_CollectionService_0 (copy), v13 (copy)
    if v30.Completed then
        return;
    else
        v30.Completed = true;
        if v30.ControlGui then
            v30.ControlGui.ActionLabel.Visible = false;
        end;
        local v31 = v30.Models.ClueFinished:Clone();
        for _, v33 in pairs(v31:GetDescendants()) do
            if v33:IsA("ParticleEmitter") then
                v33.Enabled = false;
            end;
        end;
        v31:SetPrimaryPartCFrame(v30.Model.PrimaryPart.CFrame * l_ReplicatedStorage_0.Assets.Models.NestClue.ClueOffset.Value);
        l_CollectionService_0:AddTag(v31, "Structure");
        local v34 = l_ReplicatedStorage_0.Assets.Models.NestClue.Arrow:Clone();
        local v35 = v31.PrimaryPart.CFrame:ToWorldSpace(l_ReplicatedStorage_0.Assets.Models.NestClue.ArrowOffset.Value);
        local v36 = Vector3.new(v30.NextPosition.X, v35.p.Y, v30.NextPosition.Z);
        v34.CFrame = CFrame.new(v35.p, v36) * CFrame.Angles(0, -1.5707963267948966, 0);
        v34.Color = v30.PrimaryPart.Color;
        v34.Parent = v31;
        v30.Maid:GiveTask(v34);
        v31.Parent = v30.Parent;
        v30.Maid:GiveTask(v31);
        for _, v38 in pairs(v31:GetDescendants()) do
            if v38:IsA("ParticleEmitter") and v38:GetAttribute("Emit") then
                v38:Emit(v38:GetAttribute("Emit"));
            end;
        end;
        v30:_hideModel();
        v13[v30.Model] = nil;
        task.delay(1, function() --[[ Line: 202 ]]
            -- upvalues: v30 (copy)
            v30.OnComplete();
        end);
        return;
    end;
end;
v0._hideModel = function(v39) --[[ Line: 207 ]] --[[ Name: _hideModel ]]
    -- upvalues: l_CollectionService_0 (copy)
    l_CollectionService_0:RemoveTag(v39.Model, "Structure");
    for _, v41 in pairs(v39.Model:GetDescendants()) do
        if v41:IsA("BasePart") then
            v41.Transparency = 1;
            v41.CanCollide = false;
        elseif v41:IsA("Highlight") then
            v41:Destroy();
        elseif v41:IsA("ParticleEmitter") then
            v41.Enabled = false;
        elseif v41:IsA("Texture") then
            v41:Destroy();
        end;
    end;
end;
v0.getClueFromModel = function(v42) --[[ Line: 223 ]] --[[ Name: getClueFromModel ]]
    -- upvalues: v13 (copy)
    return v13[v42];
end;
v4.SetEntityFunction("NestClues", "GetFromParent", v0.getClueFromModel);
v4.SetEntityFunction("NestClues", "GetRoot", function(v43) --[[ Line: 229 ]]
    return v43.Model;
end);
v4.SetEntityFunction("NestClues", "HandleLocalHit", function(v44, ...) --[[ Line: 233 ]]
    v44:_attemptToDig(...);
end);
return v0;