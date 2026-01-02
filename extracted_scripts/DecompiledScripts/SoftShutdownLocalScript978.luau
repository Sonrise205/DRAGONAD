local l_Players_0 = game:GetService("Players");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_RunService_0 = game:GetService("RunService");
local l_TeleportService_0 = game:GetService("TeleportService");
l_TeleportService_0.LocalPlayerArrivedFromTeleport:Connect(function(v4, v5) --[[ Line: 9 ]]
    -- upvalues: l_Players_0 (copy), l_StarterGui_0 (copy), l_TeleportService_0 (copy)
    if v5 and v5.IsTemporaryServer then
        v4.Parent = l_Players_0.LocalPlayer:WaitForChild("PlayerGui", 1.0E99);
        local _ = nil;
        while not pcall(function() --[[ Line: 15 ]]
            -- upvalues: l_StarterGui_0 (ref)
            l_StarterGui_0:SetCoreGuiEnabled("All", false);
        end) do

        end;
        wait(5);
        l_TeleportService_0:Teleport(v5.PlaceId, l_Players_0.LocalPlayer, nil, v4);
        return;
    else
        if v4 and v4.Name == "SoftShutdownGui" then
            v4:Destroy();
        end;
        return;
    end;
end);
local l_RenderStepped_0 = l_RunService_0.RenderStepped;
local l_StartShutdown_0 = game.ReplicatedStorage:WaitForChild("StartShutdown");
local l_TeleportScreenCreator_0 = require(script:WaitForChild("TeleportScreenCreator"));
l_StartShutdown_0.OnClientEvent:Connect(function() --[[ Line: 35 ]]
    -- upvalues: l_TeleportScreenCreator_0 (copy), l_RenderStepped_0 (copy)
    local v10, v11 = l_TeleportScreenCreator_0();
    v11.BackgroundTransparency = 0.5;
    v10.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui");
    wait(1);
    local v12 = tick();
    while tick() - v12 < 0.5 do
        v11.BackgroundTransparency = 0.5 * (1 - (tick() - v12) / 0.5);
        l_RenderStepped_0:Wait();
    end;
    v11.BackgroundTransparency = 0;
end);