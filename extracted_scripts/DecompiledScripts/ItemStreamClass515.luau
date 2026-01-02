local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("CurrencyNodeClass");
local v6 = l_Sonar_0("DisplayUtils");
local v7 = l_Sonar_0("EventUtils");
local v8 = l_Sonar_0("FormatNumber");
local v9 = l_Sonar_0("Maid");
local v10 = l_Sonar_0("StorageUtils");
local v11 = l_Sonar_0("ViewportUtils");
local v12 = l_Sonar_0("TitlesService");
local v13 = l_Sonar_0(v10.Get("Genetics"));
local v14 = {
    Max = 0.5, 
    Massive = 0.15
};
local v15 = {
    Buildings = "Building", 
    Dragons = "Dragon", 
    Accessories = "Accessory", 
    Cosmetics = "Cosmetic", 
    PlotThemes = "Plot Theme", 
    Flairs = "Flair", 
    BuildingRecipes = "Crafting Recipe", 
    Title = "Title"
};
local v16 = {
    In = {
        TextLabel = {
            TextTransparency = 0, 
            TextStrokeTransparency = 0
        }, 
        AmountLabel = {
            TextTransparency = 0.5, 
            TextStrokeTransparency = 1
        }, 
        ViewportFrame = {
            ImageTransparency = 0
        }, 
        ImageLabel = {
            ImageTransparency = 0
        }
    }, 
    Out = {
        TextLabel = {
            TextTransparency = 1, 
            TextStrokeTransparency = 1
        }, 
        ViewportFrame = {
            ImageTransparency = 1
        }, 
        ImageLabel = {
            ImageTransparency = 1
        }
    }
};
local v17 = TweenInfo.new(0.6);
local v18 = TweenInfo.new(0.4);
local v19 = TweenInfo.new(0.5);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_ItemStreamFrame_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("HUDGui"):WaitForChild("ItemStreamFrame");
local l_ItemStream_0 = l_ReplicatedStorage_0.Assets.Audio:WaitForChild("ItemStream");
local function v26(v23) --[[ Line: 92 ]] --[[ Name: getSounds ]]
    -- upvalues: l_ItemStream_0 (copy)
    local l_l_ItemStream_0_FirstChild_0 = l_ItemStream_0:FindFirstChild(v23.UseSound or v23.Name);
    if l_l_ItemStream_0_FirstChild_0 then
        return {
            l_l_ItemStream_0_FirstChild_0
        };
    else
        l_l_ItemStream_0_FirstChild_0 = l_ItemStream_0:FindFirstChild(v23.ItemType);
        if l_l_ItemStream_0_FirstChild_0 then
            return {
                l_l_ItemStream_0_FirstChild_0
            };
        else
            local v25 = {};
            if v23.Roar then
                l_l_ItemStream_0_FirstChild_0 = l_ItemStream_0.Dragon;
                l_l_ItemStream_0_FirstChild_0.SoundId = v23.Roar.SoundId;
                v25[#v25 + 1] = l_l_ItemStream_0_FirstChild_0;
            end;
            if type(v23.Rarity) == "table" then
                l_l_ItemStream_0_FirstChild_0 = v23.Rarity and l_ItemStream_0:FindFirstChild(v23.Rarity.Name);
                if l_l_ItemStream_0_FirstChild_0 then
                    v25[#v25 + 1] = l_l_ItemStream_0_FirstChild_0;
                end;
            end;
            return v25;
        end;
    end;
end;
v0.getSounds = v26;
v0.SoundsFolder = l_ItemStream_0;
v0.new = function(v27, v28, v29, v30, v31) --[[ Line: 123 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v9 (copy), v13 (copy), l_ItemStreamFrame_0 (copy), v11 (copy), v12 (copy), v7 (copy), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), v16 (copy), l_ItemStream_0 (copy), v6 (copy), v15 (copy), v8 (copy)
    local v32 = setmetatable({}, v0);
    v32.Maid = v9.new();
    v32.TweenOutCallback = v31;
    local v33 = nil;
    if v29 == "Dragons" then
        local v34 = v30 and v30:WaitForChild("Genetics");
        local v35 = false;
        if v29 == "Dragons" then
            v35 = v13.CosmeticTraits[v34.Cosmetic.Value];
        end;
        v33 = v35;
    end;
    v32.Frame = v33 and l_ItemStreamFrame_0.DefaultDragon:Clone() or l_ItemStreamFrame_0.Default:Clone();
    l_ItemStreamFrame_0.Default.Visible = false;
    v32.ContainerFrame = v32.Frame.ContainerFrame;
    v32.ItemData = v27;
    if v27 then
        if v29 == "BuildingRecipes" then
            v32.Maid:GiveTask(v11.CreateItemImage(v32.ContainerFrame, "BuildingRecipes", true));
        elseif v29 == "Title" then
            v32.Maid:GiveTask(v11.CreateImage(v32.ContainerFrame, "rbxassetid://7122294020", true));
            v12.AddTitleDataToLabel(v32.ContainerFrame.NameLabel, v27);
        elseif v29 == "Dragons" then
            v32.ContainerFrame.NameLabel.AutoLocalize = false;
            v7.waitForFirstChild(v30);
            local v36 = v11.CreateDragonViewport(v32.ContainerFrame, {
                DragonValue = v30, 
                DragonOwner = l_LocalPlayer_0, 
                Cosmetics = true
            });
            v32.Maid:GiveTask(v36);
            if v33 then
                v32.ContainerFrame.CosmeticContainer.CosmeticLabel.DragonCosmeticLabel.Image = v33.Image;
                v32.ContainerFrame.CosmeticContainer.CosmeticLabel.Text = v33.Name;
                task.delay(0.15, function() --[[ Line: 164 ]]
                    -- upvalues: l_TweenService_0 (ref), v32 (copy), v16 (ref), l_ItemStream_0 (ref)
                    l_TweenService_0:Create(v32.ContainerFrame.CosmeticContainer, TweenInfo.new(0.35), {
                        BackgroundTransparency = 0.55
                    }):Play();
                    for _, v38 in pairs(v32.ContainerFrame.CosmeticContainer:GetDescendants()) do
                        if v16.In[v38.ClassName] then
                            l_TweenService_0:Create(v38, TweenInfo.new(0.35), v16.In[v38.ClassName]):Play();
                        end;
                    end;
                    task.delay(0.35, function() --[[ Line: 177 ]]
                        -- upvalues: l_ItemStream_0 (ref)
                        l_ItemStream_0.Rare:Play();
                    end);
                end);
            end;
        elseif v29 == "CustomImage" then
            v32.Maid:GiveTask(v11.CreateImage(v32.ContainerFrame, v30, true));
        else
            v32.Maid:GiveTask(v11.CreateItemImage(v32.ContainerFrame, v27.Name, true));
        end;
        v32.ContainerFrame.NameLabel.Text = v6.GetDisplayName(v27.Name, v27, v27.Category == "Accessories");
        if v15[v29] then
            v32.ContainerFrame.AmountLabel.Text = v15[v29];
        else
            v32.CurrentAmount = v28;
            v32.ContainerFrame.AmountLabel.Text = string.format("%sx%s", v32.CurrentAmount < 0 and "-" or "", v8.splice((math.abs(v32.CurrentAmount))));
            v32.ContainerFrame.GradientLabel.Visible = v32.CurrentAmount >= 0;
            v32.ContainerFrame.GradientLabelNegative.Visible = v32.CurrentAmount < 0;
        end;
    end;
    for _, v40 in pairs(v32.Frame:GetDescendants()) do
        if v16.Out[v40.ClassName] then
            for v41, v42 in pairs(v16.Out[v40.ClassName]) do
                v40[v41] = v42;
            end;
        end;
    end;
    v32.TweenOutValue = Instance.new("BoolValue");
    v32.Maid:GiveTask(v32.TweenOutValue:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 215 ]]
        -- upvalues: v32 (copy)
        v32:_tweenOut();
    end));
    v32.Frame.Visible = false;
    v32.Frame.Parent = l_ItemStreamFrame_0;
    v32.Maid:GiveTask(v32.Frame);
    return v32;
