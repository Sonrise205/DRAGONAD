local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("BundleService");
local v4 = l_Sonar_0("Button");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("PlayerWrapper");
local v7 = l_Sonar_0("PremiumShopGui");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("TimeUtils");
local v10 = l_Sonar_0("TutorialService");
local v11 = l_Sonar_0("Validate");
local l_PromoFrameView_0 = v7.PromoFrameView;
local v13 = l_Sonar_0("Constants");
local v14 = l_Sonar_0(v8.Get("Bundles"));
local l_BundlePurchaseTime_0 = v6.GetClient().TutorialData.BundlePurchaseTime;
local l_MenuFrame_0 = v5.GetPlayerGui("PremiumShopGui", "HUDGui").HUDGui.MenuFrame;
local l_SideFrame_0 = l_MenuFrame_0.Other.SideFrame;
local l_SideFrame_1 = l_MenuFrame_0.Mobile.SideFrame;
local l_StarterPackButton_0 = l_SideFrame_0.EventFrame.StarterPackButton;
local l_StarterPackButton_1 = l_SideFrame_1.EventFrame.StarterPackButton;
local function v22(v21) --[[ Line: 42 ]] --[[ Name: assertIsTimerButton ]]
    -- upvalues: v11 (copy)
    assert(v11.ValidateTree(v21, {
        ClassName = "GuiButton", 
        TimerLabel = {
            ClassName = "TextLabel"
        }
    }), "Incorrect timer button instance");
    return v21;
end;
local _ = function(v23) --[[ Line: 51 ]] --[[ Name: updateStarterPackButton ]]
    -- upvalues: l_StarterPackButton_0 (copy), l_StarterPackButton_1 (copy)
    for _, v25 in {
        l_StarterPackButton_0, 
        l_StarterPackButton_1
    } do
        v23(v25);
    end;
end;
setTimerLabel = function(v27) --[[ Line: 58 ]] --[[ Name: setTimerLabel ]]
    -- upvalues: l_BundlePurchaseTime_0 (copy), v9 (copy), v10 (copy)
    local v28 = l_BundlePurchaseTime_0.Value - v9.Get();
    local v29 = v10.GetTutorialState("SideFrame");
    if v28 < 0 or not v29 then
        v27.Visible = false;
        return;
    else
        v27.TimerLabel.Visible = true;
        v27.TimerLabel.Text = v9.FormatString(v28);
        v27.Visible = true;
        return;
    end;
end;
local function v32() --[[ Line: 72 ]] --[[ Name: createPromoFrameForStarterPack ]]
    -- upvalues: l_PromoFrameView_0 (copy), l_StarterPackButton_0 (copy), v9 (copy), v22 (copy), v7 (copy), v3 (copy), v14 (copy)
    local v30 = nil;
    l_PromoFrameView_0.CreateCustomButton({
        Image = "rbxassetid://11646507864", 
        Name = "StarterPack", 
        Promote = l_StarterPackButton_0.Visible, 
        PromoteChanged = l_StarterPackButton_0:GetPropertyChangedSignal("Visible"), 
        onOpen = function(v31) --[[ Line: 79 ]] --[[ Name: onOpen ]]
            -- upvalues: l_StarterPackButton_0 (ref), v30 (ref), v9 (ref), v22 (ref)
            v31.Visible = l_StarterPackButton_0.Visible;
            v30 = v9.AttachToTime(function() --[[ Line: 82 ]]
                -- upvalues: v22 (ref), v31 (copy)
                setTimerLabel((v22(v31)));
            end);
        end, 
        ShowPreview = function() --[[ Line: 86 ]] --[[ Name: ShowPreview ]]
            -- upvalues: l_StarterPackButton_0 (ref)
            return l_StarterPackButton_0.Visible;
        end, 
        onClick = function() --[[ Line: 89 ]] --[[ Name: onClick ]]
            -- upvalues: v7 (ref), v3 (ref), v14 (ref), l_PromoFrameView_0 (ref)
            v7.CoinPrompt(nil, "Bundles");
            v3.SelectBundle(v14.BeginnerBundle);
            l_PromoFrameView_0.ClosePromoFrame();
        end, 
        onClose = function() --[[ Line: 94 ]] --[[ Name: onClose ]]
            -- upvalues: v30 (ref)
            if v30 ~= nil then
                v30:Disconnect();
                v30 = nil;
            end;
        end
    });
