local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = game:GetService("RunService"):IsServer();
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = v3 and l_Sonar_0("CollisionUtils");
local v6 = l_Sonar_0("ColorUtils");
local v7 = l_Sonar_0("FindInstance");
local v8 = l_Sonar_0("MutationUtils");
local v9 = l_Sonar_0("StorageUtils");
local v10 = l_Sonar_0("Constants");
local l_ColorValues_0 = v6.ColorValues;
local v12 = l_Sonar_0(v9.Get("Materials"));
local v13 = {
    Enum.NormalId.Top, 
    Enum.NormalId.Bottom, 
    Enum.NormalId.Left, 
    Enum.NormalId.Right, 
    Enum.NormalId.Front, 
    Enum.NormalId.Back
};
local l_Part_0 = Instance.new("Part");
l_Part_0.Shape = Enum.PartType.Ball;
l_Part_0.Transparency = 1;
l_Part_0.Massless = true;
l_Part_0.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0.1, 0, 100, 100);
local v15 = {};
local function _(v16) --[[ Line: 46 ]] --[[ Name: getRealSizeMultiplier ]]
    local v17 = math.floor(v16:GetExtentsSize().Y);
    return (math.sqrt(math.floor(v16:GetExtentsSize().Z) * v17 / 198));
end;
local function v30(v19, v20) --[[ Line: 54 ]] --[[ Name: hideAgeRestrictedParts ]]
    local v21 = {
        "Adult", 
        "Elder", 
        "Juvenile"
    };
    local v22 = false;
    for _, v24 in v19:GetChildren() do
        local l_v24_Tags_0 = v24:GetTags();
        local v26 = nil;
        for _, v28 in v21 do
            if table.find(l_v24_Tags_0, v28) then
                if not v26 then
                    v26 = {};
                end;
                table.insert(v26, v28);
            end;
        end;
        if v26 then
            local v29 = table.find(v26, v20);
            v22 = true;
            if v29 then
                v24:RemoveTag("Mutation");
            end;
            if v24:IsA("BasePart") then
                v24.Transparency = v29 and 1 or 0;
            elseif v24:IsA("Beam") then
                v24.Enabled = not v29;
            else
                print("No class defined for it", v24.ClassName);
            end;
        end;
    end;
    return v22;
end;
local function v38(v31) --[[ Line: 97 ]] --[[ Name: addAccessoryPartsForBoneModel ]]
    -- upvalues: v10 (copy)
    local l_RootPart_0 = v31:FindFirstChild("RootPart");
    if not l_RootPart_0 then
        return;
    else
        for _, v34 in l_RootPart_0:GetDescendants() do
            if v34:IsA("Attachment") then
                assert(v34:IsA("Attachment"), "Luau");
                if v10.DragonAttachments[v34.Name] then
                    local l_Part_1 = Instance.new("Part");
                    l_Part_1.Name = v34.Name .. "_WeldPart";
                    l_Part_1.Transparency = 1;
                    l_Part_1.CanCollide = false;
                    l_Part_1.CanQuery = false;
                    l_Part_1.CanTouch = false;
                    l_Part_1.Massless = true;
                    l_Part_1.Size = Vector3.new(3, 3, 3, 0);
                    l_Part_1.CFrame = v34.WorldCFrame * CFrame.Angles(0, -1.5707963267948966, 0);
                    l_Part_1.Parent = v31;
                    local l_Attachment_0 = Instance.new("Attachment");
                    l_Attachment_0.Parent = l_Part_1;
                    l_Attachment_0.Orientation = Vector3.new(0, 90, 0, 0);
                    l_Attachment_0.Name = v34.Name;
                    local l_RigidConstraint_0 = Instance.new("RigidConstraint");
                    l_RigidConstraint_0.Attachment0 = l_Attachment_0;
                    l_RigidConstraint_0.Attachment1 = v34;
                    l_RigidConstraint_0.Parent = l_Part_1;
                    v34.Name = v34.Name .. "_WeldPart";
                end;
            end;
        end;
        return;
    end;
