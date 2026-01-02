local v0 = {};
local l_SoundService_0 = game:GetService("SoundService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(l_ReplicatedStorage_0.Sonar)("InstanceUtils");
v0.PlayLocalSound = function(_, v5) --[[ Line: 14 ]] --[[ Name: PlayLocalSound ]]
    -- upvalues: l_SoundService_0 (copy)
    local v6 = v5:Clone();
    v6.SoundId = v6:GetAttribute("SoundId") or v6.SoundId;
    v6.SoundGroup = v5.SoundGroup;
    v6.Parent = l_SoundService_0;
    v6:Play();
    v6.Ended:Connect(function() --[[ Line: 21 ]]
        -- upvalues: v6 (copy)
        v6:Destroy();
    end);
end;
v0.PlaySoundAtLocation = function(v7, v8) --[[ Line: 27 ]] --[[ Name: PlaySoundAtLocation ]]
    -- upvalues: v3 (copy)
    local v9 = v3.Create("Attachment", {
        Name = "SoundAttachment", 
        CFrame = CFrame.new(v8), 
        Parent = workspace.Terrain
    });
    local v10 = v7:Clone();
    v10.Parent = v9;
    v10:Play();
    v10.Ended:Connect(function() --[[ Line: 39 ]]
        -- upvalues: v9 (copy)
        v9:Destroy();
    end);
end;
return v0;