local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("TimeUtils");
local v4 = l_Sonar_0("PlayerUtils");
local v8 = {
    Debounce = function(v5, v6) --[[ Line: 14 ]] --[[ Name: Debounce ]]
        -- upvalues: v3 (copy), v4 (copy)
        return string.format("You have to wait %s to Trick or Treat %s.", v3.FormatString(v6), v4.GetPlayerName(v5));
    end, 
    DoorDebounce = function(v7) --[[ Line: 17 ]] --[[ Name: DoorDebounce ]]
        -- upvalues: v3 (copy)
        return string.format("You have to wait %s to Trick or Treat this house.", v3.FormatString(v7));
    end
};
v0.CanTrickOrTreatPlayer = function(v9, v10) --[[ Line: 22 ]] --[[ Name: CanTrickOrTreatPlayer ]]
    -- upvalues: v3 (copy)
    local l_FirstChild_0 = v9.EventData.TrickOrTreatPlayers:FindFirstChild(v10.UserId);
    if l_FirstChild_0 then
        return "Debounce", {
            v10, 
            l_FirstChild_0.Value - v3.Get()
        };
    else
        return true;
    end;
end;
v0.CanTrickOrTreatDoor = function(v12, v13) --[[ Line: 32 ]] --[[ Name: CanTrickOrTreatDoor ]]
    -- upvalues: v3 (copy)
    local l_FirstChild_1 = v12.EventData.TrickOrTreatDoors:FindFirstChild(v13);
    if l_FirstChild_1 and v3.Get() < l_FirstChild_1.Value then
        return "DoorDebounce", {
            l_FirstChild_1.Value - v3.Get()
        };
    else
        return true;
    end;
end;
v0.GetIssueFromReason = function(v15, ...) --[[ Line: 42 ]] --[[ Name: GetIssueFromReason ]]
    -- upvalues: v8 (copy)
    return v8[v15](...);
end;
v0.TrickOrTreatWait = 300;
return v0;