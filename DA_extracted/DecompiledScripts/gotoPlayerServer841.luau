local l_TeleportService_0 = game:GetService("TeleportService");
return function(v1, v2, v3) --[[ Line: 3 ]]
    -- upvalues: l_TeleportService_0 (copy)
    v2 = v2 or {
        v1.Executor
    };
    v1:Reply("Commencing teleport...");
    local v4, _, _, v7, v8 = pcall(l_TeleportService_0.GetPlayerPlaceInstanceAsync, l_TeleportService_0, v3);
    if not v4 then
        return "Error with teleporting.";
    else
        for _, v10 in v2 do
            l_TeleportService_0:TeleportToPlaceInstance(v7, v8, v10);
        end;
        return "Teleported.";
    end;
end;