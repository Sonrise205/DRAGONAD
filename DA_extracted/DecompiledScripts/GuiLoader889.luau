if not game:IsLoaded() then
    game.Loaded:Wait();
end;
local l_PlayerGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local function v2(v1) --[[ Line: 8 ]] --[[ Name: reparentGui ]]
    -- upvalues: l_PlayerGui_0 (copy)
    if not v1:IsA("ScreenGui") then
        return;
    else
        task.wait();
        v1.ResetOnSpawn = false;
        v1.Parent = l_PlayerGui_0;
        return;
    end;
end;
local function v6(v3) --[[ Line: 17 ]] --[[ Name: reparentGuiFolder ]]
    -- upvalues: v2 (copy)
    if not v3 then
        return;
    else
        v3.ChildAdded:Connect(v2);
        for _, v5 in v3:GetChildren() do
            task.spawn(v2, v5);
        end;
        return;
    end;
end;
v6(game:GetService("ReplicatedStorage"):WaitForChild("StarterGui", 9000000000));
v6(game:GetService("ReplicatedStorage"):WaitForChild("WorldStarterGui", 5));