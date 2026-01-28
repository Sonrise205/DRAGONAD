local l_ReplicatedFirst_0 = game:GetService("ReplicatedFirst");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_TeleportService_0 = game:GetService("TeleportService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v7 = {
    {
        Enum.CoreGuiType.Backpack, 
        false
    }, 
    {
        Enum.CoreGuiType.PlayerList, 
        false
    }, 
    {
        Enum.CoreGuiType.Health, 
        false
    }, 
    {
        Enum.CoreGuiType.Chat, 
        false
    }, 
    {
        "ResetButtonCallback", 
        false
    }
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_PlayerGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui");
l_ReplicatedFirst_0:RemoveDefaultLoadingScreen();
local l_IntValue_0 = Instance.new("IntValue");
l_IntValue_0.Value = 0;
local function _(v11) --[[ Line: 33 ]] --[[ Name: postAnalytics ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    task.spawn(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), v11 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(v11);
    end);
end;
local function _() --[[ Line: 42 ]] --[[ Name: getTeleportGuiFromWorld ]]
    -- upvalues: l_TeleportService_0 (copy)
    local l_l_TeleportService_0_ArrivingTeleportGui_0 = l_TeleportService_0:GetArrivingTeleportGui();
    if not l_l_TeleportService_0_ArrivingTeleportGui_0 then
        return;
    elseif not l_l_TeleportService_0_ArrivingTeleportGui_0:FindFirstChild("WorldNameLabel") then
        return;
    else
        return l_l_TeleportService_0_ArrivingTeleportGui_0;
    end;
end;
local function v25(v15, ...) --[[ Line: 58 ]] --[[ Name: preloadAssets ]]
    -- upvalues: l_IntValue_0 (copy), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy)
    local l_ContentProvider_0 = game:GetService("ContentProvider");
    local v17 = {
        ...
    };
    task.spawn(function() --[[ Line: 63 ]]
        -- upvalues: l_ContentProvider_0 (copy), v17 (copy)
        l_ContentProvider_0:PreloadAsync(v17[1]);
    end);
    l_IntValue_0.Value = 1;
    local l_spawn_0 = task.spawn;
    local v19 = 2;
    local l_v19_0 = v19 --[[ copy: 5 -> 6 ]];
    l_spawn_0(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_v19_0 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(l_v19_0);
    end);
    if l_LocalPlayer_0:GetAttribute("LoadedWrapper") ~= true then
        repeat
            task.wait();
        until l_LocalPlayer_0:GetAttribute("LoadedWrapper");
    end;
    l_IntValue_0.Value = 2;
    l_spawn_0 = task.spawn;
    v19 = 3;
    local l_v19_1 = v19 --[[ copy: 5 -> 7 ]];
    l_spawn_0(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_v19_1 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(l_v19_1);
    end);
    if l_LocalPlayer_0:GetAttribute("LoadedWrappers") ~= true then
        repeat
            task.wait();
        until l_LocalPlayer_0:GetAttribute("LoadedWrappers");
    end;
    l_IntValue_0.Value = 3;
    l_spawn_0 = task.spawn;
    v19 = 4;
    local l_v19_2 = v19 --[[ copy: 5 -> 8 ]];
    l_spawn_0(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_v19_2 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(l_v19_2);
    end);
    if l_LocalPlayer_0:GetAttribute("ClientInitiated") ~= true then
        repeat
            task.wait();
        until l_LocalPlayer_0:GetAttribute("ClientInitiated");
    end;
    l_spawn_0 = task.spawn;
    v19 = 5;
    local l_v19_3 = v19 --[[ copy: 5 -> 9 ]];
    l_spawn_0(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_v19_3 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(l_v19_3);
    end);
    if l_LocalPlayer_0:GetAttribute("ServerLoadedInit") ~= true then
        repeat
            task.wait();
        until l_LocalPlayer_0:GetAttribute("ServerLoadedInit");
    end;
    l_IntValue_0.Value = 4;
    l_spawn_0 = task.spawn;
    v19 = 6;
    local l_v19_4 = v19 --[[ copy: 5 -> 10 ]];
    l_spawn_0(function() --[[ Line: 34 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), l_v19_4 (copy)
        l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(l_v19_4);
    end);
    if v15 then
        l_IntValue_0.Value = 5;
        l_spawn_0 = task.spawn;
        v19 = 7;
        l_spawn_0(function() --[[ Line: 34 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v19 (copy)
            l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(v19);
        end);
    end;
    print(l_LocalPlayer_0, "-", "Client Loaded");
end;
local function v32(v26) --[[ Line: 101 ]] --[[ Name: setCoreGui ]]
    -- upvalues: v7 (copy), l_StarterGui_0 (copy)
    local v27 = nil;
    repeat
        v27 = pcall(function() --[[ Line: 104 ]]
            -- upvalues: v26 (copy), v7 (ref), l_StarterGui_0 (ref)
            local l_pairs_0 = pairs;
            local v29 = v26 or v7;
            for _, v31 in l_pairs_0(v29) do
                if v31[1] == "ResetButtonCallback" then
                    l_StarterGui_0:SetCore("ResetButtonCallback", v31[2]);
                else
                    l_StarterGui_0:SetCoreGuiEnabled(v31[1], v31[2]);
                end;
            end;
        end);
        if not v27 then
            wait();
        end;
    until v27;
end;
local function v35(v33) --[[ Line: 120 ]] --[[ Name: setGameGuis ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_PlayerGui_0 (copy), l_UserInputService_0 (copy)
    local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
    l_Sonar_0("GuiManager").CloseAllFrames(nil, {
        Exclusion = v33
    });
    if v33 then
        l_Sonar_0("GuiManager").OpenFrame(v33);
    end;
    l_Sonar_0("InteractMenu"):Disable();
    l_PlayerGui_0.HUDGui.Enabled = false;
    l_UserInputService_0.ModalEnabled = true;
    return l_Sonar_0;
end;
local function v38(v36) --[[ Line: 141 ]] --[[ Name: advanceFromLoading ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v32 (copy)
    local l_Sonar_1 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
    v32({
        {
            Enum.CoreGuiType.Chat, 
            true
        }, 
        {
            Enum.CoreGuiType.EmotesMenu, 
            not l_Sonar_1("InputTypeDetector").IsMobileInputType()
        }, 
        {
            "ResetButtonCallback", 
            l_Sonar_1("CharacterClass").GetResetEvent()
        }
    });
    if not l_Sonar_1("TutorialClient").StartFromIntro(v36) then
        l_Sonar_1("Constants").HadIntro = true;
        l_Sonar_1("Constants").IntroSignal:Fire();
        if l_Sonar_1("TransitionClient").Transitioning then
            l_Sonar_1("TransitionClient"):End();
        end;
    end;
end;
local function _(v39) --[[ Line: 163 ]] --[[ Name: setCamera ]]
    v39.CameraType = Enum.CameraType.Scriptable;
    v39.CFrame = script:WaitForChild("CameraValue").Value;
end;
local function v42() --[[ Line: 170 ]] --[[ Name: getCamera ]]
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    while not l_CurrentCamera_0 do
        workspace:GetPropertyChangedSignal("CurrentCamera"):wait();
        l_CurrentCamera_0 = workspace.CurrentCamera;
    end;
    return l_CurrentCamera_0;
end;
local function _() --[[ Line: 181 ]] --[[ Name: instanceBlur ]]
    local l_BlurEffect_0 = Instance.new("BlurEffect");
    l_BlurEffect_0.Name = "IntroBlur";
    l_BlurEffect_0.Size = 20;
    l_BlurEffect_0.Parent = game:GetService("Lighting");
    return l_BlurEffect_0;
end;
local function v57(v45) --[[ Line: 190 ]] --[[ Name: instanceLoadingFrame ]]
    -- upvalues: l_IntValue_0 (copy), l_TweenService_0 (copy)
    local l_FadeFrame_0 = v45:WaitForChild("FadeFrame");
    local l_LoadingFrame_0 = l_FadeFrame_0:WaitForChild("LoadingFrame");
    for v48 = 1, 5 do
        l_LoadingFrame_0:WaitForChild((tostring(v48)));
    end;
    l_IntValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 197 ]]
        -- upvalues: l_IntValue_0 (ref), l_LoadingFrame_0 (copy), l_TweenService_0 (ref), l_FadeFrame_0 (copy)
        local l_Value_0 = l_IntValue_0.Value;
        local v50 = l_LoadingFrame_0:WaitForChild(l_IntValue_0.Value);
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 1;
        local v52 = l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 203 ]]
            -- upvalues: v50 (copy), l_NumberValue_0 (copy)
            v50:WaitForChild("TweenLabel"):WaitForChild("UIGradient").Transparency = NumberSequence.new(l_NumberValue_0.Value, l_NumberValue_0.Value);
        end);
        local v53 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
            Value = 0
        });
        v53:Play();
        v53.Completed:Wait();
        v52:Disconnect();
        if l_Value_0 >= 5 then
            task.wait(0.8);
            for v54 = 1, 5 do
                l_LoadingFrame_0:WaitForChild(v54).Transparency = 1;
            end;
            l_NumberValue_0.Value = 0;
            v52 = l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 227 ]]
                -- upvalues: l_LoadingFrame_0 (ref), l_NumberValue_0 (copy)
                for v55 = 1, 5 do
                    l_LoadingFrame_0:WaitForChild(v55):WaitForChild("TweenLabel"):WaitForChild("UIGradient").Transparency = NumberSequence.new(l_NumberValue_0.Value, l_NumberValue_0.Value);
                end;
            end);
            l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                Value = 1
            }):Play();
            task.wait(0.5);
            local v56 = l_TweenService_0:Create(l_FadeFrame_0, TweenInfo.new(0.325, Enum.EasingStyle.Linear), {
                BackgroundTransparency = 1
            });
            v56:Play();
            v56.Completed:Wait();
        end;
    end);
