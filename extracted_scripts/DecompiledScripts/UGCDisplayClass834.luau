local v0 = {};
v0.__index = v0;
local _ = game:GetService("CollectionService");
local _ = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("TweenService");
local _ = ColorSequence.new;
local _ = NumberSequence.new;
local _ = Enum.Material;
local _ = tostring;
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v11 = l_Sonar_0("Binder");
local v12 = l_Sonar_0("DisplayUtils");
local v13 = l_Sonar_0("Maid");
local _ = l_Sonar_0("RemoteUtils");
local v15 = l_Sonar_0("StorageUtils");
local v16 = l_Sonar_0("WorldService");
local v17 = l_Sonar_0(v15.Get("Dragons"));
local v18 = l_Sonar_0(v15.Get("UGCItems"));
local v19 = l_Sonar_0("Constants");
local v20 = l_RunService_0:IsServer();
local l_ItemRotationSpeed_0 = v19.UGCDisplay.ItemRotationSpeed;
local l_ItemFloatSpeed_0 = v19.UGCDisplay.ItemFloatSpeed;
local l_ItemFloatHeight_0 = v19.UGCDisplay.ItemFloatHeight;
local l_ItemScale_0 = v19.UGCDisplay.ItemScale;
local _ = v16.GetWorldFromName("Undercity");
local v26 = nil;
local v27 = {};
local v28 = false;
local function v37() --[[ Line: 44 ]] --[[ Name: startUpdateLogic ]]
    -- upvalues: v28 (ref), v20 (copy), v27 (copy), v19 (copy), l_RunService_0 (copy), l_ItemRotationSpeed_0 (copy), l_ItemFloatSpeed_0 (copy), l_ItemFloatHeight_0 (copy)
    if v28 then
        return;
    else
        v28 = true;
        if v20 then
            task.spawn(function() --[[ Line: 51 ]]
                -- upvalues: v27 (ref), v19 (ref), v28 (ref)
                while true do
                    local v29 = false;
                    for _, v31 in pairs(v27) do
                        v29 = true;
                        v31:AssignDisplayItem();
                    end;
                    if v29 then
                        task.wait(v19.UGCDisplay.ItemRotationTime);
                    else
                        break;
                    end;
                end;
                v28 = false;
            end);
            return;
        else
            local v32 = nil;
            v32 = l_RunService_0.Heartbeat:Connect(function(v33) --[[ Line: 70 ]]
                -- upvalues: v27 (ref), l_ItemRotationSpeed_0 (ref), l_ItemFloatSpeed_0 (ref), l_ItemFloatHeight_0 (ref), v32 (ref), v28 (ref)
                local v34 = false;
                for _, v36 in pairs(v27) do
                    v34 = true;
                    v36.Rotation = v36.Rotation + v33 * l_ItemRotationSpeed_0;
                    v36.Float = v36.Float + v33 * l_ItemFloatSpeed_0;
                    if v36.Handle then
                        v36.Handle.CFrame = v36.UGCItemPart.CFrame * CFrame.new(0, l_ItemFloatHeight_0 * math.sin(v36.Float / 2), 0) * CFrame.Angles(0, math.rad(v36.Rotation), 0);
                    end;
                end;
                if not v34 then
                    v32:Disconnect();
                    v32 = nil;
                    v28 = false;
                    return;
                else
                    return;
                end;
            end);
            return;
        end;
    end;
end;
v0.new = function(v38) --[[ Line: 95 ]] --[[ Name: new ]]
    -- upvalues: v18 (copy), v0 (copy), v13 (copy), v27 (copy), l_RunService_0 (copy)
    if not v18.Loaded then
        repeat
            task.wait();
        until v18.Loaded;
    end;
    local v39 = setmetatable({}, v0);
    v39.Maid = v13.new();
    v39.Model = v38;
    v27[v38] = v39;
    v39.Maid:GiveTask(function() --[[ Line: 108 ]]
        -- upvalues: v27 (ref), v38 (copy)
        v27[v38] = nil;
    end);
    if l_RunService_0:IsServer() then
        v39:InitServer();
        return v39;
    else
        v39:InitClient();
        return v39;
    end;
end;
v0.Destroy = function(v40) --[[ Line: 121 ]] --[[ Name: Destroy ]]
    v40.Maid:Destroy();
    setmetatable(v40, nil);
end;
v0.UnrenderChosenItem = function(v41) --[[ Line: 127 ]] --[[ Name: UnrenderChosenItem ]]
    if v41.RenderedAccessory then
        v41.RenderedAccessory:Destroy();
        v41.RenderedAccessory = nil;
    end;
    v41.ModifiersMaid:DoCleaning();