end;
v0.Destroy = function(v43) --[[ Line: 226 ]] --[[ Name: Destroy ]]
    v43.Maid:Destroy();
    setmetatable(v43, nil);
end;
v0._delayTweenOut = function(v44, v45) --[[ Line: 231 ]] --[[ Name: _delayTweenOut ]]
    -- upvalues: v14 (copy)
    task.delay(v45 and v14[v45] or 2, function() --[[ Line: 232 ]]
        -- upvalues: v44 (copy)
        if not v44._tweenOut then
            return;
        else
            if v44.RecentlyAdjusted then
                while v44.RecentlyAdjusted and v44._tweenOut do
                    task.wait(0.05);
                end;
                if not v44._tweenOut then
                    return;
                end;
            end;
            v44:_tweenOut();
            return;
        end;
    end);
end;
v0._waitForTweenOut = function(v46) --[[ Line: 254 ]] --[[ Name: _waitForTweenOut ]]
    -- upvalues: l_RunService_0 (copy)
    v46:_waitForTweenedIn();
    if not v46.TweeningOut then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v46.TweeningOut;
    end;
end;
v0._waitForTweenedIn = function(v47) --[[ Line: 264 ]] --[[ Name: _waitForTweenedIn ]]
    -- upvalues: l_RunService_0 (copy)
    if not v47.TweenedIn then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v47.TweenedIn;
    end;
