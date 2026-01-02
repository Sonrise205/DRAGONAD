local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("PlayerWrapper");
local v3 = l_Sonar_0("TutorialManager");
local v4 = l_Sonar_0("TutorialService");
return function(_, v6) --[[ Line: 11 ]]
    -- upvalues: v2 (copy), v4 (copy), v3 (copy)
    local v7 = v2.getWrapperFromPlayer(v6);
    if not v7 then
        return "Error: Could not find PlayerWrapper for " .. v6.Name;
    elseif v4.HasCompletedPrimaryTutorial(v7) then
        return v6.Name .. " has already completed the tutorial";
    else
        for _, v9 in {
            "HatchingEggs", 
            "GrowingDragon", 
            "SkillsIntroduction", 
            "NextWorld", 
            "Complete"
        } do
            if not v3.SetTutorialStage(v6, v9) then
                return "Failed to advance to stage '" .. v9 .. "' for " .. v6.Name;
            end;
        end;
        v3.EndTutorialForPlayer(v6);
        return "Successfully skipped tutorial for " .. v6.Name;
    end;
end;