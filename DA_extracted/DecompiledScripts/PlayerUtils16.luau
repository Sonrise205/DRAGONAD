local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_HttpService_0 = game:GetService("HttpService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserService_0 = game:GetService("UserService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v8 = l_Sonar_0("Promise");
local v9 = l_Sonar_0("TeleportService");
local _ = l_Sonar_0("Types");
local v11 = l_Sonar_0("Constants");
local l_TestAdminPlayers_0 = v11.TestAdminPlayers;
local l_Size180x180_0 = Enum.ThumbnailSize.Size180x180;
local l_PlayerWrappers_0 = v11.PlayerWrappers;
local v15 = l_RunService_0:IsStudio();
local v16 = v11.IsTestGame or v11.IsLiveTestGame;
local l_EventTutorialSkipPlayers_0 = v11.EventTutorialSkipPlayers;
local v18 = {};
local v19 = {};
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v21 = l_LocalPlayer_0 and l_EventTutorialSkipPlayers_0[l_LocalPlayer_0.UserId];
local function v23(v22) --[[ Line: 44 ]] --[[ Name: playerRemoved ]]
    -- upvalues: v18 (copy), v19 (copy)
    v18[v22.UserId] = nil;
    v19[v22.UserId] = nil;
end;
local function v33(v24, v25) --[[ Line: 50 ]] --[[ Name: getInfoUserIdAsync ]]
    -- upvalues: l_UserService_0 (copy)
    local v26 = tonumber(v24);
    assert(type(v26) == "number", "Expected userId to be a number");
    v24 = v26;
    v25 = v25 or "DisplayName";
    local v27 = nil;
    local v28 = 0;
    repeat
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 60 ]]
            -- upvalues: l_UserService_0 (ref), v24 (ref)
            return l_UserService_0:GetUserInfosByUserIdsAsync({
                v24
            });
        end);
        if not l_status_0 then
            v28 = v28 + 1;
            task.wait();
        else
            for _, v32 in l_result_0 do
                v27 = v32[v25] and #v32[v25] > 0 and v32[v25] or v32.Username;
                break;
            end;
        end;
    until v27 or v28 >= 5;
    return v27;
end;
local function v39(v34, v35) --[[ Line: 80 ]] --[[ Name: getUserThumbnailAsync ]]
    -- upvalues: l_Players_0 (copy), l_Size180x180_0 (copy)
    local v36 = nil;
    local v37 = 0;
    repeat
        local v38 = pcall(function() --[[ Line: 84 ]]
            -- upvalues: v36 (ref), l_Players_0 (ref), v34 (copy), v35 (copy), l_Size180x180_0 (ref)
            v36 = l_Players_0:GetUserThumbnailAsync(v34, v35, l_Size180x180_0);
        end);
        if not v38 then
            v37 = v37 + 1;
            wait();
        end;
    until v38 or v37 >= 5;
    return v36;
end;
v0.GetPlayerName = function(v40, v41) --[[ Line: 99 ]] --[[ Name: GetPlayerName ]]
    -- upvalues: l_LocalPlayer_0 (copy), v21 (copy)
    if v40 == l_LocalPlayer_0 or not v21 then
        if v41 ~= "Username" and v40.DisplayName and #v40.DisplayName > 0 then
            return v40.DisplayName;
        else
            return v40.Name;
        end;
    else
        return v40:GetAttribute("StreamName") or "Username Error";
    end;
end;
v0.GetUserNameFromUserId = function(v42, v43) --[[ Line: 114 ]] --[[ Name: GetUserNameFromUserId ]]
    -- upvalues: v18 (copy), l_Players_0 (copy), v0 (copy), v33 (copy), v21 (copy)
    v43 = v43 or "DisplayName";
    assert(v43, "Luau");
    if not v18[v42] then
        v18[v42] = {};
    end;
    if v18[v42][v43] then
        return v18[v42][v43];
    else
        v18[v42] = {};
        local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v42);
        if l_l_Players_0_PlayerByUserId_0 then
            v18[v42][v43] = v0.GetPlayerName(l_l_Players_0_PlayerByUserId_0, v43);
            return v18[v42][v43];
        else
            local v45 = v33(v42, v43);
            if v45 then
                v18[v42][v43] = v21 and "Username Error" or v45;
                return v18[v42][v43];
            else
                return "Username Error";
            end;
        end;
    end;
end;
v0.GetUserThumbnail = function(v46, v47) --[[ Line: 145 ]] --[[ Name: GetUserThumbnail ]]
    -- upvalues: v19 (copy), v39 (copy)
    if not v19[v46] then
        v19[v46] = {};
    end;
    if v19[v46][v47] then
        return v19[v46][v47];
    else
        local v48 = v39(v46, v47);
        if not v48 then
            return "";
        elseif not v19[v46] then
            return "";
        else
            v19[v46][v47] = v48;
            return v48;
        end;
    end;
end;
v0.IsPlayerInGame = function(v49) --[[ Line: 169 ]] --[[ Name: IsPlayerInGame ]]
    -- upvalues: l_Players_0 (copy)
    return v49:IsDescendantOf(l_Players_0);
end;
v0.GetAlivePlayers = function() --[[ Line: 174 ]] --[[ Name: GetAlivePlayers ]]
    -- upvalues: l_CollectionService_0 (copy), v11 (copy), v9 (copy)
    local v50 = {};
    for _, v52 in l_CollectionService_0:GetTagged(v11.AlivePlayerTag) do
        if not v9.IsTeleportingToWorld(v52) then
            table.insert(v50, v52);
        end;
    end;
    return v50;
