local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("ItemDropClass");
local v4 = l_Sonar_0("RemoteUtils");
local v5 = l_Sonar_0("TreasureChestClass");
local v6 = l_Sonar_0("TreasureChestsService");
local v7 = l_Sonar_0("WorldService");
local v8 = nil;
local v9 = v7.GetWorldName();
local v10 = l_Sonar_0("PlayerWrapper").GetClient();
local v11 = v4.GetRemoteEvent("TreasureChestDropsRemote");
local v12 = {};
local function v15() --[[ Line: 26 ]] --[[ Name: clearChests ]]
    -- upvalues: v12 (ref)
    for _, v14 in ipairs(v12) do
        if v14.Destroy then
            v14:Destroy();
        end;
    end;
    v12 = {};
end;
local function v17(v16) --[[ Line: 37 ]] --[[ Name: chestAdded ]]
    -- upvalues: v12 (ref)
    table.insert(v12, v16);
end;
local function v22(v18) --[[ Line: 41 ]] --[[ Name: chestDestroyed ]]
    -- upvalues: v12 (ref)
    repeat
        local v19 = false;
        for v20, v21 in ipairs(v12) do
            if v21 == v18 then
                table.remove(v12, v20);
                v19 = true;
            end;
        end;
    until not v19;
end;
local function v29(v23, v24) --[[ Line: 58 ]] --[[ Name: createChests ]]
    -- upvalues: v15 (copy), v5 (copy), v6 (copy), v8 (ref), v17 (copy), v22 (copy)
    v15();
    if v23 then
        for _, v26 in ipairs(v23:GetChildren()) do
            v5.new(v6.GetSeedForWorld(v23), v26, v8, nil, v17, v22);
        end;
    end;
    if v24 then
        for _, v28 in ipairs(v24:GetChildren()) do
            v5.new(v6.GetSeedForWorld(v23), v28, v8, v23, v17, v22);
        end;
    end;
end;
v11.OnClientEvent:Connect(function(v30, v31) --[[ Line: 87 ]]
    -- upvalues: v12 (ref), v3 (copy), v11 (copy)
    local v32 = nil;
    for _, v34 in ipairs(v12) do
        if v34.ChestValue == v30 then
            v32 = v34;
            break;
        end;
    end;
    if not v32 then
        warn("Unable to find TreasureChest from", v30);
        return;
    elseif not v32 or not v32.PrimaryPart then
        warn("Treasure chest doesn't have PrimaryPart", v30, v32.ChestModel);
        return;
    else
        for v35, v36 in pairs(v31) do
            v3.new(v36, v32.PrimaryPart.Position, function() --[[ Line: 109 ]]
                -- upvalues: v11 (ref), v30 (copy), v35 (copy)
                v11:FireServer(v30, v35);
            end, true, 9999, (v32.PrimaryPart.CFrame * CFrame.new(0, 0, -15)).Position);
        end;
        return;
    end;
end);
v0.SonarStart = function() --[[ Line: 115 ]] --[[ Name: SonarStart ]]
    -- upvalues: v10 (copy), v8 (ref), v9 (copy), v29 (copy)
    v8 = v10.RemotesFolder:WaitForChild("GetTotalChestPositionsRemote"):InvokeServer();
    if v8 == 0 then
        return;
    else
        local l_TreasureChests_0 = v10.PlayerData:WaitForChild("TreasureChests");
        local l_EventTreasureChests_0 = v10.PlayerData:WaitForChild("EventTreasureChests");
        local l_TreasureChestsSeedAdjustments_0 = v10.PlayerData:WaitForChild("TreasureChestsSeedAdjustments");
        local v40 = false;
        if v8 ~= 0 then
            v40 = l_TreasureChests_0:WaitForChild(v9);
        end;
        local l_l_EventTreasureChests_0_FirstChild_0 = l_EventTreasureChests_0:FindFirstChild(v9);
        local v42 = v40 and l_TreasureChestsSeedAdjustments_0:WaitForChild(v9);
        if v40 then
            v40:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 132 ]]
                -- upvalues: v29 (ref), v40 (copy), l_l_EventTreasureChests_0_FirstChild_0 (copy)
                v29(v40, l_l_EventTreasureChests_0_FirstChild_0);
            end);
            v40:GetAttributeChangedSignal("Refresh"):Connect(function() --[[ Line: 135 ]]
                -- upvalues: v29 (ref), v40 (copy), l_l_EventTreasureChests_0_FirstChild_0 (copy)
                v29(v40, l_l_EventTreasureChests_0_FirstChild_0);
            end);
            v42:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 138 ]]
                -- upvalues: v29 (ref), v40 (copy), l_l_EventTreasureChests_0_FirstChild_0 (copy)
                v29(v40, l_l_EventTreasureChests_0_FirstChild_0);
            end);
        end;
        v29(v40, l_l_EventTreasureChests_0_FirstChild_0);
        return;
    end;
end;
return v0;