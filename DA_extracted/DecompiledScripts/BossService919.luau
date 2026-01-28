local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("GameUtils");
local v7 = l_Sonar_0("SettingsUtils");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("WorldService");
local v10 = l_Sonar_0("Constants");
local v11 = {
    "NoOne", 
    "Everyone", 
    "Party", 
    "Friends"
};
local v12 = {
    ErrorWithOwner = function() --[[ Line: 38 ]] --[[ Name: ErrorWithOwner ]]
        return "Owner of Boss queue could not be found!";
    end, 
    MaxQueue = function() --[[ Line: 41 ]] --[[ Name: MaxQueue ]]
        return "This Boss queue is at max players!";
    end, 
    NotSettingParty = function() --[[ Line: 44 ]] --[[ Name: NotSettingParty ]]
        return "Only party members can join this Boss queue!";
    end, 
    NotSettingFriends = function() --[[ Line: 47 ]] --[[ Name: NotSettingFriends ]]
        return "Only friends can join this Boss queue!";
    end, 
    NotSettingEveryone = function() --[[ Line: 50 ]] --[[ Name: NotSettingEveryone ]]
        return "This is a solo Boss queue!";
    end, 
    TooYoung = function() --[[ Line: 54 ]] --[[ Name: TooYoung ]]
        return "This dragon is too young to fight!";
    end, 
    Dead = function() --[[ Line: 58 ]] --[[ Name: Dead ]]
        return "This dragon needs reviving!";
    end, 
    DragonNotSelected = function() --[[ Line: 62 ]] --[[ Name: DragonNotSelected ]]
        return "Not all players have selected their dragons!";
    end, 
    Storage = function() --[[ Line: 66 ]] --[[ Name: Storage ]]
        return "This dragon is in the stables!";
    end, 
    OnDragonflight = function() --[[ Line: 70 ]] --[[ Name: OnDragonflight ]]
        return "This dragon is currently on a Dragonflight!";
    end, 
    CantInteract = function() --[[ Line: 73 ]] --[[ Name: CantInteract ]]
        return "This dragon is busy!";
    end, 
    MaxInstances = function() --[[ Line: 77 ]] --[[ Name: MaxInstances ]]
        return "All boss fights are in progress, you cannot fight right now!";
    end
};
local v13 = v9.GetWorldName();
local v14 = l_Sonar_0(v8.Get("Bosses"));
local l_Boss_0 = l_ReplicatedStorage_0:WaitForChild("Boss");
local l_CanCreate_0 = l_Boss_0:WaitForChild("CanCreate");
local v17 = v6.GetWorkspaceInteraction("Boss", 0);
local v18 = v17 and v17:FindFirstChild("StartZone") and true or false;
v0.GetJoinSetting = function(v19) --[[ Line: 99 ]] --[[ Name: GetJoinSetting ]]
    -- upvalues: v11 (copy)
    return table.find(v11, v19) and v19 or v11[1];
end;
v0.CanStartBoss = function(v20) --[[ Line: 104 ]] --[[ Name: CanStartBoss ]]
    -- upvalues: l_CanCreate_0 (copy)
    if not l_CanCreate_0.Value then
        return {
            "MaxInstances"
        };
    else
        for _, v22 in pairs(v20.Players:GetChildren()) do
            if not v22.Dragon.Value then
                return {
                    "DragonNotSelected"
                };
            end;
        end;
        return true;
    end;
end;
v0.CanJoinQueue = function(v23, v24) --[[ Line: 120 ]] --[[ Name: CanJoinQueue ]]
    -- upvalues: l_Players_0 (copy), v7 (copy)
    local l_l_Players_0_FirstChild_0 = l_Players_0:FindFirstChild(v24.Name);
    if not l_l_Players_0_FirstChild_0 then
        return {
            "ErrorWithOwner", 
            v24.Name
        };
    else
        local v26 = v7.GetRequestStatusFromType(v23, l_l_Players_0_FirstChild_0, v24.Join.Value);
        if v26 ~= true then
            return {
                v26, 
                l_l_Players_0_FirstChild_0
            };
        elseif #v24.Players:GetChildren() >= 4 then
            return {
                "MaxQueue"
            };
        else
            return true;
        end;
    end;
end;
v0.CanSelectDragon = function(v27) --[[ Line: 138 ]] --[[ Name: CanSelectDragon ]]
    -- upvalues: v5 (copy), v12 (copy)
    if not v5.CanDragonInteract(v27) then
        return {
            "Storage"
        };
    else
        local v28 = v5.CanInteractWithDragon(v27);
        if v28 ~= true then
            return {
                v12[v28] and v28 or "CantInteract"
            };
        elseif v5.IsDragonInYouth(v5.GetAge(v27.Age.Value)) then
            return {
                "TooYoung"
            };
        elseif v5.IsDragonDead(v27) then
            return {
                "Dead"
            };
        else
            return true;
        end;
    end;
end;
v0.GetIssueFromReason = function(v29) --[[ Line: 159 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v12 (copy)
    return v12[v29[1]](table.unpack(v29));
end;
v0.CanCreateQueue = function() --[[ Line: 163 ]] --[[ Name: CanCreateQueue ]]
    -- upvalues: l_CanCreate_0 (copy)
    if not l_CanCreate_0.Value then
        return "MaxInstances";
    else
        return true;
    end;
end;
v0.GetWorldBossData = function() --[[ Line: 171 ]] --[[ Name: GetWorldBossData ]]
    -- upvalues: v14 (copy), v13 (copy)
    return v14[v13];
end;
v0.GetBossWorkspaceFolder = function() --[[ Line: 175 ]] --[[ Name: GetBossWorkspaceFolder ]]
    -- upvalues: v17 (copy)
    return v17;
end;
v0.GetBossConfigFolder = function() --[[ Line: 179 ]] --[[ Name: GetBossConfigFolder ]]
    -- upvalues: l_Boss_0 (copy)
    return l_Boss_0;
end;
v0.HasQueue = function() --[[ Line: 183 ]] --[[ Name: HasQueue ]]
    -- upvalues: v18 (copy)
    return v18;
end;
v0.HasBossQueue = v18;
v10.HideHUDInBossFight = v18;
v0.TotalStages = 3;
v0.MaxFightQueue = 4;
v0.MaxLives = 3;
v0.MaxChests = 3;
v0.FightDuration = 300;
v0.WaitDuration = 0;
v0.SpawnDuration = 600;
v0.TotalStageMobs = 4;
v0.FreezeAttribute = "BossFreeze";
v0.FreezeDuration = 5;
v0.FreezeDebounce = 8;
v0.WorldBossRange = 250;
v0.WorldBossTag = "InWorldBoss";
v0.TestingMode = false;
return v0;