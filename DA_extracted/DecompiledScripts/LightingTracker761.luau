local l_Lighting_0 = game:GetService("Lighting");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0(script.AllWorlds);
local v5 = l_Sonar_0(script.CameraFilters);
local v6 = l_Sonar_0("EventService");
local v7 = l_Sonar_0("FullscreenFrame");
local v8 = l_Sonar_0("GameUtils");
local v9 = l_Sonar_0("PlayerWrapper");
local v10 = l_Sonar_0("SettingsUtils");
local v11 = l_Sonar_0("SituationFrame");
local v12 = l_Sonar_0("SoundClient");
local v13 = l_Sonar_0("Table");
local v14 = l_Sonar_0("WorldService");
local v15 = l_Sonar_0("Signal");
local v16 = {
    ClockTime = true
};
local v17 = {
    MoonAngularSize = true, 
    SunAngularSize = true
};
local v18 = v14.GetWorldName();
local l_script_FirstChild_0 = script:FindFirstChild(v18);
assert(l_script_FirstChild_0, "No data found for world.");
local v20 = l_Sonar_0(l_script_FirstChild_0);
local v21 = v13.Merge(v13.DeepCopy(v20), v13.Merge(v5, v4));
local v22 = false;
if v6.EventEnabled() then
    for _, v24 in v6.GetCurrentEvents() do
        if v21[v24] then
            v22 = v21[v24].DisableDayNight;
            break;
        end;
    end;
end;
local l_MusicPlaylists_0 = script:WaitForChild("MusicPlaylists");
for _, v27 in v21 do
    if v27.MusicPlaylist and typeof(v27.MusicPlaylist) == "table" then
        local l_Folder_0 = Instance.new("Folder");
        l_Folder_0.Name = v27.MusicPlaylist.Name;
        l_Folder_0.Parent = l_MusicPlaylists_0;
        for _, v30 in v27.MusicPlaylist.Tracks do
            local l_Sound_0 = Instance.new("Sound");
            l_Sound_0.SoundId = "";
            l_Sound_0.Volume = 0;
            l_Sound_0.PlaybackSpeed = v30.PlaybackSpeed or 1;
            l_Sound_0:SetAttribute("SoundId", v30.SoundId or "");
            l_Sound_0:SetAttribute("ActualVolume", v30.Volume or 0.5);
            l_Sound_0:AddTag("AmbienceSound");
            l_Sound_0.Parent = l_Folder_0;
        end;
        v27.MusicPlaylist = l_Folder_0.Name;
    end;
end;
for _, v33 in l_MusicPlaylists_0:GetChildren() do
    v12.AddPlaylist(v33.Name, v33);
end;
local v34 = {
    BaseModeData = v20, 
    ForcedOn = {}, 
    ForcedOff = {}, 
    LightingModeChanged = v15.new()
};
local v35 = {};
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local v37 = v9.GetClient();
local v38 = nil;
v34.forceLightingMode = function(v39, v40) --[[ Line: 110 ]] --[[ Name: forceLightingMode ]]
    -- upvalues: v34 (copy)
    v34.ForcedOn[v39] = v40 == "On";
    v34.ForcedOff[v39] = v40 == "Off";
    v34.setLightingMode(v39, false);
end;
v34.isLightingModeValid = function(v41) --[[ Line: 116 ]] --[[ Name: isLightingModeValid ]]
    -- upvalues: v21 (copy)
    return v21[v41];
end;
v34.setLightingMode = function(v42, v43, v44, v45) --[[ Line: 120 ]] --[[ Name: setLightingMode ]]
    -- upvalues: v34 (copy), v11 (copy), v35 (copy), v21 (copy)
    if not v34.isLightingModeValid(v42) then
        warn(v42, "is not a valid lighting mode. Did you define it?");
        return;
    else
        if v34.ForcedOn[v42] then
            v43 = true;
        elseif v34.ForcedOff[v42] then
            v43 = false;
        end;
        v11.SetSituationState(v42, v43);
        local v46 = v35[v42];
        v35[v42] = v43;
        if not v44 and v43 ~= v46 then
            if v43 and v21[v42].OnStart then
                v21[v42].OnStart();
            elseif not v43 and v21[v42].OnStop then
                v21[v42].OnStop();
            end;
            v34.refreshLighting(v45);
        end;
        v34.LightingModeChanged:Fire();
        return;
    end;
end;
v34.DisableAllStates = function() --[[ Line: 175 ]] --[[ Name: DisableAllStates ]]
    -- upvalues: v35 (copy), v34 (copy)
    for v47 in v35 do
        if v47 ~= "Default" then
            v35[v47] = false;
        end;
    end;
    v34.refreshLighting(true);
