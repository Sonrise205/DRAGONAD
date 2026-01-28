local v0 = {};
local l_Players_0 = game:GetService("Players");
local v2 = shared.GBMod("ClientInfoHandler");
local v3 = {};
local v4 = 0;
local function v13() --[[ Line: 39 ]] --[[ Name: UpdateFriendCache ]]
    -- upvalues: l_Players_0 (copy), v3 (copy), v2 (copy), v4 (ref)
    local v5 = 0;
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 41 ]]
        -- upvalues: l_Players_0 (ref), v5 (ref), v3 (ref)
        local l_l_Players_0_FriendsAsync_0 = l_Players_0:GetFriendsAsync(l_Players_0.LocalPlayer.UserId);
        while true do
            local l_l_l_Players_0_FriendsAsync_0_CurrentPage_0 = l_l_Players_0_FriendsAsync_0:GetCurrentPage();
            for _, v9 in ipairs(l_l_l_Players_0_FriendsAsync_0_CurrentPage_0) do
                if l_Players_0:GetPlayerByUserId(v9.Id) then
                    v5 = v5 + 1;
                end;
                v3[v9.Id] = true;
            end;
            if not l_l_Players_0_FriendsAsync_0.IsFinished then
                l_l_Players_0_FriendsAsync_0:AdvanceToNextPageAsync();
            else
                break;
            end;
        end;
    end);
    local v12 = v2:GetClientInfo("hasFriendsOnline") or false;
    if v12 == true and v5 <= 0 then
        v2:UpdateClientInfo("totalFriendPlaytime", (v2:GetClientInfo("totalFriendPlaytime") or 0) + os.time() - v2:GetClientInfo("friendClockStart"));
    elseif v5 > 0 and v12 == false then
        v2:UpdateClientInfo("friendClockStart", os.time());
    end;
    v4 = v5;
    v2:UpdateClientInfo("hasFriendsOnline", v4 > 0);
    return l_status_0, l_result_0;
end;
v0.Init = function(_) --[[ Line: 80 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy), v3 (copy), v4 (ref), v13 (copy)
    task.spawn(function() --[[ Line: 81 ]]
        -- upvalues: l_Players_0 (ref), v3 (ref), v4 (ref), v13 (ref)
        l_Players_0.PlayerAdded:Connect(function(v15) --[[ Line: 82 ]]
            -- upvalues: v3 (ref), v4 (ref)
            if v3[v15.UserId] then
                v4 = v4 + 1;
            end;
        end);
        l_Players_0.PlayerRemoving:Connect(function(v16) --[[ Line: 88 ]]
            -- upvalues: v3 (ref), v4 (ref)
            if v3[v16.UserId] then
                v4 = v4 - 1;
            end;
        end);
        v13();
        while task.wait(600) do
            v13();
        end;
    end);
end;
return v0;