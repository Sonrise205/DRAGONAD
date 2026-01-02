local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("GuiManager");
local v7 = l_Sonar_0("InputTypeDetector");
local v8 = l_Sonar_0("MathUtils");
local _ = l_Sonar_0("Constants");
local v10 = {
    Sandstorm = "rbxassetid://17672368027", 
    KiriFog = "rbxassetid://77799913113051", 
    Burn = "rbxassetid://12474432270", 
    Poison = "http://www.roblox.com/asset/?id=5637205310", 
    Bleed = "http://www.roblox.com/asset/?id=5626153715", 
    Explosion = "rbxassetid://12474432270", 
    TunnelVision = "rbxassetid://12481804981", 
    BossFreeze_Lobby = "rbxassetid://8634086122", 
    BossFreeze_Grassland = "rbxassetid://8634086601", 
    BossFreeze_Jungle = "rbxassetid://8634086307", 
    BossFreeze_Volcano = "rbxassetid://9595054103", 
    BossFreeze_Tundra = "rbxassetid://14761403842", 
    BossFreeze_Ocean = "rbxassetid://10377629281", 
    BossFreeze_Desert = "rbxassetid://17756184907", 
    BossFreeze_Fantasy = "rbxassetid://10981028306", 
    BossFreeze_Toxic = "rbxassetid://8634085925", 
    BossFreeze_Prehistoric = "rbxassetid://8917952314", 
    ParanoxFire = "rbxassetid://12474432270", 
    ParanoxFireDeadly = "rbxassetid://12474432270"
};
local v11 = {
    EruptionAmbience = "rbxassetid://245537790", 
    BlizzardAmbience = "rbxassetid://6670282148"
};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local l_FullscreenFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("FullscreenFrame");
local v15 = {};
for v16, v17 in pairs(v11) do
    local v18 = l_ReplicatedStorage_0.Assets.Audio.Ambience[v16];
    v18:GetPropertyChangedSignal("Volume"):Once(function() --[[ Line: 62 ]]
        -- upvalues: v18 (copy), v17 (copy)
        v18.SoundId = v17;
    end);
    v18.Parent = l_SoundService_0;
end;
local function v28(v19, v20, v21, v22) --[[ Line: 68 ]] --[[ Name: tweenOverlay ]]
    -- upvalues: l_TweenService_0 (copy)
    local v23 = TweenInfo.new(v20 or 1);
    if table.find({
        "ImageLabel", 
        "ImageButton"
    }, v19.ClassName) then
        local v24 = l_TweenService_0:Create(v19, v23, {
            ImageTransparency = v21
        });
        if v22 then
            v24.Completed:Once(function() --[[ Line: 73 ]]
                -- upvalues: v22 (copy), v19 (copy)
                v22(v19, v19);
            end);
        end;
        v24:Play();
        return;
    else
        for v25, v26 in v19:GetChildren() do
            local v27 = l_TweenService_0:Create(v26, v23, {
                ImageTransparency = v21
            });
            if v25 == 1 and v22 then
                v27.Completed:Once(function() --[[ Line: 82 ]]
                    -- upvalues: v22 (copy), v26 (copy), v19 (copy)
                    v22(v26, v19);
                end);
            end;
            v27:Play();
        end;
        return;
    end;
end;
local function _(v29, v30) --[[ Line: 92 ]] --[[ Name: openOverlay ]]
    -- upvalues: v15 (copy), v28 (copy)
    if v15[v29] then
        return;
    else
        v29.Visible = true;
        v28(v29, v30, 0);
        v15[v29] = true;
        return;
    end;
end;
local function _(v32, v33) --[[ Line: 102 ]] --[[ Name: closeOverlay ]]
    -- upvalues: v15 (copy), v28 (copy)
    if not v15[v32] then
        return;
    else
        v28(v32, v33, 1, function(v34, v35) --[[ Line: 106 ]]
            if v34.ImageTransparency ~= 1 then
                return;
            else
                v35.Visible = false;
                return;
            end;
        end);
        v15[v32] = nil;
        return;
    end;
end;
local function v41() --[[ Line: 116 ]] --[[ Name: closeAllOverlays ]]
    -- upvalues: v15 (copy), v28 (copy)
    for _, v38 in pairs(v15) do
        if v15[v38] then
            v28(v38, nil, 1, function(v39, v40) --[[ Line: 106 ]]
                if v39.ImageTransparency ~= 1 then
                    return;
                else
                    v40.Visible = false;
                    return;
                end;
            end);
            v15[v38] = nil;
        end;
    end;
