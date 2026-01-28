local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DisplayUtils");
local v4 = l_Sonar_0("PlayerUtils");
local v5 = l_Sonar_0("SettingsUtils");
local v6 = l_Sonar_0("StorageUtils");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v8 = l_Sonar_0(v6.Get("Dragons"));
local v21 = {
    SlotMissing = function() --[[ Line: 20 ]] --[[ Name: SlotMissing ]]
        return "There was a dragon mission from the Co-Hatch.";
    end, 
    GenderSame = function() --[[ Line: 23 ]] --[[ Name: GenderSame ]]
        return "Both dragons were the same gender.";
    end, 
    DragonMissing = function(_, v10) --[[ Line: 26 ]] --[[ Name: DragonMissing ]]
        -- upvalues: l_LocalPlayer_0 (copy), v4 (copy)
        if v10 == l_LocalPlayer_0 then
            return "Your dragon was deleted.";
        else
            return string.format("%s's dragon was deleted.", v4.GetPlayerName(v10));
        end;
    end, 
    HasEgg = function(_, v12) --[[ Line: 33 ]] --[[ Name: HasEgg ]]
        -- upvalues: l_LocalPlayer_0 (copy), v4 (copy)
        if v12 == l_LocalPlayer_0 then
            return "You already have a Co-Hatch Egg.";
        else
            return string.format("%s already has a Co-Hatch Egg.", v4.GetPlayerName(v12));
        end;
    end, 
    Incompatible = function(_, v14) --[[ Line: 40 ]] --[[ Name: Incompatible ]]
        -- upvalues: v8 (copy), v3 (copy)
        local v15 = v8[v14[1]] or {
            Name = v14[1]
        };
        local v16 = v8[v14[2]] or {
            Name = v14[2]
        };
        return string.format("%s is incompatible with %s", v3.GetDisplayName(v15.Name, v15), v3.GetDisplayName(v16.Name, v16));
    end, 
    CantAfford = function(_, v18) --[[ Line: 49 ]] --[[ Name: CantAfford ]]
        -- upvalues: l_LocalPlayer_0 (copy), v4 (copy)
        if v18 == l_LocalPlayer_0 then
            return "You can not afford to Co-Hatch.";
        else
            return string.format("%s can not afford the Co-Hatch.", v4.GetPlayerName(v18));
        end;
    end, 
    HatchPartyBlock = function(_, v20) --[[ Line: 56 ]] --[[ Name: HatchPartyBlock ]]
        -- upvalues: l_LocalPlayer_0 (copy), v4 (copy)
        if v20 == l_LocalPlayer_0 then
            return "You can not Co-Hatch while using a Hatch Party Incubator to incubate a CoBreed egg.";
        else
            return string.format("%s can not Co-Hatch while using a Hatch Party Incubator to incubate a CoBreed egg.", v4.GetPlayerName(v20));
        end;
    end
};
local v30 = {
    InTutorial = function(_, v23) --[[ Line: 69 ]] --[[ Name: InTutorial ]]
        -- upvalues: v4 (copy)
        return string.format("%s is currently in a tutorial.", v4.GetPlayerName(v23));
    end, 
    IsCoHatching = function(_, v25) --[[ Line: 73 ]] --[[ Name: IsCoHatching ]]
        -- upvalues: v4 (copy)
        return string.format("%s is currently in a Co-Hatch.", v4.GetPlayerName(v25));
    end, 
    NotSettingEveryone = function(_, v27) --[[ Line: 77 ]] --[[ Name: NotSettingEveryone ]]
        -- upvalues: v4 (copy)
        return string.format("%s is not allowing Co-Hatching.", v4.GetPlayerName(v27));
    end, 
    NotSettingFriends = function(_, v29) --[[ Line: 81 ]] --[[ Name: NotSettingFriends ]]
        -- upvalues: v4 (copy)
        return string.format("%s is only allowing Co-Hatching from friends.", v4.GetPlayerName(v29));
    end, 
    HasEgg = v21.HasEgg, 
    SameGender = function() --[[ Line: 87 ]] --[[ Name: SameGender ]]
        return "A dragon of that gender has already been added!";
    end, 
    CantAfford = v21.CantAfford, 
    HatchPartyBlock = v21.HatchPartyBlock
};
v0.GetResultIssueFromReason = function(v31) --[[ Line: 96 ]] --[[ Name: GetResultIssueFromReason ]]
    -- upvalues: v21 (copy)
    return v21[v31[1]](table.unpack(v31));
end;
v0.GetIssueFromReason = function(v32) --[[ Line: 101 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v30 (copy)
    return v30[v32[1]](table.unpack(v32));
end;
v0.CanPlayerCoHatch = function(v33, v34, v35) --[[ Line: 106 ]] --[[ Name: CanPlayerCoHatch ]]
    -- upvalues: v5 (copy)
    if v34.InTutorial then
        return {
            "InTutorial", 
            v34.Player
        };
    elseif v34:IsInAction("CoHatching") then
        return {
            "IsCoHatching", 
            v34.Player
        };
    else
        for _, v37 in ipairs({
            v33, 
            v34
        }) do
            if v37.PlayerData.HatchPartyEgg.Value == "CoBreed" then
                return {
                    "HatchPartyBlock", 
                    v37.Player
                };
            end;
        end;
        if v33.CoHatchEggValue.Value > 0 then
            return {
                "HasEgg", 
                v33.Player
            };
        elseif v34.CoHatchEggValue.Value > 0 then
            return {
                "HasEgg", 
                v34.Player
            };
        else
            if not v35 then
                local v38 = v5.GetRequestStatusForPlayer(v33.Player, v34.Player, "CoHatch");
                if v38 ~= true then
                    return {
                        v38, 
                        v34.Player
                    };
                end;
            end;
            return true;
        end;
    end;
end;
return v0;