local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("EventUtils");
local _ = l_Sonar_0("Types");
local v6 = l_Sonar_0("WorldService");
local v7 = l_Sonar_0("Constants");
local v8 = l_RunService_0:IsServer();
v0.HasCompletedPrimaryTutorial = function(v9) --[[ Line: 22 ]] --[[ Name: HasCompletedPrimaryTutorial ]]
    if v9.OldTutorialValue and v9.OldTutorialValue.Value then
        return true;
    else
        return v9.PrimaryTutorialStageValue.Value == "Complete";
    end;
end;
v0.YieldForCompletedPrimaryTutorial = function(v10) --[[ Line: 30 ]] --[[ Name: YieldForCompletedPrimaryTutorial ]]
    -- upvalues: v0 (copy)
    local v11 = nil;
    while true do
        v11 = v0.HasCompletedPrimaryTutorial(v10);
        if not v11 then
            task.wait();
            if v11 then
                break;
            end;
        else
            break;
        end;
    end;
end;
v0.GetPrimaryStage = function(v12) --[[ Line: 42 ]] --[[ Name: GetPrimaryStage ]]
    -- upvalues: v0 (copy)
    if v0.HasCompletedPrimaryTutorial(v12) then
        return "Complete";
    elseif #v12.PrimaryTutorialStageValue.Value <= 0 then
        return "GettingEggs";
    else
        return v12.PrimaryTutorialStageValue.Value;
    end;
end;
v0.HasCompletedContextualTutorial = function(v13, v14) --[[ Line: 58 ]] --[[ Name: HasCompletedContextualTutorial ]]
    if v13.OldTutorialValue.Value then
        return true;
    else
        local l_FirstChild_0 = v13.ContextualTutorialData:FindFirstChild(v14);
        if l_FirstChild_0 == nil then
            return false;
        else
            assert(l_FirstChild_0:IsA("BoolValue"), "Expected ContextualStage to be a BoolValue");
            return l_FirstChild_0.Value;
        end;
    end;
end;
v0.SetContextualStage = function(v16, v17, v18) --[[ Line: 72 ]] --[[ Name: SetContextualStage ]]
    local l_FirstChild_1 = v16.ContextualTutorialData:FindFirstChild(v17);
    if not l_FirstChild_1 then
        return;
    else
        assert(l_FirstChild_1:IsA("BoolValue"), "Expected ContextualStage to be a BoolValue");
        l_FirstChild_1.Value = not v18;
        return;
    end;
end;
v0.IsTutorialWorld = function() --[[ Line: 82 ]] --[[ Name: IsTutorialWorld ]]
    -- upvalues: v6 (copy)
    return v6.GetWorldName() == "Lobby";
end;
v0.IsAtPrimaryStage = function(v20, v21) --[[ Line: 86 ]] --[[ Name: IsAtPrimaryStage ]]
    -- upvalues: v0 (copy)
    return v0.GetPrimaryStage(v20) == v21;
end;
v0.SetPrimaryStage = function(v22, v23) --[[ Line: 90 ]] --[[ Name: SetPrimaryStage ]]
    v22.PrimaryTutorialStageValue.Value = v23;
end;
v0.CanDoActionInTutorial = function(v24) --[[ Line: 95 ]] --[[ Name: CanDoActionInTutorial ]]
    -- upvalues: v0 (copy)
    if not v0.GetTutorialState(v24) then
        v0.NotifyCannotDoAction(v24);
        return false;
    else
        return true;
    end;
end;
v0.NotifyCannotDoAction = function(v25) --[[ Line: 105 ]] --[[ Name: NotifyCannotDoAction ]]
    -- upvalues: v7 (copy)
    v7.CreateNotificationSignal:Fire({
        Message = v7.NotifyCannotDoActionMessage or "You cannot do this right now, follow the tutorial!", 
        Type = "TutorialPrompt" .. v25, 
        Preset = "Red"
    });
end;
v0.GetTutorialState = function(v26) --[[ Line: 114 ]] --[[ Name: GetTutorialState ]]
    -- upvalues: v7 (copy)
    if v7.GuiStates[v26] == nil then
        return true;
    else
        return v7.GuiStates[v26];
    end;
end;
if v8 then
    local v27 = {
        GettingEggs = true, 
        HatchingEggs = true, 
        GrowingDragon = true, 
        SkillsIntroduction = true, 
        NextWorld = true, 
        Complete = true
    };
    v4.bindToTag(v7.LoadedPlayerTag, function(v28) --[[ Line: 132 ]] --[[ Name: playerAdded ]]
        -- upvalues: l_Sonar_0 (copy), v27 (copy)
        local v29 = l_Sonar_0("PlayerWrapper").getWrapperFromPlayer(v28);
        if not v29 then
            return;
        else
            local l_Value_0 = v29.PrimaryTutorialStageValue.Value;
            if v27[l_Value_0] == nil then
                warn((("User has invalid tutorial stage %*. Skipping tutorial"):format(l_Value_0)));
                v29.PrimaryTutorialStageValue.Value = "Complete";
            end;
            return;
        end;
    end);
end;
return v0;