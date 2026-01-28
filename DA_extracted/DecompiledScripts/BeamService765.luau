local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Maid");
local v5 = l_Sonar_0("MathUtils");
local v6 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local v8 = l_Sonar_0("PlayerWrapper").GetClient();
local l_TutorialBeam_0 = l_ReplicatedStorage_0.Assets.Beams.TutorialBeam;
local v10 = {};
v0.Create = function(v11, v12, v13) --[[ Line: 21 ]] --[[ Name: Create ]]
    -- upvalues: v4 (copy), l_ReplicatedStorage_0 (copy), l_TutorialBeam_0 (copy), v10 (ref)
    local v14 = nil;
    local v15 = v4.new();
    v13 = v13 or {};
    v14 = if v13.customBeam then l_ReplicatedStorage_0.Assets.Beams[v13.customBeam]:Clone() else l_TutorialBeam_0:Clone();
    v15:GiveTask(v14);
    local l_Attachment0_0 = v14:WaitForChild("Attachment0");
    local l_Attachment1_0 = v14:WaitForChild("Attachment1");
    v15:GiveTask(l_Attachment0_0);
    v15:GiveTask(l_Attachment1_0);
    local l_Beam1_0 = v14:WaitForChild("Beam1");
    local l_Beam2_0 = v14:WaitForChild("Beam2");
    v15:GiveTask(l_Beam1_0);
    v15:GiveTask(l_Beam2_0);
    l_Attachment0_0.Parent = v11;
    l_Attachment1_0.Parent = v12;
    l_Beam1_0.Parent = v11;
    l_Beam2_0.Parent = v11;
    if v13.WorldPosition then
        l_Attachment1_0.WorldPosition = v13.WorldPosition + (v13.Offset or Vector3.new(0, 0, 0, 0));
    else
        l_Attachment1_0.Position = (if v13.CenterOfPart then Vector3.new(0, 0, 0, 0) else Vector3.new(0, v12.Size.Y / 2, 0)) + (v13.Offset or Vector3.new(0, 0, 0, 0));
    end;
    local v20 = {
        Attachment0 = l_Attachment0_0, 
        Attachment1 = l_Attachment1_0, 
        Beam1 = l_Beam1_0, 
        Beam2 = l_Beam2_0, 
        Maid = v15
    };
    v15:GiveTask(v14);
    table.insert(v10, v20);
    return v20;
end;
v0.FromPlayer = function(v21, v22, v23) --[[ Line: 70 ]] --[[ Name: FromPlayer ]]
    -- upvalues: l_LocalPlayer_0 (copy), v0 (copy), v5 (copy), l_RunService_0 (copy), v8 (copy), v6 (copy)
    if v22 == nil then
        v22 = v21;
        v21 = l_LocalPlayer_0;
    end;
    local l_HumanoidRootPart_0 = (v21.Character or v21.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart");
    local v25 = v0.Create(l_HumanoidRootPart_0, v22, v23);
    if v23.SetTransparencyWhenNear then
        local v26 = {
            [v25.Beam1] = {
                Start = v25.Beam1.Transparency
            }, 
            [v25.Beam2] = {
                Start = v25.Beam2.Transparency
            }
        };
        for _, v28 in v26 do
            v28.End = v5.normalizeToConstant(v28.Start, 1);
        end;
        local l_v26_0 = v26 --[[ copy: 6 -> 12 ]];
        v25.Maid:GiveTask(l_RunService_0.RenderStepped:Connect(function() --[[ Line: 94 ]]
            -- upvalues: v25 (copy), v23 (copy), l_v26_0 (copy), v5 (ref)
            local l_Magnitude_0 = (v25.Attachment0.WorldPosition - v25.Attachment1.WorldPosition).Magnitude;
            local l_SetTransparencyWhenNear_0 = v23.SetTransparencyWhenNear;
            local v32 = math.clamp((l_SetTransparencyWhenNear_0 - l_Magnitude_0) / (l_SetTransparencyWhenNear_0 - 15), 0, 1);
            for v33, v34 in l_v26_0 do
                v33.Transparency = v5.interpolateNumberSequences(v34.Start, v34.End, v32);
            end;
        end));
    end;
    local v35 = {
        [v25.Beam1] = {
            Width0 = v25.Beam1.Width0, 
            Width1 = v25.Beam1.Width1
        }, 
        [v25.Beam2] = {
            Width0 = v25.Beam2.Width0, 
            Width1 = v25.Beam2.Width1
        }
    };
    local function v39() --[[ Line: 110 ]] --[[ Name: updateSizes ]]
        -- upvalues: v8 (ref), v35 (copy)
        local l_CurrentDragon_0 = v8.CurrentDragon;
        for v37, v38 in v35 do
            v37.Width0 = l_CurrentDragon_0 and v38.Width0 * 1.5 or v38.Width0;
            v37.Width1 = l_CurrentDragon_0 and v38.Width1 * 1.5 or v38.Width1;
        end;
    end;
    v25.Maid:GiveTask(v6.CurrentDragonChangedSignal:Connect(v39));
    v39();
    return v25;
end;
v0.UpdatePosition = function(v40, v41, v42) --[[ Line: 124 ]] --[[ Name: UpdatePosition ]]
    v42 = v42 or {};
    if v42.WorldPosition then
        v40.Attachment1.WorldPosition = v42.WorldPosition;
        return;
    else
        v40.Attachment1.Parent = v41;
        v40.Attachment1.Position = if v42.CenterOfPart then Vector3.new(0, 0, 0, 0) else Vector3.new(0, v41.Size.Y / 2, 0);
        return;
    end;
end;
v0.Destroy = function(v43) --[[ Line: 135 ]] --[[ Name: Destroy ]]
    v43.Maid:DoCleaning();
    v43 = nil;
end;
v0.ClearBeams = function() --[[ Line: 140 ]] --[[ Name: ClearBeams ]]
    -- upvalues: v10 (ref), v0 (copy)
    for _, v45 in pairs(v10) do
        v0.Destroy(v45);
    end;
    v10 = {};
end;
v0.TemplateBeam = l_TutorialBeam_0;
return v0;