end;
v0.RenderChosenItem = function(v42) --[[ Line: 137 ]] --[[ Name: RenderChosenItem ]]
    -- upvalues: v18 (copy), v26 (ref), l_ItemScale_0 (copy), v19 (copy), v17 (copy), v12 (copy)
    v42:UnrenderChosenItem();
    v42.ChosenItem = v42.Model:GetAttribute("ChosenItem");
    if not v42.ChosenItem then
        return;
    else
        local v43 = v18.Items[v26 and v26[v42.ChosenItem] or v42.ChosenItem];
        v42.RenderedAccessory = v43.Accessory:Clone();
        v42.Handle = v42.RenderedAccessory:WaitForChild("Handle");
        v42.Handle.CFrame = v42.UGCItemPart.CFrame;
        v42.Handle.Anchored = true;
        v42.Handle.CanCollide = false;
        v42.Handle.CanTouch = false;
        v42.Handle.CanQuery = false;
        local l_SpecialMesh_0 = v42.Handle:FindFirstChildOfClass("SpecialMesh");
        if l_SpecialMesh_0 then
            l_SpecialMesh_0.Scale = l_SpecialMesh_0.Scale * (v43.DisplayRenderScale or l_ItemScale_0);
        end;
        v42.RenderedAccessory.Parent = v42.Model;
        v42.UGCDisplayGui.ContainerFrame.NameLabel.Text = v43.ItemDetails.Name;
        v42.UGCDisplayGui.ContainerFrame.NameLabel.UpperLabel.Text = v42.UGCDisplayGui.ContainerFrame.NameLabel.Text;
        v42.UGCDisplayGui.ContainerFrame.PriceLabel.Text = v43.ItemDetails.Price or "N/A";
        local l_Category_0 = v43.Category;
        v42.UGCDisplayGui.ContainerFrame.TypeLabel.Text = l_Category_0;
        v42.UGCDisplayGui.ContainerFrame.TypeLabel.TextColor3 = v19.UGCShop.AccessoryCategories[l_Category_0].Color or Color3.fromRGB(0, 0, 0);
        v42.UGCDisplayGui.ContainerFrame.HoverUpLabel.Image = "rbxthumb://type=Asset&id=" .. v43.ItemDetails.Id .. "&w=150&h=150";
        v42.UGCDisplayGui.ContainerFrame.HoverUpLabel.NewLabel.Visible = v43.New;
        local v46 = v17[v43.AffectedDragons[1]];
        v42.UGCDisplayGui.ContainerFrame.DragonNameLabel.Text = v46 and v12.GetDisplayName(v46.Name, v46) or "";
        v42.UGCDisplayGui.ContainerFrame.DragonNameLabel.UpperLabel.Text = v42.UGCDisplayGui.ContainerFrame.DragonNameLabel.Text;
        v42.UGCDisplayGui.ContainerFrame.DragonNameLabel.UpperLabel.TextColor3 = v46 and v46.Rarity.TextColor or Color3.fromRGB(255, 255, 255);
        v42.UGCDisplayGui.ContainerFrame.DragonNameLabel.UpperLabel.TextStrokeColor3 = v46 and v46.Rarity.TextStrokeColor or Color3.fromRGB(255, 255, 255);
        local v47 = 0;
        local l_pairs_0 = pairs;
        local v49 = v43.Modifiers or {};
        for v50, v51 in l_pairs_0(v49) do
            local v52 = v19.UGCModifiersDisplay[v50];
            local v53 = v42.ModifierTemplate:Clone();
            v53.Text = v52 and v52.DisplayText or v50;
            v53.UpperLabel.Text = v53.Text;
            v53.ValueLabel.Text = v52 and v52.GetToolTipText and v52.GetToolTipText(v51) or (v51 > 0 and "+" or "") .. v51;
            v53.LayoutOrder = v47;
            v47 = v47 + 1;
            v53.Parent = v42.UGCDisplayGui.ContainerFrame.StatModifiers;
            v42.ModifiersMaid:GiveTask(v53);
        end;
        return;
    end;
end;
v0.InitiateTeleportPart = function(v54, v55) --[[ Line: 215 ]] --[[ Name: InitiateTeleportPart ]]
    -- upvalues: l_Sonar_0 (copy)
    v54.TeleportPartMaid:DoCleaning();
    local v56 = l_Sonar_0("UGCShopGui");
    v54.TeleportPartMaid:GiveTask(l_Sonar_0("InteractMenu").new(v55, {
        Hint = "Open Avatar Shop", 
        Run = function() --[[ Line: 222 ]] --[[ Name: Run ]]
            -- upvalues: v56 (copy)
            v56.Open();
        end, 
        GetRange = function() --[[ Line: 225 ]] --[[ Name: GetRange ]]
            return 37;
        end
    }));
