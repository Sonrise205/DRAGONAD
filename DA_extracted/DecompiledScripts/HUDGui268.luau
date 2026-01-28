local v0 = {};
local l_GuiService_0 = game:GetService("GuiService");
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_TextChatService_0 = game:GetService("TextChatService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v8 = require(script.Parent.BoostsFrame);
local v9 = require(script.SideFrame);
local v10 = require(script.TopRightFrame);
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v12 = l_Sonar_0("Button");
local v13 = l_Sonar_0("Button3D");
local v14 = l_Sonar_0("CoreCall");
local v15 = l_Sonar_0("EventService");
local v16 = l_Sonar_0("FormatNumber");
local v17 = l_Sonar_0("GameUtils");
local v18 = l_Sonar_0("GuiManager");
local v19 = l_Sonar_0("GuiUtils");
local v20 = l_Sonar_0("GuildWarsGui");
local v21 = l_Sonar_0("GuildWarsService");
local v22 = l_Sonar_0("InputTypeDetector");
local v23 = l_Sonar_0("InventoryGui");
local v24 = l_Sonar_0("Maid");
local v25 = l_Sonar_0("MinimapTracker");
local v26 = l_Sonar_0("MissionsGui");
local v27 = l_Sonar_0("ModuleInit");
local v28 = l_Sonar_0("MyDragonsGui");
local v29 = l_Sonar_0("NotificationsClient");
local v30 = l_Sonar_0("RemoteUtils");
local v31 = l_Sonar_0("SettingsUtils");
local v32 = l_Sonar_0("SocialGui");
local v33 = l_Sonar_0("Table");
local v34 = l_Sonar_0("TeleportGuiHelpers");
local v35 = l_Sonar_0("TransitionClient");
local v36 = l_Sonar_0("TutorialService");
local v37 = l_Sonar_0("WorldService");
local _ = l_Sonar_0("PromptClient");
local v39 = l_Sonar_0("Constants");
local v40 = {
    In = {
        TextLabel = {
            TextTransparency = 0, 
            TextStrokeTransparency = 0
        }, 
        ImageButton = {
            BackgroundTransparency = 1, 
            ImageTransparency = 0
        }, 
        ImageLabel = {
            BackgroundTransparency = 1, 
            ImageTransparency = 0
        }, 
        UIStroke = {
            Transparency = 0
        }, 
        WorldStatsFrame = {
            BackgroundTransparency = 0.5
        }
    }, 
    Out = {
        TextLabel = {
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }, 
        ImageButton = {
            BackgroundTransparency = 1, 
            ImageTransparency = 1
        }, 
        ImageLabel = {
            BackgroundTransparency = 1, 
            ImageTransparency = 1
        }, 
        UIStroke = {
            Transparency = 1
        }, 
        WorldStatsFrame = {
            BackgroundTransparency = 1
        }
    }
};
local v41 = TweenInfo.new(0.5);
local v42 = TweenInfo.new(0.3);
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v44 = l_Sonar_0("PlayerWrapper").GetClient();
local v45 = v30.GetRemoteEvent("SettingsRemote");
local v46 = v19.GetPlayerGui();
local l_HUDGui_0 = v46.HUDGui;
local l_MenuFrame_0 = l_HUDGui_0.MenuFrame;
local l_CenterFrame_0 = l_MenuFrame_0.Other.CenterFrame;
local l_SideFrame_0 = l_MenuFrame_0.Other.SideFrame;
local l_TopRightFrame_0 = l_MenuFrame_0.Other.TopRightFrame;
local l_CenterFrame_1 = l_MenuFrame_0.Mobile.CenterFrame;
local l_SideFrame_1 = l_MenuFrame_0.Mobile.SideFrame;
local l_TopRightFrame_1 = l_MenuFrame_0.Mobile.TopRightFrame;
local l_PromoButton_0 = l_TopRightFrame_1.CurrencyFrame.PromoButton;
local l_CurrencyFrame_0 = l_HUDGui_0.MenuFrame.Other.TopRightFrame.CurrencyFrame;
local l_CurrencyFrame_1 = l_MenuFrame_0.Mobile.TopRightFrame.CurrencyFrame;
local l_MacromapFrame_0 = l_HUDGui_0.MacromapFrame;
local l_TopFrame_0 = v46.TopbarGui.TopFrame;
local l_TestButton_0 = l_HUDGui_0.TestButton;
local l_PrivateTestButton_0 = l_HUDGui_0.PrivateTestButton;
l_Sonar_0("ItemStreamFrame");
v27.Init(v8, "BoostsFrame");
local function v63(v62) --[[ Line: 133 ]] --[[ Name: setHUDFromInput ]]
    -- upvalues: l_StarterGui_0 (copy), v22 (copy)
    if v62 then
        return;
    else
        l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, v22.IsMobileInputType());
        return;
    end;
end;
local function v67() --[[ Line: 142 ]] --[[ Name: setSideButtonControls ]]
    -- upvalues: l_SideFrame_0 (copy), v22 (copy)
    for _, v65 in l_SideFrame_0.MainFrame:GetChildren() do
        local l_ControlLabel_0 = v65:FindFirstChild("ControlLabel");
        if l_ControlLabel_0 then
            l_ControlLabel_0.Visible = v22.GetInputType() == v22.InputTypes.Keyboard;
        end;
    end;
end;
local function v68() --[[ Line: 154 ]] --[[ Name: setTestServerButton ]]
    -- upvalues: l_TestButton_0 (copy), v17 (copy), v44 (copy), v18 (copy), l_CenterFrame_1 (copy), l_CenterFrame_0 (copy), l_PrivateTestButton_0 (copy)
    l_TestButton_0.Visible = v17.CanInteractWithTest(v44) and (v18.IsFrameOpen(l_CenterFrame_1) or v18.IsFrameOpen(l_CenterFrame_0));
    l_PrivateTestButton_0.Visible = v44:IsRole("Developer") and (v18.IsFrameOpen(l_CenterFrame_1) or v18.IsFrameOpen(l_CenterFrame_0));
end;
local function _(v69) --[[ Line: 162 ]] --[[ Name: isMenuButtonActive ]]
    -- upvalues: l_SideFrame_0 (copy), v12 (copy)
    local l_l_SideFrame_0_FirstChild_0 = l_SideFrame_0:FindFirstChild(v69, true);
    if not l_l_SideFrame_0_FirstChild_0 then
        return false;
    else
        local v71 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_0);
        if not v71 then
            return false;
        else
            local v72 = true;
            if v71.Active ~= nil then
                v72 = v71.Active;
            end;
            return v72;
        end;
    end;
