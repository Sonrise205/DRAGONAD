local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_ServerStorage_0 = game:GetService("ServerStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("Dictionary");
local v5 = l_Sonar_0("Array");
local v6 = l_Sonar_0("DragonModelUtils");
local _ = l_Sonar_0("FastDefer");
local v8 = l_Sonar_0("StorageUtils");
local v9 = l_Sonar_0("Constants");
local l_DragonAges_0 = v9.DragonAges;
local v11 = l_RunService_0:IsServer();
local v12 = v5.Reverse(l_DragonAges_0);
local v13 = l_Sonar_0(v8.Get("ItemRarity"));
local v14 = {
    Elder = 1, 
    Adult = 0.75, 
    Juvenile = 0.5
};
local v15 = {
    Elder = 1, 
    Adult = 0.85, 
    Juvenile = 0.75
};
local l_ModelTypes_0 = v9.ModelTypes;
local v17 = v11 and l_ServerStorage_0:WaitForChild("DragonModels");
local l_Young_0 = script:WaitForChild("Other"):WaitForChild("Young");
local l_ViewportModels_0 = l_Young_0:WaitForChild("ViewportModels");
local v20 = v17 and v17.Young;
local v21 = l_Sonar_0(l_Young_0);
local v22 = {};
local l_IdleSounds_0 = l_ReplicatedStorage_0.Storage.Dragons.IdleSounds;
local function v30(v24, v25) --[[ Line: 50 ]] --[[ Name: getViewportModel ]]
    -- upvalues: l_DragonAges_0 (copy), v12 (copy)
    if v24:FindFirstChild(v25) then
        return v24[v25];
    else
        if table.find(l_DragonAges_0, v25) == 1 then
            for _, v27 in l_DragonAges_0 do
                if v24:FindFirstChild(v27) then
                    return v24[v27];
                end;
            end;
        else
            for _, v29 in v12 do
                if v24:FindFirstChild(v29) then
                    return v24[v29];
                end;
            end;
        end;
        return nil;
    end;
end;
local function v35() --[[ Line: 74 ]] --[[ Name: loadDragonModules ]]
    -- upvalues: l_Young_0 (copy), v22 (copy), l_Sonar_0 (copy)
    for _, v32 in script:GetChildren() do
        for _, v34 in v32:GetChildren() do
            if v34 ~= l_Young_0 and v34:IsA("ModuleScript") then
                v22[v34.Name] = l_Sonar_0(v34);
                v22[v34.Name].SpeciesFolder = v34;
                v22[v34.Name].Source = v22[v34.Name].Source or v22[v34.Name].Origin;
                if not v22[v34.Name].Source then
                    warn("Dragon missing Source", v34.Name);
                    v22[v34.Name].Source = "nil";
                end;
                if not v22[v34.Name].Image then
                    warn("Dragon missing Image", v34.Name);
                    v22[v34.Name].Image = "";
                end;
                if not v22[v34.Name].Description then
                    warn("Dragon missing Description", v34.Name);
                    v22[v34.Name].Description = "";
                end;
            end;
        end;
    end;
end;
local function v68() --[[ Line: 107 ]] --[[ Name: initializeDragonData ]]
    -- upvalues: v22 (copy), v13 (copy), v17 (copy), v11 (copy), l_ModelTypes_0 (copy), l_DragonAges_0 (copy), v4 (copy), l_IdleSounds_0 (copy), v21 (copy), l_ViewportModels_0 (copy), v20 (copy), v30 (copy), v14 (copy), v9 (copy)
    for v36, v37 in v22 do
        v37.Name = v36;
        v37.ItemType = "Dragons";
        v37.Category = "Dragons";
        v37.DontReplicate = false;
        v37.Rarity = v13[v37.Rarity] or v13.Common;
        if not v37.Roar then
            warn("No Roar Sound found for", v36);
        end;
        if v37.CantBreed then
            v37.BreedOnce = false;
        end;
        local l_ViewportModels_1 = v37.SpeciesFolder:FindFirstChild("ViewportModels");
        local v39 = v17 and v17:FindFirstChild(v36);
        local v40 = nil;
        if v11 then
            v40 = v37.SpeciesFolder:FindFirstChild("Sizes") or Instance.new("Folder");
            v40.Name = "Sizes";
            v40.Parent = v37.SpeciesFolder;
        else
            v40 = v37.SpeciesFolder:WaitForChild("Sizes");
        end;
        local v41 = nil;
        if v11 then
            v41 = v37.SpeciesFolder:FindFirstChild("ViewportSizes") or Instance.new("Folder");
            v41.Name = "ViewportSizes";
            v41.Parent = v37.SpeciesFolder;
        else
            v41 = v37.SpeciesFolder:WaitForChild("ViewportSizes");
        end;
        if v17 and not v39 then
            warn("No Dragon models can be found for", v36);
        elseif v36 ~= "Young" then
            if not v37.Models then
                v37.Models = {};
            end;
            local l_BreathAttack_0 = v37.BreathAttack;
            l_BreathAttack_0.Damage = l_BreathAttack_0.Damage / 10;
            l_BreathAttack_0 = v37.BiteAttack;
            l_BreathAttack_0.Damage = l_BreathAttack_0.Damage / 10;
            l_BreathAttack_0 = v37.Stats;
            l_BreathAttack_0.Health = l_BreathAttack_0.Health / 10;
            if v37.Origin == "Shinrin" then
                v37.SpecialAttack = {
                    Attack = "Fireball", 
                    EnhancementDuration = 600
                };
            end;
            v37.Stats.Attack = v37.BreathAttack.Damage;
            v37.Stats.Speed = v37.Stats.WalkSpeed;
            for _, v44 in l_ModelTypes_0 do
                local v45 = v44 == "Legacy";
                if not v45 or v37.Models[v44] then
                    if v45 then
                        v37.HasLegacyModel = true;
                    end;
                    if not v37.Models[v44] then
                        v37.Models[v44] = {
                            Ages = {}
                        };
                    end;
                    local v46 = v37.Models[v44];
                    v46.ConceptArtist = v46.ConceptArtist or v37.ConceptArtist;
                    local v47 = l_ViewportModels_1 and (l_ViewportModels_1:FindFirstChild(v44) or l_ViewportModels_1);
                    local v48 = v39 and (v39:FindFirstChild(v44) or v39);
                    local v49 = nil;
                    if v11 then
                        v49 = v40:FindFirstChild(v44) or Instance.new("Folder");
                        v49.Name = v44;
                        v49.Parent = v40;
                    else
                        v49 = v40:WaitForChild(v44);
                    end;
                    local v50 = nil;
                    if v11 then
                        v50 = v41:FindFirstChild(v44) or Instance.new("Folder");
                        v50.Name = v44;
                        v50.Parent = v41;
                    else
                        v50 = v41:WaitForChild(v44);
                    end;
                    for _, v52 in l_DragonAges_0 do
                        v46.Ages[v52] = v46.Ages[v52] or {};
                        local v53 = v46.Ages[v52];
                        v53._ProcessingState = "pending";
                        v53._ProcessingPromise = nil;
                        if not v45 and v37.Ages and v37.Ages[v52] then
                            v4.Assign(v53, v37.Ages[v52]);
                        end;
                        v53.IdleSounds = l_IdleSounds_0[v52];
                        v53.Roar = v53.Roar or v37.Roar;
                        if v52 == "Young" then
                            local v54 = (v46.Animations or v37.Animations).FlyForward and true;
                            local v55 = table.find({
                                "Riyu", 
                                "Mountain Dragon"
                            }, v37.Name) and "Riyu" or v54 and "Flying" or "Ground";
                            local v56 = v21.Models[v55];
                            v53.ViewportModel = l_ViewportModels_0:FindFirstChild(v55) or l_ViewportModels_0:FindFirstChild("Young");
                            v53.Model = v20 and v20:WaitForChild(v55);
                            v53.Animations = v56.Animations;
                            v53.SizeMultiplier = v21.SizeMultiplier;
                            v53.RealSizeMultiplier = v21.SizeMultiplier;
                            v53.ViewportSizeMultiplier = v21.SizeMultiplier;
                            v53.BondingCamera = v21.BondingCamera;
                            v53.AnimationSpeeds = v21.AnimationSpeeds;
                        else
                            if v11 then
                                local l_v39_FirstChild_0 = v39:FindFirstChild(v44);
                                if l_v39_FirstChild_0 then
                                    local l_l_v39_FirstChild_0_FirstChild_0 = l_v39_FirstChild_0:FindFirstChild(v52);
                                    if l_l_v39_FirstChild_0_FirstChild_0 and l_l_v39_FirstChild_0_FirstChild_0:FindFirstChild("RootPart") and l_l_v39_FirstChild_0_FirstChild_0.RootPart:FindFirstChildOfClass("Bone") then
                                        l_l_v39_FirstChild_0_FirstChild_0:SetAttribute("IsBoneDragon", true);
                                    end;
                                end;
                            end;
                            if not v11 then
                                local l_v49_FirstChild_0 = v49:FindFirstChild(v52);
                                local l_v50_FirstChild_0 = v50:FindFirstChild(v52);
                                v53.RealSizeMultiplier = l_v49_FirstChild_0 and l_v49_FirstChild_0.Value or 1;
                                v53.ViewportSizeMultiplier = l_v50_FirstChild_0 and l_v50_FirstChild_0.Value or 1;
                            end;
                            if v11 then
                                v53.Model = v48 and v48:FindFirstChild(v52);
                                if not v53.Model and v52 ~= "Elder" then
                                    v53._ElderModelForCloning = v48 and v48:FindFirstChild("Elder");
                                end;
                            else
                                v53.Model = v48 and v48:FindFirstChild(v52);
                            end;
                            v53.ViewportModel = v30(v47, v52);
                            v53._SpeciesViewportModelsFolder = v47;
                            v53.Animations = v53.Animations or v46.Animations or v37.Animations;
                            v53.AnimationSpeeds = v46.AnimationSpeeds or v37.AnimationSpeeds;
                            v37.CanFly = v53.Animations.FlyForward;
                            if not v53.AnimationSpeeds then
                                v53.AnimationSpeeds = {
                                    Fly = 1, 
                                    Run = 1
                                };
                            end;
                            local v61 = v46.BondingCamera or v37.BondingCamera;
                            if v61 then
                                v53.BondingCamera = {};
                                for v62, v63 in v61 do
                                    v53.BondingCamera[v62] = v63 * v14[v52];
                                end;
                            end;
                        end;
                        if v11 then
                            local v64 = v52 == "Young";
                            if not v64 then
                                v53._SizeMultiplierFolder = v49;
                                v53._ViewportSizeMultiplierFolder = v50;
                                v53._SpeciesFullModelFolder = v48;
                            end;
                            v53._NeedsHeavyProcessing = true;
                            v53._IsBaby = v64;
                            v53._ModelType = v44;
                        end;
                        if v52 == "Elder" and not v37.SpeciesSizeMultiplier and not v45 then
                            local l_Elder_0 = v49:FindFirstChild("Elder");
                            if l_Elder_0 then
                                v37.SpeciesSizeMultiplier = l_Elder_0.Value;
                            else
                                v37._NeedsElderSizeMultiplier = true;
                            end;
                        end;
                    end;
                end;
            end;
            for v66, v67 in v9.DEFAULT_BITE_STATS do
                if typeof(v67) == "function" then
                    v67 = v67(v37);
                end;
                v37.BiteAttack[v66] = v37.BiteAttack[v66] or v67;
            end;
        end;
    end;
end;
local v69 = {};
local v70 = false;
local v71 = 0;
local v72 = 0;
local function v77(v73) --[[ Line: 380 ]] --[[ Name: processSingleDragon ]]
    -- upvalues: v6 (copy)
    local l_speciesName_0 = v73.speciesName;
    local l_ageName_0 = v73.ageName;
    local l_AgeData_0 = v73.AgeData;
    if not l_AgeData_0.Model then
        warn("No Dragon age model can be found for", l_speciesName_0, l_ageName_0);
        return false;
    elseif not l_AgeData_0.ViewportModel then
        warn("No Dragon viewport model can be found for", l_speciesName_0, l_ageName_0);
        return false;
    else
        v6.ProcessHeavyModelOperations(l_AgeData_0, v73.speciesData, l_speciesName_0, l_ageName_0, v73.modelType);
        return true;
    end;
end;
local function v90() --[[ Line: 407 ]] --[[ Name: initializeDragonQueue ]]
    -- upvalues: v22 (copy), l_ModelTypes_0 (copy), l_DragonAges_0 (copy), v15 (copy), v69 (copy), v71 (ref), v70 (ref)
    for v78, v79 in v22 do
        if v79.Models then
            if v79._NeedsElderSizeMultiplier then
                local v80 = v79.Models and v79.Models.Advanced;
                if v80 and v80.Ages and v80.Ages.Elder then
                    local l_Elder_1 = v80.Ages.Elder;
                    if l_Elder_1.RealSizeMultiplier then
                        v79.SpeciesSizeMultiplier = l_Elder_1.RealSizeMultiplier;
                        v79._NeedsElderSizeMultiplier = nil;
                    end;
                end;
            end;
            for _, v83 in l_ModelTypes_0 do
                local v84 = v79.Models and v79.Models[v83];
                if v84 then
                    for _, v86 in l_DragonAges_0 do
                        local v87 = v84.Ages and v84.Ages[v86];
                        if v87 and v87._NeedsHeavyProcessing then
                            if not v87.Model and v87._ElderModelForCloning then
                                local l__ElderModelForCloning_0 = v87._ElderModelForCloning;
                                if l__ElderModelForCloning_0 and not pcall(function() --[[ Line: 441 ]]
                                    -- upvalues: l__ElderModelForCloning_0 (copy), v15 (ref), v86 (copy), v87 (copy)
                                    local v89 = l__ElderModelForCloning_0:Clone();
                                    v89:ScaleTo(v15[v86]);
                                    v89.Name = v86;
                                    v89.Parent = l__ElderModelForCloning_0.Parent;
                                    v87.Model = v89;
                                end) then
                                    warn("Failed to clone Elder model for", v78, v86);
                                    continue;
                                end;
                            end;
                            table.insert(v69, {
                                speciesName = v78, 
                                speciesData = v79, 
                                modelType = v83, 
                                ageName = v86, 
                                AgeData = v87
                            });
                            v71 = v71 + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;
    v70 = true;
end;
local _ = function() --[[ Line: 472 ]] --[[ Name: startFrameCoordinatedProcessing ]]
    -- upvalues: l_RunService_0 (copy), v69 (copy), v70 (ref), v72 (ref), v77 (copy)
    local v91 = nil;
    v91 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 476 ]]
        -- upvalues: v69 (ref), v70 (ref), v72 (ref), v91 (ref), v77 (ref)
        if #v69 == 0 or not v70 then
            if #v69 == 0 and v72 > 0 then
                v91:Disconnect();
                v70 = false;
            end;
            return;
        else
            local v92 = tick();
            while #v69 > 0 and (tick() - v92) * 1000 <= 10 do
                for _ = 1, 3 do
                    if #v69 ~= 0 then
                        local v94 = table.remove(v69, 1);
                        if v77(v94) then
                            v72 = v72 + 1;
                        end;
                    else
                        break;
                    end;
                end;
            end;
            return;
        end;
    end);
end;
local function v102() --[[ Line: 513 ]] --[[ Name: applyOriginalSizeMultipliers ]]
    -- upvalues: v22 (copy)
    for _, v97 in v22 do
        if v97.OriginalSizeMultiplier then
            for _, v99 in v97.Models do
                for _, v101 in v99.Ages do
                    v101.RealSizeMultiplier = v101.RealSizeMultiplier * v97.OriginalSizeMultiplier;
                end;
            end;
        end;
    end;
end;
(function() --[[ Line: 527 ]] --[[ Name: Init ]]
    -- upvalues: v35 (copy), v68 (copy), v11 (copy), v90 (copy), v69 (copy), v77 (copy), v72 (ref), v102 (copy)
    v35();
    v68();
    if v11 then
        v90();
        while #v69 > 0 and #v69 ~= 0 do
            local v103 = table.remove(v69, 1);
            if v77(v103) then
                v72 = v72 + 1;
            end;
        end;
    end;
    v102();
end)();
return v22;