end;
v0.ListenForTeleportPart = function(v57) --[[ Line: 232 ]] --[[ Name: ListenForTeleportPart ]]
    -- upvalues: v19 (copy)
    local l_FirstChild_0 = v57.Model:FindFirstChild(v19.UGCDisplay.TeleportPartName);
    if l_FirstChild_0 then
        v57:InitiateTeleportPart(l_FirstChild_0);
    end;
    v57.TeleportPartMaid:GiveTask(v57.Model.ChildAdded:Connect(function(v59) --[[ Line: 238 ]]
        -- upvalues: v19 (ref), v57 (copy)
        if v59.Name ~= v19.UGCDisplay.TeleportPartName then
            return;
        else
            v57:InitiateTeleportPart(v59);
            return;
        end;
    end));
end;
v0.InitClient = function(v60) --[[ Line: 247 ]] --[[ Name: InitClient ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v13 (copy), v16 (copy), v37 (copy)
    v60.UGCItemPart = v60.Model:WaitForChild("UGCItemPart");
    v60.UGCDisplayGui = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("BillboardGuis"):WaitForChild("UGCDisplayGui"):Clone();
    v60.ModifierTemplate = v60.UGCDisplayGui.ContainerFrame.StatModifiers.Default;
    v60.ModifierTemplate.Parent = nil;
    v60.ModifiersMaid = v13.new();
    v60.Maid:GiveTask(v60.ModifiersMaid);
    v60.Maid:GiveTask(v60.UGCDisplayGui);
    v60.Maid:GiveTask(function() --[[ Line: 256 ]]
        -- upvalues: v60 (copy)
        v60.ModifierTemplate:Destroy();
        v60.ModifierTemplate = nil;
    end);
    v60.UGCDisplayGui.Parent = v60.Model:WaitForChild("Display"):WaitForChild("Frame");
    v60.Rotation = 0;
    v60.Float = 0;
    v60.RenderedAccessory = nil;
    v60.Maid:GiveTask(v60.Model:GetAttributeChangedSignal("ChosenItem"):Connect(function() --[[ Line: 265 ]]
        -- upvalues: v60 (copy)
        v60:RenderChosenItem();
    end));
    v60.Maid:GiveTask(function() --[[ Line: 268 ]]
        -- upvalues: v60 (copy)
        v60:UnrenderChosenItem();
    end);
    if v16.GetWorldName() == "Lobby" then
        v60.TeleportPartMaid = v13.new();
        v60.Maid:GiveTask(v60.TeleportPartMaid);
        v60:ListenForTeleportPart();
    end;
    v60:RenderChosenItem();
    v60.UGCDisplayGui.Enabled = true;
    v37();
end;
v0.AssignDisplayItem = function(v61) --[[ Line: 285 ]] --[[ Name: AssignDisplayItem ]]
    -- upvalues: v26 (ref), v19 (copy), v18 (copy)
    local v62 = nil;
    if v26 then
        v62 = v61.LastItemIndex + 1;
        if not v26[v62] then
            v62 = 1;
        end;
    elseif v19.UGCDisplay.IsRandomOrder then
        local v63 = nil;
        repeat
            v63 = Random.new():NextInteger(1, #v18.Items);
        until v63 ~= v61.LastItemIndex;
        v62 = v63;
    else
        v62 = v61.LastItemIndex + 1;
        if not v18.Items[v62] then
            v62 = 1;
        end;
    end;
    v61.LastItemIndex = v62;
    v61.Model:SetAttribute("ChosenItem", v62);
end;
v0.InitServer = function(v64) --[[ Line: 314 ]] --[[ Name: InitServer ]]
    -- upvalues: v37 (copy), v26 (ref), l_ReplicatedStorage_0 (copy)
    v64.LastItemIndex = 0;
    v64:AssignDisplayItem();
    v37();
    local l_BillboardPart_0 = v64.Model:FindFirstChild("BillboardPart");
    if v26 and l_BillboardPart_0 then
        local v66 = l_ReplicatedStorage_0:WaitForChild("Assets"):WaitForChild("BillboardGuis"):WaitForChild("UGCDisplayClassNewGui"):Clone();
        v66.Adornee = l_BillboardPart_0;
        v66.Enabled = true;
        v66.Parent = l_BillboardPart_0;
        v64.Maid:GiveTask(v66);
    end;
end;
for v67, v68 in ipairs(v18.Items) do
    if v68.New then
        if not v26 then
            v26 = {};
        end;
        table.insert(v26, v67);
    end;
end;
v11.new(v19.UGCDisplay.Tag, v0):Init();
return v0;