end;
local function _() --[[ Line: 255 ]] --[[ Name: getCharacter ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    if not l_LocalPlayer_0.Character then
        return;
    elseif not l_LocalPlayer_0.Character:FindFirstChild("Head") then
        return;
    else
        return true;
    end;
end;
local function _(v59, v60) --[[ Line: 266 ]] --[[ Name: setCameraSubject ]]
    if v60.Sit then
        local l_CameraPart_0 = v59:FindFirstChild("CameraPart");
        if l_CameraPart_0 then
            v59.CameraSubject = l_CameraPart_0;
            return;
        end;
    else
        v59.CameraSubject = v60;
    end;
end;
local function v77(v63, v64) --[[ Line: 278 ]] --[[ Name: loadOrSkipIntro ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v32 (copy), v35 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy), v38 (copy), l_IntValue_0 (copy)
    local l_Sonar_2 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
    local v66 = l_Sonar_2("UpdateLogService");
    local v67 = l_Sonar_2("PlayerWrapper").GetClient();
    local v68 = l_Sonar_2("UpdateLogGui");
    if l_Sonar_2("TutorialClient").CanDoPrimaryTutorial() then
        v32();
        v35();
        task.spawn(function() --[[ Line: 291 ]]
            -- upvalues: v68 (copy)
            v68.CreateUpdateLogGui();
        end);
        v64:Disconnect();
        if not if not l_LocalPlayer_0.Character then nil else l_LocalPlayer_0.Character:FindFirstChild("Head") and true or nil then
            repeat
                l_RunService_0.Heartbeat:Wait();
            until if not l_LocalPlayer_0.Character then nil else l_LocalPlayer_0.Character:FindFirstChild("Head") and true or nil;
        end;
        local l_Humanoid_0 = l_LocalPlayer_0.Character.Humanoid;
        if l_Humanoid_0.Sit then
            local l_CameraPart_1 = v63:FindFirstChild("CameraPart");
            if l_CameraPart_1 then
                v63.CameraSubject = l_CameraPart_1;
            end;
        else
            v63.CameraSubject = l_Humanoid_0;
        end;
        v63.CameraType = "Custom";
        v63.CFrame = l_LocalPlayer_0.Character.Head.CFrame;
        v38(function() --[[ Line: 307 ]]
            -- upvalues: l_Sonar_2 (copy), l_IntValue_0 (ref), l_ReplicatedStorage_0 (ref)
            l_Sonar_2("Constants").HadIntro = true;
            l_Sonar_2("Constants").IntroSignal:Fire();
            l_IntValue_0.Value = 5;
            local l_spawn_1 = task.spawn;
            local v72 = 7;
            l_spawn_1(function() --[[ Line: 34 ]]
                -- upvalues: l_ReplicatedStorage_0 (ref), v72 (copy)
                l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(v72);
            end);
        end);
        return;
    else
        local v73 = v66.GetLatest() > v67.PlayerData.LastPlayedUpdate.Value;
        local v74 = v68.CreateUpdateLogGui(v63, v64, not v73);
        l_IntValue_0.Value = 5;
        local l_spawn_2 = task.spawn;
        local v76 = 7;
        l_spawn_2(function() --[[ Line: 34 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v76 (copy)
            l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("PostLoadingStageRemote"):FireServer(v76);
        end);
        if v73 then
            v35(v74);
        end;
        return;
    end;
end;
local function v84(v78) --[[ Line: 330 ]] --[[ Name: doTeleportTransition ]]
    -- upvalues: l_TweenService_0 (copy), l_ReplicatedStorage_0 (copy), v38 (copy)
    local l_BlurEffect_1 = Instance.new("BlurEffect");
    l_BlurEffect_1.Name = "IntroBlur";
    l_BlurEffect_1.Size = 20;
    l_BlurEffect_1.Parent = game:GetService("Lighting");
    local l_l_BlurEffect_1_0 = l_BlurEffect_1;
    if v78 then
        for _, v82 in pairs(v78:GetDescendants()) do
            if v82:IsA("TextLabel") then
                v82.Visible = false;
            end;
        end;
        l_BlurEffect_1 = l_TweenService_0:Create(v78.WorldImageLabel, TweenInfo.new(0.375), {
            ImageTransparency = 1
        });
        l_BlurEffect_1.Completed:Connect(function() --[[ Line: 347 ]]
            -- upvalues: v78 (copy)
            v78:Destroy();
        end);
        l_BlurEffect_1:Play();
    end;
    l_l_BlurEffect_1_0:Destroy();
    task.spawn(function() --[[ Line: 362 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref)
        require(l_ReplicatedStorage_0:WaitForChild("Sonar"))("UpdateLogGui").CreateUpdateLogGui();
    end);
    v38(function() --[[ Line: 367 ]]
        -- upvalues: l_ReplicatedStorage_0 (ref)
        local l_Sonar_3 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
        l_Sonar_3("Constants").HadIntro = true;
        l_Sonar_3("Constants").IntroSignal:Fire();
    end);
end;
local l_l_TeleportService_0_ArrivingTeleportGui_1 = l_TeleportService_0:GetArrivingTeleportGui();
local v86 = if not l_l_TeleportService_0_ArrivingTeleportGui_1 then nil else if l_l_TeleportService_0_ArrivingTeleportGui_1:FindFirstChild("WorldNameLabel") then l_l_TeleportService_0_ArrivingTeleportGui_1 else nil;
l_l_TeleportService_0_ArrivingTeleportGui_1 = workspace:WaitForChild("WorldSettings"):WaitForChild("World").Value == "Lobby";
if v86 or not l_l_TeleportService_0_ArrivingTeleportGui_1 then
    if v86 then
        v86.Parent = l_PlayerGui_0;
    else
        local l_FadeGui_0 = script:WaitForChild("FadeGui");
        l_FadeGui_0.Parent = l_PlayerGui_0;
        v57(l_FadeGui_0);
    end;
    v32();
    v25(true, {
        l_PlayerGui_0:WaitForChild("HUDGui", 9000000000)
    });
    v35()("TeleportClient").YieldForTeleportDragons();
    v84(v86);
    return;
else
    l_ReplicatedFirst_0:RemoveDefaultLoadingScreen();
    local l_FadeGui_1 = script:WaitForChild("FadeGui");
    l_FadeGui_1.Parent = l_PlayerGui_0;
    local v89 = v42();
    local v91 = v89.Changed:Connect(function() --[[ Line: 402 ]]
        -- upvalues: v89 (copy)
        local l_v89_0 = v89;
        l_v89_0.CameraType = Enum.CameraType.Scriptable;
        l_v89_0.CFrame = script:WaitForChild("CameraValue").Value;
    end);
    v89.CameraType = Enum.CameraType.Scriptable;
    v89.CFrame = script:WaitForChild("CameraValue").Value;
    v32();
    v57(l_FadeGui_1);
    v25(false, {
        l_PlayerGui_0:WaitForChild("UpdateLogGui", 9000000000), 
        l_PlayerGui_0:WaitForChild("HUDGui", 9000000000)
    });
    v77(v89, v91);
    return;
end;