end;
v0.GetAlivePlayersWithWrapper = function() --[[ Line: 189 ]] --[[ Name: GetAlivePlayersWithWrapper ]]
    -- upvalues: v0 (copy), l_PlayerWrappers_0 (copy)
    local v53 = {};
    for _, v55 in v0.GetAlivePlayers() do
        local v56 = l_PlayerWrappers_0[v55];
        if v56 then
            table.insert(v53, v56);
        end;
    end;
    return v53;
end;
v0.CanRunCommand = function(v57, v58) --[[ Line: 205 ]] --[[ Name: CanRunCommand ]]
    -- upvalues: v15 (copy), v16 (copy), l_TestAdminPlayers_0 (copy), v11 (copy), v0 (copy)
    if v15 then
        return true;
    elseif v16 and l_TestAdminPlayers_0[v57.Player.UserId] then
        return true;
    else
        if v57:IsRole("Developer") then
            if v11.IsTestGame or v11.IsLiveTestGame then
                return true;
            elseif table.find(v11.LiveDeveloperAdminUse, v57.Player.UserId) then
                return true;
            end;
        end;
        local v59 = v57:IsRole("GameModerator") or v57:IsRole("Admin");
        if v58 then
            if v58 == "ContentAdmin" and v11.IsLiveTestGame then
                return v0.CanRunLiveTestCommand(v57);
            elseif v58 == "TesterAdmin" and v11.IsLiveTestGame then
                return v0.CanRunLiveTestTesterAdminCommand(v57);
            elseif v58 == "AdministratorAdmin" then
                return v57:IsRole("Admin");
            elseif v58 == "ModeratorAdmin" then
                return v59;
            else
                return false;
            end;
        elseif v11.IsLiveTestGame then
            return v0.CanRunLiveTestCommand(v57);
        else
            return v59;
        end;
    end;
end;
v0.CanRunLiveTestCommand = function(v60) --[[ Line: 257 ]] --[[ Name: CanRunLiveTestCommand ]]
    -- upvalues: v0 (copy)
    return v0.CanRunLiveTestTesterAdminCommand(v60) or v60:IsRole("Content Creator");
end;
v0.CanRunLiveTestTesterAdminCommand = function(v61) --[[ Line: 262 ]] --[[ Name: CanRunLiveTestTesterAdminCommand ]]
    return v61:IsRole("Developer") or v61:IsRole("Admin") or v61:IsRole("Wiki Staff") or v61:IsRole("Tester") or v61:IsRole("GameModerator") or v61:IsRole("Moderator");
end;
v0.getPlayerFromDescendant = function(v62) --[[ Line: 280 ]] --[[ Name: getPlayerFromDescendant ]]
    -- upvalues: l_Players_0 (copy)
    local l_Parent_0 = v62.Parent;
    if l_Parent_0 == nil or not l_Parent_0:IsA("Model") then
        return;
    else
        return l_Players_0:GetPlayerFromCharacter(l_Parent_0);
    end;
end;
v0.withPlayer = function(v64) --[[ Line: 297 ]] --[[ Name: withPlayer ]]
    -- upvalues: v0 (copy)
    return function(v65, ...) --[[ Line: 298 ]]
        -- upvalues: v0 (ref), v64 (copy)
        local v66 = v0.getPlayerFromDescendant(v65);
        if v66 then
            v64(v66, ...);
        end;
    end;
end;
v0.withPlayerWrapper = function(v67) --[[ Line: 314 ]] --[[ Name: withPlayerWrapper ]]
    -- upvalues: l_PlayerWrappers_0 (copy)
    return function(v68, ...) --[[ Line: 315 ]]
        -- upvalues: l_PlayerWrappers_0 (ref), v67 (copy)
        local v69 = l_PlayerWrappers_0[v68];
        if v69 then
            v67(v69, ...);
        end;
    end;
end;
v0.IsPlayersInGame = function(v70) --[[ Line: 323 ]] --[[ Name: IsPlayersInGame ]]
    -- upvalues: v0 (copy)
    for _, v72 in v70 do
        if not v0.IsPlayerInGame(v72) then
            return false;
        end;
    end;
    return true;
end;
v0.PromisePlayerDisconnected = function(v73) --[[ Line: 342 ]] --[[ Name: PromisePlayerDisconnected ]]
    -- upvalues: v0 (copy), v8 (copy), l_Players_0 (copy)
    if not v0.IsPlayerInGame(v73) then
        return v8.resolve();
    else
        return v8.fromEvent(l_Players_0.PlayerRemoving, function(v74) --[[ Line: 347 ]]
            -- upvalues: v73 (copy)
            return v74 == v73;
        end);
    end;
end;
v0.GetCharacter = function(v75) --[[ Line: 360 ]] --[[ Name: GetCharacter ]]
    -- upvalues: v8 (copy), v0 (copy)
    if v75.Character then
        return v75.Character;
    else
        return v8.race({
            v0.PromisePlayerDisconnected(v75), 
            v8.fromEvent(v75.CharacterAdded)
        }):expect();
    end;
end;
v0.UpdateJsonValue = function(v76, v77) --[[ Line: 396 ]] --[[ Name: UpdateJsonValue ]]
    -- upvalues: l_HttpService_0 (copy)
    local l_Value_0 = v76.Value;
    if not l_Value_0 or l_Value_0 == "" then
        return nil;
    else
        local v79 = {
            v77((l_HttpService_0:JSONDecode(l_Value_0)))
        };
        v76.Value = l_HttpService_0:JSONEncode(v79[1]);
        return unpack(v79);
    end;
end;
l_Players_0.PlayerRemoving:Connect(v23);
return v0;