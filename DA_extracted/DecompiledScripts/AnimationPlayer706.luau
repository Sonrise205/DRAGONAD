local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("Signal");
local v1 = {};
v1.__index = v1;
v1.ClassName = "AnimationPlayer";
local v2 = {
    Dragon = {
        Bite = Enum.AnimationPriority.Action4, 
        AFK = Enum.AnimationPriority.Action3, 
        Run = Enum.AnimationPriority.Action2, 
        Jump = Enum.AnimationPriority.Action2, 
        FlyForward = Enum.AnimationPriority.Action3, 
        FlyIdle = Enum.AnimationPriority.Action, 
        Glide = Enum.AnimationPriority.Action2, 
        Dive = Enum.AnimationPriority.Action3, 
        Walk = Enum.AnimationPriority.Movement, 
        Idle = Enum.AnimationPriority.Idle, 
        Flap = Enum.AnimationPriority.Action2, 
        Spin = Enum.AnimationPriority.Action4, 
        Breath = Enum.AnimationPriority.Action4, 
        Core = Enum.AnimationPriority.Core
    }, 
    Mob = {
        Attack1 = Enum.AnimationPriority.Action3, 
        Attack2 = Enum.AnimationPriority.Action3, 
        AoE = Enum.AnimationPriority.Action4
    }, 
    Boss = {
        SpinAttack = Enum.AnimationPriority.Action4, 
        Attack = Enum.AnimationPriority.Action3
    }
};
v1.new = function(v3, v4) --[[ Line: 55 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v2 (copy), v0 (copy)
    local v5 = setmetatable({}, v1);
    v5.Humanoid = v3 or error("No Humanoid");
    v5.Tracks = {};
    v5.FadeTime = 0.1;
    v5.Priorities = v4 and v2[v4];
    v5.TrackPlayed = v0.new();
    return v5;
end;
v1.ClearAllTracks = function(v6) --[[ Line: 74 ]] --[[ Name: ClearAllTracks ]]
    for v7, _ in pairs(v6.Tracks) do
        v6.Tracks[v7] = nil;
    end;
    return v6;
end;
v1.RemoveTrack = function(v9, v10) --[[ Line: 81 ]] --[[ Name: RemoveTrack ]]
    if v9.Tracks[v10] ~= nil then
        v9.Tracks[v10]:Destroy();
    end;
    v9.Tracks[v10] = nil;
    return v9;
end;
v1.WithAnimation = function(v11, v12) --[[ Line: 90 ]] --[[ Name: WithAnimation ]]
    v11.Tracks[v12.Name] = v11.Humanoid:LoadAnimation(v12);
    if v11.Priorities and v11.Priorities[v12.Name] then
        v11.Tracks[v12.Name].Priority = v11.Priorities[v12.Name];
    end;
    return v11.Tracks[v12.Name];
end;
v1.AddAnimation = function(v13, v14, v15) --[[ Line: 101 ]] --[[ Name: AddAnimation ]]
    local l_Animation_0 = Instance.new("Animation");
    if tonumber(v15) then
        l_Animation_0.AnimationId = "http://www.roblox.com/Asset?ID=" .. tonumber(v15) or error("No AnimationId");
    else
        l_Animation_0.AnimationId = v15;
    end;
    l_Animation_0.Name = v14 or error("No name");
    return v13:WithAnimation(l_Animation_0);
end;
v1.GetTrack = function(v17, v18) --[[ Line: 116 ]] --[[ Name: GetTrack ]]
    if not v17.Tracks[v18] then

    end;
    return v17.Tracks[v18];
end;
v1.PlayTrack = function(v19, v20, v21, v22, v23, v24, v25) --[[ Line: 133 ]] --[[ Name: PlayTrack ]]
    v21 = v21 or v19.FadeTime;
    local l_v19_Track_0 = v19:GetTrack(v20);
    if not l_v19_Track_0 then
        return;
    else
        v25 = v25 or 0.2;
        if not l_v19_Track_0.IsPlaying then
            v19.TrackPlayed:Fire(v20, v21, v23, v24, v25);
            if v22 then
                v19:StopAllTracks(v25 or v21);
            end;
            l_v19_Track_0:Play(v21, v23, v24);
        end;
        return l_v19_Track_0;
    end;
end;
v1.StopTrack = function(v27, v28, v29) --[[ Line: 158 ]] --[[ Name: StopTrack ]]
    v29 = v29 or v27.FadeTime;
    local l_v27_Track_0 = v27:GetTrack(v28);
    if not l_v27_Track_0 then
        return;
    else
        l_v27_Track_0:Stop(v29);
        return l_v27_Track_0;
    end;
end;
v1.StopAllTracks = function(v31, v32) --[[ Line: 172 ]] --[[ Name: StopAllTracks ]]
    for v33, _ in pairs(v31.Tracks) do
        v31:StopTrack(v33, v32);
    end;
end;
v1.GetTracks = function(v35) --[[ Line: 178 ]] --[[ Name: GetTracks ]]
    return v35.Tracks;
end;
v1.Destroy = function(v36) --[[ Line: 182 ]] --[[ Name: Destroy ]]
    v36:StopAllTracks();
    setmetatable(v36, nil);
end;
return v1;