local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService"):IsServer();
local v3 = require(game:GetService("ReplicatedStorage"):WaitForChild("Sonar"))("GameUtils");
local v4 = nil;
if v2 then
    v4 = l_ReplicatedStorage_0:FindFirstChild("MinimapPointsOfInterest") or Instance.new("Folder");
    v4.Name = "MinimapPointsOfInterest";
    v4.Parent = l_ReplicatedStorage_0;
else
    v4 = l_ReplicatedStorage_0:WaitForChild("MinimapPointsOfInterest");
end;
v0.createMinimapPOI = function(v5, v6, v7) --[[ Line: 27 ]] --[[ Name: createMinimapPOI ]]
    -- upvalues: v4 (ref)
    local l_Vector3Value_0 = Instance.new("Vector3Value");
    l_Vector3Value_0.Name = v5;
    l_Vector3Value_0.Value = v6;
    if v7 then
        l_Vector3Value_0:SetAttribute("BlipScale", v7);
    end;
    l_Vector3Value_0.Parent = v4;
    return l_Vector3Value_0;
end;
v0.MinimapPointsOfInterestFolder = v4;
if v2 then
    for _, v10 in {
        "SpinnerWheel"
    } do
        local v11 = v3.GetWorkspaceInteraction(v10, 0);
        if v11 then
            local v12 = v11:FindFirstChild(v10) or v11:FindFirstChildWhichIsA("Model");
            if v12 and not v4:FindFirstChild(v10) then
                v0.createMinimapPOI(v10, v12:GetPivot().Position);
            end;
        end;
    end;
else
    task.spawn(function() --[[ Line: 64 ]]
        -- upvalues: v0 (copy)
        if PlotPortalClass then
            local l_PortalValue_0 = PlotPortalClass.YieldForPortal().PortalValue;
            while not l_PortalValue_0.Value do
                task.wait();
            end;
            v0.createMinimapPOI("PlotPortal", l_PortalValue_0.Value.Position);
        end;
    end);
end;
return v0;