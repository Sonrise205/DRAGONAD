local v0 = {};
local l_Sonar_0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"));
local v2 = l_Sonar_0("PlayerUtils");
local v3 = l_Sonar_0("SettingsUtils");
local l_PlayerWrappers_0 = l_Sonar_0("Constants").PlayerWrappers;
local v13 = {
    NotLeader = function() --[[ Line: 13 ]] --[[ Name: NotLeader ]]
        return "You are not the leader of the party.";
    end, 
    InParty = function(_, v6) --[[ Line: 17 ]] --[[ Name: InParty ]]
        -- upvalues: v2 (copy)
        return string.format("%s is in another party.", v2.GetPlayerName(v6));
    end, 
    InYourParty = function(_, v8) --[[ Line: 21 ]] --[[ Name: InYourParty ]]
        -- upvalues: v2 (copy)
        return string.format("%s is in your party.", v2.GetPlayerName(v8));
    end, 
    NotSettingEveryone = function(_, v10) --[[ Line: 25 ]] --[[ Name: NotSettingEveryone ]]
        -- upvalues: v2 (copy)
        return string.format("%s is not allowing invites.", v2.GetPlayerName(v10));
    end, 
    NotSettingFriends = function(_, v12) --[[ Line: 29 ]] --[[ Name: NotSettingFriends ]]
        -- upvalues: v2 (copy)
        return string.format("%s is only allowing invites from friends.", v2.GetPlayerName(v12));
    end
};
local function _(v14) --[[ Line: 35 ]] --[[ Name: getPartyValue ]]
    local l_Settings_0 = v14:FindFirstChild("Settings");
    return l_Settings_0 and l_Settings_0:FindFirstChild("CurrentParty");
end;
v0.IsInParty = function(v17) --[[ Line: 41 ]] --[[ Name: IsInParty ]]
    return v17.Value ~= 0;
end;
v0.IsInPlayersParty = function(v18, v19) --[[ Line: 46 ]] --[[ Name: IsInPlayersParty ]]
    -- upvalues: v0 (copy)
    if not v0.IsInParty(v18) then
        return;
    else
        return v18.Value == v19.Value;
    end;
end;
v0.IsPartyLeader = function(v20, v21) --[[ Line: 55 ]] --[[ Name: IsPartyLeader ]]
    return v21.Value == v20.UserId;
end;
v0.CanInvitePlayer = function(v22, v23, v24) --[[ Line: 60 ]] --[[ Name: CanInvitePlayer ]]
    -- upvalues: v0 (copy), v3 (copy)
    local l_Settings_1 = v22:FindFirstChild("Settings");
    local v26 = l_Settings_1 and l_Settings_1:FindFirstChild("CurrentParty");
    local l_Settings_2 = v23:FindFirstChild("Settings");
    l_Settings_1 = l_Settings_2 and l_Settings_2:FindFirstChild("CurrentParty");
    if v0.IsInParty(v26) and not v0.IsPartyLeader(v22, v26) then
        return {
            "NotLeader"
        };
    elseif v0.IsInPlayersParty(v26, l_Settings_1) then
        return {
            "InYourParty", 
            v23
        };
    elseif v0.IsInParty(l_Settings_1) then
        return {
            "InParty", 
            v23
        };
    else
        if not v24 then
            l_Settings_2 = v3.GetRequestStatusForPlayer(v22, v23, "Party");
            if l_Settings_2 ~= true then
                return {
                    l_Settings_2, 
                    v23
                };
            end;
        end;
        return true;
    end;
end;
v0.GetPartyMembersInGame = function(v28) --[[ Line: 88 ]] --[[ Name: GetPartyMembersInGame ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v29 = l_PlayerWrappers_0[v28];
    local v30 = v29 and v29.PartyWrapper;
    return v30 and v30:_getActivePartyMembers();
end;
v0.GetTotalPartyMembers = function(v31) --[[ Line: 96 ]] --[[ Name: GetTotalPartyMembers ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v32 = l_PlayerWrappers_0[v31];
    local v33 = v32 and v32.PartyWrapper;
    return v33 and v33:_getTotalPartyMembers();
end;
v0.IsInActiveParty = function(v34) --[[ Line: 104 ]] --[[ Name: IsInActiveParty ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    local v35 = l_PlayerWrappers_0[v34];
    if not v35 then
        return;
    elseif not v35.PartyWrapper then
        return;
    else
        return v35.PartyWrapper:_isInActiveParty(v34);
    end;
end;
v0.GetIssueFromReason = function(v36) --[[ Line: 117 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v13 (copy)
    return v13[v36[1]](table.unpack(v36));
end;
v3.RequestHandlers.Party = function(v37, v38) --[[ Line: 122 ]]
    -- upvalues: v0 (copy)
    local l_IsInPlayersParty_0 = v0.IsInPlayersParty;
    local l_Settings_3 = v37:FindFirstChild("Settings");
    local v41 = l_Settings_3 and l_Settings_3:FindFirstChild("CurrentParty");
    local l_Settings_4 = v38:FindFirstChild("Settings");
    if not l_IsInPlayersParty_0(v41, l_Settings_4 and l_Settings_4:FindFirstChild("CurrentParty")) then
        return "NotSettingParty";
    else
        return true;
    end;
end;
return v0;