end;
v34.setSettingDynamically = function(v48, v49, v50, v51) --[[ Line: 186 ]] --[[ Name: setSettingDynamically ]]
    -- upvalues: v21 (copy), v34 (copy)
    local v52 = v21[v48][v49][v50];
    v21[v48][v49][v50] = v51;
    local v53 = typeof(v51) == "Color3";
    local v54 = typeof(v51) == "number";
    if v53 then
        local l_R_0 = v51.R;
        local l_G_0 = v51.G;
        local l_B_0 = v51.B;
        local l_R_1 = v52.R;
        local l_G_1 = v52.G;
        local l_B_1 = v52.B;
        if math.abs(l_R_0 - l_R_1) > 0.01 or math.abs(l_G_0 - l_G_1) > 0.01 or math.abs(l_B_0 - l_B_1) > 0.01 then
            v34.refreshLighting();
            return;
        end;
    elseif v54 and math.abs(v51 - v52) > 0.01 then
        v34.refreshLighting();
    end;
end;
v34.getLightingModeEnabled = function(v61) --[[ Line: 204 ]] --[[ Name: getLightingModeEnabled ]]
    -- upvalues: v35 (copy)
    return v35[v61];
end;
v34.getDefaultProperty = function(v62, v63, v64) --[[ Line: 208 ]] --[[ Name: getDefaultProperty ]]
    -- upvalues: v20 (copy)
    return v20[v62][v63][v64];
end;
v34.updateMusic = function(v65) --[[ Line: 212 ]] --[[ Name: updateMusic ]]
    -- upvalues: v12 (copy)
    if v65.MusicPlaylist then
        local v66 = v12.GetPlaylist(v65.MusicPlaylist);
        if v66 and v66.IsPlaying then
            return;
        else
            v12:ForcePlaylist(v65.MusicPlaylist, true, 6);
            return;
        end;
    else
        v12.StartMusic(3);
        return;
    end;
end;
local v67 = nil;
v34.updateAmbience = function(v68) --[[ Line: 225 ]] --[[ Name: updateAmbience ]]
    -- upvalues: v67 (ref), l_TweenService_0 (copy)
    local l_Ambience_0 = v68.Ambience;
    if l_Ambience_0 then
        if v67 then
            if v67 ~= l_Ambience_0 then
                l_TweenService_0:Create(v67, TweenInfo.new(1), {
                    Volume = 0
                }):Play();
                l_TweenService_0:Create(l_Ambience_0, TweenInfo.new(1), {
                    Volume = l_Ambience_0:GetAttribute("OriginalVolume") or 1
                }):Play();
            end;
        else
            l_TweenService_0:Create(l_Ambience_0, TweenInfo.new(1), {
                Volume = l_Ambience_0:GetAttribute("OriginalVolume") or 1
            }):Play();
        end;
    elseif v67 then
        l_TweenService_0:Create(v67, TweenInfo.new(1), {
            Volume = 0
        }):Play();
    end;
    v67 = l_Ambience_0;
    if v67 and not v67.Playing then
        v67:Play();
    end;
end;
v34.updateOverlay = function(v70) --[[ Line: 257 ]] --[[ Name: updateOverlay ]]
    -- upvalues: v38 (ref), v7 (copy)
    local l_LightingOverlay_0 = v70.LightingOverlay;
    if l_LightingOverlay_0 then
        if v38 then
            if v38 ~= l_LightingOverlay_0 then
                v7.CloseOverlay(v38);
                v7.OpenOverlay(l_LightingOverlay_0);
            end;
        else
            v7.OpenOverlay(l_LightingOverlay_0);
        end;
    elseif v38 then
        v7.CloseOverlay(v38);
    end;
    v38 = l_LightingOverlay_0;
end;
v34.refreshLighting = function(v72) --[[ Line: 278 ]] --[[ Name: refreshLighting ]]
    -- upvalues: v35 (copy), v21 (copy), v34 (copy)
    local v73 = {};
    local v74 = {};
    for v75, v76 in pairs(v35) do
        local v77 = v21[v75];
        if v76 then
            v74[#v74 + 1] = {
                name = v75, 
                data = v77
            };
        end;
    end;
    table.sort(v74, function(v78, v79) --[[ Line: 290 ]]
        return v78.data.Priority < v79.data.Priority;
    end);
    for _, v81 in pairs(v74) do
        local l_data_0 = v81.data;
        for v83, v84 in pairs(l_data_0) do
            if typeof(v84) ~= "table" then
                v73[v83] = v84;
            else
                v73[v83] = v73[v83] or {};
                for v85, v86 in pairs(v84) do
                    v73[v83][v85] = v86;
                end;
            end;
        end;
    end;
    v34.updateOverlay(v73);
    v34.updateMusic(v73);
    v34.updateAmbience(v73);
    v34.updateLighting(v73, v72);
