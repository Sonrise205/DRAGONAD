local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_SoundService_0 = game:GetService("SoundService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("MusicPlaylistClass");
local v7 = l_Sonar_0("SoundEffectsClass");
local v8 = l_Sonar_0("WorldService");
local v9 = l_Sonar_0("EventUtils");
local v10 = l_Sonar_0("Constants");
local l_Soundtrack_0 = v8.GetWorldFromName("Lobby").Soundtrack;
local _ = l_Players_0.LocalPlayer;
local v13 = nil;
local v14 = "";
local v15 = {};
local l_Soundtrack_1 = l_SoundService_0:WaitForChild("Soundtrack");
local v17 = true;
local v18 = v8.GetWorldFromName(v8.GetWorldName());
local function _() --[[ Line: 34 ]] --[[ Name: canStartPlaylist ]]
    -- upvalues: v17 (ref)
    return v17;
end;
v0.StartPlaylist = function(v20, v21, v22) --[[ Line: 40 ]] --[[ Name: StartPlaylist ]]
    -- upvalues: v17 (ref), v15 (copy), v13 (ref), v0 (copy), v14 (ref)
    if not v17 then
        return;
    else
        local v23 = v15[v20] or v15.World;
        if v23 == v13 then
            return;
        else
            v0.StopAllPlaylists(v22);
            v13 = v23;
            v14 = v20 or "World";
            v23:_play(v21);
            return;
        end;
    end;
end;
v0.StopAllPlaylists = function(v24) --[[ Line: 60 ]] --[[ Name: StopAllPlaylists ]]
    -- upvalues: v13 (ref), v14 (ref), v15 (copy)
    v13 = nil;
    v14 = "";
    for _, v26 in v15 do
        v26:_stop(v24);
    end;
end;
v0.ForcePlaylist = function(_, v28, v29, v30) --[[ Line: 72 ]] --[[ Name: ForcePlaylist ]]
    -- upvalues: v15 (copy), v0 (copy), v13 (ref), v14 (ref)
    local v31 = v15[v28] or v15.World;
    if not v31 then
        return;
    else
        v0.StopAllPlaylists(v30);
        v0.SetCanPlay(false);
        v13 = v31;
        v14 = v28 or "World";
        v31:_play(v29);
        return v31;
    end;
end;
v0.SetCanPlay = function(v32) --[[ Line: 92 ]] --[[ Name: SetCanPlay ]]
    -- upvalues: v10 (copy), v17 (ref)
    if v10.PreventCanPlayMusic then
        v32 = false;
    end;
    v17 = v32;
end;
v0.CanPlayMusic = function() --[[ Line: 101 ]] --[[ Name: CanPlayMusic ]]
    -- upvalues: v17 (ref)
    return v17;
end;
v0.StartMusic = function(v33) --[[ Line: 106 ]] --[[ Name: StartMusic ]]
    -- upvalues: v0 (copy)
    v0.SetCanPlay(true);
    v0.StartPlaylist(nil, nil, v33);
end;
v0.StopMusic = function(v34) --[[ Line: 112 ]] --[[ Name: StopMusic ]]
    -- upvalues: v0 (copy)
    v0.SetCanPlay(false);
    v0.StopAllPlaylists(v34);
end;
v0.AddPlaylist = function(v35, ...) --[[ Line: 118 ]] --[[ Name: AddPlaylist ]]
    -- upvalues: v15 (copy), v6 (copy)
    v15[v35] = v6.new(...);
end;
v0.CreatePlaylist = function(v36, ...) --[[ Line: 123 ]] --[[ Name: CreatePlaylist ]]
    -- upvalues: l_Soundtrack_1 (copy), v0 (copy)
    local l_Folder_0 = Instance.new("Folder");
    l_Folder_0.Name = v36;
    l_Folder_0.Parent = l_Soundtrack_1;
    v0.AddPlaylist(v36, l_Folder_0, ...);
end;
v0.GetPlaylist = function(v38) --[[ Line: 132 ]] --[[ Name: GetPlaylist ]]
    -- upvalues: v15 (copy)
    return v15[v38];
end;
v0.GetLastPlaylistName = function() --[[ Line: 137 ]] --[[ Name: GetLastPlaylistName ]]
    -- upvalues: v14 (ref)
    return v14;
end;
v0.CreateSoundThatLoadsWhenPlayed = function(v39, v40, v41, v42) --[[ Line: 142 ]] --[[ Name: CreateSoundThatLoadsWhenPlayed ]]
    -- upvalues: l_SoundService_0 (copy)
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.Name = v39;
    l_Sound_0.SoundGroup = l_SoundService_0:WaitForChild(v41);
    for v44, v45 in v40 do
        if v44 ~= "SoundId" then
            l_Sound_0[v44] = v45;
        end;
    end;
    l_Sound_0:SetAttribute("OriginalVolume", l_Sound_0.Volume);
    l_Sound_0.Parent = l_Sound_0.SoundGroup;
    if v42 then
        l_Sound_0.Volume = 0;
        l_Sound_0:Play();
        l_Sound_0:GetPropertyChangedSignal("Volume"):Once(function() --[[ Line: 160 ]]
            -- upvalues: l_Sound_0 (copy), v40 (copy)
            l_Sound_0.SoundId = v40.SoundId or "";
        end);
        return l_Sound_0;
    else
        l_Sound_0:GetPropertyChangedSignal("Playing"):Once(function() --[[ Line: 164 ]]
            -- upvalues: l_Sound_0 (copy), v40 (copy)
            l_Sound_0.SoundId = v40.SoundId or "";
        end);
        return l_Sound_0;
    end;
end;
v9.BindToTag("LazySound", function(v46) --[[ Line: 172 ]] --[[ Name: LazySoundAdded ]]
    local v47 = v46:GetAttribute("SoundId") or v46.SoundId;
    if v46.Playing and v46.Volume > 0 then
        v46.SoundId = v47;
        return;
    else
        v46:GetPropertyChangedSignal("Playing"):Once(function() --[[ Line: 177 ]]
            -- upvalues: v46 (copy), v47 (copy)
            v46.SoundId = v47;
        end);
        if v46.Playing then
            v46:GetPropertyChangedSignal("Volume"):Once(function() --[[ Line: 181 ]]
                -- upvalues: v46 (copy), v47 (copy)
                v46.SoundId = v47;
            end);
        end;
        return;
    end;
end);
v0.CreatePlaylist("World", v18.Soundtrack or l_Soundtrack_0);
v7.new(l_SoundService_0:WaitForChild("Effects"), "EffectsSound");
v7.new(l_SoundService_0:WaitForChild("Interface"), "InterfaceSound");
v7.new(l_SoundService_0:WaitForChild("Ambience"), "AmbienceSound");
for _, v49 in l_Soundtrack_1:GetChildren() do
    if v49 ~= l_Soundtrack_1.World then
        v0.AddPlaylist(v49.Name, v49);
    end;
end;
if l_SoundService_0:FindFirstChild("Soundtracks") then
    for _, v51 in l_SoundService_0.Soundtracks:GetChildren() do
        v0.AddPlaylist(v51.Name, v51);
    end;
end;
v0.StartPlaylist();
return v0;