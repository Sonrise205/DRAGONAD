local v0 = {};
v0.__index = v0;
local v1 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local _ = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("Maid");
local _ = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local l_ScreenCelebrationGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenCelebrationGui");
local l_Default_0 = l_ScreenCelebrationGui_0.Default;
v0.new = function() --[[ Line: 32 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v8 (copy), l_Default_0 (copy), l_ScreenCelebrationGui_0 (copy)
    local v14 = setmetatable({}, v0);
    v14.Maid = v8.new();
    v14.ViewportFrame = l_Default_0:Clone();
    v14.UIScale = v14.ViewportFrame.UIScale;
    v14.UIScale.Scale = 0;
    v14.ViewportFrame.Visible = true;
    v14.ViewportFrame.Parent = l_ScreenCelebrationGui_0;
    v14.Maid:GiveTask(v14.ViewportFrame);
    v14.Camera = Instance.new("Camera");
    v14.Camera.CFrame = CFrame.new();
    v14.Camera.Parent = v14.ViewportFrame;
    v14.Maid:GiveTask(v14.Camera);
    v14.ViewportFrame.CurrentCamera = v14.Camera;
    v14.Speed = 2;
    v14.Models = {};
    v14:Init();
    return v14;
end;
v0.Destroy = function(v15) --[[ Line: 59 ]] --[[ Name: Destroy ]]
    v15.Maid:Destroy();
    setmetatable(v15, nil);
end;
v0.SetSpeed = function(v16, v17) --[[ Line: 65 ]] --[[ Name: SetSpeed ]]
    v16.Speed = v17;
end;
v0.SetTitle = function(v18, v19, v20) --[[ Line: 70 ]] --[[ Name: SetTitle ]]
    v18.ViewportFrame.TitleLabel.Text = v19 or "";
    v18.ViewportFrame.SubtitleLabel.Text = v20 or "";
end;
v0.SetFooter = function(v21, v22) --[[ Line: 76 ]] --[[ Name: SetFooter ]]
    v21.ViewportFrame.FooterLabel.Text = v22 or "";
end;
v0.Init = function(v23) --[[ Line: 81 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), l_RunService_0 (copy)
    l_ReplicatedStorage_0.Assets.Audio.UnlockEffects.ChargeSound:Play();
    task.delay(1.5, function() --[[ Line: 83 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_TweenService_0 (ref), v23 (copy)
        l_ReplicatedStorage_0.Assets.Audio.UnlockEffects.FlashSound:Play();
        l_TweenService_0:Create(v23.UIScale, TweenInfo.new(0.55, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end);
    v23.i = 0;
    v23.Maid:GiveTask(l_RunService_0.Heartbeat:Connect(function(v24) --[[ Line: 91 ]]
        -- upvalues: v23 (copy)
        v23.i = v23.i + v24;
        v23:UpdateModels();
    end));
end;
v0.FadeOut = function(v25, v26) --[[ Line: 98 ]] --[[ Name: FadeOut ]]
    v26 = v26 or {};
    v26.Time = v26.Time or 1;
    if v26.Position then
        v25.ViewportFrame:TweenSizeAndPosition(UDim2.fromScale(0, 0), v26.Position, "Out", "Quad", v26.Time);
    else
        v25.ViewportFrame:TweenSize(UDim2.fromScale(0, 0), "Out", "Quad", v26.Time);
    end;
    task.delay(v26.Time, function() --[[ Line: 108 ]]
        -- upvalues: v25 (copy)
        v25:Destroy();
    end);
end;
v0.UpdateModels = function(v27) --[[ Line: 114 ]] --[[ Name: UpdateModels ]]
    for _, v29 in pairs(v27.Models) do
        v29.Model:PivotTo(v29.CFrame * CFrame.Angles(0, v27.i * v27.Speed, 0) * CFrame.new(0, math.sin(v27.i * v27.Speed) * 0.5, 0));
    end;
end;
v0.AddModel = function(v30, v31, v32, v33) --[[ Line: 126 ]] --[[ Name: AddModel ]]
    v31:PivotTo(v32);
    v31.Parent = v30.ViewportFrame;
    if v33 then
        v33(v31);
    end;
    v30.Maid:GiveTask(v31);
    table.insert(v30.Models, {
        Model = v31, 
        CFrame = v32
    });
end;
v1.Create = function() --[[ Line: 139 ]] --[[ Name: Create ]]
    -- upvalues: v0 (copy)
    return v0.new();
end;
return v1;