end;
local v87 = {};
local function v90(v88) --[[ Line: 314 ]] --[[ Name: getOrMakeTerrainValue ]]
    -- upvalues: v87 (copy)
    local v89 = v87[v88];
    if v89 then
        return v89;
    else
        if table.find({
            "WaterReflectance", 
            "WaterTransparency", 
            "WaterWaveSize", 
            "WaterWaveSpeed"
        }, v88) then
            v89 = Instance.new("NumberValue");
            v89.Value = workspace.Terrain[v88];
            v89.Changed:Connect(function() --[[ Line: 323 ]]
                -- upvalues: v88 (ref), v89 (ref)
                workspace.Terrain[v88] = v89.Value;
            end);
        elseif table.find({
            "WaterColor"
        }, v88) then
            v89 = Instance.new("Color3Value");
            v89.Value = workspace.Terrain[v88];
            v89.Changed:Connect(function() --[[ Line: 329 ]]
                -- upvalues: v88 (ref), v89 (ref)
                workspace.Terrain[v88] = v89.Value;
            end);
        else
            v88 = Enum.Material[v88];
            v89 = Instance.new("Color3Value");
            v89.Value = workspace.Terrain:GetMaterialColor(v88);
            v89.Changed:Connect(function() --[[ Line: 336 ]]
                -- upvalues: v88 (ref), v89 (ref)
                workspace.Terrain:SetMaterialColor(v88, v89.Value);
            end);
        end;
        return v89;
    end;
end;
local function v109(v91, v92, v93) --[[ Line: 344 ]] --[[ Name: applyValues ]]
    -- upvalues: v16 (copy), l_TweenService_0 (copy), v90 (copy), v17 (copy)
    local v94 = v91.Name == "Terrain";
    local v95 = v91.Name == "Sky";
    if not v94 and not v95 then
        for v96, v97 in pairs(v92) do
            local l_v93_0 = v93;
            if v16[v96] then
                l_v93_0 = 0;
            end;
            do
                local l_l_v93_0_0 = l_v93_0;
                task.defer(function() --[[ Line: 354 ]]
                    -- upvalues: l_TweenService_0 (ref), v91 (copy), l_l_v93_0_0 (ref), v96 (copy), v97 (copy)
                    l_TweenService_0:Create(v91, TweenInfo.new(l_l_v93_0_0), {
                        [v96] = v97
                    }):Play();
                end);
            end;
        end;
        return;
    elseif v94 then
        for v100, v101 in pairs(v92) do
            local v102 = v90(v100);
            l_TweenService_0:Create(v102, TweenInfo.new(v93), {
                Value = v101
            }):Play();
        end;
        return;
    else
        if v95 then
            local v103 = nil;
            for v104, v105 in pairs(v92) do
                if v91[v104] == v105 then
                    v103 = true;
                end;
                if v17[v104] and v103 then
                    l_TweenService_0:Create(v91, TweenInfo.new(v93), {
                        [v104] = v105
                    }):Play();
                else
                    v91[v104] = v105;
                end;
            end;
            if not v103 then
                local v106 = v91:Clone();
                task.defer(function() --[[ Line: 378 ]]
                    -- upvalues: v106 (copy), v91 (copy), v92 (copy), l_TweenService_0 (ref), v93 (copy)
                    v106.Parent = game.Lighting;
                    v91:Destroy();
                    for _, v108 in pairs(v92) do
                        l_TweenService_0:Create(v106, TweenInfo.new(v93), {
                            Value = v108
                        }):Play();
                    end;
                end);
            end;
        end;
        return;
    end;
end;
v34.updateLighting = function(v110, v111) --[[ Line: 391 ]] --[[ Name: updateLighting ]]
    -- upvalues: v10 (copy), l_LocalPlayer_0 (copy), v109 (copy)
    debug.profilebegin("Lighting Update");
    local v112 = v111 and 0 or v110.TweenTime or 0;
    if not v10.GetSetting(l_LocalPlayer_0, "GlobalShadows") then
        v112 = 0;
    end;
    for v113, v114 in pairs(v110) do
        if v113 == "Lighting" then
            v109(game.Lighting, v114, v112);
        elseif game.Lighting:FindFirstChild(v113) then
            v109(game.Lighting[v113], v114, v112);
        elseif v113 == "Terrain" then
            v109(workspace.Terrain, v114, v112);
        elseif v113 == "Clouds" then
            v109(workspace.Terrain.Clouds, v114, v112);
        elseif v113 == "Sky" then
            v109(game.Lighting.Sky, v114, v112);
        end;
    end;
    debug.profileend();
