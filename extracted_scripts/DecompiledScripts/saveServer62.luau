local v0 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("PlayerWrapper");
return function(v1, v2, _) --[[ Line: 11 ]]
    -- upvalues: v0 (copy)
    if v2 == nil then
        v2 = v1.Executor;
    end;
    v0.getWrapperFromPlayer(v2):Autosave();
    return "Attempted to save player.";
end;