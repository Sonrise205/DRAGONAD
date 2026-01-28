local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local v4 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Binder");
local v7 = l_Sonar_0("Maid");
local l_Firework_0 = l_ReplicatedStorage_0.Assets.Audio.Firework;
local l_FireworkAssets_0 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("FireworkAssets");
local l_Children_0 = l_FireworkAssets_0:WaitForChild("Variants"):GetChildren();
local _ = {};
v0.new = function(v12) --[[ Line: 26 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v13 = setmetatable({}, v0);
    v13.Maid = v7.new();
    v13.Firework = v12;
    v13:Init();
    return v13;
end;
v0.Destroy = function(v14) --[[ Line: 37 ]] --[[ Name: Destroy ]]
    v14.Maid:Destroy();
    setmetatable(v14, nil);
end;
v0.Init = function(v15) --[[ Line: 42 ]] --[[ Name: Init ]]
    -- upvalues: v4 (copy)
    if v4 then
        v15:InitServer();
        return;
    else
        v15:InitClient();
        return;
    end;
end;
v0.InitServer = function(v16) --[[ Line: 50 ]] --[[ Name: InitServer ]]
    game.Debris:AddItem(v16.Firework, 10);
end;
v0.InitClient = function(v17) --[[ Line: 54 ]] --[[ Name: InitClient ]]
    -- upvalues: l_Firework_0 (copy), l_Children_0 (copy), l_FireworkAssets_0 (copy), l_TweenService_0 (copy)
    for _, v19 in l_Firework_0:GetChildren() do
        if v19.ClassName == "Sound" then
            v19 = v19:Clone();
            v19.Parent = v17.Firework;
            v17[v19.Name .. "Sound"] = v19;
        end;
    end;
    v17.Rng = Random.new();
    for _, v21 in l_Children_0[v17.Rng:NextInteger(1, #l_Children_0)]:GetChildren() do
        v21:Clone().Parent = v17.Firework;
    end;
    for _, v23 in v17.Firework:GetChildren() do
        if v23.ClassName == "Trail" then
            v23.Enabled = true;
        end;
    end;
    local v24 = {};
    for _, v26 in l_FireworkAssets_0.FireworkTrailFX:GetChildren() do
        v26 = v26:Clone();
        v26.Enabled = true;
        v26.Parent = v17.Firework;
        table.insert(v24, v26);
    end;
    v17.ShootSound:Play();
    local v27 = v17.Firework:GetAttribute("HeightVariation") or v17.Rng:NextInteger(-20, 20);
    local v28 = v17.Firework.CFrame * CFrame.new(0, 75 + v27, 0);
    l_TweenService_0:Create(v17.Firework, TweenInfo.new(1.75), {
        CFrame = v28
    }):Play();
    task.delay(1.75, function() --[[ Line: 93 ]]
        -- upvalues: v17 (copy), v24 (copy)
        if not v17.Destroy then
            return;
        else
            v17.BoomSound:Play();
            v17.Firework.Transparency = 1;
            for _, v30 in v24 do
                v30.Enabled = false;
            end;
            for _, v32 in v17.Firework:GetChildren() do
                if v32.ClassName == "ParticleEmitter" then
                    v32:Emit(v32:GetAttribute("Emit") or 1);
                end;
            end;
            return;
        end;
    end);
end;
v6.new("Firework", v0):Init();
return v0;