local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Dictionary");
local v4 = l_Sonar_0("GuiManager");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("ViewportUtils");
local v9 = l_Sonar_0("Constants");
local v10 = l_Sonar_0(l_Sonar_0("StorageUtils").Get("Coins"));
local l_ContainerFrame_0 = v5.GetPlayerGui("PremiumShopGui").PremiumShopGui.ContainerFrame;
local l_CharacterModels_0 = l_ReplicatedStorage_0.CharacterModels;
v0.GetCoinAmountFromProduct = function(v13, v14) --[[ Line: 95 ]] --[[ Name: GetCoinAmountFromProduct ]]
    -- upvalues: v10 (copy)
    v14 = v14 or v10;
    assert(v14, "Luau");
    for _, v16 in v14 do
        if v16.ProductId == v13 then
            return v16.Amount;
        end;
    end;
    return nil;
end;
v0.CurrencyPurchased = function(v17) --[[ Line: 111 ]] --[[ Name: CurrencyPurchased ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    if not v17.CurrencyName then
        return;
    else
        local l_PremiumCoins_0 = l_ReplicatedStorage_0.Assets.Audio.Currency.PremiumCoins;
        if not l_PremiumCoins_0 then
            return;
        else
            l_PremiumCoins_0:Play();
            return;
        end;
    end;
end;
v0.SetPurchaseButton = function(v19, v20) --[[ Line: 125 ]] --[[ Name: SetPurchaseButton ]]
    -- upvalues: v9 (copy)
    if v20 then
        v19.Image = "rbxassetid://15169825226";
        v19.ImageColor3 = Color3.fromRGB(0, 93, 34);
        v19.Interactable = true;
        v19.UpperLabel.Image = "rbxassetid://15169825226";
        v19.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        v19.UpperLabel.PriceLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        v19.UpperLabel.PriceLabel.RobuxIcon.ImageColor3 = Color3.fromRGB(4, 96, 70);
        v19:SetAttribute(v9.SelectedAttribute, false);
        return;
    else
        v19.Image = v9.GreyButtonImage;
        v19.ImageColor3 = v9.GreyButtonColor;
        v19.Interactable = false;
        v19.UpperLabel.Image = v9.GreyButtonUpperImage;
        v19.UpperLabel.ImageColor3 = v9.GreyButtonUpperColor;
        v19.UpperLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        v19.UpperLabel.PriceLabel.RobuxIcon.ImageColor3 = v9.GreyButtonColor;
        v19.UpperLabel.PriceLabel.TextColor3 = v9.GreyButtonColor;
        v19:SetAttribute(v9.SelectedAttribute, true);
        return;
    end;
end;
v0.HasBundleGotMainReward = function(v21) --[[ Line: 149 ]] --[[ Name: HasBundleGotMainReward ]]
    -- upvalues: v3 (copy)
    local l_Dragons_0 = v21.Contents.Dragons;
    if not l_Dragons_0 or v3.IsEmpty(l_Dragons_0) then
        return;
    else
        local v27 = v3.SelectWithFallback(l_Dragons_0, 2, function(v23) --[[ Line: 155 ]]
            local v24 = true;
            if v23.DisplayInMiddle ~= true then
                v24 = v23.CosmeticTrait ~= nil;
            end;
            return v24;
        end, function(v25) --[[ Line: 157 ]]
            local v26 = false;
            if v25.DisplayInMiddle == nil then
                v26 = v25.CosmeticTrait == nil;
            end;
            return v26;
        end);
        local v28 = v3.Values(v27);
        return v28[1], v28[2];
    end;
end;
v0.CreateViewportForItem = function(v29, v30) --[[ Line: 167 ]] --[[ Name: CreateViewportForItem ]]
    -- upvalues: v8 (copy)
    local v31 = nil;
    if v30.ItemType == "Dragons" then
        v31 = v8.CreateDragonViewport(v29, {
            Species = v30.Name, 
            Age = "Elder"
        });
        v31.AdornFrame.Size = UDim2.new(0.8, 0, 0.8, 0);
        return v31;
    else
        return (v8.CreateItemImage(v29, v30.Name, true));
    end;
end;
v0.SetDeveloperInfoToFrame = function(v32, v33, v34) --[[ Line: 183 ]] --[[ Name: SetDeveloperInfoToFrame ]]
    -- upvalues: v6 (copy), v4 (copy), l_ContainerFrame_0 (copy), l_CharacterModels_0 (copy)
    local v35 = v6.new();
    local l_UsernameLabel_0 = v32.UsernameLabel;
    local l_UpperLabel_0 = l_UsernameLabel_0.UpperLabel;
    local l_BioLabel_0 = v32:FindFirstChild("BioLabel");
    local l_DeveloperTitleLabel_0 = v32.DeveloperTitleLabel;
    local l_UpperLabel_1 = l_DeveloperTitleLabel_0.UpperLabel;
    l_UsernameLabel_0.Text = v33.Developer.Name or "";
    l_UpperLabel_0.Text = l_UsernameLabel_0.Text;
    if l_BioLabel_0 then
        l_BioLabel_0.Text = v33.Developer.Bio or "";
    end;
    l_UsernameLabel_0.TextColor3 = v33.Header.NameLabel.Lower.TextColor3;
    l_UsernameLabel_0.TextStrokeColor3 = v33.Header.NameLabel.Lower.TextStrokeColor3;
    l_UpperLabel_0.TextColor3 = v33.Header.NameLabel.Upper.TextColor3;
    l_UpperLabel_0.TextStrokeColor3 = v33.Header.NameLabel.Upper.TextStrokeColor3;
    local l_DeveloperNameLabel_0 = l_UpperLabel_0:FindFirstChild("DeveloperNameLabel");
    if l_DeveloperNameLabel_0 then
        l_DeveloperNameLabel_0:Destroy();
        l_DeveloperNameLabel_0 = nil;
    end;
    local l_DeveloperNameLabel_1 = l_UpperLabel_1:FindFirstChild("DeveloperNameLabel");
    if l_DeveloperNameLabel_1 then
        l_DeveloperNameLabel_1:Destroy();
        l_DeveloperNameLabel_1 = nil;
    end;
    if v33.DeveloperNameLabelGradient then
        local v43 = v33.DeveloperNameLabelGradient:Clone();
        if v43 then
            v43.Parent = l_UpperLabel_0;
        end;
        local v44 = v33.DeveloperNameLabelGradient:Clone();
        if v44 then
            v44.Parent = l_UpperLabel_1;
        end;
    end;
    l_DeveloperTitleLabel_0.TextColor3 = v33.Header.NameLabel.Lower.TextColor3;
    l_DeveloperTitleLabel_0.TextStrokeColor3 = v33.Header.NameLabel.Lower.TextStrokeColor3;
    l_UpperLabel_1.TextStrokeColor3 = v33.Header.NameLabel.Upper.TextStrokeColor3;
    local v45 = v6.new();
    v35:GiveTask(v45);
    local function v52() --[[ Line: 239 ]] --[[ Name: createModelAsync ]]
        -- upvalues: v45 (copy), v4 (ref), l_ContainerFrame_0 (ref), l_CharacterModels_0 (ref), v33 (copy), v32 (copy), v34 (copy)
        v45:DoCleaning();
        if not v4.IsFrameOpen(l_ContainerFrame_0) then
            return;
        else
            local l_l_CharacterModels_0_FirstChild_0 = l_CharacterModels_0:FindFirstChild((tostring(v33.Developer.UserId)));
            if not l_l_CharacterModels_0_FirstChild_0 then
                warn("[PremiumShopGui] Character model not found for developer:", v33.Developer.Name);
                return;
            else
                l_l_CharacterModels_0_FirstChild_0 = l_l_CharacterModels_0_FirstChild_0:Clone();
                local l_WorldModel_0 = Instance.new("WorldModel");
                local l_ViewportFrame_0 = v32.ViewportFrame;
                l_WorldModel_0.Parent = l_ViewportFrame_0;
                local l_Camera_0 = Instance.new("Camera");
                l_Camera_0.CameraType = Enum.CameraType.Scriptable;
                l_Camera_0.CFrame = CFrame.new(0, 0, -20) * CFrame.fromOrientation(0, 3.141592653589793, 0);
                l_Camera_0.FieldOfView = 32.5;
                l_Camera_0.Parent = l_WorldModel_0;
                l_ViewportFrame_0.CurrentCamera = l_Camera_0;
                v45:GiveTask(l_Camera_0);
                l_l_CharacterModels_0_FirstChild_0.Parent = l_WorldModel_0;
                l_l_CharacterModels_0_FirstChild_0.PrimaryPart = l_l_CharacterModels_0_FirstChild_0:WaitForChild("HumanoidRootPart");
                l_l_CharacterModels_0_FirstChild_0:SetPrimaryPartCFrame(CFrame.fromOrientation(0, math.rad(v34), 0));
                local l_Animation_0 = Instance.new("Animation");
                l_Animation_0.AnimationId = "http://www.roblox.com/asset/?id=507770239";
                local v51 = l_l_CharacterModels_0_FirstChild_0.Humanoid:LoadAnimation(l_Animation_0);
                l_l_CharacterModels_0_FirstChild_0.Humanoid:LoadAnimation(l_l_CharacterModels_0_FirstChild_0.Idle):Play();
                v51.Looped = false;
                task.defer(function() --[[ Line: 278 ]]
                    -- upvalues: l_WorldModel_0 (copy), v51 (copy)
                    while l_WorldModel_0.Parent ~= nil do
                        task.wait(math.random(7, 12));
                        v51:Play();
                    end;
                end);
                v45:GiveTask(l_l_CharacterModels_0_FirstChild_0);
                v45:GiveTask(l_WorldModel_0);
                return;
            end;
        end;
    end;
    task.spawn(v52);
    return v35, v52;
end;
v0.AddGradient = function(v53, v54) --[[ Line: 295 ]] --[[ Name: AddGradient ]]
    if not v53 then
        return;
    else
        v53:Clone().Parent = v54;
        return;
    end;
end;
v0.UpdateBundleFrameLayoutOrder = function(v55, v56) --[[ Line: 305 ]] --[[ Name: UpdateBundleFrameLayoutOrder ]]
    -- upvalues: v7 (copy)
    if v56.GetLayoutOrder then
        v55.LayoutOrder = v56.GetLayoutOrder(v7.GetClient());
        return;
    else
        if v56.LayoutOrder then
            v55.LayoutOrder = v56.LayoutOrder;
        end;
        return;
    end;
end;
return v0;