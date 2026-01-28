local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("GuiManager");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("TutorialService");
local v7 = l_Sonar_0("Constants");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local l_SituationFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("SituationFrame");
local v11 = {};
local v12 = nil;
local function _(v13, v14) --[[ Line: 35 ]] --[[ Name: getOriginalProperty ]]
    local l_v13_Attribute_0 = v13:GetAttribute("Original" .. v14);
    if not l_v13_Attribute_0 then
        l_v13_Attribute_0 = v13[v14];
        v13:SetAttribute("Original" .. v14, l_v13_Attribute_0);
    end;
    return l_v13_Attribute_0;
end;
local function _(v17) --[[ Line: 45 ]] --[[ Name: setNotificationActive ]]
    -- upvalues: v7 (copy)
    v7.SituationFrameOpen = v17;
    v7.SituationFrameStateSignal:Fire();
end;
local function v35(v19) --[[ Line: 51 ]] --[[ Name: playSituationNotification ]]
    -- upvalues: v7 (copy), l_TweenService_0 (copy)
    if v7.SituationFrameOpen then
        return;
    else
        v7.SituationFrameOpen = true;
        v7.SituationFrameStateSignal:Fire();
        local l_UIScale_0 = Instance.new("UIScale");
        l_UIScale_0.Parent = v19;
        l_UIScale_0.Scale = 0;
        local v21 = {};
        local v22 = TweenInfo.new(1);
        local v23 = TweenInfo.new(1);
        l_TweenService_0:Create(l_UIScale_0, v22, {
            Scale = 1
        }):Play();
        for _, v25 in ipairs(v19:GetDescendants()) do
            if v25.ClassName == "ImageLabel" then
                local l_v25_Attribute_0 = v25:GetAttribute("OriginalImageTransparency");
                if not l_v25_Attribute_0 then
                    l_v25_Attribute_0 = v25.ImageTransparency;
                    v25:SetAttribute("OriginalImageTransparency", l_v25_Attribute_0);
                end;
                local l_l_v25_Attribute_0_0 = l_v25_Attribute_0;
                v25.ImageTransparency = 1;
                l_TweenService_0:Create(v25, v22, {
                    ImageTransparency = l_l_v25_Attribute_0_0
                }):Play();
                v21[v25] = {
                    ImageTransparency = 1
                };
            elseif v25.ClassName == "Frame" or v25.ClassName == "UIStroke" then
                local l_v25_Attribute_1 = v25:GetAttribute("OriginalTransparency");
                if not l_v25_Attribute_1 then
                    l_v25_Attribute_1 = v25.Transparency;
                    v25:SetAttribute("OriginalTransparency", l_v25_Attribute_1);
                end;
                local l_l_v25_Attribute_1_0 = l_v25_Attribute_1;
                v25.Transparency = 1;
                l_TweenService_0:Create(v25, v22, {
                    Transparency = l_l_v25_Attribute_1_0
                }):Play();
                v21[v25] = {
                    Transparency = 1
                };
            elseif v25.ClassName == "TextLabel" then
                local l_v25_Attribute_2 = v25:GetAttribute("OriginalTextTransparency");
                if not l_v25_Attribute_2 then
                    l_v25_Attribute_2 = v25.TextTransparency;
                    v25:SetAttribute("OriginalTextTransparency", l_v25_Attribute_2);
                end;
                local l_l_v25_Attribute_2_0 = l_v25_Attribute_2;
                v25.TextTransparency = 1;
                l_TweenService_0:Create(v25, v22, {
                    TextTransparency = l_l_v25_Attribute_2_0
                }):Play();
                local l_v25_Attribute_3 = v25:GetAttribute("OriginalTextStrokeTransparency");
                if not l_v25_Attribute_3 then
                    l_v25_Attribute_3 = v25.TextStrokeTransparency;
                    v25:SetAttribute("OriginalTextStrokeTransparency", l_v25_Attribute_3);
                end;
                l_v25_Attribute_2 = l_v25_Attribute_3;
                v25.TextStrokeTransparency = 1;
                l_TweenService_0:Create(v25, v22, {
                    TextTransparency = l_v25_Attribute_2
                }):Play();
                v21[v25] = {
                    TextTransparency = 1, 
                    TextStrokeTransparency = 1
                };
            end;
        end;
        v19.Visible = true;
        task.wait(4);
        for v33, v34 in pairs(v21) do
            l_TweenService_0:Create(v33, v23, v34):Play();
        end;
        task.wait(1);
        v19.Visible = false;
        l_UIScale_0:Destroy();
        v7.SituationFrameOpen = false;
        v7.SituationFrameStateSignal:Fire();
        return;
    end;
end;
v0.SetSituationState = function(v36, v37) --[[ Line: 104 ]] --[[ Name: SetSituationState ]]
    -- upvalues: v6 (copy), v12 (ref), l_SituationFrame_0 (copy), v11 (copy), v35 (copy)
    if not v6.GetTutorialState("SituationFrame") then
        return;
    elseif not v12 then
        return;
    elseif tick() - v12 < 10 then
        return;
    else
        local l_l_SituationFrame_0_FirstChild_0 = l_SituationFrame_0:FindFirstChild(v36);
        if not l_l_SituationFrame_0_FirstChild_0 then
            return;
        else
            v11[v36] = v37;
            if v37 then
                task.spawn(v35, l_l_SituationFrame_0_FirstChild_0);
            end;
            return;
        end;
    end;
end;
v4.AddFrame(l_SituationFrame_0, {
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_SituationFrame_0.Position, 
    ClosePosition = UDim2.fromScale(0.5, -0.13), 
    CheckVisibility = function() --[[ Line: 137 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v5 (copy)
        return v5.CanShowHUDElement();
    end
});
v4.AddStateCallback(l_SituationFrame_0, "OnOpen", function() --[[ Line: 141 ]]
    -- upvalues: v12 (ref)
    if not v12 then
        v12 = tick();
    end;
end);
return v0;