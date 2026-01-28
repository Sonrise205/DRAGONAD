local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("CoreCall");
local v6 = l_Sonar_0("PlayerUtils");
local v7 = l_Sonar_0("Promise");
local v8 = l_Sonar_0("RemoteUtils");
local v9 = l_Sonar_0("Signal");
local v10 = l_Sonar_0("T");
local v11 = l_Sonar_0("WorldService");
local v12 = l_RunService_0:IsServer();
local v13 = v8.GetRemoteEvent("FriendUpdated");
local v14 = v8.GetRemoteEvent("GetOnlineFriends");
local v15 = {
    3, 
    6
};
local function v21(v16, v17) --[[ Line: 34 ]] --[[ Name: RetryFriendsWith ]]
    -- upvalues: v6 (copy)
    for _ = 1, 8 do
        if v6.IsPlayersInGame({
            v16, 
            v17
        }) then
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 40 ]]
                -- upvalues: v16 (copy), v17 (copy)
                return v16:IsFriendsWith(v17.UserId);
            end);
            if l_status_0 then
                return l_status_0 and l_result_0;
            else
                task.wait();
            end;
        else
            break;
        end;
    end;
    return false;
end;
v0.OnFriended = v9.new();
v0.OnUnfriended = v9.new();
if v12 then
    local v22 = {};
    local v23 = {};
    v0.IsFriendsWith = function(v24, v25) --[[ Line: 63 ]] --[[ Name: IsFriendsWith ]]
        -- upvalues: v22 (copy)
        if not v22[v24] then
            return false;
        else
            return v22[v24][v25] or false;
        end;
    end;
    local function v29(v26, v27, v28) --[[ Line: 73 ]] --[[ Name: UpdateFriendStatus ]]
        -- upvalues: v22 (copy), v0 (copy)
        if v22[v26] == nil or v22[v27] == nil then
            return;
        else
            if v28 and v22[v26][v27] == nil then
                v22[v26][v27] = true;
                v22[v27][v26] = true;
                v0.OnFriended:Fire(v26, v27);
            end;
            if not v28 and v22[v26][v27] ~= nil then
                v22[v26][v27] = nil;
                v22[v27][v26] = nil;
                v0.OnUnfriended:Fire(v26, v27);
            end;
            return;
        end;
    end;
    local function v35(v30) --[[ Line: 92 ]] --[[ Name: OnPlayerAdded ]]
        -- upvalues: v22 (copy), l_Players_0 (copy), v21 (copy), v29 (copy)
        v22[v30] = {};
        for _, v32 in l_Players_0:GetPlayers() do
            if v30 ~= v32 then
                local v33 = v22[v30];
                if v33 == nil or v33[v32] == nil then
                    local v34 = v21(v30, v32);
                    v29(v30, v32, v34);
                end;
            end;
        end;
    end;
    v0.GetOnlineFriends = function(v36) --[[ Line: 112 ]] --[[ Name: GetOnlineFriends ]]
        -- upvalues: v23 (copy), v14 (copy), v7 (copy), v10 (copy)
        local v37 = v23[v36];
        if v37 ~= nil then
            return v37;
        else
            v14:FireClient(v36);
            local v39, _, v41 = v7.fromEvent(v14.OnServerEvent, function(v38) --[[ Line: 120 ]]
                -- upvalues: v36 (copy)
                return v38 == v36;
            end):timeout(10):await();
            v23[v36] = v41;
            task.delay(300, function() --[[ Line: 129 ]]
                -- upvalues: v23 (ref), v36 (copy)
                v23[v36] = nil;
            end);
            if not v39 then
                return {};
            else
                local v42 = {};
                for v43, v44 in v41 do
                    local v45 = tonumber(v43);
                    if v10.number(v45) then
                        v42[v45] = v44;
                    end;
                end;
                return v42;
            end;
        end;
    end;
    v0.GetFriendsInExperience = function(v46) --[[ Line: 150 ]] --[[ Name: GetFriendsInExperience ]]
        -- upvalues: v0 (copy)
        local v47 = {};
        for v48, v49 in (v0.GetOnlineFriends(v46)) do
            if v49 then
                table.insert(v47, v48);
            end;
        end;
        return v47;
    end;
    v0.GetFriendsInGame = function(v50) --[[ Line: 166 ]] --[[ Name: GetFriendsInGame ]]
        -- upvalues: v22 (copy)
        return v22[v50];
    end;
    l_Players_0.PlayerAdded:Connect(v35);
    for _, v52 in l_Players_0:GetPlayers() do
        task.defer(v35, v52);
    end;
    l_Players_0.PlayerRemoving:Connect(function(v53) --[[ Line: 176 ]]
        -- upvalues: v22 (copy)
        v22[v53] = nil;
        for _, v55 in v22 do
            v55[v53] = nil;
        end;
    end);
    local v56 = {};
    v13.OnServerEvent:Connect(function(v57, v58, v59) --[[ Line: 187 ]] --[[ Name: FriendUpdated ]]
        -- upvalues: v22 (copy), v56 (copy), v29 (copy)
        if v22[v57] and v22[v57][v58] == v59 then
            return;
        elseif v56[v58] ~= nil and v56[v58][v57] == v59 then
            v29(v57, v58, v59);
            v29(v58, v57, v59);
            v56[v58][v57] = nil;
            return;
        else
            if v56[v57] == nil then
                v56[v57] = {};
            end;
            v56[v57][v58] = v59;
            return;
        end;
    end);
    return v0;