end;
v0._tweenIn = function(v48, v49, v50) --[[ Line: 272 ]] --[[ Name: _tweenIn ]]
    -- upvalues: l_TweenService_0 (copy), v17 (copy), v26 (copy), v5 (copy), v16 (copy)
    if v48.TweeningIn then
        return;
    else
        v48.TweeningIn = true;
        v48.Frame.Visible = true;
        if v49 then
            v48.Frame.Size = UDim2.new(v48.Frame.Size.X.Scale, 0, 0.37, 0);
            l_TweenService_0:Create(v48.Frame, v17, {
                Size = UDim2.new(v48.Frame.Size.X.Scale, 0, 0.35, 0)
            }):Play();
        else
            v48.Frame.Size = UDim2.new(v48.Frame.Size.X.Scale, 0, 0.35, 0);
        end;
        if v50 then
            local v51 = v26(v48.ItemData);
            if v51 and next(v51) then
                for _, v53 in pairs(v51) do
                    if v53.Name ~= "Coins" or tick() - v5.LastCoinPickUp >= 1 then
                        v53:Play();
                    end;
                end;
            end;
        end;
        local _ = nil;
        for _, v56 in pairs(v48.Frame:GetDescendants()) do
            if (not v48.ContainerFrame:FindFirstChild("CosmeticContainer") or not v56:IsDescendantOf(v48.ContainerFrame.CosmeticContainer)) and (v16.In[v56.ClassName] or v16.In[v56.Name]) then
                l_TweenService_0:Create(v56, v17, v16.In[v56.Name] or v16.In[v56.ClassName]):Play();
            end;
        end;
        task.delay(v17.Time, function() --[[ Line: 320 ]]
            -- upvalues: v48 (copy)
            v48.TweenedIn = true;
        end);
        return;
    end;
end;
v0._adjust = function(v57, v58) --[[ Line: 325 ]] --[[ Name: _adjust ]]
    -- upvalues: v8 (copy)
    if not v57.CurrentAmount then
        return;
    else
        v57.CurrentAmount = v57.CurrentAmount + v58;
        v57.ContainerFrame.AmountLabel.Text = string.format("%sx%s", v57.CurrentAmount < 0 and "-" or "", v8.splice((math.abs(v57.CurrentAmount))));
        v57.ContainerFrame.GradientLabel.Visible = v57.CurrentAmount >= 0;
        v57.ContainerFrame.GradientLabelNegative.Visible = v57.CurrentAmount < 0;
        local v59 = os.clock();
        v57.LastAdjustTime = v59;
        v57.RecentlyAdjusted = true;
        task.delay(2, function() --[[ Line: 337 ]]
            -- upvalues: v57 (copy), v59 (copy)
            if v57.LastAdjustTime ~= v59 then
                return;
            elseif not v57._tweenOut then
                return;
            else
                v57.RecentlyAdjusted = nil;
                return;
            end;
        end);
        return true;
    end;
end;
v0._tweenOut = function(v60) --[[ Line: 349 ]] --[[ Name: _tweenOut ]]
    -- upvalues: l_TweenService_0 (copy), v19 (copy), v16 (copy), v18 (copy)
    if v60.TweeningOut then
        return;
    else
        v60.TweeningOut = true;
        if v60.TweenOutCallback then
            v60.TweenOutCallback();
        end;
        v60.ContainerFrame.UIAspectRatioConstraint:Destroy();
        l_TweenService_0:Create(v60.Frame, v19, {
            Size = UDim2.new(v60.Frame.Size.X.Scale, 0, 0, 0)
        }):Play();
        local _ = nil;
        for _, v63 in pairs(v60.Frame:GetDescendants()) do
            if v16.Out[v63.ClassName] then
                l_TweenService_0:Create(v63, v18, v16.Out[v63.ClassName]):Play();
            end;
        end;
        task.delay(v18.Time, function() --[[ Line: 371 ]]
            -- upvalues: v60 (copy)
            v60:Destroy();
        end);
        return;
    end;
end;
return v0;