end;
local function v94(v39, v40, v41, v42, v43) --[[ Line: 139 ]] --[[ Name: processHeavyModelOperations ]]
    -- upvalues: v15 (copy), l_ColorValues_0 (copy), l_CollectionService_0 (copy), v8 (copy), v6 (copy), v30 (copy), v38 (copy), l_Part_0 (copy), v12 (copy), v10 (copy), v13 (copy), v7 (copy), l_ReplicatedStorage_0 (copy), v5 (copy)
    local v44 = false;
    local l_Model_0 = v39.Model;
    local l_ViewportModel_0 = v39.ViewportModel;
    if not l_Model_0 or not l_ViewportModel_0 then
        return;
    else
        local l__IsBaby_0 = v39._IsBaby;
        local l__SizeMultiplierFolder_0 = v39._SizeMultiplierFolder;
        local l__ViewportSizeMultiplierFolder_0 = v39._ViewportSizeMultiplierFolder;
        local l__SpeciesFullModelFolder_0 = v39._SpeciesFullModelFolder;
        local l__SpeciesViewportModelsFolder_0 = v39._SpeciesViewportModelsFolder;
        if not l__IsBaby_0 then
            local l_SizeMultiplier_0 = v39.SizeMultiplier;
            if not l_SizeMultiplier_0 then
                local v53 = math.floor(l_Model_0:GetExtentsSize().Y);
                l_SizeMultiplier_0 = math.sqrt(math.floor(l_Model_0:GetExtentsSize().Z) * v53 / 198);
            end;
            v39.RealSizeMultiplier = l_SizeMultiplier_0;
            l_SizeMultiplier_0 = l__SizeMultiplierFolder_0:FindFirstChild(v42) or Instance.new("NumberValue");
            l_SizeMultiplier_0.Value = v39.RealSizeMultiplier;
            l_SizeMultiplier_0.Name = v42;
            l_SizeMultiplier_0.Parent = l__SizeMultiplierFolder_0;
            if v39.RealSizeMultiplier and v42 == "Elder" then
                v15[v41 .. "-" .. v43] = v39.RealSizeMultiplier;
            end;
            local v54;
            if l__SpeciesViewportModelsFolder_0 and #l__SpeciesViewportModelsFolder_0:GetChildren() > 1 then
                v54 = v39.RealSizeMultiplier;
                v44 = v54;
            end;
            if not v44 then
                if l__SpeciesFullModelFolder_0 and l__SpeciesFullModelFolder_0:FindFirstChild("Elder") then
                    local l_Elder_0 = l__SpeciesFullModelFolder_0.Elder;
                    local v56 = math.floor(l_Elder_0:GetExtentsSize().Y);
                    v54 = math.sqrt(math.floor(l_Elder_0:GetExtentsSize().Z) * v56 / 198);
                    v44 = v54;
                end;
                if not v44 then
                    v54 = 1;
                end;
            end;
            v44 = false;
            v39.ViewportSizeMultiplier = v54;
            v54 = l__ViewportSizeMultiplierFolder_0:FindFirstChild(v42) or Instance.new("NumberValue");
            v54.Value = v39.ViewportSizeMultiplier;
            v54.Name = v42;
            v54.Parent = l__ViewportSizeMultiplierFolder_0;
        end;
        if not v39.RealSizeMultiplier then
            warn("No age size multiplier found for", v41, v42);
        end;
        if v42 == "Elder" and v40 and v40.Models then
            local v57 = v40.Models[v43];
            if v57 then
                v57.DefaultColors = {};
                for _, v59 in l_ColorValues_0 do
                    for _, v61 in l_Model_0:GetDescendants() do
                        if v61:IsA("BasePart") and l_CollectionService_0:HasTag(v61, v59) and not table.find(v8.MutationTags, v61.Name) then
                            v57.DefaultColors[v59] = v61.Color;
                            break;
                        end;
                    end;
                end;
                for v62, v63 in v57.DefaultColors do
                    if not v6.GetColorDataFromRGB(v63) then
                        warn("No Default Color Data found for", v41, v43, v62);
                    end;
                end;
            end;
        end;
        if v30(l_Model_0, v42) and l_ViewportModel_0 then
            if l_ViewportModel_0.Name ~= v42 and l__SpeciesViewportModelsFolder_0 then
                local v64 = l_ViewportModel_0:Clone();
                v64.Name = v42;
                v64.Parent = l_ViewportModel_0.Parent;
                v39.ViewportModel = v64;
                l_ViewportModel_0 = v64;
            end;
            v30(l_ViewportModel_0, v42);
        end;
        v38(l_Model_0);
        v38(l_ViewportModel_0);
        local l_PrimaryPart_0 = l_Model_0.PrimaryPart;
        local l_RealHitbox_0 = l_Model_0:FindFirstChild("RealHitbox");
        if l_PrimaryPart_0 and not l_RealHitbox_0 then
            l_RealHitbox_0 = l_Part_0:Clone();
            local v67 = Vector3.new(0, 0, 0, 0);
            if l__IsBaby_0 then
                local v68 = l_PrimaryPart_0.Size * 4;
                l_RealHitbox_0.Size = Vector3.new(v68.Y, v68.Y, v68.Y);
                v67 = Vector3.new(0, v68.Y / 3, 0);
            else
                local v69 = l_PrimaryPart_0.Size * 0.99;
                l_RealHitbox_0.Size = Vector3.new(v69.Y, v69.Y, v69.Y);
            end;
            l_RealHitbox_0.CFrame = l_PrimaryPart_0.CFrame + v67;
            l_RealHitbox_0.Name = "RealHitbox";
            l_RealHitbox_0.Parent = l_Model_0;
            local l_WeldConstraint_0 = Instance.new("WeldConstraint");
            l_WeldConstraint_0.Part0 = l_PrimaryPart_0;
            l_WeldConstraint_0.Part1 = l_RealHitbox_0;
            l_WeldConstraint_0.Parent = l_WeldConstraint_0.Part0;
        elseif l_RealHitbox_0 then
            l_RealHitbox_0.Transparency = 1;
            l_RealHitbox_0.Massless = true;
            l_RealHitbox_0.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0.1, 0, 100, 100);
        end;
        for _, v72 in l_Model_0:GetDescendants() do
            if v72:IsA("BasePart") then
                v72.CastShadow = false;
                if v72 ~= l_RealHitbox_0 and v72 ~= l_Model_0.PrimaryPart then
                    v72.CanCollide = false;
                    v72.CanTouch = false;
                    v72.CanQuery = false;
                end;
            end;
        end;
        if not l_PrimaryPart_0:FindFirstChild("BodyVelocity") then
            Instance.new("BodyVelocity").Parent = l_PrimaryPart_0;
        end;
        if not l_PrimaryPart_0:FindFirstChild("BodyGyro") then
            Instance.new("BodyGyro").Parent = l_PrimaryPart_0;
        end;
        if not l_Model_0:FindFirstChild("AnimationController") then
            Instance.new("AnimationController").Parent = l_Model_0;
        end;
        local function v80(v73) --[[ Line: 304 ]] --[[ Name: sanitizePart ]]
            -- upvalues: l_ColorValues_0 (ref), v12 (ref), l_RealHitbox_0 (ref), v10 (ref)
            if not v73:IsA("BasePart") then
                return;
            else
                local v74 = false;
                for _, v76 in l_ColorValues_0 do
                    if v73:HasTag(v76) then
                        v74 = true;
                        break;
                    end;
                end;
                if not v74 or v73:HasTag("NoMaterial") then
                    local v77 = v12[v73.Material.Name];
                    if v77 and v77.MaterialVariant then
                        v73.MaterialVariant = v77.MaterialVariant;
                    end;
                end;
                local v78 = v73 == l_RealHitbox_0;
                local v79 = v73.Name == "HumanoidRootPart";
                if v79 or v78 then
                    if v79 then
                        v73.RootPriority = 127;
                        v73.Massless = false;
                    else
                        v73.RootPriority = -127;
                    end;
                    v73.CanTouch = v79;
                    if v73.CanTouch then
                        v73:SetAttribute(v10.AlwaysTouchAttribute, true);
                    end;
                    return;
                else
                    v73.Anchored = false;
                    v73.CanCollide = false;
                    v73.CanQuery = false;
                    v73.Massless = true;
                    v73.RootPriority = -127;
                    return;
                end;
            end;
        end;
        for _, v82 in {
            l_Model_0, 
            l_ViewportModel_0
        } do
            for _, v84 in v82:GetDescendants() do
                if v84:IsA("BasePart") then
                    v80(v84);
                    if v84.Name:lower():find("eyelid") and v82 ~= l_ViewportModel_0 then
                        l_CollectionService_0:AddTag(v84, "Eyelids");
                    elseif v84.Name:lower():find("eye") and not v84:GetAttribute("NotEye") then
                        for _, v86 in {
                            "LeftTexture", 
                            "RightTexture"
                        } do
                            local l_v84_FirstChild_0 = v84:FindFirstChild(v86);
                            if l_v84_FirstChild_0 then
                                l_v84_FirstChild_0:Destroy();
                            end;
                        end;
                        if not v84:FindFirstChild("EyelidTexture") then
                            for _, v89 in v13 do
                                local v90 = v7(l_ReplicatedStorage_0, "Storage/Dragons/EyelidTexture");
                                if v90 then
                                    local v91 = v90:Clone();
                                    v91.Face = v89;
                                    v91.Transparency = 1;
                                    l_CollectionService_0:AddTag(v91, "Eyelid");
                                    l_CollectionService_0:AddTag(v91, "Primary");
                                    v91.Parent = v84;
                                else
                                    warn("EyelidTexture template not found in Dragons parent folder");
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        if v5 then
            v5.SetCollisionsToDragons(l_Model_0);
        end;
        for _, v93 in l_Model_0:GetDescendants() do
            if v93:IsA("ParticleEmitter") or v93:IsA("Beam") or v93:IsA("Trail") then
                v93:SetAttribute("LocalTransparency", v93.Transparency);
            end;
        end;
        v39._SizeMultiplierFolder = nil;
        v39._ViewportSizeMultiplierFolder = nil;
        v39._SpeciesFullModelFolder = nil;
        v39._SpeciesViewportModelsFolder = nil;
        v39._NeedsHeavyProcessing = nil;
        v39._IsBaby = nil;
        v39._ModelType = nil;
        v39._ElderModelForCloning = nil;
        return;
    end;