end;
local function _(v74) --[[ Line: 177 ]] --[[ Name: preventTutorialAction ]]
    -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy)
    local l_l_SideFrame_0_FirstChild_1 = l_SideFrame_0:FindFirstChild(v74, true);
    local v76;
    if not l_l_SideFrame_0_FirstChild_1 then
        v76 = false;
    else
        local v77 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_1);
        v76 = not not v77 and (v77.Active == nil or v77.Active);
    end;
    if v76 then
        return false;
    else
        v36.NotifyCannotDoAction("UITabs");
        return true;
    end;
end;
local v107 = {
    [Enum.KeyCode.One] = function() --[[ Line: 187 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v28 (copy)
        local l_l_SideFrame_0_FirstChild_2 = l_SideFrame_0:FindFirstChild("MyDragonsButton", true);
        local v80;
        if not l_l_SideFrame_0_FirstChild_2 then
            v80 = false;
        else
            local v81 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_2);
            v80 = not not v81 and (v81.Active == nil or v81.Active);
        end;
        local v82;
        if v80 then
            v82 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v82 = true;
        end;
        if v82 then
            return;
        else
            v28.Open();
            return;
        end;
    end, 
    [Enum.KeyCode.Two] = function() --[[ Line: 193 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v23 (copy)
        local l_l_SideFrame_0_FirstChild_3 = l_SideFrame_0:FindFirstChild("InventoryButton", true);
        local v84;
        if not l_l_SideFrame_0_FirstChild_3 then
            v84 = false;
        else
            local v85 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_3);
            v84 = not not v85 and (v85.Active == nil or v85.Active);
        end;
        local v86;
        if v84 then
            v86 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v86 = true;
        end;
        if v86 then
            return;
        else
            v23.Open();
            return;
        end;
    end, 
    [Enum.KeyCode.Three] = function() --[[ Line: 199 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v32 (copy)
        local l_l_SideFrame_0_FirstChild_4 = l_SideFrame_0:FindFirstChild("SocialButton", true);
        local v88;
        if not l_l_SideFrame_0_FirstChild_4 then
            v88 = false;
        else
            local v89 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_4);
            v88 = not not v89 and (v89.Active == nil or v89.Active);
        end;
        local v90;
        if v88 then
            v90 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v90 = true;
        end;
        if v90 then
            return;
        else
            v32.Open();
            return;
        end;
    end, 
    [Enum.KeyCode.Four] = function() --[[ Line: 205 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v26 (copy)
        local l_l_SideFrame_0_FirstChild_5 = l_SideFrame_0:FindFirstChild("SeasonButton", true);
        local v92;
        if not l_l_SideFrame_0_FirstChild_5 then
            v92 = false;
        else
            local v93 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_5);
            v92 = not not v93 and (v93.Active == nil or v93.Active);
        end;
        local v94;
        if v92 then
            v94 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v94 = true;
        end;
        if v94 then
            return;
        else
            v26.Open("Season");
            return;
        end;
    end, 
    [Enum.KeyCode.Five] = function() --[[ Line: 212 ]]
        -- upvalues: v21 (copy), l_SideFrame_0 (copy), v12 (copy), v36 (copy), v20 (copy)
        if not v21.CanShowGuiElement() then
            return;
        else
            local l_l_SideFrame_0_FirstChild_6 = l_SideFrame_0:FindFirstChild("GuildWarsButton", true);
            local v96;
            if not l_l_SideFrame_0_FirstChild_6 then
                v96 = false;
            else
                local v97 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_6);
                v96 = not not v97 and (v97.Active == nil or v97.Active);
            end;
            local v98;
            if v96 then
                v98 = false;
            else
                v36.NotifyCannotDoAction("UITabs");
                v98 = true;
            end;
            if v98 then
                return;
            else
                v20.Open();
                return;
            end;
        end;
    end, 
    [Enum.KeyCode.Tab] = function() --[[ Line: 223 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v22 (copy), l_CenterFrame_1 (copy), l_CenterFrame_0 (copy), v18 (copy), l_CurrencyFrame_0 (copy)
        local l_l_SideFrame_0_FirstChild_7 = l_SideFrame_0:FindFirstChild("MenuButton", true);
        local v100;
        if not l_l_SideFrame_0_FirstChild_7 then
            v100 = false;
        else
            local v101 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_7);
            v100 = not not v101 and (v101.Active == nil or v101.Active);
        end;
        local v102;
        if v100 then
            v102 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v102 = true;
        end;
        if v102 then
            return;
        else
            v102 = if v22.IsMobileInputType() then l_CenterFrame_1 else l_CenterFrame_0;
            if not v18.IsFrameOpen(v102) then
                v18.OpenMainFrame(v102, {
                    Exclusion = {
                        l_CurrencyFrame_0
                    }
                });
                return;
            else
                v18.OpenHUD();
                return;
            end;
        end;
    end, 
    [Enum.KeyCode.M] = function() --[[ Line: 241 ]]
        -- upvalues: l_SideFrame_0 (copy), v12 (copy), v36 (copy), v18 (copy), l_MacromapFrame_0 (copy), v39 (copy)
        local l_l_SideFrame_0_FirstChild_8 = l_SideFrame_0:FindFirstChild("MenuButton", true);
        local v104;
        if not l_l_SideFrame_0_FirstChild_8 then
            v104 = false;
        else
            local v105 = v12:_getButtonFromInstance(l_l_SideFrame_0_FirstChild_8);
            v104 = not not v105 and (v105.Active == nil or v105.Active);
        end;
        local v106;
        if v104 then
            v106 = false;
        else
            v36.NotifyCannotDoAction("UITabs");
            v106 = true;
        end;
        if v106 then
            return;
        elseif v18.IsFrameOpen(l_MacromapFrame_0) then
            v18.CloseMainFrame(l_MacromapFrame_0);
            return;
        elseif v39.BossFight and v39.HideHUDInBossFight or v39.MinimapDisabled then
            return;
        else
            v18.OpenMainFrame(l_MacromapFrame_0);
            return;
        end;
    end
};
for _, v109 in v44.SettingsFolder.Roles:GetChildren() do
    v109:GetPropertyChangedSignal("Value"):Connect(v68);
end;
v68();
local v110 = l_LocalPlayer_0.Data.Currency.Coins.Value ~= 0;
if not v36.HasCompletedPrimaryTutorial(v44) and l_LocalPlayer_0.Data.Currency.Coins.Value == 0 then
    v44.Player:GetAttributeChangedSignal("CoinCollected"):Once(function() --[[ Line: 266 ]]
        -- upvalues: v110 (ref), v39 (copy)
        v110 = true;
        v39.ResetHUDSignal:Fire();
    end);
end;
v21.WarStateSignal:Bind(function() --[[ Line: 272 ]] --[[ Name: updateGuildWarsButton ]]
    -- upvalues: l_SideFrame_0 (copy), v21 (copy), l_CenterFrame_0 (copy)
    l_SideFrame_0.MainFrame.GuildWarsButton.Visible = v21.CanShowGuiElement();
    l_CenterFrame_0.TopFrame.GuildWarsButton.Visible = not v21.CanShowGuiElement();
end);
v18.AddFrame(l_CurrencyFrame_0, {
    InputType = "Other", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_CurrencyFrame_0.Position, 
    ClosePosition = UDim2.new(0.25, 0, 0, 0), 
    CheckVisibility = function() --[[ Line: 286 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v110 (ref), v19 (copy)
        if not v36.GetTutorialState("Currency") and not v110 then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
v18.AddFrame(l_CurrencyFrame_1, {
    InputType = "Mobile", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_CurrencyFrame_1.Position, 
    ClosePosition = UDim2.new(0.25, 0, 0, 0)
});
local l_OtherMissionsFrame_0 = l_HUDGui_0.MissionsFrame.OtherMissionsFrame;
local l_OtherQuestsFrame_0 = l_HUDGui_0.QuestsFrame.OtherQuestsFrame;
local v113 = {};
for _, v115 in {
    l_OtherMissionsFrame_0, 
    l_OtherQuestsFrame_0
} do
    v113[v115] = v115.Position;
end;
v18.AddFrame(l_OtherMissionsFrame_0, {
    InputType = "Other", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = v113[l_OtherMissionsFrame_0], 
    ClosePosition = v113[l_OtherMissionsFrame_0] + UDim2.new(-0.4, 0, 0, 0), 
    CheckVisibility = function() --[[ Line: 318 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("Missions") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
local function v125(v116, v117) --[[ Line: 329 ]] --[[ Name: setMissionsFrameBelowChat ]]
    -- upvalues: l_TextChatService_0 (copy), l_GuiService_0 (copy), v113 (copy)
    local l_ChatWindowConfiguration_0 = l_TextChatService_0:FindFirstChild("ChatWindowConfiguration");
    local l_ChatInputBarConfiguration_0 = l_TextChatService_0:FindFirstChild("ChatInputBarConfiguration");
    if not l_ChatWindowConfiguration_0 or not l_ChatInputBarConfiguration_0 then
        v116.OpenPosition = UDim2.new(v117.X.Scale, v117.X.Offset, 0.35, v117.Y.Offset);
        return;
    elseif l_ChatWindowConfiguration_0.AbsoluteSize == Vector2.zero or l_ChatInputBarConfiguration_0.AbsoluteSize == Vector2.zero then
        return;
    else
        local l_AbsoluteSize_0 = l_ChatWindowConfiguration_0.AbsoluteSize;
        local l_AbsolutePosition_0 = l_ChatWindowConfiguration_0.AbsolutePosition;
        local l_AbsoluteSize_1 = l_ChatInputBarConfiguration_0.AbsoluteSize;
        local v123 = l_GuiService_0.TopbarInset.Height + l_AbsolutePosition_0.Y + l_AbsoluteSize_0.Y + l_AbsoluteSize_1.Y;
        local l_Instance_0 = v116.Instance;
        assert(l_Instance_0, "Frame instance is missing");
        v116.OpenPosition = UDim2.new(v113[l_Instance_0].X.Scale, v113[l_Instance_0].X.Offset, 0, v123 + 14);
        return;
    end;
end;
local function v132(v126, v127) --[[ Line: 363 ]] --[[ Name: updateChatPosition ]]
    -- upvalues: v18 (copy), v113 (copy), l_GuiService_0 (copy), v125 (copy)
    local v128 = v18.getFrameFromInstance(v126);
    if not v128 then
        warn("Failed to get FrameData from GuiManager", v126);
        return;
    else
        local v129 = v113[v126];
        local v130 = UDim2.new(v129.X.Scale, v129.X.Offset, v129.Y.Scale, v129.Y.Offset + l_GuiService_0.TopbarInset.Height);
        if v127 then
            v125(v128, v130);
        else
            v128.OpenPosition = v130;
            v126.Position = v130;
        end;
        assert(v128.OpenPosition, "OpenPosition is missing");
        local v131 = v128.OpenPosition + UDim2.new(-0.4, 0, 0, 0);
        v128.ClosePosition = v131;
        if v128.IsOpen then
            v126.Position = v128.OpenPosition;
            if v128.CurrentTween ~= nil then
                v128.CurrentTween:Cancel();
                return;
            end;
        else
            v126.Position = v131;
        end;
        return;
    end;
end;
local v133 = false;
local v134 = false;
local function _() --[[ Line: 403 ]] --[[ Name: initializeChatState ]]
    -- upvalues: v14 (copy), v133 (ref), v134 (ref)
    local v135, v136 = v14("GetCore", "ChatActive");
    if not v135 then
        return false;
    else
        v133 = v136;
        v134 = true;
        return true;
    end;
end;
task.defer(function() --[[ Line: 414 ]]
    -- upvalues: v14 (copy), v133 (ref), v134 (ref), v113 (copy), v132 (copy)
    local v138, v139 = v14("GetCore", "ChatActive");
    local v140;
    if not v138 then
        v140 = false;
    else
        v133 = v139;
        v134 = true;
        v140 = true;
    end;
    if not v140 then
        while task.wait() do
            v138, v139 = v14("GetCore", "ChatActive");
            if not v138 then
                v140 = false;
            else
                v133 = v139;
                v134 = true;
                v140 = true;
            end;
            if v140 then
                break;
            end;
        end;
    end;
    while task.wait() do
        v140, v138 = v14("GetCore", "ChatActive");
        if v140 and v133 ~= v138 then
            v133 = v138;
            for v141 in v113 do
                v132(v141, v138);
            end;
        end;
    end;
end);
local function v145() --[[ Line: 436 ]] --[[ Name: forceUpdateChatPosition ]]
    -- upvalues: v134 (ref), v14 (copy), v133 (ref), v113 (copy), v132 (copy)
    if not v134 then
        local v142, v143 = v14("GetCore", "ChatActive");
        if v142 then
            v133 = v143;
            v134 = true;
        end;
    end;
    for v144 in v113 do
        v132(v144, v133);
    end;
end;
l_GuiService_0:GetPropertyChangedSignal("TopbarInset"):Connect(v145);
task.defer(function() --[[ Line: 449 ]]
    -- upvalues: l_TextChatService_0 (copy), v134 (ref), v14 (copy), v133 (ref), v113 (copy), v132 (copy)
    local l_ChatWindowConfiguration_1 = l_TextChatService_0:WaitForChild("ChatWindowConfiguration");
    local l_ChatInputBarConfiguration_1 = l_TextChatService_0:WaitForChild("ChatInputBarConfiguration");
    l_ChatWindowConfiguration_1:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 453 ]]
        -- upvalues: v134 (ref), v14 (ref), v133 (ref), v113 (ref), v132 (ref)
        if not v134 then
            local v148, v149 = v14("GetCore", "ChatActive");
            if v148 then
                v133 = v149;
                v134 = true;
            end;
        end;
        for v150 in v113 do
            v132(v150, v133);
        end;
    end);
    l_ChatInputBarConfiguration_1:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() --[[ Line: 457 ]]
        -- upvalues: v134 (ref), v14 (ref), v133 (ref), v113 (ref), v132 (ref)
        if not v134 then
            local v151, v152 = v14("GetCore", "ChatActive");
            if v151 then
                v133 = v152;
                v134 = true;
            end;
        end;
        for v153 in v113 do
            v132(v153, v133);
        end;
    end);
end);
task.delay(1, function() --[[ Line: 462 ]]
    -- upvalues: v134 (ref), v14 (copy), v133 (ref), v113 (copy), v132 (copy)
    if not v134 then
        local v154, v155 = v14("GetCore", "ChatActive");
        if v154 then
            v133 = v155;
            v134 = true;
        end;
        if not v134 then
            v154, v155 = v14("GetCore", "ChatActive");
            if v154 then
                v133 = v155;
                v134 = true;
            end;
        end;
        for v156 in v113 do
            v132(v156, v133);
        end;
        return;
    else
        if not v134 then
            local v157, v158 = v14("GetCore", "ChatActive");
            if v157 then
                v133 = v158;
                v134 = true;
            end;
        end;
        for v159 in v113 do
            v132(v159, v133);
        end;
        return;
    end;
end);
v18.AddFrame(l_TopFrame_0, {
    InputType = "Other", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_TopFrame_0.Position, 
    ClosePosition = UDim2.new(0, 0, -2, 0), 
    CheckVisibility = function() --[[ Line: 480 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("SideFrame") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
local l_l_TopFrame_0_FirstChild_0 = l_TopFrame_0:FindFirstChild("MenuButton", true);
local v161 = false;
local function v167(v162) --[[ Line: 491 ]] --[[ Name: updateTopBarMenuButton ]]
    -- upvalues: v161 (ref), l_l_TopFrame_0_FirstChild_0 (copy), l_TopFrame_0 (copy)
    v161 = v162;
    l_l_TopFrame_0_FirstChild_0.HoverUpLabel.CloseLabel.Visible = v162;
    l_l_TopFrame_0_FirstChild_0.HoverUpLabel.OpenLabel.Visible = not v162;
    l_l_TopFrame_0_FirstChild_0.HoverOverLabel.Text = v162 and "Close" or "See more";
    for _, v164 in l_TopFrame_0:GetChildren() do
        for _, v166 in v164:GetChildren() do
            if v166:IsA("ImageButton") and v166 ~= l_l_TopFrame_0_FirstChild_0 then
                v166.Visible = v162;
            end;
        end;
    end;
end;
v18.AddStateCallback(l_TopFrame_0, "OnClose", function() --[[ Line: 512 ]]
    -- upvalues: v167 (copy)
    v167(false);
end);
v12.new(l_l_TopFrame_0_FirstChild_0);
v12:RegisterClick(l_l_TopFrame_0_FirstChild_0, function() --[[ Line: 517 ]]
    -- upvalues: v167 (copy), v161 (ref)
    v167(not v161);
end);
v167(false);
v18.AddFrame(l_SideFrame_0, {
    InputType = "Other", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_SideFrame_0.Position, 
    ClosePosition = UDim2.new(1.2, 0, 0.98, 0), 
    CheckVisibility = function() --[[ Line: 531 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("SideFrame") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
v18.AddFrame(l_TopRightFrame_0, {
    InputType = "Other", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_TopRightFrame_0.Position, 
    ClosePosition = l_TopRightFrame_0.Position + UDim2.fromScale(0.4, 0), 
    CheckVisibility = function() --[[ Line: 548 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("SideFrame") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
v18.AddFrame(l_CenterFrame_0, {
    InputType = "Other", 
    TweenAnimation = true, 
    OpenPosition = l_CenterFrame_0.Position, 
    ClosePosition = l_CenterFrame_0.Position, 
    RunTween = function(v168) --[[ Line: 565 ]] --[[ Name: RunTween ]]
        -- upvalues: v40 (copy), l_CenterFrame_0 (copy), l_TweenService_0 (copy), v41 (copy), v42 (copy)
        local v169 = nil;
        local v170 = v168 and v40.In or v40.Out;
        for _, v172 in l_CenterFrame_0:GetDescendants() do
            local v173 = v170[v172.ClassName] or v170[v172.Name];
            if v173 then
                v169 = l_TweenService_0:Create(v172, v168 and v41 or v42, v173);
                v169:Play();
            end;
        end;
        return v169;
    end
});
v18.SetGamepadData(l_CenterFrame_0, {
    OnOpenSelect = l_CenterFrame_0:FindFirstChild("CodesButton", true)
});
v46.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor;
l_SideFrame_1.Position = UDim2.new(l_SideFrame_1.Position.X.Scale, l_SideFrame_1.Position.X.Offset + v19.GetDeviceScreenOffset("X") * 0.75, l_SideFrame_1.Position.Y.Scale, l_SideFrame_1.Position.Y.Offset);
l_TopRightFrame_1.Position = UDim2.new(l_TopRightFrame_1.Position.X.Scale, l_TopRightFrame_1.Position.X.Offset + v19.GetDeviceScreenOffset("X") * 0.75, l_TopRightFrame_1.Position.Y.Scale, l_TopRightFrame_1.Position.Y.Offset);
v18.AddFrame(l_SideFrame_1, {
    InputType = "Mobile", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_SideFrame_1.Position, 
    ClosePosition = l_SideFrame_1.Position + UDim2.fromScale(0.4, 0), 
    CheckVisibility = function() --[[ Line: 608 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("SideFrame") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
v18.AddFrame(l_TopRightFrame_1, {
    InputType = "Mobile", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = l_TopRightFrame_1.Position, 
    ClosePosition = l_TopRightFrame_1.Position + UDim2.fromScale(0.4, 0), 
    CheckVisibility = function() --[[ Line: 626 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("SideFrame") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
v18.AddFrame(l_HUDGui_0.MissionsFrame.MobileMissionsFrame, {
    InputType = "Mobile", 
    HUD = true, 
    TweenAnimation = true, 
    OpenPosition = UDim2.new(0, 0, 0, l_GuiService_0.TopbarInset.Height + 4), 
    ClosePosition = UDim2.new(-0.5, 0, 0, l_GuiService_0.TopbarInset.Height + 4), 
    CheckVisibility = function() --[[ Line: 642 ]] --[[ Name: CheckVisibility ]]
        -- upvalues: v36 (copy), v19 (copy)
        if not v36.GetTutorialState("Missions") then
            return false;
        else
            return v19.CanShowHUDElement();
        end;
    end
});
l_GuiService_0:GetPropertyChangedSignal("TopbarInset"):Connect(function() --[[ Line: 653 ]]
    -- upvalues: v18 (copy), l_HUDGui_0 (copy), l_GuiService_0 (copy)
    local v174 = v18.getFrameFromInstance(l_HUDGui_0.MissionsFrame.MobileMissionsFrame);
    if not v174 then
        warn("Failed to get MobileMissionsFrame from GuiManager");
        return;
    else
        v174.OpenPosition = UDim2.new(0, 0, 0, l_GuiService_0.TopbarInset.Height + 4);
        v174.ClosePosition = UDim2.new(-0.5, 0, 0, l_GuiService_0.TopbarInset.Height + 4);
        return;
    end;
end);
v18.AddFrame(l_CenterFrame_1, {
    InputType = "Mobile", 
    TweenAnimation = true, 
    OpenPosition = l_CenterFrame_1.Position, 
    ClosePosition = l_CenterFrame_1.Position, 
    RunTween = function(v175) --[[ Line: 672 ]] --[[ Name: RunTween ]]
        -- upvalues: v40 (copy), l_CenterFrame_1 (copy), l_TweenService_0 (copy), v41 (copy), v42 (copy)
        local v176 = nil;
        local v177 = v175 and v40.In or v40.Out;
        for _, v179 in l_CenterFrame_1:GetDescendants() do
            local v180 = v177[v179.ClassName] or v177[v179.Name];
            if v180 then
                v176 = l_TweenService_0:Create(v179, v175 and v41 or v42, v180);
                v176:Play();
            end;
        end;
        return v176;
    end
});
local function v182() --[[ Line: 690 ]] --[[ Name: onInputChanged ]]
    -- upvalues: v18 (copy), l_MenuFrame_0 (copy)
    local v181 = v18.GetCurrentLayout() == "Mobile";
    l_MenuFrame_0.Other.Visible = not v181;
    l_MenuFrame_0.Mobile.Visible = v181;
end;
v22.BindToInputChanged(v182);
v18.LayoutTypeChanged:Connect(v182);
for _, v184 in {
    l_CurrencyFrame_0.Currency, 
    l_CurrencyFrame_1.Currency
} do
    v19.CreateCurrencyLabel(v184, l_LocalPlayer_0.Data.Currency.Coins);
end;
local function v186(v185) --[[ Line: 704 ]] --[[ Name: flashUI ]]
    -- upvalues: l_TweenService_0 (copy)
    if v185:GetAttribute("Flashing") then
        return;
    else
        v185:SetAttribute("Flashing", true);
        v185.RaysLabel.Visible = false;
        l_TweenService_0:Create(v185, TweenInfo.new(0.1), {
            Size = UDim2.fromScale(1.5, 2)
        }):Play();
        task.wait(0.1);
        l_TweenService_0:Create(v185, TweenInfo.new(0.1), {
            Size = UDim2.fromScale(0, 0), 
            ImageTransparency = 1
        }):Play();
        task.wait(0.2);
        l_TweenService_0:Create(v185, TweenInfo.new(0.1), {
            Size = UDim2.fromScale(0.298, 1.183), 
            ImageTransparency = 0
        }):Play();
        task.wait(0.1);
        v185.RaysLabel.Visible = true;
        v185:SetAttribute("Flashing", nil);
        return;
    end;
end;
if v15.EventEnabled() then
    for _, v188 in {
        l_CurrencyFrame_0.EventCurrencyLabel, 
        l_CurrencyFrame_1.EventCurrencyLabel
    } do
        local v189, v190 = v33.GetFirst(v15.GetEventCurrencies());
        if not v190 then
            v188.Visible = false;
        else
            v19.CreateCurrencyLabel(v188, v44:_getCurrencyValue(v190));
            v15.EventStateSignal:Connect(function() --[[ Line: 731 ]] --[[ Name: setEventLabelVisibility ]]
                -- upvalues: v188 (copy), v15 (copy), v189 (copy)
                v188.Visible = v15.CanShowGuiElement(v189) and v15.HasEventCurrency();
            end);
            v188.Visible = v15.CanShowGuiElement(v189) and v15.HasEventCurrency();
            local v191 = false;
            local l_AmountLabel_0 = v188.KeyLabel.AmountLabel;
            if v15.IsActiveEvent("EventEaster") then
                if v15.InWorld("EventEaster") then
                    v191 = true;
                    local v193 = nil;
                    if not v193 then
                        repeat
                            task.wait();
                            v193 = v44.EasterKeyWrapper;
                        until v193;
                    end;
                    local l_HoneyKeyLimit_0 = v44.EventData.HoneyKeyLimit;
                    local l_RaysLabel_0 = v188.KeyLabel.RaysLabel;
                    local l_FillLabel_0 = v188.ProgressBar.CircleBacking.FillLabel;
                    do
                        local l_v193_0 = v193;
                        local function v200(v198) --[[ Line: 757 ]] --[[ Name: updateKeyLabel ]]
                            -- upvalues: l_AmountLabel_0 (copy), l_v193_0 (ref), l_HoneyKeyLimit_0 (copy), l_RaysLabel_0 (copy), l_FillLabel_0 (copy), l_TweenService_0 (copy), v186 (copy), v188 (copy)
                            l_AmountLabel_0.Text = l_v193_0.HeldKeys .. "/" .. l_HoneyKeyLimit_0.Value;
                            local v199 = l_v193_0.HeldKeys == 0 and 1 or 0;
                            if v198 then
                                l_RaysLabel_0.ImageTransparency = v199;
                                l_FillLabel_0.BackgroundTransparency = v199;
                                return;
                            else
                                l_TweenService_0:Create(l_RaysLabel_0, TweenInfo.new(0.2), {
                                    ImageTransparency = v199
                                }):Play();
                                l_TweenService_0:Create(l_FillLabel_0, TweenInfo.new(0.2), {
                                    BackgroundTransparency = v199
                                }):Play();
                                task.spawn(v186, v188.KeyLabel);
                                return;
                            end;
                        end;
                        l_HoneyKeyLimit_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 772 ]]
                            -- upvalues: v200 (copy)
                            v200(false);
                        end);
                        l_v193_0.HeldKeysChangedSignal:Connect(function() --[[ Line: 775 ]]
                            -- upvalues: v200 (copy)
                            v200(false);
                        end);
                        v200(true);
                    end;
                end;
            else
                local v201 = ({
                    EventGalaxy = {
                        Currency = "CrystalOre", 
                        Image = "rbxassetid://9808259078", 
                        CurrencyFullNotification = "You are full! Refine your ore.", 
                        Tooltip = "Mine Crystal Ore to refine into Crystal Shards!", 
                        MustBeInWorld = false
                    }, 
                    EventSolstice = {
                        Currency = "WaterEssence", 
                        Image = "rbxassetid://18836172392", 
                        CurrencyFullNotification = "You are full of Water Essence!", 
                        Tooltip = "Collect Water Essence to use on sunflowers!", 
                        MustBeInWorld = true
                    }, 
                    EventHalloween = {
                        Currency = "HalloweenLanterns", 
                        Image = "rbxassetid://79480827572765", 
                        CurrencyFullNotification = "You are at max capacity of Halloween Lanterns!", 
                        Tooltip = "Collect Halloween Lanterns throughout the world. Use them to find hidden Ghostly Doors!", 
                        MustBeInWorld = true
                    }
                })[v189];
                if v201 and v15.IsActiveEvent(v189) and (not v201.MustBeInWorld or v15.InWorld(v189)) then
                    local v202 = v44:_getCurrencyValue(v201.Currency);
                    local v203 = v17.GetCurrencyFromName(v201.Currency);
                    local function v205() --[[ Line: 810 ]] --[[ Name: updateKeyLabel ]]
                        -- upvalues: l_AmountLabel_0 (copy), v16 (copy), v202 (copy), v203 (copy), v39 (copy), v29 (copy), v201 (copy)
                        l_AmountLabel_0.Text = v16.splice(v202.Value);
                        local v204 = v202.Value == v203.Limit;
                        l_AmountLabel_0.TextColor3 = v204 and v39.PresetColors.Red.TextColor or Color3.new(1, 1, 1);
                        if v204 then
                            v29.Notify({
                                Type = "OreFull", 
                                Message = v201.CurrencyFullNotification, 
                                Preset = "Red"
                            });
                        end;
                    end;
                    v202:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 824 ]]
                        -- upvalues: v205 (copy)
                        v205();
                    end);
                    v205();
                    l_Sonar_0("ToolTipClient").AddToolTip(v12.new(v188), {
                        Type = "String", 
                        Get = function() --[[ Line: 831 ]] --[[ Name: Get ]]
                            -- upvalues: v201 (copy)
                            return v201.Tooltip;
                        end
                    });
                    v188.KeyLabel.Image = v201.Image;
                    v191 = true;
                end;
            end;
            v188.KeyLabel.Visible = v191;
            v188.ProgressBar.CircleBacking.Visible = v191;
        end;
    end;
end;
local v206 = {};
local function v218() --[[ Line: 904 ]] --[[ Name: startMenuNotificationLabels ]]
    -- upvalues: v206 (copy), l_CenterFrame_0 (copy)
    local v207 = {};
    local function v214() --[[ Line: 906 ]] --[[ Name: update ]]
        -- upvalues: v207 (copy), v206 (ref)
        local v208 = 0;
        for _, v210 in v207 do
            if v210.Visible then
                local l_AmountLabel_1 = v210:FindFirstChild("AmountLabel");
                if l_AmountLabel_1 then
                    v208 = v208 + (tonumber(l_AmountLabel_1.Text) or 1);
                else
                    v208 = v208 + 1;
                end;
            end;
        end;
        for _, v213 in v206 do
            v213.Visible = v208 > 0;
            v213.AmountLabel.Text = v208;
        end;
    end;
    for _, v216 in l_CenterFrame_0:GetDescendants() do
        if v216.Name == "NotificationLabel" then
            table.insert(v207, v216);
            local l_AmountLabel_2 = v216:FindFirstChild("AmountLabel");
            if l_AmountLabel_2 then
                l_AmountLabel_2:GetPropertyChangedSignal("Text"):Connect(v214);
            end;
            v216:GetPropertyChangedSignal("Visible"):Connect(v214);
        end;
    end;
    v214();
end;
local function _(v219) --[[ Line: 946 ]] --[[ Name: connectMenuNotificationLabel ]]
    -- upvalues: v206 (copy)
    if not v219 then
        return;
    else
        table.insert(v206, v219);
        return;
    end;
end;
for v221, v222 in pairs({
    [l_CenterFrame_0] = l_SideFrame_0.MainFrame.MenuButton, 
    [l_CenterFrame_1] = l_SideFrame_1.MainFrame.MenuButton
}) do
    v12.new(v222);
    v12:RegisterClick(v222, function() --[[ Line: 960 ]]
        -- upvalues: v18 (copy), v221 (copy), l_TopFrame_0 (copy), l_CurrencyFrame_0 (copy)
        if not v18.IsFrameOpen(v221) then
            v18.OpenMainFrame(v221, {
                Exclusion = {
                    l_TopFrame_0, 
                    l_CurrencyFrame_0
                }
            });
            return;
        else
            v18.OpenHUD();
            return;
        end;
    end);
    v18.AddStateCallback(v221, "OnOpen", v68);
    v18.AddStateCallback(v221, "OnClose", v68);
    local l_NotificationLabel_0 = v222:FindFirstChild("NotificationLabel");
    if l_NotificationLabel_0 then
        table.insert(v206, l_NotificationLabel_0);
    end;
end;
v218();
v18.AddStateCallback(l_CenterFrame_1, "OnOpen", function() --[[ Line: 980 ]]
    -- upvalues: l_SideFrame_1 (copy)
    l_SideFrame_1.EventFrame.Visible = false;
end);
v18.AddStateCallback(l_CenterFrame_1, "OnClose", function() --[[ Line: 984 ]]
    -- upvalues: l_SideFrame_1 (copy)
    l_SideFrame_1.EventFrame.Visible = true;
end);
v19.CreateDropShadowLabel(l_TestButton_0.Banner.Text);
l_TestButton_0.Banner.Text.Text = v39.IsLiveTestGame and "LIVE SERVER" or "TEST SERVER";
l_TestButton_0.HoverUpLabel.Image = v39.IsLiveTestGame and "rbxassetid://7122241352" or "rbxassetid://12008542596";
v12.new(l_TestButton_0);
v12:RegisterClick(l_TestButton_0, function() --[[ Line: 993 ]]
    -- upvalues: v30 (copy), v39 (copy)
    v30.GetRemoteFunction("TestTeleportRemote"):InvokeServer(not v39.IsLiveTestGame);
end);
v19.CreateDropShadowLabel(l_PrivateTestButton_0.Banner.Text);
l_PrivateTestButton_0.Banner.Text.Text = game.PlaceId == v39.TestOdysseyPlaceId and "TEST SERVER" or "ODYSSEY";
l_PrivateTestButton_0.HoverUpLabel.Image = "rbxassetid://12008542596";
v12.new(l_PrivateTestButton_0);
v12:RegisterClick(l_PrivateTestButton_0, function() --[[ Line: 1002 ]]
    -- upvalues: v30 (copy), v39 (copy)
    v30.GetRemoteFunction("OdysseyTeleportRemote"):InvokeServer(game.PlaceId == v39.TestOdysseyPlaceId);
end);
v12.new(l_CenterFrame_0.BackgroundButton);
v12:RegisterClick(l_CenterFrame_0.BackgroundButton, function() --[[ Line: 1007 ]]
    -- upvalues: v18 (copy)
    v18.OpenHUD();
end);
v13.new(l_CenterFrame_0.CloseButton);
v13:RegisterClick(l_CenterFrame_0.CloseButton, function() --[[ Line: 1012 ]]
    -- upvalues: v18 (copy)
    v18.OpenHUD();
end);
v12.new(l_CenterFrame_1.BackgroundButton);
v12:RegisterClick(l_CenterFrame_1.BackgroundButton, function() --[[ Line: 1017 ]]
    -- upvalues: v18 (copy)
    v18.OpenHUD();
end);
v13.new(l_CenterFrame_1.CloseButton);
v13:RegisterClick(l_CenterFrame_1.CloseButton, function() --[[ Line: 1022 ]]
    -- upvalues: v18 (copy)
    v18.OpenHUD();
end);
v22.InputTypeChanged:Connect(v67);
v67();
for v224, v225 in {
    [l_TopRightFrame_0.MapContainer.Map] = {
        Device = "Other", 
        ViewButton = l_TopRightFrame_0.MapContainer.Map.ViewButton, 
        BGButton = l_TopRightFrame_0.MapContainer.Map.MapBG, 
        ButtonHandler = v13
    }, 
    [l_TopRightFrame_1.MapContainer.Map] = {
        Device = "Mobile", 
        ViewButton = l_TopRightFrame_1.MapContainer.Map.Map.ViewButton, 
        BGButton = l_TopRightFrame_1.MapContainer.Map.MapBG, 
        ButtonHandler = v12
    }
} do
    v25.new(v224, {
        Enabled = true, 
        Device = v225.Device, 
        ViewButton = v225.ViewButton
    });
    v225.ButtonHandler.new(v225.ViewButton);
    v225.ButtonHandler:RegisterClick(v225.ViewButton, function() --[[ Line: 1053 ]]
        -- upvalues: v18 (copy), l_MacromapFrame_0 (copy)
        v18.OpenMainFrame(l_MacromapFrame_0);
    end);
    v12.new(v225.BGButton, {
        NoHoverColor = true
    });
    v12:RegisterClick(v225.BGButton, function() --[[ Line: 1060 ]]
        -- upvalues: v18 (copy), l_MacromapFrame_0 (copy)
        v18.OpenMainFrame(l_MacromapFrame_0);
    end);
end;
local v226 = v25.new(l_MacromapFrame_0.MapCover, {
    CameraHeight = 70, 
    CenterCamera = true, 
    MakeLocalCharacterBlip = true, 
    Enabled = true
});
v18.AddFrame(l_MacromapFrame_0, {
    OpenPosition = l_MacromapFrame_0.Position, 
    ClosePosition = UDim2.new(0.5, 0, -1.5, 0)
});
v18.AddStateCallback(l_MacromapFrame_0, "OnOpen", function() --[[ Line: 1079 ]]
    -- upvalues: v226 (copy)
    v226:Start();
end);
v18.AddStateCallback(l_MacromapFrame_0, "OnClose", function() --[[ Line: 1082 ]]
    -- upvalues: v226 (copy)
    v226:Stop();
end);
v13.new(l_MacromapFrame_0.CloseButton);
v13:RegisterClick(l_MacromapFrame_0.CloseButton, function() --[[ Line: 1087 ]]
    -- upvalues: v18 (copy), l_MacromapFrame_0 (copy)
    v18.CloseMainFrame(l_MacromapFrame_0);
end);
for _, v228 in {
    l_CenterFrame_0, 
    l_CenterFrame_1, 
    l_TopFrame_0
} do
    v12.new(v228:FindFirstChild("LogButton", true));
    v12:RegisterClick(v228:FindFirstChild("LogButton", true), function() --[[ Line: 1094 ]]
        -- upvalues: v18 (copy), v46 (copy)
        if v18.IsFrameOpen(v46.UpdateLogGui.ContainerFrame) then
            return;
        else
            v18.OpenMainFrame(v46.UpdateLogGui.ContainerFrame, {
                CallbackArgs = {}
            });
            return;
        end;
    end);
end;
for _, v230 in {
    l_CenterFrame_0, 
    l_CenterFrame_1
} do
    v34.setActivitiesFrame(v44, v230.WorldStatsFrame, v37.GetWorldFromName(v37.GetWorldName()), v24.new());
end;
l_UserInputService_0.InputBegan:Connect(function(v231, v232) --[[ Line: 1116 ]]
    -- upvalues: v39 (copy), v19 (copy), v35 (copy), v107 (copy), v36 (copy), v44 (copy)
    if v232 then
        return;
    elseif not v39.HadIntro then
        return;
    elseif not v19.CanShowHUDElement() then
        return;
    elseif v39.InCutscene or v39.Trading or v39.EggHatchedEventActive or v39.PreventHUDKeybinds then
        return;
    elseif v35.Transitioning then
        return;
    elseif v231.UserInputType ~= Enum.UserInputType.Keyboard then
        return;
    else
        for v233, v234 in v107 do
            if v233 == v231.KeyCode and (v36.HasCompletedPrimaryTutorial(v44) or v36.CanDoActionInTutorial("SideFrame")) then
                v234();
            end;
        end;
        return;
    end;
end);
v22.InputTypeChanged:Connect(v63);
local l_MapContainer_0 = l_TopRightFrame_0.MapContainer;
local l_Map_0 = l_MapContainer_0.Map;
local l_ExpandButton_0 = l_MapContainer_0.ExpandButton;
local l_CloseButton_0 = l_MapContainer_0.CloseButton;
local l_MapContainer_1 = l_TopRightFrame_1.MapContainer;
local l_Map_1 = l_MapContainer_1.Map;
local l_ExpandButton_1 = l_MapContainer_1.ExpandButton;
local l_CloseButton_1 = l_MapContainer_1.CloseButton;
local function v245(v243, v244) --[[ Line: 1170 ]] --[[ Name: createFrame ]]
    -- upvalues: v18 (copy)
    v18.AddFrame(v243, {
        InputType = v244, 
        HUD = true, 
        TweenAnimation = true, 
        OpenPosition = v243.Position, 
        ClosePosition = v243.Position + UDim2.fromScale(0.5, 0)
    });
end;
for _, v247 in {
    l_Map_0, 
    l_ExpandButton_0, 
    l_CloseButton_0
} do
    v245(v247, "Other");
end;
for _, v249 in {
    l_Map_1, 
    l_ExpandButton_1, 
    l_CloseButton_1
} do
    v245(v249, "Mobile");
end;
for _, v251 in {
    l_SideFrame_1.MainFrame, 
    l_SideFrame_1.EventFrame
} do
    v245(v251, "Mobile");
end;
local v252 = {
    [l_TopRightFrame_0] = {
        [l_CurrencyFrame_0] = l_CurrencyFrame_0.Position, 
        [l_Map_0] = l_Map_0.Position, 
        [l_ExpandButton_0] = l_ExpandButton_0.Position, 
        [l_CloseButton_0] = l_CloseButton_0.Position
    }, 
    [l_TopRightFrame_1] = {
        [l_CurrencyFrame_1] = l_CurrencyFrame_1.Position, 
        [l_Map_1] = l_Map_1.Position, 
        [l_ExpandButton_1] = l_ExpandButton_1.Position, 
        [l_CloseButton_1] = l_CloseButton_1.Position, 
        [l_SideFrame_1.MainFrame] = l_SideFrame_1.MainFrame.Position, 
        [l_SideFrame_1.EventFrame] = l_SideFrame_1.EventFrame.Position
    }
};
v0.ShowMiniMap = function(v253) --[[ Line: 1210 ]] --[[ Name: ShowMiniMap ]]
    -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v18 (copy), l_TopRightFrame_0 (copy), l_TopRightFrame_1 (copy), v252 (copy), l_SideFrame_1 (copy), v15 (copy), l_CurrencyFrame_1 (copy), l_PromoButton_0 (copy)
    if not v31.GetSetting(l_LocalPlayer_0, "ShowMiniMap") and v253 == true then
        return;
    else
        local function _(v254, v255, v256) --[[ Line: 1216 ]] --[[ Name: openFrame ]]
            -- upvalues: v18 (ref)
            local v257 = v18.getFrameFromInstance(v254);
            if not v257 then
                warn("FrameData not found for", v254:GetFullName());
                return;
            else
                v257.OpenPosition = v255;
                if v256 then
                    v257.ClosePosition = v255;
                end;
                if v257.IsOpen then
                    v18.OpenFrame(v254);
                end;
                return;
            end;
        end;
        for _, v260 in {
            l_TopRightFrame_0, 
            l_TopRightFrame_1
        } do
            for _, v262 in {
                v260.CurrencyFrame, 
                v260.MapContainer.Map, 
                v260.MapContainer.ExpandButton
            } do
                local v263 = v252[v260][v262];
                local v264 = if v253 then v263 else v263 + UDim2.new(1, 0, 0, 0);
                local v265 = v18.getFrameFromInstance(v262);
                if not v265 then
                    warn("FrameData not found for", v262:GetFullName());
                else
                    v265.OpenPosition = v264;
                    if v265.IsOpen then
                        v18.OpenFrame(v262);
                    end;
                end;
            end;
        end;
        for _, v267 in {
            l_TopRightFrame_0, 
            l_TopRightFrame_1
        } do
            local l_CloseButton_2 = v267.MapContainer.CloseButton;
            local v269 = v252[v267][l_CloseButton_2];
            local v270 = if v253 then v269 else v269 - UDim2.new(1, 0, 0, 0);
            local v271 = v18.getFrameFromInstance(l_CloseButton_2);
            if not v271 then
                warn("FrameData not found for", l_CloseButton_2:GetFullName());
            else
                v271.OpenPosition = v270;
                if v271.IsOpen then
                    v18.OpenFrame(l_CloseButton_2);
                end;
            end;
        end;
        for _, v273 in l_SideFrame_1:GetChildren() do
            local v274 = v252[l_TopRightFrame_1][v273];
            if v274 then
                local v275 = 0.65;
                if v15.EventEnabled() and l_CurrencyFrame_1.EventCurrencyLabel.Visible then
                    v275 = 0.3;
                end;
                local v276 = if v253 then v274 else v274 - UDim2.new(0, 0, v275, 0);
                local v277 = v18.getFrameFromInstance(v273);
                if not v277 then
                    warn("FrameData not found for", v273:GetFullName());
                else
                    v277.OpenPosition = v276;
                    if v274 then
                        v277.ClosePosition = v276;
                    end;
                    if v277.IsOpen then
                        v18.OpenFrame(v273);
                    end;
                end;
            end;
        end;
        l_PromoButton_0.Parent = if v253 then l_TopRightFrame_1.CurrencyFrame else l_SideFrame_1.MainFrame;
        return;
    end;
end;
local function _(v278) --[[ Line: 1269 ]] --[[ Name: MapShowButtonPressed ]]
    -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v0 (copy), v45 (copy)
    v31.SetSettingValue(l_LocalPlayer_0, "ShowMiniMap", v278);
    v0.ShowMiniMap(v278);
    v45:FireServer("ShowMiniMap", v278);
end;
for _, v281 in {
    l_ExpandButton_0, 
    l_ExpandButton_1
} do
    v12.new(v281);
    v12:RegisterClick(v281, function() --[[ Line: 1278 ]]
        -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v0 (copy), v45 (copy)
        v31.SetSettingValue(l_LocalPlayer_0, "ShowMiniMap", false);
        v0.ShowMiniMap(false);
        v45:FireServer("ShowMiniMap", false);
    end);
    if v281:FindFirstChild("ToggleButton") then
        v12.new(v281:FindFirstChild("ToggleButton"));
        v12:RegisterClick(v281:FindFirstChild("ToggleButton"), function() --[[ Line: 1284 ]]
            -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v0 (copy), v45 (copy)
            v31.SetSettingValue(l_LocalPlayer_0, "ShowMiniMap", false);
            v0.ShowMiniMap(false);
            v45:FireServer("ShowMiniMap", false);
        end);
    end;
end;
for _, v283 in {
    l_CloseButton_0, 
    l_CloseButton_1
} do
    v12.new(v283);
    v12:RegisterClick(v283, function() --[[ Line: 1292 ]]
        -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v0 (copy), v45 (copy)
        v31.SetSettingValue(l_LocalPlayer_0, "ShowMiniMap", true);
        v0.ShowMiniMap(true);
        v45:FireServer("ShowMiniMap", true);
    end);
    if v283:FindFirstChild("ToggleButton") then
        v12.new(v283:FindFirstChild("ToggleButton"));
        v12:RegisterClick(v283:FindFirstChild("ToggleButton"), function() --[[ Line: 1298 ]]
            -- upvalues: v31 (copy), l_LocalPlayer_0 (copy), v0 (copy), v45 (copy)
            v31.SetSettingValue(l_LocalPlayer_0, "ShowMiniMap", true);
            v0.ShowMiniMap(true);
            v45:FireServer("ShowMiniMap", true);
        end);
    end;
end;
local v284 = v31.GetSetting(l_LocalPlayer_0, "ShowMiniMap");
v0.ShowMiniMap(v284 ~= false);
v0.SonarStart = function() --[[ Line: 1308 ]] --[[ Name: SonarStart ]]
    -- upvalues: v27 (copy), v9 (copy), v10 (copy)
    v27.Init(v9, "SideFrameGui");
    v27.Init(v10, "TopRightFrameGui");
end;
return v0;