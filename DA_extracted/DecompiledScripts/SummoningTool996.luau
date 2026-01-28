local v0 = {};
v0.__index = v0;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = v5 and l_Sonar_0("BreedingService");
local v8 = l_Sonar_0("DragonService");
local v9 = not v5 and l_Sonar_0("DragonClassClient");
local v10 = not v5 and l_Sonar_0("NotificationsClient");
local v11 = not v5 and l_Sonar_0("SoundPlayer");
local v12 = {
    Error = "Unable to summon dragon", 
    AlreadyEquipped = "You already have this dragon equipped!", 
    Busy = "You are doing this too quickly!", 
    MaxEquipLimit = "You cannot equip another dragon!", 
    Max = "You are at max capacity for dragons!"
};
v0.new = function(v13) --[[ Line: 34 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v14 = setmetatable({}, v0);
    v14.Maid = v13.Maid;
    v14.EquippedToolClass = v13;
    v14.Tool = v14.EquippedToolClass.Tool;
    v14.PlayerWrapper = v14.EquippedToolClass.HotbarWrapper.PlayerWrapper;
    v14.ItemValue = v14.PlayerWrapper:_getItemIntValue(v14.Tool.Name);
    v14:Init();
    return v14;
end;
v0.Destroy = function(v15) --[[ Line: 50 ]] --[[ Name: Destroy ]]
    setmetatable(v15, nil);
end;
v0.Init = function(v16) --[[ Line: 54 ]] --[[ Name: Init ]]
    -- upvalues: v5 (copy)
    v16.LastUse = 0;
    v16.Busy = false;
    v16.SummonValues = v16.EquippedToolClass.ItemData.SummonValues;
    v16.SummonValues.ItemType = "SummoningTool";
    if v5 then
        v16:InitServer();
        return;
    else
        v16:InitClient();
        return;
    end;
end;
v0.InitServer = function(v17) --[[ Line: 68 ]] --[[ Name: InitServer ]]
    v17.EquipRemote = Instance.new("RemoteFunction");
    v17.Maid:GiveTask(v17.EquipRemote);
    v17.EquipRemote.Name = "EquipRemote";
    v17.EquipRemote.OnServerInvoke = function(v18, v19) --[[ Line: 72 ]]
        -- upvalues: v17 (copy)
        if v18 ~= v17.EquippedToolClass.Player then
            return;
        else
            return v17:Use(v19);
        end;
    end;
    v17.EquipRemote.Parent = v17.EquippedToolClass.Slot;
end;
v0.Clicked = function(v20, v21) --[[ Line: 82 ]] --[[ Name: Clicked ]]
    -- upvalues: v10 (copy), v8 (copy), v11 (copy), l_ReplicatedStorage_0 (copy), v9 (copy), l_Sonar_0 (copy), v12 (copy)
    if v21 == Enum.UserInputState.Begin then
        v20.Maid:GiveTask(task.spawn(function() --[[ Line: 84 ]]
            -- upvalues: v20 (copy), v10 (ref), v8 (ref), v11 (ref), l_ReplicatedStorage_0 (ref), v9 (ref), l_Sonar_0 (ref), v12 (ref)
            local v22 = v20:CanUse();
            local l_v22_0 = v22;
            if v22 == true then
                for _, v25 in v20.EquippedToolClass.Handle:GetChildren() do
                    if v25:IsA("Sound") then
                        v25:Play();
                    elseif v25:IsA("ParticleEmitter") then
                        v25.Enabled = true;
                        task.delay(2, function() --[[ Line: 94 ]]
                            -- upvalues: v25 (copy)
                            v25.Enabled = false;
                        end);
                    end;
                end;
                task.wait(2);
                local l_v20_DragonValue_0 = v20:GetDragonValue();
                local v27 = l_v20_DragonValue_0 and l_v20_DragonValue_0.Name or nil;
                l_v22_0 = v20:Use(v27);
            end;
            if l_v22_0 then
                if typeof(l_v22_0) == "Instance" then
                    v10.Notify({
                        Message = string.format("You have summoned %s!", v8.GetNameFromDragon(l_v22_0)), 
                        Preset = "Green", 
                        Type = "SummoningToolSuccess"
                    });
                    v11:PlayLocalSound(l_ReplicatedStorage_0.Assets.Audio.ItemStream.Legendary);
                    if v20.PlayerWrapper.CurrentDragon then
                        v20.PlayerWrapper.CurrentDragon:_removeFromSeat();
                    end;
                    v9.MountDragonFromValue(l_v22_0, true);
                    l_Sonar_0("HotbarClient").UnequipTools();
                    return;
                else
                    v10.Notify({
                        Message = v12[l_v22_0] or v12.Error, 
                        Preset = "Red", 
                        Type = "SummoningTool"
                    });
                end;
            end;
        end));
        return Enum.ContextActionResult.Sink;
    else
        return Enum.ContextActionResult.Pass;
    end;
end;
v0.InitClient = function(v28) --[[ Line: 138 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ContextActionService_0 (copy), l_UserInputService_0 (copy)
    v28.Maid:GiveTask(function() --[[ Line: 139 ]]
        -- upvalues: v28 (copy)
        v28.Destroying = true;
    end);
    if v28.EquippedToolClass.IsLocalPlayer then
        v28.EquipRemote = v28.EquippedToolClass.Slot:WaitForChild("EquipRemote");
        l_ContextActionService_0:BindActionAtPriority("UseTool", function(_, v30, _) --[[ Line: 149 ]]
            -- upvalues: v28 (copy)
            if v30 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            else
                v28:Clicked(v30);
                return Enum.ContextActionResult.Sink;
            end;
        end, false, Enum.ContextActionPriority.Low.Value, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2);
        v28.Maid:GiveTask(function() --[[ Line: 162 ]]
            -- upvalues: l_ContextActionService_0 (ref)
            l_ContextActionService_0:UnbindAction("UseTool");
        end);
        v28.Maid:GiveTask(l_UserInputService_0.TouchTapInWorld:Connect(function(_, v33) --[[ Line: 166 ]]
            -- upvalues: v28 (copy)
            if v33 then
                return;
            else
                v28:Clicked(Enum.UserInputState.Begin);
                return;
            end;
        end));
    end;
end;
v0.GetDragonValue = function(v34, v35) --[[ Line: 175 ]] --[[ Name: GetDragonValue ]]
    if v35 then
        local l_FirstChild_0 = v34.PlayerWrapper.DragonsData:FindFirstChild(v35);
        if l_FirstChild_0 and l_FirstChild_0.Value == v34.SummonValues.Species then
            return l_FirstChild_0;
        end;
    end;
    for _, v38 in v34.PlayerWrapper.DragonsData:GetChildren() do
        if v38.Value == v34.SummonValues.Species then
            return v38;
        end;
    end;
    return nil;
end;
v0.CanUse = function(v39, v40) --[[ Line: 192 ]] --[[ Name: CanUse ]]
    if v39.Busy then
        return "Busy";
    elseif tick() - v39.LastUse < 1 then
        return "Busy";
    else
        local l_v39_DragonValue_0 = v39:GetDragonValue(v40);
        if l_v39_DragonValue_0 and v39.PlayerWrapper.DragonsFolder:FindFirstChild(l_v39_DragonValue_0.Name) then
            return "AlreadyEquipped";
        else
            return true;
        end;
    end;
end;
v0.Use = function(v42, v43) --[[ Line: 213 ]] --[[ Name: Use ]]
    -- upvalues: v5 (copy), v7 (copy), v8 (copy)
    local v44 = v42:CanUse(v43);
    if v44 ~= true then
        return v44;
    else
        v42.LastUse = tick();
        v42.Busy = true;
        local v45 = nil;
        if v5 then
            local l_v42_DragonValue_0 = v42:GetDragonValue(v43);
            if not l_v42_DragonValue_0 then
                if v42.PlayerWrapper:CanGiveIndexedItem("Dragons") then
                    l_v42_DragonValue_0 = v7.CreateDragon(v42.PlayerWrapper, v42.SummonValues, true);
                    v42.PlayerWrapper.DragonpediaWrapper:DragonHatched(l_v42_DragonValue_0);
                else
                    v42.Busy = false;
                    return "Max";
                end;
            end;
            local v47 = v8.CanEquipDragon(l_v42_DragonValue_0, v42.PlayerWrapper);
            if v47 ~= true then
                v42.Busy = false;
                return v47;
            else
                v45 = v42.PlayerWrapper.DragonWrapper:_equip(l_v42_DragonValue_0.Name) and l_v42_DragonValue_0 or false;
            end;
        else
            v45 = v42.EquipRemote:InvokeServer(v43);
        end;
        v42.Busy = false;
        return v45;
    end;
end;
return v0;