end;
v0.ProcessHeavyModelOperations = function(v95, v96, v97, v98, v99) --[[ Line: 409 ]] --[[ Name: ProcessHeavyModelOperations ]]
    -- upvalues: v94 (copy)
    v94(v95, v96, v97, v98, v99);
end;
v0.EnsureModelReady = function(v100, v101, v102) --[[ Line: 415 ]] --[[ Name: EnsureModelReady ]]
    -- upvalues: l_Sonar_0 (copy), v9 (copy), v3 (copy), v94 (copy)
    local v103 = l_Sonar_0(v9.Get("Dragons"))[v100];
    if not v103 or not v103.Models or not v103.Models[v102] then
        return false;
    else
        local v104 = v103.Models[v102].Ages[v101];
        if not v104 then
            return false;
        elseif v104._ProcessingState == "complete" then
            return true;
        elseif v104._ProcessingState == "processing" then
            if v104._ProcessingPromise then
                v104._ProcessingPromise.Event:Wait();
            end;
            return v104._ProcessingState == "complete";
        elseif not v3 then
            warn("DragonModelUtils: Client tried to process dragon model - this should only happen on server");
            return false;
        else
            if not v104.Model and v104._ElderModelForCloning and v101 ~= "Elder" then
                local l__ElderModelForCloning_0 = v104._ElderModelForCloning;
                if l__ElderModelForCloning_0 then
                    local v106 = {
                        Elder = 1, 
                        Adult = 0.85, 
                        Juvenile = 0.75
                    };
                    local l_l__ElderModelForCloning_0_0 = l__ElderModelForCloning_0 --[[ copy: 6 -> 13 ]];
                    local l_v106_0 = v106 --[[ copy: 7 -> 14 ]];
                    if not pcall(function() --[[ Line: 457 ]]
                        -- upvalues: l_l__ElderModelForCloning_0_0 (copy), l_v106_0 (copy), v101 (copy), v104 (copy)
                        local v109 = l_l__ElderModelForCloning_0_0:Clone();
                        v109:ScaleTo(l_v106_0[v101] or 1);
                        v109.Name = v101;
                        v109.Parent = l_l__ElderModelForCloning_0_0.Parent;
                        v104.Model = v109;
                        warn(v109);
                    end) then
                        warn("Failed to clone Elder model for on-demand processing:", v100, v101, v102);
                        return false;
                    end;
                end;
            end;
            v104._ProcessingState = "processing";
            v104._ProcessingPromise = Instance.new("BindableEvent");
            local v110 = v101 == "Young";
            if not v110 then
                local l_SpeciesFolder_0 = v103.SpeciesFolder;
                if l_SpeciesFolder_0 then
                    local v112 = l_SpeciesFolder_0:FindFirstChild("Sizes") or Instance.new("Folder");
                    if v112.Parent ~= l_SpeciesFolder_0 then
                        v112.Name = "Sizes";
                        v112.Parent = l_SpeciesFolder_0;
                    end;
                    local v113 = l_SpeciesFolder_0:FindFirstChild("ViewportSizes") or Instance.new("Folder");
                    if v113.Parent ~= l_SpeciesFolder_0 then
                        v113.Name = "ViewportSizes";
                        v113.Parent = l_SpeciesFolder_0;
                    end;
                    v104._SizeMultiplierFolder = v112;
                    v104._ViewportSizeMultiplierFolder = v113;
                    local l_DragonModels_0 = game:GetService("ReplicatedStorage"):FindFirstChild("DragonModels");
                    local v115 = l_DragonModels_0 and l_DragonModels_0:FindFirstChild(v100);
                    local l_ViewportModels_0 = l_SpeciesFolder_0:FindFirstChild("ViewportModels");
                    if v115 then
                        v104._SpeciesFullModelFolder = v115:FindFirstChild(v102);
                    end;
                    if l_ViewportModels_0 then
                        v104._SpeciesViewportModelsFolder = l_ViewportModels_0:FindFirstChild(v102);
                    end;
                end;
            end;
            v104._IsBaby = v110;
            v104._NeedsHeavyProcessing = true;
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 521 ]]
                -- upvalues: v94 (ref), v104 (copy), v103 (copy), v100 (copy), v101 (copy), v102 (copy)
                v94(v104, v103, v100, v101, v102);
            end);
            if not l_status_0 then
                warn("Failed to process dragon model:", v100, v101, v102, l_result_0);
            end;
            local v119 = l_status_0 and v104.Model ~= nil;
            if v119 then
                v104._ProcessingState = "complete";
            else
                v104._ProcessingState = "pending";
                if l_status_0 then
                    warn("Dragon model processing succeeded but model is nil:", v100, v101, v102);
                else
                    warn("Failed to process dragon model:", v100, v101, v102);
                end;
            end;
            v104._ProcessingPromise:Fire();
            v104._ProcessingPromise:Destroy();
            v104._ProcessingPromise = nil;
            return v119;
        end;
    end;
end;
return v0;