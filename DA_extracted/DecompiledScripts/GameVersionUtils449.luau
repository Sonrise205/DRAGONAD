local l_RunService_0 = game:GetService("RunService");
local v2 = {
    GetBuild = function(_) --[[ Line: 9 ]] --[[ Name: GetBuild ]]
        return ("%d"):format(game.PlaceVersion);
    end
};
v2.GetBuildWithServerType = function(_) --[[ Line: 13 ]] --[[ Name: GetBuildWithServerType ]]
    -- upvalues: v2 (copy)
    return v2.GetServerType() .. " Build " .. v2:GetBuild();
end;
v2.GetServerType = function(_) --[[ Line: 17 ]] --[[ Name: GetServerType ]]
    -- upvalues: v2 (copy)
    if v2:IsPrivateServer() then
        if not v2:IsReserved() then
            return "Private";
        else
            return "Reserved";
        end;
    else
        return "Public";
    end;
end;
v2.IsPrivateServer = function(_) --[[ Line: 29 ]] --[[ Name: IsPrivateServer ]]
    -- upvalues: l_RunService_0 (copy)
    if l_RunService_0:IsClient() then
        return workspace:FindFirstChild("IsPrivateServer");
    else
        return game.PrivateServerId ~= "";
    end;
end;
v2.IsReserved = function(_) --[[ Line: 37 ]] --[[ Name: IsReserved ]]
    -- upvalues: l_RunService_0 (copy), v2 (copy)
    if l_RunService_0:IsClient() then
        local v7 = v2:IsPrivateServer();
        if v7 then
            return v7.Value == 0;
        end;
    end;
    local v8 = false;
    if game.PrivateServerId ~= "" then
        v8 = game.PrivateServerOwnerId ~= 0;
    end;
    return v8;
end;
return v2;