end;
for v115, v116 in pairs(v21) do
    v116.Name = v115;
    if v116.Ambience and typeof(v116.Ambience) == "string" then
        v116.Ambience = game:GetService("SoundService"):FindFirstChild(v116.Ambience);
    end;
end;
v34.setLightingMode("Default", true);
local function v130(v117, v118, v119) --[[ Line: 424 ]] --[[ Name: isPositionInTrigger ]]
    local l_SpecialMesh_0 = v118:FindFirstChildOfClass("SpecialMesh");
    local v121 = "";
    local l_Size_0 = v118.Size;
    if l_SpecialMesh_0 then
        v121 = l_SpecialMesh_0.MeshType.Name;
        l_Size_0 = l_Size_0 * l_SpecialMesh_0.Scale;
    else
        v121 = v118.Shape.Name;
    end;
    if v119 then
        l_Size_0 = l_Size_0 * v119;
    end;
    if v121 == "Ball" or v121 == "Sphere" then
        return (v117 - v118.Position).Magnitude <= l_Size_0.X / 2;
    elseif v121 == "Cylinder" then
        local v123 = Vector3.new(v117.X, v118.Position.Y, v117.Z);
        local v124 = false;
        if v117.Y <= v118.Position.Y + l_Size_0.X / 2 then
            v124 = v117.Y >= v118.Position.Y - l_Size_0.X / 2;
        end;
        local v125 = false;
        if (v123 - v118.Position).Magnitude <= l_Size_0.Z / 2 then
            v125 = v124;
        end;
        return v125;
    else
        local v126 = v118.CFrame:ToObjectSpace(CFrame.new(v117));
        local v127 = math.abs(v126.X) <= l_Size_0.X / 2;
        local v128 = math.abs(v126.Y) <= l_Size_0.Y / 2;
        local v129 = math.abs(v126.Z) <= l_Size_0.Z / 2;
        return v127 and v128 and v129;
    end;
end;
v34.AddLightingMode = function(v131, v132) --[[ Line: 460 ]] --[[ Name: AddLightingMode ]]
    -- upvalues: v34 (copy), v21 (copy)
    if v34.isLightingModeValid(v131) then
        for v133, v134 in pairs(v132) do
            v21[v131][v133] = v134;
        end;
        return;
    else
        v132.Name = v131;
        v21[v131] = v132;
        return;
    end;
