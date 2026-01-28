local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Workspace_0 = game:GetService("Workspace");
local v5 = l_RunService_0:IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v7 = l_Sonar_0("GameVersionUtils");
local _ = l_Sonar_0("Constants");
local v13 = {
    ExpBoost = {
        DisplayIndex = 1, 
        GetText = function(v9) --[[ Line: 21 ]] --[[ Name: GetText ]]
            return string.format("\226\173\144 Dragon XP <font color=\"#8aff2b\">+%s</font>", tostring(v9 * 100) .. "%");
        end
    }, 
    GrowthTime = {
        DisplayIndex = 2, 
        GetText = function(v10) --[[ Line: 27 ]] --[[ Name: GetText ]]
            return string.format("\226\143\178\239\184\143 Dragon Growth  <font color=\"#8aff2b\">+%s</font>", tostring((math.round((1 - v10) * 100))) .. "%");
        end
    }, 
    DragonEquipLimit = {
        DisplayIndex = 3, 
        GetText = function(v11) --[[ Line: 33 ]] --[[ Name: GetText ]]
            return string.format("\240\159\144\178 Equip <font color=\"#8aff2b\">%s</font> Dragons", v11);
        end
    }, 
    CropYield = {
        DisplayIndex = 4, 
        GetText = function(v12) --[[ Line: 39 ]] --[[ Name: GetText ]]
            return string.format("\240\159\140\190 Crop Yield  <font color=\"#8aff2b\">+%s</font>", v12);
        end
    }
};
local v14 = {
    Visitor = {
        ExpBoost = 1.5, 
        GrowthTime = 0.8
    }, 
    Owner = {
        ExpBoost = 1.5, 
        GrowthTime = 0.8, 
        DragonEquipLimit = 5, 
        CropYield = 1
    }, 
    None = {}
};
v0.ServerOwner = nil;
local function v21(v15) --[[ Line: 62 ]] --[[ Name: playerAdded ]]
    -- upvalues: v0 (copy), l_Workspace_0 (copy)
    local l_v15_JoinData_0 = v15:GetJoinData();
    if not l_v15_JoinData_0 then
        return;
    else
        local l_TeleportData_0 = l_v15_JoinData_0.TeleportData;
        if not l_TeleportData_0 then
            return;
        else
            local l_ServerOwner_0 = l_TeleportData_0.ServerOwner;
            if l_ServerOwner_0 == nil then
                return;
            else
                local l_ServerOwner_1 = v0.ServerOwner;
                if l_ServerOwner_1 ~= nil then
                    if l_ServerOwner_0 ~= l_ServerOwner_1 then
                        warn("User has been sent to a reserved server with the incorrect PrivateServerOwnerId");
                    end;
                    return;
                else
                    v0.ServerOwner = l_TeleportData_0.ServerOwner;
                    local l_IsPrivateServer_0 = l_Workspace_0:WaitForChild("IsPrivateServer");
                    if not l_IsPrivateServer_0 then
                        return;
                    else
                        l_IsPrivateServer_0.Value = l_ServerOwner_0;
                        return;
                    end;
                end;
            end;
        end;
    end;
end;
v0.IsPrivateServer = function() --[[ Line: 98 ]] --[[ Name: IsPrivateServer ]]
    -- upvalues: v7 (copy), l_RunService_0 (copy)
    return v7:IsPrivateServer() or l_RunService_0:IsStudio();
end;
v0.GetPrivateServerOwner = function() --[[ Line: 105 ]] --[[ Name: GetPrivateServerOwner ]]
    -- upvalues: v5 (copy), v0 (copy), v7 (copy)
    if v5 then
        if v0.ServerOwner ~= nil then
            return v0.ServerOwner;
        else
            return game.PrivateServerOwnerId;
        end;
    else
        local v22 = v7:IsPrivateServer();
        return v22 and v22.Value or 0;
    end;
end;
v0.GetRole = function(v23) --[[ Line: 118 ]] --[[ Name: GetRole ]]
    -- upvalues: v0 (copy)
    if v0.IsPrivateServer() then
        if v23 and v23:IsRole("Developer") or v23.Player.UserId == v0.GetPrivateServerOwner() then
            return "Owner";
        else
            return "Visitor";
        end;
    else
        return "None";
    end;
end;
v0.GetStatAffectForPlayer = function(v24, v25) --[[ Line: 133 ]] --[[ Name: GetStatAffectForPlayer ]]
    -- upvalues: v0 (copy), v14 (copy)
    if not v0.IsPrivateServer() then
        return nil;
    else
        return (v14[v0.GetRole(v24)] or {})[v25];
    end;
end;
for _, v27 in v14 do
    local v28 = {};
    for v29, v30 in v27 do
        table.insert(v28, {
            v29, 
            v30
        });
    end;
    table.sort(v28, function(v31, v32) --[[ Line: 148 ]]
        -- upvalues: v13 (copy)
        return v13[v31[1]].DisplayIndex < v13[v32[1]].DisplayIndex;
    end);
    DisplayText = "";
    for _, v34 in v28 do
        if DisplayText ~= "" then
            DisplayText = DisplayText .. "<br/>";
        end;
        DisplayText = DisplayText .. v13[v34[1]].GetText(v34[2]);
    end;
    v27.DisplayText = DisplayText;
end;
v0.Affects = v14;
if v5 and v7:IsPrivateServer() then
    l_Players_0.PlayerAdded:Connect(v21);
    for _, v36 in l_Players_0:GetPlayers() do
        task.spawn(v21, v36);
    end;
end;
return v0;