end;
local _ = function() --[[ Line: 103 ]] --[[ Name: setupStarterPackButton ]]
    -- upvalues: v4 (copy), v7 (copy), v3 (copy), v14 (copy), v5 (copy), v13 (copy), v9 (copy), l_BundlePurchaseTime_0 (copy), l_StarterPackButton_0 (copy), l_StarterPackButton_1 (copy)
    local function v34(v33) --[[ Line: 104 ]]
        -- upvalues: v4 (ref), v7 (ref), v3 (ref), v14 (ref), v5 (ref), v13 (ref), v9 (ref), l_BundlePurchaseTime_0 (ref)
        v4.new(v33);
        v4:RegisterClick(v33, function() --[[ Line: 106 ]]
            -- upvalues: v7 (ref), v3 (ref), v14 (ref)
            v7.CoinPrompt(nil, "Bundles");
            v3.SelectBundle(v14.BeginnerBundle);
        end);
        v5.CreateDropShadowLabel(v33.TimerLabel);
        v13.GuiStateChangedSignal:Connect(function() --[[ Line: 113 ]]
            -- upvalues: v33 (copy)
            setTimerLabel(v33);
        end);
        v9.AttachToTime(function() --[[ Line: 117 ]]
            -- upvalues: v33 (copy)
            setTimerLabel(v33);
        end);
        l_BundlePurchaseTime_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 121 ]]
            -- upvalues: v33 (copy)
            setTimerLabel(v33);
        end);
        setTimerLabel(v33);
    end;
    for _, v36 in {
        l_StarterPackButton_0, 
        l_StarterPackButton_1
    } do
        v34(v36);
    end;
end;
local function v48() --[[ Line: 129 ]] --[[ Name: setupStarterPack ]]
    -- upvalues: l_BundlePurchaseTime_0 (copy), v9 (copy), v10 (copy), l_StarterPackButton_0 (copy), l_StarterPackButton_1 (copy), v4 (copy), v7 (copy), v3 (copy), v14 (copy), v5 (copy), v13 (copy), v32 (copy)
    local v38 = l_BundlePurchaseTime_0.Value - v9.Get();
    local v39 = v10.GetTutorialState("SideFrame");
    if v38 < 0 or not v39 then
        local function v41(v40) --[[ Line: 133 ]]
            v40.Visible = false;
        end;
        for _, v43 in {
            l_StarterPackButton_0, 
            l_StarterPackButton_1
        } do
            v41(v43);
        end;
        return;
    else
        local function v45(v44) --[[ Line: 104 ]]
            -- upvalues: v4 (ref), v7 (ref), v3 (ref), v14 (ref), v5 (ref), v13 (ref), v9 (ref), l_BundlePurchaseTime_0 (ref)
            v4.new(v44);
            v4:RegisterClick(v44, function() --[[ Line: 106 ]]
                -- upvalues: v7 (ref), v3 (ref), v14 (ref)
                v7.CoinPrompt(nil, "Bundles");
                v3.SelectBundle(v14.BeginnerBundle);
            end);
            v5.CreateDropShadowLabel(v44.TimerLabel);
            v13.GuiStateChangedSignal:Connect(function() --[[ Line: 113 ]]
                -- upvalues: v44 (copy)
                setTimerLabel(v44);
            end);
            v9.AttachToTime(function() --[[ Line: 117 ]]
                -- upvalues: v44 (copy)
                setTimerLabel(v44);
            end);
            l_BundlePurchaseTime_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 121 ]]
                -- upvalues: v44 (copy)
                setTimerLabel(v44);
            end);
            setTimerLabel(v44);
        end;
        for _, v47 in {
            l_StarterPackButton_0, 
            l_StarterPackButton_1
        } do
            v45(v47);
        end;
        v32();
        return;
    end;
end;
v0.Init = function() --[[ Line: 143 ]] --[[ Name: Init ]]
    -- upvalues: v48 (copy)
    v48();
end;
return v0;