end;
v0.OpenOverlay = function(v42) --[[ Line: 123 ]] --[[ Name: OpenOverlay ]]
    -- upvalues: l_FullscreenFrame_0 (copy), v15 (copy), v28 (copy)
    local l_l_FullscreenFrame_0_FirstChild_0 = l_FullscreenFrame_0:FindFirstChild(v42);
    if not l_l_FullscreenFrame_0_FirstChild_0 then
        return;
    elseif v15[l_l_FullscreenFrame_0_FirstChild_0] then
        return;
    else
        l_l_FullscreenFrame_0_FirstChild_0.Visible = true;
        v28(l_l_FullscreenFrame_0_FirstChild_0, nil, 0);
        v15[l_l_FullscreenFrame_0_FirstChild_0] = true;
        return;
    end;
end;
v0.CloseOverlay = function(v44) --[[ Line: 132 ]] --[[ Name: CloseOverlay ]]
    -- upvalues: l_FullscreenFrame_0 (copy), v15 (copy), v28 (copy)
    local l_l_FullscreenFrame_0_FirstChild_1 = l_FullscreenFrame_0:FindFirstChild(v44);
    if not l_l_FullscreenFrame_0_FirstChild_1 then
        return;
    elseif not v15[l_l_FullscreenFrame_0_FirstChild_1] then
        return;
    else
        v28(l_l_FullscreenFrame_0_FirstChild_1, nil, 1, function(v46, v47) --[[ Line: 106 ]]
            if v46.ImageTransparency ~= 1 then
                return;
            else
                v47.Visible = false;
                return;
            end;
        end);
        v15[l_l_FullscreenFrame_0_FirstChild_1] = nil;
        return;
    end;
end;
v0.CloseAllOverlays = v41;
v0.GetOverlay = function(v48) --[[ Line: 144 ]] --[[ Name: GetOverlay ]]
    -- upvalues: l_FullscreenFrame_0 (copy)
    return l_FullscreenFrame_0:FindFirstChild(v48);
end;
local _ = function(v49) --[[ Line: 149 ]] --[[ Name: count ]]
    local v50 = 0;
    for _, _ in pairs(v49) do
        v50 = v50 + 1;
    end;
    return v50;
end;
v6.AddFrame(l_FullscreenFrame_0, {
    TweenAnimation = false, 
    OpenPosition = l_FullscreenFrame_0.Position, 
    Overlay = true
});
local function v54(v55, v56) --[[ Line: 166 ]] --[[ Name: assignImage ]]
    -- upvalues: v54 (copy)
    if table.find({
        "ImageLabel", 
        "ImageButton"
    }, v55.ClassName) then
        v55.Image = v56;
    end;
    for _, v58 in v55:GetChildren() do
        v54(v58, v56);
    end;
end;
for _, v60 in ipairs(l_FullscreenFrame_0:GetChildren()) do
    v54(v60, v10[v60.Name] or "");
end;
local v61, v62 = workspace.CurrentCamera.CFrame:ToOrientation();
game:GetService("RunService").Heartbeat:Connect(function() --[[ Line: 179 ]]
    -- upvalues: v7 (copy), v8 (copy), v61 (ref), v62 (ref), v15 (copy)
    if v7.IsMobileInputType() then
        return;
    else
        local v63, v64 = workspace.CurrentCamera.CFrame:ToOrientation();
        local v65 = v8.normalizeAngle(v61 - v63);
        local v66 = v8.normalizeAngle(v62 - v64);
        v61 = v63;
        v62 = v64;
        local l_v15_0 = v15;
        local v68 = 0;
        for _, _ in pairs(l_v15_0) do
            v68 = v68 + 1;
        end;
        local l_v68_0 = v68;
        l_v15_0 = 1;
        for v72, _ in pairs(v15) do
            local l_sin_0 = math.sin;
            local l_cos_0 = math.cos;
            if l_v15_0 % 2 == 0 then
                l_sin_0 = math.cos;
                l_cos_0 = math.sin;
            end;
            local v76 = tick() * 1;
            local v77 = (v66 + l_sin_0(v76) * 0.1) * 0.1;
            local v78 = (v65 + l_cos_0(v76) * 0.1) * 0.1;
            local v79 = v8.map(l_v15_0, 0, l_v68_0, 0.1, 0.5);
            v72.Position = v72.Position:lerp(UDim2.fromScale(math.clamp(0.5 + v77, 0.475, 0.525), (math.clamp(0.5 + v78, 0.475, 0.525))), v79);
            l_v15_0 = l_v15_0 + 1;
        end;
        return;
    end;
end);
return v0;