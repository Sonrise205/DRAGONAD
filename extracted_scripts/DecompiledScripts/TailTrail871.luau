local v0 = {};
v0.__index = v0;
v0.Cooldown = 12;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("ParticleUtils");
local v3 = {
    "EndTailAttachment"
};
v0.new = function(v4) --[[ Line: 20 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v5 = setmetatable(v4, v0);
    v5.AttachmentsFound = {};
    v5.AllTrails = {};
    v5.AllParticles = {};
    v5.Maid:GiveTask(v5.AttachmentGetter.AttachmentAddedSignal:Connect(function(v6) --[[ Line: 26 ]]
        -- upvalues: v5 (copy)
        v5:_attachmentAdded(v6);
    end));
    for v7, _ in pairs(v5.AttachmentGetter:GetAttachments()) do
        v5:_attachmentAdded(v7);
    end;
    return v5;
end;
v0._attachmentAdded = function(v9, v10) --[[ Line: 37 ]] --[[ Name: _attachmentAdded ]]
    -- upvalues: v3 (copy), v2 (copy)
    if not table.find(v3, v10.Name) then
        return;
    elseif v9.AttachmentsFound[v10] then
        return;
    else
        v9.AttachmentsFound[v10] = true;
        local l_Attachment_0 = Instance.new("Attachment");
        l_Attachment_0.Position = Vector3.new(1 * v9.SizeMultiplier, 0, 0);
        l_Attachment_0.Parent = v10.Parent;
        v9.Maid:GiveTask(l_Attachment_0);
        local l_Attachment_1 = Instance.new("Attachment");
        l_Attachment_1.Position = Vector3.new(-1 * v9.SizeMultiplier, 0, 0);
        l_Attachment_1.Parent = v10.Parent;
        v9.Maid:GiveTask(l_Attachment_1);
        local v13 = v9.FlairData.Effects.Trail:Clone();
        v13.Enabled = false;
        v13.Lifetime = math.min(v13.Lifetime * v9.SizeMultiplier, 0.8);
        v13.Attachment0 = l_Attachment_0;
        v13.Attachment1 = l_Attachment_1;
        v13.Parent = v10.Parent;
        v9.Maid:GiveTask(v13);
        v9.AllTrails[v13] = true;
        for _, v15 in pairs(v9.FlairData.Effects:GetChildren()) do
            if v15:IsA("ParticleEmitter") then
                v15 = v15:Clone();
                v15.Size = v2.GetParticleSize(v15, v9.SizeMultiplier);
                v15.Speed = v2.GetParticleSpeed(v15, v9.SizeMultiplier);
                v15.Enabled = false;
                v15.Parent = v15:GetAttribute("ParentAttachment") and v10 or v10.Parent;
                v9.Maid:GiveTask(v15);
                v9.AllParticles[v15] = true;
            end;
        end;
        v9:_setCompatibility();
        return;
    end;
end;
v0.Run = function(v16) --[[ Line: 80 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    for v17, _ in pairs(v16.AllTrails) do
        v17.Enabled = true;
    end;
    for v19, _ in pairs(v16.AllParticles) do
        v19:Emit(5);
        v19.Enabled = true;
    end;
    wait(v0.Cooldown);
    for v21, _ in pairs(v16.AllParticles) do
        v21.Enabled = false;
    end;
    for v23, _ in pairs(v16.AllTrails) do
        v23.Enabled = false;
    end;
end;
return v0;