end;
task.spawn(function() --[[ Line: 471 ]]
    -- upvalues: v21 (copy), v8 (copy), v22 (ref), l_ReplicatedStorage_0 (copy), v34 (copy), v37 (copy), v130 (copy)
    for _, v136 in pairs(v21) do
        if v136.Ambience then
            if typeof(v136.Ambience) == "table" then
                local l_Sound_1 = Instance.new("Sound");
                l_Sound_1.Looped = true;
                for v138, v139 in v136.Ambience do
                    l_Sound_1[v138] = v139;
                end;
                l_Sound_1.Parent = game:GetService("SoundService");
                v136.Ambience = l_Sound_1;
            end;
            if typeof(v136.Ambience) == "Instance" and v136.Ambience.ClassName == "Sound" and not v136.Ambience:GetAttribute("OriginalVolume") then
                v136.Ambience:SetAttribute("OriginalVolume", v136.Ambience.Volume);
                v136.Ambience.Volume = 0;
                v136.Ambience:Play();
            end;
        end;
    end;
    if v8.HasDayNightCycle() and not v22 then
        local v140 = l_ReplicatedStorage_0:WaitForChild("TimeOfDayFolder", 9000000000);
        local function v142(v141) --[[ Line: 498 ]] --[[ Name: TimeFound ]]
            -- upvalues: v34 (ref)
            v141:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 499 ]]
                -- upvalues: v34 (ref), v141 (copy)
                v34.setLightingMode(v141.Name, v141.Value);
            end);
            v34.setLightingMode(v141.Name, v141.Value);
        end;
        v140.ChildAdded:Connect(v142);
        for _, v144 in ipairs(v140:GetChildren()) do
            v144:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 499 ]]
                -- upvalues: v34 (ref), v144 (copy)
                v34.setLightingMode(v144.Name, v144.Value);
            end);
            v34.setLightingMode(v144.Name, v144.Value);
        end;
    end;
    local l_WeatherSettings_0 = l_ReplicatedStorage_0:WaitForChild("WeatherSettings");
    local function v147(v146) --[[ Line: 512 ]] --[[ Name: WeatherSettingAdded ]]
        -- upvalues: v34 (ref)
        v146:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 513 ]]
            -- upvalues: v34 (ref), v146 (copy)
            v34.setLightingMode(v146.Name, v146.Value);
        end);
        v34.setLightingMode(v146.Name, v146.Value);
    end;
    l_WeatherSettings_0.ChildAdded:Connect(v147);
    for _, v149 in ipairs(l_WeatherSettings_0:GetChildren()) do
        v149:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 513 ]]
            -- upvalues: v34 (ref), v149 (copy)
            v34.setLightingMode(v149.Name, v149.Value);
        end);
        v34.setLightingMode(v149.Name, v149.Value);
    end;
    local function v172() --[[ Line: 523 ]] --[[ Name: LightingZonesFolderAdded ]]
        -- upvalues: v8 (ref), v21 (ref), v37 (ref), v130 (ref), v34 (ref)
        local v150 = v8.GetWorkspaceInteraction("LightingZones");
        local v151 = {};
        for v152, v153 in pairs(v21) do
            if v152 ~= "Default" then
                local v154 = {};
                for _, v156 in v150:GetChildren() do
                    if v156.Name == v152 then
                        table.insert(v154, v156);
                    end;
                end;
                if next(v154) then
                    for v157, v158 in v154 do
                        local l_v152_0 = v152;
                        if v157 > 1 then
                            l_v152_0 = l_v152_0 .. v157;
                        end;
                        v21[l_v152_0] = v153;
                        local v160 = {};
                        local function v162(v161) --[[ Line: 551 ]] --[[ Name: addObjectToParts ]]
                            -- upvalues: v160 (copy)
                            if not v161:IsA("BasePart") then
                                return;
                            else
                                v160[v161] = true;
                                return;
                            end;
                        end;
                        local function v164(v163) --[[ Line: 558 ]] --[[ Name: removeObjectFromParts ]]
                            -- upvalues: v160 (copy)
                            v160[v163] = nil;
                        end;
                        for _, v166 in ipairs(v158:GetDescendants()) do
                            if v166:IsA("BasePart") then
                                v160[v166] = true;
                            end;
                        end;
                        v158.DescendantAdded:Connect(v162);
                        v158.DescendantRemoving:Connect(v164);
                        v151[l_v152_0] = {
                            ZoneFolder = v158, 
                            Active = false, 
                            Parts = v160
                        };
                    end;
                end;
            end;
        end;
        while task.wait(0.25) do
            for v167, v168 in pairs(v151) do
                local v169 = v37.PrimaryPart and v37.PrimaryPart.Position or Vector3.new(0, 0, 0, 0);
                local v170 = false;
                if v168.ZoneFolder then
                    if v168.Active and v168.ActivePart and v168.ActivePart.Parent and v130(v169, v168.ActivePart) then
                        v170 = true;
                    end;
                    if not v170 then
                        v168.ActivePart = nil;
                        for v171 in pairs(v168.Parts) do
                            if v130(v169, v171) then
                                v168.ActivePart = v171;
                                v170 = true;
                                break;
                            end;
                        end;
                    end;
                    v168.Active = v170;
                    v34.setLightingMode(v167, v168.Active);
                    if not v168.IsTimeOfDayZone then
                        task.wait(0.25);
                    end;
                end;
            end;
        end;
    end;
    local l_Interactions_0 = workspace:WaitForChild("Interactions");
    if l_Interactions_0:FindFirstChild("LightingZones") then
        task.spawn(v172);
        return;
    else
        l_Interactions_0.ChildAdded:Connect(function(v174) --[[ Line: 612 ]]
            -- upvalues: v172 (copy)
            if v174.Name ~= "LightingZones" then
                return;
            else
                task.spawn(v172);
                return;
            end;
        end);
        return;
    end;
end);
for _, v176 in ipairs({
    "ColorCorrection", 
    "Blur", 
    "SunRays", 
    "Bloom", 
    "DepthOfField"
}) do
    local l_l_Lighting_0_FirstChildOfClass_0 = l_Lighting_0:FindFirstChildOfClass(v176 .. "Effect");
    if l_l_Lighting_0_FirstChildOfClass_0 and not l_l_Lighting_0_FirstChildOfClass_0.Enabled then
        l_l_Lighting_0_FirstChildOfClass_0.Enabled = v21.Default[v176] ~= nil;
    end;
end;
if v6.EventEnabled() then
    for _, v179 in v6.GetCurrentEvents() do
        if v21[v179] then
            v34.setLightingMode(v179, true);
            break;
        end;
    end;
end;
return v34;