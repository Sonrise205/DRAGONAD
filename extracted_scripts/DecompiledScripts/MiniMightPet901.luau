local v0 = {};
v0.__index = v0;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("RemoteUtils");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_RunService_0:IsServer();
local v11 = l_Sonar_0(v9.Get("MiniMightPetConfig"));
local v12 = v8.GetRemoteEvent("PetSpawned");
v0.new = function(v13) --[[ Line: 26 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v14 = setmetatable({}, v0);
    v14.Maid = v13.Maid;
    v14.EquippedToolClass = v13;
    v14.Tool = v14.EquippedToolClass.Tool;
    v14.ItemValue = v14.EquippedToolClass.HotbarWrapper.PlayerWrapper:_getItemIntValue(v14.Tool.Name);
    v14:Init();
    return v14;
end;
v0.Init = function(v15) --[[ Line: 39 ]] --[[ Name: Init ]]
    -- upvalues: v10 (copy)
    if v10 then
        v15:InitServer();
        return;
    else
        v15:InitClient();
        return;
    end;
end;
v0.InitServer = function(v16) --[[ Line: 47 ]] --[[ Name: InitServer ]]
    -- upvalues: v7 (copy)
    v16.EquipMiniMightRemote = Instance.new("RemoteEvent");
    v16.Maid:GiveTask(v16.EquipMiniMightRemote);
    v16.EquipMiniMightRemote.Name = "EquipMiniMightRemote";
    v16.Maid:GiveTask(v16.EquipMiniMightRemote.OnServerEvent:Connect(function(v17) --[[ Line: 52 ]]
        -- upvalues: v16 (copy), v7 (ref)
        if v17 ~= v16.EquippedToolClass.Player then
            return;
        else
            local l_Character_0 = v17.Character;
            if not l_Character_0 or not l_Character_0.PrimaryPart then
                return;
            else
                local v19 = v7.getWrapperFromPlayer(v17);
                if not v19 then
                    return;
                else
                    v16:SpawnMiniMight(v19, l_Character_0);
                    return;
                end;
            end;
        end;
    end));
    v16.EquipMiniMightRemote.Parent = v16.EquippedToolClass.Slot;
end;
v0.InitClient = function(v20) --[[ Line: 73 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ContextActionService_0 (copy)
    v20.EquipMiniMightRemote = v20.EquippedToolClass.Slot:WaitForChild("EquipMiniMightRemote");
    l_ContextActionService_0:BindActionAtPriority("EquipMiniMight", function(_, v22) --[[ Line: 78 ]]
        -- upvalues: v20 (copy)
        if v22 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        else
            v20.EquipMiniMightRemote:FireServer();
            return Enum.ContextActionResult.Sink;
        end;
    end, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch, Enum.KeyCode.ButtonR2);
    v20.Maid:GiveTask(function() --[[ Line: 93 ]]
        -- upvalues: l_ContextActionService_0 (ref)
        l_ContextActionService_0:UnbindAction("EquipMiniMight");
    end);
end;
v0.SpawnMiniMight = function(v23, v24, v25, v26) --[[ Line: 98 ]] --[[ Name: SpawnMiniMight ]]
    -- upvalues: v6 (copy), v11 (copy), l_Workspace_0 (copy), v12 (copy)
    local l_MiniMightMaid_0 = v24.Maid.MiniMightMaid;
    local l_Name_0 = v23.Tool.Name;
    local v29 = l_MiniMightMaid_0 and l_MiniMightMaid_0.MiniMightPet;
    local v30 = v29 and v29:GetAttribute("PetId");
    if v30 and v30 == l_Name_0 and l_MiniMightMaid_0 then
        l_MiniMightMaid_0:Destroy();
        return;
    else
        local v31 = v6.new();
        v24.Maid.MiniMightMaid = v31;
        local v32 = v11[l_Name_0];
        local l_Player_0 = v24.Player;
        local l_Part_0 = Instance.new("Part");
        l_Part_0.Name = "Pet_" .. l_Player_0.Name;
        l_Part_0.Size = Vector3.new(3, 3, 3, 0);
        l_Part_0.Shape = Enum.PartType.Ball;
        if v29 and v29.Parent then
            l_Part_0:PivotTo(v29:GetPivot() + Vector3.new(0, 5, 0, 0));
        else
            l_Part_0:PivotTo(v25.PrimaryPart.CFrame + Vector3.new(0, 1, 0, 0));
        end;
        l_Part_0:SetAttribute("PetOwner", l_Player_0.UserId);
        if l_Name_0 and v32 then
            l_Part_0:SetAttribute("Rig", v26 ~= nil and v26 or v32.Rig);
            l_Part_0:SetAttribute("StateMachine", v32.StateMachine);
            l_Part_0:SetAttribute("PetId", l_Name_0);
            local l_RemoteEvent_0 = Instance.new("RemoteEvent");
            l_RemoteEvent_0.Name = "PiggybackRemote";
            l_RemoteEvent_0.Parent = l_Part_0;
            v31:GiveTask(l_RemoteEvent_0.OnServerEvent:Connect(function(v36, v37) --[[ Line: 146 ]]
                -- upvalues: l_Player_0 (copy), l_Part_0 (copy)
                if v36 == l_Player_0 then
                    l_Part_0:SetAttribute("Piggyback", v37);
                end;
            end));
            l_Part_0:AddTag("%PetMob");
            l_Part_0.Parent = l_Workspace_0;
            l_Part_0:SetNetworkOwner(l_Player_0);
            v12:FireClient(l_Player_0);
            print("Pet Spawned:", l_Name_0, l_Player_0.Name);
            v31.MiniMightPet = l_Part_0;
            return l_Part_0;
        else
            if l_Name_0 and l_Name_0 ~= "" and not v32 then
                warn("MISSING CONFIG FOR PET:", v26);
            end;
            return nil;
        end;
    end;
end;
v0.Destroy = function(v38) --[[ Line: 163 ]] --[[ Name: Destroy ]]
    setmetatable(v38, nil);
end;
return v0;