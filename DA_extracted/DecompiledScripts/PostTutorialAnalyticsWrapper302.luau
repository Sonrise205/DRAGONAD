local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("Maid");
local v4 = l_Sonar_0("PlayerWrapper");
local v5 = l_Sonar_0("RemoteUtils");
local v6 = l_Sonar_0("TeleportService");
local v7 = game:GetService("RunService"):IsServer();
local _ = l_Sonar_0("Constants");
local v9 = {
    600, 
    500, 
    400, 
    300, 
    200, 
    100
};
v0.new = function(v10) --[[ Line: 39 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v11 = setmetatable({}, v0);
    v11.Maid = v10.Maid;
    v11.Player = v10.Player;
    v11.PlayerWrapper = v10;
    v11.PlayerWrapper.PostTutorialAnalyticsWrapper = v11;
    v11:Init();
    return v11;
end;
v0.Destroy = function(v12) --[[ Line: 52 ]] --[[ Name: Destroy ]]
    v12.Maid:Destroy();
    setmetatable(v12, nil);
end;
v0.Init = function(v13) --[[ Line: 57 ]] --[[ Name: Init ]]
    -- upvalues: v7 (copy)
    v13.UsePostTutorialAnalyticsPlayerValue = v13.PlayerWrapper.PlayerData.GameAnalytics.UsePostTutorialAnalyticsPlayer;
    v13.PostTutorialAnalyticsPlayerValue = v13.PlayerWrapper.PlayerData.GameAnalytics.PostTutorialAnalyticsPlayer;
    v13.PostTutorialAnalyticsLeftValue = v13.PlayerWrapper.PlayerData.GameAnalytics.PostTutorialAnalyticsLeft;
    v13.TutorialPrimaryStageValue = v13.PlayerWrapper.TutorialData.PrimaryStage;
    if v7 then
        v13:InitServer();
        return;
    else
        v13:InitClient();
        return;
    end;
end;
v0.InitServer = function(v14) --[[ Line: 71 ]] --[[ Name: InitServer ]]
    -- upvalues: v9 (copy)
    if v14.TutorialPrimaryStageValue.Value ~= "Complete" then
        v14.UsePostTutorialAnalyticsPlayerValue.Value = true;
    end;
    v14.Maid:GiveTask(v14.PlayerWrapper.OnRemovedSignal:Connect(function() --[[ Line: 77 ]]
        -- upvalues: v14 (copy), v9 (ref)
        if not v14:CanPost() then
            return;
        elseif v14.UsePostTutorialAnalyticsPlayerValue.Value then
            return;
        else
            local v15 = v14.PostTutorialAnalyticsPlayerValue.Value == "" and "nil" or v14.PostTutorialAnalyticsPlayerValue.Value;
            local v16 = 0;
            for _, v18 in v14.PostTutorialAnalyticsPlayerValue:GetChildren() do
                if v18.Value then
                    v16 = v16 + 1;
                end;
            end;
            if #v9 <= v16 then
                return;
            else
                v14.PlayerWrapper.Analytics:AddDesignEvent({
                    EventId = "PostTutorialLeft_" .. v15, 
                    Value = v16
                });
                v14.PostTutorialAnalyticsLeftValue.Value = true;
                return;
            end;
        end;
    end));
end;
v0.InitClient = function(_) --[[ Line: 108 ]] --[[ Name: InitClient ]]

end;
v0.CanPost = function(v20) --[[ Line: 110 ]] --[[ Name: CanPost ]]
    -- upvalues: v6 (copy)
    if not v20.PostTutorialAnalyticsPlayerValue.Value then
        return;
    elseif v20.TutorialPrimaryStageValue.Value ~= "Complete" then
        return;
    elseif v6.IsTeleportingToWorld(v20.Player) then
        return;
    else
        return true;
    end;
end;
v0.TaskCompleted = function(v21, v22) --[[ Line: 126 ]] --[[ Name: TaskCompleted ]]
    -- upvalues: v7 (copy), v9 (copy), v5 (copy)
    if not v21:CanPost() then
        return;
    else
        local l_FirstChild_0 = v21.PostTutorialAnalyticsPlayerValue:FindFirstChild(v22);
        if not l_FirstChild_0 then
            return;
        elseif l_FirstChild_0.Value then
            return;
        elseif v7 then
            local v24 = 1;
            for _, v26 in v21.PostTutorialAnalyticsPlayerValue:GetChildren() do
                if v26.Value then
                    v24 = v24 + 1;
                end;
            end;
            local v27 = v9[v24];
            if not v27 then
                return;
            else
                v21.PlayerWrapper.Analytics:AddProgressionEvent({
                    status = "Complete", 
                    progression1 = "PostTutorialAnalytics", 
                    progression2 = v22, 
                    progression3 = tostring(v24), 
                    score = v27
                });
                l_FirstChild_0.Value = true;
                v21.PostTutorialAnalyticsPlayerValue.Value = v22;
                return;
            end;
        else
            v5.GetRemoteEvent("PostTutorialAnalyticsWrapper"):FireServer(v22);
            return;
        end;
    end;
end;
if v7 then
    v5.GetRemoteEvent("PostTutorialAnalyticsWrapper").OnServerEvent:Connect(function(v28, v29) --[[ Line: 168 ]]
        -- upvalues: v4 (copy)
        local v30 = v4.getWrapperFromPlayer(v28);
        if not v30 or not v30.PostTutorialAnalyticsWrapper then
            return;
        else
            v30.PostTutorialAnalyticsWrapper:TaskCompleted(v29);
            return;
        end;
    end);
end;
return v0;