local v0 = {};
v0.__index = v0;
v0.Cooldown = 12;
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
local _ = function(v9, _) --[[ Line: 35 ]] --[[ Name: getLifetime ]]
    return v9.Lifetime;
end;
v0._attachmentAdded = function(v12, v13) --[[ Line: 49 ]] --[[ Name: _attachmentAdded ]]
    -- upvalues: v3 (copy), v2 (copy)
    if not table.find(v3, v13.Name) then
        return;
    elseif v12.AttachmentsFound[v13] then
        return;
    else
        v12.AttachmentsFound[v13] = true;
        for _, v15 in pairs(v12.FlairData.Effects:GetChildren()) do
            if v15:IsA("ParticleEmitter") then
                v15 = v15:Clone();
                v15.Size = v2.GetParticleSize(v15, v12.SizeMultiplier);
                v15.Speed = v2.GetParticleSpeed(v15, v12.SizeMultiplier);
                local l_v15_0 = v15;
                local _ = v12.SizeMultiplier;
                v15.Lifetime = l_v15_0.Lifetime;
                v15.Enabled = false;
                v15.Parent = v15:GetAttribute("ParentAttachment") and v13 or v13.Parent;
                v12.Maid:GiveTask(v15);
                v12.AllParticles[v15] = true;
            end;
        end;
        v12:_setCompatibility();
        return;
    end;
end;
v0.Run = function(v18) --[[ Line: 77 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    for v19, _ in pairs(v18.AllParticles) do
        v19:Emit(3);
        v19.Enabled = true;
    end;
    wait(v0.Cooldown);
    for v21, _ in pairs(v18.AllParticles) do
        v21.Enabled = false;
    end;
end;
return v0;