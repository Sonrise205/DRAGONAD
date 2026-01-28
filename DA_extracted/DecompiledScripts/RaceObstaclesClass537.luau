local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("Binder");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v7 = l_Sonar_0("PlayerWrapper").GetClient();
local v8 = l_Sonar_0("Constants");
local v9 = {
    Slow = {
        Mutliplier = 0.7, 
        Duration = 1.75
    }, 
    Boost = {
        Mutliplier = 1.5, 
        Duration = 1.75
    }
};
local l_EffectsFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("RacesGui").RaceFrame.EffectsFrame;
local v11 = tick();
local function v26(v12, v13) --[[ Line: 37 ]] --[[ Name: tweenInEffects ]]
    -- upvalues: v11 (ref), v8 (copy), l_EffectsFrame_0 (copy), l_TweenService_0 (copy)
    local v14 = tick();
    v11 = v14;
    if v13 and not v13.NoFOV then
        v8.SpeedBoost = v12 == "Boosted" and {
            MinFOV = 70, 
            MaxFOV = 100, 
            Start = tick() + 0.5, 
            End = tick() + v13.Duration + 0.5
        } or nil;
    end;
    local v15 = v12 and l_EffectsFrame_0:FindFirstChild(v12);
    for _, v17 in pairs(l_EffectsFrame_0:GetChildren()) do
        local l_v17_Descendants_0 = v17:GetDescendants();
        table.insert(l_v17_Descendants_0, v17);
        if v17 == v15 then
            local v19 = nil;
            for _, v21 in pairs(l_v17_Descendants_0) do
                if v21:IsA("ImageLabel") then
                    v19 = l_TweenService_0:Create(v21, TweenInfo.new(0.5), {
                        ImageTransparency = 0
                    });
                    v19:Play();
                end;
            end;
            v19.Completed:Connect(function() --[[ Line: 62 ]]
                -- upvalues: v11 (ref), v14 (copy), v13 (copy), v8 (ref), l_v17_Descendants_0 (copy), l_TweenService_0 (ref)
                if v11 ~= v14 then
                    return;
                elseif v13 and v13.Toggle then
                    return;
                else
                    v8.SpeedBoost = nil;
                    task.wait(0.65);
                    for _, v23 in pairs(l_v17_Descendants_0) do
                        if v23:IsA("ImageLabel") then
                            l_TweenService_0:Create(v23, TweenInfo.new(1), {
                                ImageTransparency = 1
                            }):Play();
                        end;
                    end;
                    return;
                end;
            end);
        else
            for _, v25 in pairs(l_v17_Descendants_0) do
                if v25:IsA("ImageLabel") then
                    l_TweenService_0:Create(v25, TweenInfo.new(0), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
        end;
    end;
end;
v0.new = function(v27) --[[ Line: 83 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v4 (copy), v9 (copy), v7 (copy)
    local v28 = setmetatable({}, v0);
    v28.Maid = v4.new();
    v28.LastTouch = tick();
    v28.IsSlowPad = v27.Name == "SlowPad";
    v28.BoostData = v28.IsSlowPad and v9.Slow or v9.Boost;
    v28.TouchPart = v27:WaitForChild("RaceRing");
    v28.Maid:GiveTask(v28.TouchPart.Touched:Connect(function(v29) --[[ Line: 93 ]]
        -- upvalues: v7 (ref), v28 (copy)
        if not v7:IsLocalPlayerFromTouched(v29, true) then
            return;
        elseif tick() - v28.LastTouch < 2 then
            return;
        else
            v28.LastTouch = tick();
            v28:Hit();
            return;
        end;
    end));
    return v28;
end;
v0.Destroy = function(v30) --[[ Line: 105 ]] --[[ Name: Destroy ]]
    v30.Maid:Destroy();
    setmetatable(v30, nil);
end;
v0.Hit = function(v31) --[[ Line: 110 ]] --[[ Name: Hit ]]
    -- upvalues: v26 (copy), l_ReplicatedStorage_0 (copy), v7 (copy)
    task.spawn(v26, v31.IsSlowPad and "Slowed" or "Boosted", v31.BoostData);
    if v31.IsSlowPad then
        l_ReplicatedStorage_0.Assets.Races.Sounds.SpeedSlow:Play();
        v7.CurrentDragon.MoverClass:SetBoost(v31.BoostData.Mutliplier, v31.BoostData.Duration);
        return;
    else
        l_ReplicatedStorage_0.Assets.Races.Sounds.SpeedBoost:Play();
        v7.CurrentDragon.MoverClass:SetBoost(v31.BoostData.Mutliplier, v31.BoostData.Duration);
        return;
    end;
end;
v8.RaceBoostSignal:Connect(function(v32) --[[ Line: 122 ]]
    -- upvalues: v26 (copy)
    warn(v32);
    if v32 == 100 then
        task.spawn(v26);
        return;
    else
        task.spawn(v26, v32 < 100 and "Slowed" or "Boosted", {
            Duration = 100, 
            Toggle = true, 
            NoFOV = true
        });
        return;
    end;
end);
v5.new("RaceObstacle", v0):Init();
return v0;