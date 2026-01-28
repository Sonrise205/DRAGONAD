local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("GameUtils");
local v4 = l_Sonar_0("Maid");
local _ = l_Sonar_0("Table");
local _ = l_Sonar_0("WorldService");
local v7 = l_Sonar_0("Constants");
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local v9 = v4.new();
local v10 = nil;
local function v17() --[[ Line: 24 ]] --[[ Name: updatePlotWhitelist ]]
    -- upvalues: v10 (ref), v7 (copy), v0 (copy)
    if not v10 then
        return;
    else
        local l_PlotModel_0 = v10.PlotModel;
        local v12 = {
            workspace.Terrain
        };
        local l_Model_0 = l_PlotModel_0:FindFirstChildOfClass("Model");
        if l_Model_0 then
            table.insert(v12, l_Model_0);
        end;
        local l_Buildings_0 = v7.CurrentPlot.BasePart:FindFirstChild("Buildings");
        if l_Buildings_0 then
            for _, v16 in ipairs(l_Buildings_0:GetDescendants()) do
                if v16:IsA("BasePart") and v16.CanCollide then
                    table.insert(v12, v16);
                end;
            end;
        end;
        v0.Whitelist = v12;
        return;
    end;
end;
local function v20(_) --[[ Line: 56 ]] --[[ Name: plotChanged ]]
    -- upvalues: v9 (copy), v7 (copy), v10 (ref), v17 (copy), v0 (copy)
    v9:DoCleaning();
    if v7.CurrentPlot and not v7.CurrentPlot.BasePart then
        repeat
            task.wait();
        until not v7.CurrentPlot or v7.CurrentPlot.BasePart;
    end;
    v10 = v7.CurrentPlot;
    if v10 then
        local l_Buildings_1 = v7.CurrentPlot.BasePart:FindFirstChild("Buildings");
        if l_Buildings_1 then
            v9:GiveTask(l_Buildings_1.ChildAdded:Connect(v17));
            v9:GiveTask(l_Buildings_1.ChildRemoved:Connect(v17));
        end;
        v9:GiveTask(v10.PlotModel.ChildAdded:Connect(v17));
        v17();
        v9:GiveTask(function() --[[ Line: 78 ]]
            -- upvalues: v0 (ref)
            v0.Whitelist = nil;
        end);
    end;
end;
v7.PlotChangedSignal:Connect(v20);
return v0;