local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DragonClassClient");
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("ItemReplicationUtils");
local v7 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_Dragonsflights_0 = l_ReplicatedStorage_0.Assets.Dragonsflights;
v0.CreateCutsceneDragon = function(v10, v11) --[[ Line: 25 ]] --[[ Name: CreateCutsceneDragon ]]
    -- upvalues: v5 (copy), v6 (copy), l_LocalPlayer_0 (copy), l_Dragonsflights_0 (copy), l_CollectionService_0 (copy), v7 (copy), v4 (copy)
    local v12 = v5.GetSpeciesFromName(v10.Value);
    local v13 = v5.GetAge(v10:WaitForChild("Age").Value);
    local v14 = v10:WaitForChild("Legacy").Value and v12.Models and v12.Models.Legacy and "Legacy" or "Advanced";
    local v15 = v6.Get(v12, {
        "Models", 
        v14, 
        "Ages", 
        v13, 
        "Model"
    }):Clone();
    v5.TagCosmeticsForDragon(v15, {
        DragonValue = v10, 
        DragonOwner = l_LocalPlayer_0, 
        Accessories = true, 
        Cosmetics = true
    });
    if v11 then
        local v16 = v15.PrimaryPart.Size.Y / 2;
        v15:SetPrimaryPartCFrame(v11 * CFrame.new(0, v16, 0));
    end;
    v15.Parent = workspace.CurrentCamera;
    l_Dragonsflights_0.Data:Clone().Parent = v15;
    l_Dragonsflights_0.Remotes:Clone().Parent = v15;
    l_CollectionService_0:AddTag(v15, "CutsceneDragon");
    l_CollectionService_0:AddTag(v15, "UserDragon");
    l_CollectionService_0:AddTag(v15.PrimaryPart, v7.DragonTag);
    local v17 = nil;
    repeat
        v17 = v4.getDragonFromParentModel(v15);
        if not v17 then
            task.wait();
        end;
    until v17;
    v17.AnimationPlayer:PlayTrack("Idle", 0);
    v15.PrimaryPart.Anchored = false;
    return v17;
end;
return v0;