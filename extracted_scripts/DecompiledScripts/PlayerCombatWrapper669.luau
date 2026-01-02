local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Maid");
local _ = l_Sonar_0("TimeUtils");
local v7 = l_Sonar_0("WorldService");
local v8 = l_Sonar_0("MissionsService");
local v9 = l_Sonar_0("TitlesService");
local _ = l_Sonar_0("CombatService");
local v11 = l_Sonar_0("TutorialService");
local _ = require(l_ReplicatedStorage_0:WaitForChild("Nevermore"));
local v13 = game:GetService("RunService"):IsServer();
local v14 = l_Sonar_0("Constants");
local l_PlayerWrappers_0 = v14.PlayerWrappers;
local _ = v14.PlayerHits;
local l_PlayerHitCooldown_0 = v14.PlayerHitCooldown;
local _ = v14.PlayerHealCooldown;
local v19 = v14.CombatLogCooldown or 10;
local _ = v14.PlayerDeathCooldown;
local v21 = v7.IsPVPWorld();
local v22 = {
    GetTime = function() --[[ Line: 40 ]] --[[ Name: GetTime ]]
        return tick();
    end
};
v0.new = function(v23) --[[ Line: 45 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v13 (copy), v21 (copy), l_Players_0 (copy), l_CollectionService_0 (copy), v14 (copy)
    local v24 = setmetatable({}, v0);
    v24.Maid = v23.Maid;
    v24.Player = v23.Player;
    v24.PlayerWrapper = v23;
    if v13 then
        v24.HitsFolder = Instance.new("Folder");
        v24.HitsFolder.Name = "Health";
        v24.HitsFolder.Parent = v24.Player;
        v24.DeadValue = Instance.new("BoolValue");
        v24.DeadValue.Name = "IsDead";
        v24.DeadValue.Parent = v24.HitsFolder;
        v24.NextEntityCombatValue = Instance.new("NumberValue");
        v24.NextEntityCombatValue.Name = "NextEntityCombat";
        v24.NextEntityCombatValue.Parent = v24.HitsFolder;
        if v21 then
            v24.NextCombatLogValue = Instance.new("NumberValue");
            v24.NextCombatLogValue.Name = "NextCombatLog";
            v24.NextCombatLogValue.Parent = v24.HitsFolder;
            table.insert(v23.OnRemoved, function() --[[ Line: 76 ]]
                -- upvalues: v24 (copy), l_Players_0 (ref), v23 (copy), v0 (ref)
                if not v24.LastPlayerWhoHit then
                    return;
                elseif not l_Players_0:FindFirstChild(v24.LastPlayerWhoHit.Name) then
                    return;
                elseif not v24:IsInPVPCombat() then
                    return;
                else
                    for _, v26 in pairs(v23.Dragons) do
                        local l_LastPlayerWhoHit_0 = v26.LastPlayerWhoHit;
                        if l_LastPlayerWhoHit_0 then
                            task.spawn(v0.GivePVPKillToPlayer, l_LastPlayerWhoHit_0);
                        end;
                    end;
                    return;
                end;
            end);
        end;
        l_CollectionService_0:AddTag(v24.Player, v14.AlivePlayerTag);
    else
        v24.HitsFolder = v24.Player:WaitForChild("Health");
        v24.DeadValue = v24.HitsFolder:WaitForChild("IsDead");
        if v21 then
            v24.NextCombatLogValue = v24.HitsFolder:WaitForChild("NextCombatLog");
            v24.Maid:GiveTask(v24.NextCombatLogValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 106 ]]
                -- upvalues: v24 (copy)
                print(v24.NextCombatLogValue.Value);
            end));
        end;
    end;
    for v28, v29 in pairs(v0) do
        if not v23[v28] and type(v29) == "function" then
            v23[v28] = function(_, ...) --[[ Line: 120 ]]
                -- upvalues: v29 (copy), v24 (copy)
                return v29(v24, ...);
            end;
        end;
    end;
    return v24;
end;
v0._setPVPHit = function(v31, v32) --[[ Line: 129 ]] --[[ Name: _setPVPHit ]]
    -- upvalues: v22 (copy), v19 (copy)
    v31.LastPlayerWhoHit = v32;
    v31.NextCombatLogValue.Value = v22:GetTime() + v19;
end;
v0.IsInCombat = function(v33) --[[ Line: 135 ]] --[[ Name: IsInCombat ]]
    -- upvalues: v22 (copy)
    if v33:IsInPVPCombat() then
        return true;
    elseif not v33.NextEntityCombatValue then
        return false;
    else
        return v22:GetTime() < v33.NextEntityCombatValue.Value;
    end;
end;
v0.IsInPVPCombat = function(v34) --[[ Line: 149 ]] --[[ Name: IsInPVPCombat ]]
    -- upvalues: v22 (copy)
    if not v34.NextCombatLogValue then
        return false;
    else
        return v22:GetTime() < v34.NextCombatLogValue.Value;
    end;
end;
v0.CanGetDamaged = function(v35) --[[ Line: 157 ]] --[[ Name: CanGetDamaged ]]
    -- upvalues: v11 (copy)
    if not v11.HasCompletedPrimaryTutorial(v35.PlayerWrapper) then
        return;
    else
        return true;
    end;
end;
v0.CanAttack = function(_) --[[ Line: 166 ]] --[[ Name: CanAttack ]]
    return true;
end;
v0.DamagedByEntity = function(v37, v38) --[[ Line: 172 ]] --[[ Name: DamagedByEntity ]]
    -- upvalues: v22 (copy), l_PlayerHitCooldown_0 (copy), v21 (copy)
    v37.NextEntityCombatValue.Value = v22:GetTime() + l_PlayerHitCooldown_0;
    if v21 and v38 then
        v37:_setPVPHit(v38);
        return;
    else
        v37.LastPlayerWhoHit = nil;
        return;
    end;
end;
v0._givePVPKill = function(v39, v40) --[[ Line: 182 ]] --[[ Name: _givePVPKill ]]
    -- upvalues: v8 (copy), v9 (copy)
    v39.PlayerWrapper:GiveItem("Currency", "PVPToken", 1, "PVP");
    v8.IncrementProgress(v40, {
        Type = "PVPKill", 
        Amount = 1
    });
    v9.IncrementProgress(v40, {
        Type = "PVPKill", 
        Amount = 1
    });
end;
v0.GivePVPKillToPlayer = function(v41) --[[ Line: 197 ]] --[[ Name: GivePVPKillToPlayer ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v42 = l_PlayerWrappers_0[v41];
    if not v42 then
        return;
    else
        v42:_givePVPKill();
        return;
    end;
end;
return v0;