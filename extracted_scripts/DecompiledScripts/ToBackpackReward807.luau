local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local v3 = {};
local v4 = false;
local function _(v5) --[[ Line: 14 ]] --[[ Name: setUpPart ]]
    if not v5:IsA("BasePart") then
        return;
    else
        v5.Anchored = true;
        v5.Massless = true;
        v5.CanCollide = false;
        v5.CanTouch = false;
        v5.CanQuery = false;
        return;
    end;
end;
local _ = function(v7) --[[ Line: 26 ]] --[[ Name: setUpModel ]]
    if v7:IsA("BasePart") then
        v7.Anchored = true;
        v7.Massless = true;
        v7.CanCollide = false;
        v7.CanTouch = false;
        v7.CanQuery = false;
    end;
    for _, v9 in ipairs(v7:GetChildren()) do
        if v9:IsA("BasePart") then
            v9.Anchored = true;
            v9.Massless = true;
            v9.CanCollide = false;
            v9.CanTouch = false;
            v9.CanQuery = false;
        end;
    end;
end;
local function v26() --[[ Line: 34 ]] --[[ Name: startLoopIfNeeded ]]
    -- upvalues: v4 (ref), l_RunService_0 (copy), v3 (copy)
    if v4 then
        return;
    else
        v4 = true;
        local v11 = nil;
        v11 = l_RunService_0.Heartbeat:Connect(function(v12) --[[ Line: 41 ]]
            -- upvalues: v3 (ref), v11 (ref), v4 (ref)
            local v13 = {};
            for v14 in v3 do
                local v15 = v14.Character and v14.Character.PrimaryPart or v14.TargetPart;
                if not v15 or not v14.RewardPart then
                    table.insert(v13, v14);
                else
                    if not v14.Lifetime then
                        local l_RewardPart_0 = v14.RewardPart;
                        if l_RewardPart_0:IsA("BasePart") then
                            l_RewardPart_0.Anchored = true;
                            l_RewardPart_0.Massless = true;
                            l_RewardPart_0.CanCollide = false;
                            l_RewardPart_0.CanTouch = false;
                            l_RewardPart_0.CanQuery = false;
                        end;
                        for _, v18 in ipairs(l_RewardPart_0:GetChildren()) do
                            if v18:IsA("BasePart") then
                                v18.Anchored = true;
                                v18.Massless = true;
                                v18.CanCollide = false;
                                v18.CanTouch = false;
                                v18.CanQuery = false;
                            end;
                        end;
                        v14.OriginalSize = v14.RewardPart:IsA("BasePart") and v14.RewardPart.Size or v14.RewardPart:GetScale();
                        v14.OriginalCFrame = v14.RewardPart:IsA("BasePart") and v14.RewardPart.CFrame or v14.RewardPart:GetPivot();
                        v14.Lifetime = 0;
                    end;
                    v14.Lifetime = v14.Lifetime + v12;
                    local v19 = math.clamp(v14.Lifetime / v14.Duration, 0, 1);
                    local v20 = (typeof(v15) == "Vector3" and CFrame.new(v15) or v15.CFrame) * CFrame.new(0, 0.5, 0.8);
                    local v21 = (v19 - 0.5) ^ 2 * -20 + 5;
                    local v22 = v14.OriginalCFrame:Lerp(v20, v19);
                    v14.RewardPart:PivotTo(v22 + Vector3.new(0, v21, 0));
                    local v23 = v14.DontResize and 0 or math.clamp(v14.Lifetime / v14.Duration, 0, 1);
                    if v14.RewardPart:IsA("BasePart") then
                        v14.RewardPart.Size = v14.OriginalSize * (1 - v23);
                    else
                        v14.RewardPart:ScaleTo((math.max(0.001, v14.OriginalSize * (1 - v23))));
                    end;
                    if v19 == 1 then
                        if not v14.DontRemove then
                            v14.RewardPart:Destroy();
                        end;
                        table.insert(v13, v14);
                    end;
                end;
            end;
            for _, v25 in v13 do
                v3[v25] = nil;
            end;
            if not next(v3) then
                v11:Disconnect();
                v11 = nil;
                v4 = false;
            end;
        end);
        return;
    end;
end;
return function(v27, v28, v29) --[[ Line: 101 ]] --[[ Name: ToBackpackReward ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v3 (copy), v26 (copy)
    local v30 = {
        RewardPart = v28, 
        Duration = 1, 
        DontResize = false, 
        DontRemove = false, 
        AddParticles = true
    };
    for v31 in v30 do
        if v29[v31] ~= nil then
            v30[v31] = v29[v31];
        end;
    end;
    local l_Attachment_0 = Instance.new("Attachment");
    l_Attachment_0.Parent = v28:IsA("BasePart") and v28 or v28:FindFirstChild("Handle") or v28:FindFirstChildWhichIsA("BasePart");
    if v30.AddParticles then
        for _, v34 in ipairs({
            l_ReplicatedStorage_0.Assets.Particles.Godrays, 
            l_ReplicatedStorage_0.Assets.Particles.Flair
        }) do
            local v35 = v34:Clone();
            v35.Parent = l_Attachment_0;
            v35.Enabled = true;
            if v29.ParticleColor then
                v35.Color = ColorSequence.new(v29.ParticleColor);
            end;
        end;
    end;
    if typeof(v27) == "Vector3" then
        v30.TargetPart = v27;
    elseif v27.ClassName == "Model" then
        v30.Character = v27;
    elseif v27:IsA("BasePart") then
        v30.TargetPart = v27;
    end;
    v3[v30] = true;
    task.spawn(v26);
end;