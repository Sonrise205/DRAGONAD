local v0 = {};
v0.__index = v0;
v0.Cooldown = 15;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("ParticleUtils");
local v3 = {
    "HeadAttachment"
};
v0.new = function(v4) --[[ Line: 19 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v5 = setmetatable(v4, v0);
    v5.AttachmentsFound = {};
    v5.AllParticles = {};
    v5.Maid:GiveTask(v5.AttachmentGetter.AttachmentAddedSignal:Connect(function(v6) --[[ Line: 24 ]]
        -- upvalues: v5 (copy)
        v5:_attachmentAdded(v6);
    end));
    for v7, _ in pairs(v5.AttachmentGetter:GetAttachments()) do
        v5:_attachmentAdded(v7);
    end;
    return v5;
end;
v0._attachmentAdded = function(v9, v10) --[[ Line: 35 ]] --[[ Name: _attachmentAdded ]]
    -- upvalues: v3 (copy), v2 (copy)
    if not table.find(v3, v10.Name) then
        return;
    elseif v9.AttachmentsFound[v10] then
        return;
    else
        v9.AttachmentsFound[v10] = true;
        for _, v12 in pairs(v9.FlairData.Effects:GetChildren()) do
            if v12:IsA("ParticleEmitter") then
                v12 = v12:Clone();
                v12.Size = v2.GetParticleSize(v12, v9.SizeMultiplier);
                v12.Speed = v2.GetParticleSpeed(v12, v9.SizeMultiplier);
                v12.Enabled = false;
                v12.Parent = v12:GetAttribute("ParentPart") and v10.Parent or v10.Parent;
                v9.Maid:GiveTask(v12);
                v9.AllParticles[v12] = true;
            end;
        end;
        v9:_setCompatibility();
        return;
    end;
end;
v0.Run = function(v13) --[[ Line: 60 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    for v14, _ in pairs(v13.AllParticles) do
        v14:Emit(3);
        v14.Enabled = true;
    end;
    wait(v0.Cooldown);
    for v16, _ in pairs(v13.AllParticles) do
        v16.Enabled = false;
    end;
end;
return v0;