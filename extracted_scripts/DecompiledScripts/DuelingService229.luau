local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DragonService");
local v5 = l_Sonar_0("PlayerUtils");
local v6 = l_Sonar_0("SettingsUtils");
local v7 = not v2 and l_Sonar_0("UnequipZoneClass");
local _ = l_Sonar_0("GuildWarsService");
local _ = game:GetService("Players").LocalPlayer;
local v22 = {
    InTutorial = function(_, v11) --[[ Line: 27 ]] --[[ Name: InTutorial ]]
        -- upvalues: v5 (copy)
        return string.format("%s is currently in a tutorial.", v5.GetPlayerName(v11));
    end, 
    IsDueling = function(_, v13) --[[ Line: 31 ]] --[[ Name: IsDueling ]]
        -- upvalues: v5 (copy)
        return string.format("%s is currently in a duel.", v5.GetPlayerName(v13));
    end, 
    NotSettingEveryone = function(_, v15) --[[ Line: 35 ]] --[[ Name: NotSettingEveryone ]]
        -- upvalues: v5 (copy)
        return string.format("%s is not allowing duels.", v5.GetPlayerName(v15));
    end, 
    NotSettingFriends = function(_, v17) --[[ Line: 39 ]] --[[ Name: NotSettingFriends ]]
        -- upvalues: v5 (copy)
        return string.format("%s is only allowing duels from friends.", v5.GetPlayerName(v17));
    end, 
    TooFar = function() --[[ Line: 43 ]] --[[ Name: TooFar ]]
        return "You are too far away to duel this person!";
    end, 
    InUnequipZone = function(_, _) --[[ Line: 47 ]] --[[ Name: InUnequipZone ]]
        return "You cannot duel whilst in a community zone!";
    end, 
    Storage = function() --[[ Line: 51 ]] --[[ Name: Storage ]]
        return "This dragon is in stables!";
    end, 
    NotInGuildSelf = function() --[[ Line: 55 ]] --[[ Name: NotInGuildSelf ]]
        return string.format("You must be in a guild to duel.");
    end, 
    NotInGuild = function(_, v21) --[[ Line: 58 ]] --[[ Name: NotInGuild ]]
        -- upvalues: v5 (copy)
        return string.format("%s must be in a guild to duel.", v5.GetPlayerName(v21));
    end, 
    NoGuildWar = function() --[[ Line: 61 ]] --[[ Name: NoGuildWar ]]
        return "Guild wars is inactive right now!";
    end
};
v0.GetIssueFromReason = function(v23) --[[ Line: 67 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v22 (copy)
    return v22[v23[1]](table.unpack(v23));
end;
v0.CanDuelPlayer = function(v24, v25, v26) --[[ Line: 72 ]] --[[ Name: CanDuelPlayer ]]
    -- upvalues: v2 (copy), v7 (copy), v6 (copy)
    if v25.InTutorial then
        return {
            "InTutorial", 
            v25.Player
        };
    elseif v25:IsInAction("Dueling") then
        return {
            "IsDueling", 
            v25.Player
        };
    elseif (v25.Character.PrimaryPart.Position - v24.PrimaryPart.Position).Magnitude > 100 then
        return {
            "TooFar"
        };
    elseif not v2 and v7:InUnequipZone() then
        return {
            "InUnequipZone"
        };
    elseif v24.GuildValue.Value == "" then
        return {
            "NotInGuildSelf"
        };
    elseif v25.GuildValue.Value == "" then
        return {
            "NotInGuild", 
            v25.Player
        };
    else
        if not v26 then
            local v27 = v6.GetRequestStatusForPlayer(v24.Player, v25.Player, "Dueling");
            if v27 ~= true then
                return {
                    v27, 
                    v25.Player
                };
            end;
        end;
        return true;
    end;
end;
v0.CanSelectDragon = function(v28) --[[ Line: 118 ]] --[[ Name: CanSelectDragon ]]
    -- upvalues: v4 (copy)
    if not v4.CanDragonInteract(v28) then
        return {
            "Storage"
        };
    elseif v4.IsDragonInYouth(v4.GetAge(v28.Age.Value)) then
        return {
            "TooYoung"
        };
    elseif v4.IsDragonDead(v28) then
        return {
            "Dead"
        };
    else
        return true;
    end;
end;
v0.MaxFightDistance = 250;
v0.MaxRequestDistance = 100;
v0.FightDuration = 120;
return v0;