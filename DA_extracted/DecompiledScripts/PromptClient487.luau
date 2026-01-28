local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Button3D");
local v5 = l_Sonar_0("GuiManager");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("NotificationUtils");
local v8 = l_Sonar_0("RemoteUtils");
local l_PromptFrame_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PromptGui"):WaitForChild("PromptFrame");
local l_PromptFrames_0 = l_PromptFrame_0:WaitForChild("PromptFrames");
local v11 = v8.GetRemoteEvent("PromptRemote");
local v12 = nil;
local v13 = {};
v0.Prompt = function(v14) --[[ Line: 31 ]] --[[ Name: Prompt ]]
    -- upvalues: v12 (ref), l_PromptFrames_0 (copy), v6 (copy), v5 (copy), l_PromptFrame_0 (copy)
    if v12 and not v14.OverwritePrompt then
        return;
    else
        v12 = v14;
        local l_l_PromptFrames_0_FirstChild_0 = l_PromptFrames_0:FindFirstChild(v14.Type);
        v14.Maid = v6.new();
        if v14.Teardown then
            v14.Maid:GiveTask(function() --[[ Line: 42 ]]
                -- upvalues: v14 (copy)
                v14.Teardown();
            end);
        end;
        if v14.Setup then
            v14.Setup(l_l_PromptFrames_0_FirstChild_0, v14);
        end;
        for _, v17 in l_PromptFrames_0:GetChildren() do
            v17.Visible = l_l_PromptFrames_0_FirstChild_0 == v17;
        end;
        v5.OpenFrame(l_PromptFrame_0);
        return;
    end;
end;
v0.Close = function() --[[ Line: 58 ]] --[[ Name: Close ]]
    -- upvalues: v5 (copy), l_PromptFrame_0 (copy)
    v5.CloseFrame(l_PromptFrame_0);
end;
v0.GetPromptFrame = function(v18) --[[ Line: 62 ]] --[[ Name: GetPromptFrame ]]
    -- upvalues: l_PromptFrames_0 (copy)
    return l_PromptFrames_0:FindFirstChild(v18);
end;
v0.Clear = function() --[[ Line: 66 ]] --[[ Name: Clear ]]
    -- upvalues: v12 (ref)
    if v12 then
        v12.Maid:DoCleaning();
    end;
    v12 = nil;
end;
v0.YieldForNoPrompt = function() --[[ Line: 74 ]] --[[ Name: YieldForNoPrompt ]]
    -- upvalues: v12 (ref)
    repeat
        task.wait();
    until not v12;
end;
v0.AddPromptCallback = function(v19, v20) --[[ Line: 81 ]] --[[ Name: AddPromptCallback ]]
    -- upvalues: v7 (copy), v13 (copy)
    v19 = v7.ConvertNotifyType(v19);
    if v13[v19] then
        warn("Prompt callback already added for", v19);
    end;
    v13[v19] = v20;
end;
v11.OnClientEvent:Connect(function(v21, ...) --[[ Line: 92 ]]
    -- upvalues: v12 (ref), v13 (copy), v7 (copy), v0 (copy)
    if v12 then
        return;
    else
        local v22 = v13[v21](...);
        v22.Type = v22.Type or v7.RevertNotifyType(v21);
        v0.Prompt(v22);
        return;
    end;
end);
for _, v24 in l_PromptFrames_0:GetChildren() do
    for _, v26 in {
        "Run", 
        "Cancel"
    } do
        local l_v24_FirstChild_0 = v24:FindFirstChild(v26 .. "Button", true);
        if l_v24_FirstChild_0 then
            v4.new(l_v24_FirstChild_0);
            v4:RegisterClick(l_v24_FirstChild_0, function() --[[ Line: 112 ]]
                -- upvalues: v12 (ref), v24 (copy), v26 (copy), v0 (copy)
                if not v12 then
                    return;
                elseif v12.Type ~= v24.Name then
                    return;
                else
                    local v28 = v12[v26];
                    if not v28 then
                        return;
                    else
                        if v28() then
                            v0.Close();
                        end;
                        return;
                    end;
                end;
            end);
        end;
    end;
    if v24:FindFirstChild("CloseButton") then
        v4.new(v24.CloseButton, {
            HoverSound = "Light"
        });
        v4:RegisterClick(v24.CloseButton, v0.Close);
    end;
end;
v5.AddFrame(l_PromptFrame_0, {
    KeepPosition = true
});
v5.AddStateCallback(l_PromptFrame_0, "OnClose", v0.Clear);
return v0;