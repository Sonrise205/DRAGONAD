local v0 = {};
local l_TeleportService_0 = game:GetService("TeleportService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("CollectionService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DragonClassClient");
local v6 = l_Sonar_0("DragonService");
local v7 = l_Sonar_0("RemoteUtils");
local _ = l_Sonar_0("WorldService");
local v9 = l_Sonar_0("Constants");
local _ = v9.EventTutorialSkipPlayers;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v12 = l_Sonar_0("PlayerWrapper").GetClient();
local v13 = v7.GetRemoteFunction("EquipDragonRemote");
local function _() --[[ Line: 27 ]] --[[ Name: getFirstDragonFromData ]]
    -- upvalues: v12 (copy)
    local v14 = nil;
    repeat
        v14 = v12.PlayerData.Dragons:GetChildren()[1];
        wait();
    until v14;
    return v14;
end;
local function v21(v16, v17) --[[ Line: 36 ]] --[[ Name: checkAndEquip ]]
    -- upvalues: v12 (copy), v6 (copy), v13 (copy), v5 (copy)
    local l_FirstChild_0 = v12.PlayerData.Dragons:FindFirstChild(v16);
    if not l_FirstChild_0 then
        return;
    elseif v6.CanEquipDragon(l_FirstChild_0, v12) ~= true then
        return;
    else
        local l_status_0, l_result_0 = pcall(v13.InvokeServer, v13, v16);
        if not l_status_0 then
            warn(l_result_0);
            return;
        elseif not l_result_0 then
            return;
        else
            if v17 and not v6.IsDragonDead(l_FirstChild_0) then
                v5.MountDragonFromValue(l_FirstChild_0);
            end;
            return;
        end;
    end;
end;
task.spawn(function() --[[ Line: 63 ]]
    -- upvalues: v12 (copy), l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v7 (copy), l_TeleportService_0 (copy), v21 (copy), v9 (copy)
    v12:yieldForCharacter();
    if l_LocalPlayer_0:GetAttribute("AnchoredOnSpawn") then
        local l_l_LocalPlayer_0_Attribute_0 = l_LocalPlayer_0:GetAttribute("SpawnPosition");
        while not l_l_LocalPlayer_0_Attribute_0 do
            task.wait();
            l_l_LocalPlayer_0_Attribute_0 = l_LocalPlayer_0:GetAttribute("SpawnPosition");
        end;
        local v23 = l_ReplicatedStorage_0.Assets.Models.SpawnPreventFloor:Clone();
        v23:PivotTo(CFrame.new(l_l_LocalPlayer_0_Attribute_0));
        v23.Parent = workspace.Terrain;
        task.defer(function() --[[ Line: 82 ]]
            -- upvalues: v7 (ref), v23 (copy)
            v7.GetRemoteEvent("UnanchorCharacterFromSpawn"):FireServer();
            task.delay(10, function() --[[ Line: 87 ]]
                -- upvalues: v23 (ref)
                v23:Destroy();
            end);
        end);
        task.wait();
    else
        task.wait(1);
    end;
    task.defer(function() --[[ Line: 98 ]]
        -- upvalues: l_TeleportService_0 (ref), v21 (ref), v12 (ref), v9 (ref)
        local l_l_TeleportService_0_LocalPlayerTeleportData_0 = l_TeleportService_0:GetLocalPlayerTeleportData();
        if l_l_TeleportService_0_LocalPlayerTeleportData_0 and l_l_TeleportService_0_LocalPlayerTeleportData_0.Dragons then
            print("Teleport - Equipping Dragons from teleport", l_l_TeleportService_0_LocalPlayerTeleportData_0.Dragons);
            for v25, v26 in pairs(l_l_TeleportService_0_LocalPlayerTeleportData_0.Dragons) do
                v21(v26, v25 == 1);
            end;
        else
            local l_Value_0 = v12.PlayerData.LastDragonRidden.Value;
            if l_Value_0 ~= "" then
                v21(l_Value_0, true);
            end;
        end;
        v9.EquippedDragonsFromTeleport = true;
    end);
end);
return v0;