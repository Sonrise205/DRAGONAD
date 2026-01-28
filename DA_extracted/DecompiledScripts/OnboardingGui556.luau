local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GuiManager");
local v5 = l_Sonar_0("Button3D");
local l_PlayerGui_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui");
local v7 = {};
local v8 = nil;
v0.AddGui = function(v9, v10, v11) --[[ Line: 19 ]] --[[ Name: AddGui ]]
    -- upvalues: l_PlayerGui_0 (copy), v4 (copy), v5 (copy), v0 (copy), v7 (copy)
    local l_ContainerFrame_0 = l_PlayerGui_0:WaitForChild(v9).ContainerFrame;
    v4.AddFrame(l_ContainerFrame_0, {
        TweenAnimation = true, 
        OpenPosition = l_ContainerFrame_0.Position, 
        ClosePosition = UDim2.new(0.5, 0, -0.5, 0)
    });
    if v10 then
        v4.AddStateCallback(l_ContainerFrame_0, "OnOpen", v10);
    end;
    if v11 then
        v4.AddStateCallback(l_ContainerFrame_0, "OnClose", v11);
    end;
    v5.new(l_ContainerFrame_0.Content.CloseButton);
    v5:RegisterClick(l_ContainerFrame_0.Content.CloseButton, function() --[[ Line: 38 ]]
        -- upvalues: v0 (ref), v9 (copy)
        v0.Close(v9);
    end);
    v7[v9] = l_ContainerFrame_0;
end;
v0.Open = function(v13) --[[ Line: 46 ]] --[[ Name: Open ]]
    -- upvalues: v4 (copy), v7 (copy)
    v4.OpenMainFrame(v7[v13], {
        DisableControls = true
    });
end;
v0.Close = function(v14) --[[ Line: 53 ]] --[[ Name: Close ]]
    -- upvalues: v4 (copy), v7 (copy)
    v4.CloseMainFrame(v7[v14]);
end;
v0.OpenWhenAllOthersClosed = function(v15) --[[ Line: 58 ]] --[[ Name: OpenWhenAllOthersClosed ]]
    -- upvalues: v8 (ref), v4 (copy), v0 (copy)
    if v8 then
        return;
    else
        v8 = v15;
        task.spawn(function() --[[ Line: 63 ]]
            -- upvalues: v4 (ref), v8 (ref), v0 (ref), v15 (copy)
            while v4.MainFrameOpen do
                task.wait();
            end;
            v8 = nil;
            v0.Open(v15);
        end);
        return;
    end;
end;
return v0;