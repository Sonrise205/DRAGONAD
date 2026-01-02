local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = require(script.Parent.AlertTypes);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("HashLib");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("RemoteUtils");
local v8 = l_Sonar_0("T");
local _ = l_Sonar_0("Types");
local v10 = l_RunService_0:IsServer();
local v11 = v7.GetRemoteEvent("AlertSeen");
local v12 = {};
v0.new = function(v13) --[[ Line: 31 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v6 (copy), v12 (copy)
    local v14 = setmetatable({}, v0);
    v14.Maid = v6.new();
    v14.Player = v13.Player;
    v14.PlayerWrapper = v13;
    v14.PlayerData = v13.PlayerData;
    v14.AlertData = v14.PlayerData.Alerts;
    v14.SeenContentValue = v14.AlertData:FindFirstChild("SeenContent");
    v13.AlertsWrapper = v14;
    v12[v14.Player] = v14;
    return v14;
end;
v0.Destroy = function(v15) --[[ Line: 48 ]] --[[ Name: Destroy ]]
    -- upvalues: v12 (copy)
    v12[v15.Player] = nil;
    v15.Maid:Destroy();
    setmetatable(v15, nil);
end;
v0.HashAlert = function(_, v17) --[[ Line: 56 ]] --[[ Name: HashAlert ]]
    -- upvalues: v5 (copy)
    return (string.sub(v5.sha1(v17), 1, 8));
end;
v0.GetSeenContent = function(v18) --[[ Line: 62 ]] --[[ Name: GetSeenContent ]]
    local l_Value_0 = v18.SeenContentValue.Value;
    if l_Value_0 == "" then
        return {};
    else
        local v20 = {};
        for v21 in string.gmatch(l_Value_0, "[^,]+") do
            table.insert(v20, v21);
        end;
        return v20;
    end;
end;
v0.AddSeenContent = function(v22, v23) --[[ Line: 76 ]] --[[ Name: AddSeenContent ]]
    -- upvalues: v8 (copy)
    if not v8.string(v23) then
        error("ContentHash must be a string");
    end;
    local l_v22_SeenContent_0 = v22:GetSeenContent();
    for _, v26 in l_v22_SeenContent_0 do
        if v26 == v23 then
            return;
        end;
    end;
    table.insert(l_v22_SeenContent_0, v23);
    local v27 = table.concat(l_v22_SeenContent_0, ",");
    v22.SeenContentValue.Value = v27;
end;
v0.HasAlert = function(v28, v29) --[[ Line: 97 ]] --[[ Name: HasAlert ]]
    -- upvalues: v8 (copy)
    if not v8.string(v29) then
        return false;
    else
        local v30 = v28:HashAlert(v29);
        for _, v32 in (v28:GetSeenContent()) do
            if v32 == v30 then
                return false;
            end;
        end;
        return true;
    end;
end;
v0.MarkAlertSeen = function(v33, v34) --[[ Line: 115 ]] --[[ Name: MarkAlertSeen ]]
    -- upvalues: v8 (copy), v10 (copy), v11 (copy)
    if not v8.string(v34) then
        error("AlertKey must be a string");
    end;
    local v35 = v33:HashAlert(v34);
    if v10 then
        v33:AddSeenContent(v35);
        return;
    else
        v11:FireServer(v34);
        return;
    end;
end;
v0.ConnectUIToAlert = function(v36, v37, v38) --[[ Line: 130 ]] --[[ Name: ConnectUIToAlert ]]
    -- upvalues: v8 (copy)
    if not v8.string(v38) then
        error("AlertKey must be a string");
    end;
    local function v39() --[[ Line: 135 ]] --[[ Name: update ]]
        -- upvalues: v37 (copy), v36 (copy), v38 (copy)
        v37.Visible = v36:HasAlert(v38);
    end;
    v37.Visible = v36:HasAlert(v38);
    v36.Maid:GiveTask(v36.SeenContentValue:GetPropertyChangedSignal("Value"):Connect(v39));
end;
if v10 then
    v11.OnServerEvent:Connect(function(v40, v41) --[[ Line: 146 ]]
        -- upvalues: v12 (copy)
        local v42 = v12[v40];
        if not v42 then
            return;
        elseif typeof(v41) ~= "string" then
            return;
        elseif not pcall(function() --[[ Line: 157 ]]
            -- upvalues: v42 (copy), v41 (copy)
            v42:MarkAlertSeen(v41);
        end) then
            warn((("%* tried to submit invalid alert %*"):format(v40, v41)));
            return;
        else
            return;
        end;
    end);
end;
return v0;