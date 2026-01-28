local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("TimeUtils");
local v3 = l_Sonar_0("RemoteUtils");
return {
    GrowthTime = {
        DisplayName = "GrowthBoost", 
        Image = "rbxassetid://7122285788", 
        Description = "Your dragon will grow faster!", 
        MaxDuration = 1200, 
        OnAddedCallback = function(_) --[[ Line: 15 ]] --[[ Name: OnAddedCallback ]]

        end, 
        OnRemovedCallback = function(_) --[[ Line: 17 ]] --[[ Name: OnRemovedCallback ]]

        end
    }, 
    ExpBoost = {
        Image = "rbxassetid://15295656753", 
        Description = "Your dragon will gain Exp faster!", 
        MaxDuration = 1200, 
        OnAddedCallback = function(_) --[[ Line: 24 ]] --[[ Name: OnAddedCallback ]]

        end, 
        OnRemovedCallback = function(_) --[[ Line: 26 ]] --[[ Name: OnRemovedCallback ]]

        end
    }, 
    Burn = {
        Image = "rbxassetid://73146376203384", 
        Description = "You're on fire!", 
        MaxDuration = 30, 
        OnAddedCallback = function(v8) --[[ Line: 34 ]] --[[ Name: OnAddedCallback ]]
            -- upvalues: v2 (copy), v3 (copy)
            v8:AddAilmentEffects("Burn", script.Burning:GetChildren());
            if v8.BurningConnection then
                return;
            else
                v8.BurningConnection = v2.AttachToTime(function() --[[ Line: 37 ]]
                    -- upvalues: v3 (ref), v8 (copy)
                    v3.GetRemoteEvent("MobDamageRemote"):FireServer(v8.DragonValue, (math.round(v8.MaxHealthValue.Value * 0.015)));
                end);
                if not v8.HasBurned then
                    v8.Maid:GiveTask(function() --[[ Line: 41 ]]
                        -- upvalues: v8 (copy)
                        if not v8.BurningConnection then
                            return;
                        else
                            v8.BurningConnection:Disconnect();
                            v8.BurningConnection = nil;
                            return;
                        end;
                    end);
                    v8.HasBurned = true;
                end;
                return;
            end;
        end, 
        OnRemovedCallback = function(v9) --[[ Line: 49 ]] --[[ Name: OnRemovedCallback ]]
            v9:RemoveAilmentEffects("Burn");
            if not v9.BurningConnection then
                return;
            else
                v9.BurningConnection:Disconnect();
                v9.BurningConnection = nil;
                return;
            end;
        end
    }, 
    ["Evil Root"] = {
        ForcedDisplayName = "Evil Root", 
        Image = "rbxassetid://101360831789842", 
        Description = "Prickly thorns harm your dragon", 
        MaxDuration = 5, 
        OnAddedCallback = function(v10) --[[ Line: 61 ]] --[[ Name: OnAddedCallback ]]
            -- upvalues: v2 (copy), v3 (copy)
            v10:AddAilmentEffects("Evil Root", script.EvilRoot:GetChildren());
            if v10.EvilRooConnection then
                return;
            else
                v10.EvilRooConnection = v2.AttachToTime(function() --[[ Line: 64 ]]
                    -- upvalues: v3 (ref), v10 (copy)
                    v3.GetRemoteEvent("MobDamageRemote"):FireServer(v10.DragonValue, (math.round(v10.MaxHealthValue.Value * 0.015)));
                end);
                if not v10.HasEvilRoot then
                    v10.Maid:GiveTask(function() --[[ Line: 68 ]]
                        -- upvalues: v10 (copy)
                        if not v10.EvilRooConnection then
                            return;
                        else
                            v10.EvilRooConnection:Disconnect();
                            v10.EvilRooConnection = nil;
                            return;
                        end;
                    end);
                    v10.HasEvilRoot = true;
                end;
                return;
            end;
        end, 
        OnRemovedCallback = function(v11) --[[ Line: 76 ]] --[[ Name: OnRemovedCallback ]]
            v11:RemoveAilmentEffects("Evil Root");
            if not v11.EvilRooConnection then
                return;
            else
                v11.EvilRooConnection:Disconnect();
                v11.EvilRooConnection = nil;
                return;
            end;
        end
    }, 
    Poison = {
        Image = "rbxassetid://90174923926940", 
        Description = "Your dragon is poisoned!", 
        MaxDuration = 10, 
        OnAddedCallback = function(v12) --[[ Line: 87 ]] --[[ Name: OnAddedCallback ]]
            -- upvalues: v2 (copy), v3 (copy)
            v12:AddAilmentEffects("Poison", script.Poison:GetChildren());
            if v12.BurningConnection then
                return;
            else
                v12.BurningConnection = v2.AttachToTime(function() --[[ Line: 90 ]]
                    -- upvalues: v3 (ref), v12 (copy)
                    v3.GetRemoteEvent("MobDamageRemote"):FireServer(v12.DragonValue, (math.round(v12.MaxHealthValue.Value * 0.015)));
                end);
                if not v12.HasBurned then
                    v12.Maid:GiveTask(function() --[[ Line: 94 ]]
                        -- upvalues: v12 (copy)
                        if not v12.BurningConnection then
                            return;
                        else
                            v12.BurningConnection:Disconnect();
                            v12.BurningConnection = nil;
                            return;
                        end;
                    end);
                    v12.HasBurned = true;
                end;
                return;
            end;
        end, 
        OnRemovedCallback = function(v13) --[[ Line: 102 ]] --[[ Name: OnRemovedCallback ]]
            v13:RemoveAilmentEffects("Poison");
            if not v13.BurningConnection then
                return;
            else
                v13.BurningConnection:Disconnect();
                v13.BurningConnection = nil;
                return;
            end;
        end
    }, 
    Bleed = {
        Image = "rbxassetid://112530483997987", 
        Description = "Your dragon is bleeding!", 
        MaxDuration = 30, 
        OnAddedCallback = function(v14) --[[ Line: 113 ]] --[[ Name: OnAddedCallback ]]
            -- upvalues: v2 (copy), v3 (copy)
            v14:AddAilmentEffects("Bleed", script.Bleed:GetChildren());
            if v14.BurningConnection then
                return;
            else
                v14.BurningConnection = v2.AttachToTime(function() --[[ Line: 116 ]]
                    -- upvalues: v3 (ref), v14 (copy)
                    v3.GetRemoteEvent("MobDamageRemote"):FireServer(v14.DragonValue, (math.round(v14.MaxHealthValue.Value * 0.015)));
                end);
                if not v14.HasBurned then
                    v14.Maid:GiveTask(function() --[[ Line: 120 ]]
                        -- upvalues: v14 (copy)
                        if not v14.BurningConnection then
                            return;
                        else
                            v14.BurningConnection:Disconnect();
                            v14.BurningConnection = nil;
                            return;
                        end;
                    end);
                    v14.HasBurned = true;
                end;
                return;
            end;
        end, 
        OnRemovedCallback = function(v15) --[[ Line: 128 ]] --[[ Name: OnRemovedCallback ]]
            v15:RemoveAilmentEffects("Burn");
            if not v15.BurningConnection then
                return;
            else
                v15.BurningConnection:Disconnect();
                v15.BurningConnection = nil;
                return;
            end;
        end
    }, 
    Corruption = {
        Image = "rbxassetid://101360831789842", 
        Description = "Your dragon has been afflicted with Corruption!", 
        MaxDuration = 5, 
        OnAddedCallback = function(v16) --[[ Line: 139 ]] --[[ Name: OnAddedCallback ]]
            -- upvalues: v2 (copy), l_Sonar_0 (copy)
            v16:AddAilmentEffects("Corruption", script.EvilRoot:GetChildren());
            if v16.CorruptionConnection then
                return;
            else
                v16.CorruptionConnection = v2.AttachToTime(function() --[[ Line: 142 ]]
                    -- upvalues: l_Sonar_0 (ref)
                    local v17 = l_Sonar_0("EventBossClient").GetCurrentFight();
                    if v17 then
                        v17.DamageSelfRemote:FireServer(8);
                    end;
                end);
                if not v16.HasEvilRoot then
                    v16.Maid:GiveTask(function() --[[ Line: 151 ]]
                        -- upvalues: v16 (copy)
                        if not v16.CorruptionConnection then
                            return;
                        else
                            v16.CorruptionConnection:Disconnect();
                            v16.CorruptionConnection = nil;
                            return;
                        end;
                    end);
                    v16.HasEvilRoot = true;
                end;
                return;
            end;
        end, 
        OnRemovedCallback = function(v18) --[[ Line: 159 ]] --[[ Name: OnRemovedCallback ]]
            v18:RemoveAilmentEffects("Corruption");
            if not v18.CorruptionConnection then
                return;
            else
                v18.CorruptionConnection:Disconnect();
                v18.CorruptionConnection = nil;
                return;
            end;
        end
    }
};