else
    local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
    local v61 = {};
    local function _(v62) --[[ Line: 214 ]] --[[ Name: playerFriended ]]
        -- upvalues: v61 (copy), v0 (copy), v13 (copy)
        v61[v62] = true;
        v0.OnFriended:Fire(v62);
        v13:FireServer(v62, true);
    end;
    local function _(v64) --[[ Line: 221 ]] --[[ Name: playerUnfriended ]]
        -- upvalues: v61 (copy), v0 (copy), v13 (copy)
        v61[v64] = nil;
        v0.OnUnfriended:Fire(v64);
        v13:FireServer(v64, false);
    end;
    v0.IsFriendsWith = function(v66) --[[ Line: 230 ]] --[[ Name: IsFriendsWith ]]
        -- upvalues: l_LocalPlayer_0 (copy), v61 (copy)
        if v66 == l_LocalPlayer_0 then
            return false;
        else
            return v61[v66] or false;
        end;
    end;
    v0.GetFriends = function() --[[ Line: 241 ]] --[[ Name: GetFriends ]]
        -- upvalues: v61 (copy)
        return v61;
    end;
    v0.GetOnlineFriends = function() --[[ Line: 247 ]] --[[ Name: GetOnlineFriends ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        local l_status_1, l_result_1 = pcall(function() --[[ Line: 248 ]]
            -- upvalues: l_LocalPlayer_0 (ref)
            return l_LocalPlayer_0:GetFriendsOnline();
        end);
        return l_status_1 and l_result_1;
    end;
    v0.BindFriendStatus = function(v69, v70) --[[ Line: 255 ]] --[[ Name: BindFriendStatus ]]
        -- upvalues: v0 (copy)
        local v72 = v0.OnFriended:Connect(function(v71) --[[ Line: 256 ]]
            -- upvalues: v69 (copy), v70 (copy)
            if v69 == v71 then
                v70(true);
            end;
        end);
        local v74 = v0.OnUnfriended:Connect(function(v73) --[[ Line: 262 ]]
            -- upvalues: v69 (copy), v70 (copy)
            if v69 == v73 then
                v70(false);
            end;
        end);
        v70(v0.IsFriendsWith(v69));
        return function() --[[ Line: 270 ]]
            -- upvalues: v72 (ref), v74 (ref)
            v72:Disconnect();
            v72 = nil;
            v74:Disconnect();
            v74 = nil;
        end;
    end;
    v0.GetOnlineFriendsWithStatus = function() --[[ Line: 280 ]] --[[ Name: GetOnlineFriendsWithStatus ]]
        -- upvalues: v0 (copy), v11 (copy), v15 (copy)
        local v75 = v0.GetOnlineFriends();
        local v76 = {};
        for _, v78 in v75 do
            local l_PlaceId_0 = v78.PlaceId;
            local v80 = false;
            if v11.IsPlaceIdApproved(l_PlaceId_0) and not table.find(v15, v78.LocationType) then
                v80 = true;
            end;
            v76[v78.VisitorId] = v80;
        end;
        return v76;
    end;
    local function _(v81, v82) --[[ Line: 303 ]] --[[ Name: UpdateFriendStatus ]]
        -- upvalues: l_LocalPlayer_0 (copy), v61 (copy), v0 (copy), v13 (copy)
        if v81 == l_LocalPlayer_0 then
            return;
        else
            if v82 and v61[v81] == nil then
                v61[v81] = true;
                v0.OnFriended:Fire(v81);
                v13:FireServer(v81, true);
            end;
            if not v82 and v61[v81] ~= nil then
                v61[v81] = nil;
                v0.OnUnfriended:Fire(v81);
                v13:FireServer(v81, false);
            end;
            return;
        end;
    end;
    task.spawn(function() --[[ Line: 319 ]]
        -- upvalues: v5 (copy), l_LocalPlayer_0 (copy), v61 (copy), v0 (copy), v13 (copy)
        local v84, v85 = v5("GetCore", "PlayerFriendedEvent");
        if v84 then
            v85.Event:Connect(function(v86) --[[ Line: 322 ]]
                -- upvalues: l_LocalPlayer_0 (ref), v61 (ref), v0 (ref), v13 (ref)
                if v86 == l_LocalPlayer_0 then
                    return;
                else
                    if v61[v86] == nil then
                        v61[v86] = true;
                        v0.OnFriended:Fire(v86);
                        v13:FireServer(v86, true);
                    end;
                    return;
                end;
            end);
        end;
    end);
    task.spawn(function() --[[ Line: 328 ]]
        -- upvalues: v5 (copy), l_LocalPlayer_0 (copy), v61 (copy), v0 (copy), v13 (copy)
        local v87, v88 = v5("GetCore", "PlayerUnfriendedEvent");
        if v87 then
            v88.Event:Connect(function(v89) --[[ Line: 331 ]]
                -- upvalues: l_LocalPlayer_0 (ref), v61 (ref), v0 (ref), v13 (ref)
                if v89 == l_LocalPlayer_0 then
                    return;
                else
                    if v61[v89] ~= nil then
                        v61[v89] = nil;
                        v0.OnUnfriended:Fire(v89);
                        v13:FireServer(v89, false);
                    end;
                    return;
                end;
            end);
        end;
    end);
    v14.OnClientEvent:Connect(function() --[[ Line: 337 ]]
        -- upvalues: v14 (copy), v0 (copy)
        v14:FireServer(v0.GetOnlineFriendsWithStatus());
    end);
    return v0;
end;