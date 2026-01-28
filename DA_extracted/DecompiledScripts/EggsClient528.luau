local v0 = {};
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ContentProvider_0 = game:GetService("ContentProvider");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v6 = l_Sonar_0("GameUtils");
local v7 = v6.GetWorkspaceInteraction("Nodes");
if not v7 or not v7:FindFirstChild("Eggs") then
    return v0;
else
    local v8 = l_Sonar_0("HarvestNodeClassClient");
    local v9 = l_Sonar_0("ItemDropClass");
    local v10 = l_Sonar_0("RemoteUtils");
    local v11 = l_Sonar_0("StorageUtils");
    local v12 = l_Sonar_0("Table");
    local v13 = l_Sonar_0("WorldService");
    local v14 = l_Sonar_0("DiscoverIndicator");
    local _ = l_Sonar_0("NotificationsClient");
    local _ = l_Sonar_0("DisplayUtils");
    local v17 = l_Sonar_0("Constants");
    local l_NestModels_0 = v11.StorageContainers.Main:WaitForChild("NestModels");
    local v19 = v13.GetWorldName();
    local v20 = v13.GetWorldFromName(v19);
    local v21 = {};
    for _, v23 in pairs(l_NestModels_0:GetChildren()) do
        v21[v23.Name] = v23:FindFirstChild(v19) or v23:FindFirstChild("Default") or v23:FindFirstChild("Lobby");
    end;
    for _, v25 in l_NestModels_0.Nests:GetChildren() do
        v21[v25.Name] = v25;
    end;
    local v26 = nil;
    for v27, v28 in pairs(v6.GetItemCategory("Eggs")) do
        if v28.Origin == v19 then
            v26 = v27;
            break;
        end;
    end;
    local v29 = l_Sonar_0("PlayerWrapper").GetClient();
    local l_Eggs_0 = v7:WaitForChild("Eggs");
    local v31 = nil;
    local v32 = {};
    local v33 = v10.GetRemoteFunction("CollectEggRemote");
    local v34 = v10.GetRemoteFunction("SetCollectEggRemote");
    local v35 = false;
    local function v43(v36, v37) --[[ Line: 87 ]] --[[ Name: attemptToClaimEgg ]]
        -- upvalues: v33 (copy)
        local v38 = nil;
        local v39 = nil;
        local v40 = 0;
        repeat
            local l_status_0, l_result_0 = pcall(v33.InvokeServer, v33, v36);
            v38 = l_status_0;
            v39 = l_result_0;
            if not v38 then
                warn(v39);
                wait();
            end;
            v40 = v40 + 1;
        until v38 and v39 or v40 > 10;
        if v38 then
            task.spawn(v37);
        end;
    end;
    local function v52(v44, v45) --[[ Line: 105 ]] --[[ Name: hideNest ]]
        -- upvalues: l_CollectionService_0 (copy)
        v44:SetAttribute("Hiding", true);
        wait(0.5);
        for _, v47 in pairs(v44:GetDescendants()) do
            if v47:IsA("ParticleEmitter") then
                v47.Enabled = false;
            elseif v47:IsA("BillboardGui") then
                v47.Enabled = false;
            end;
        end;
        for _, v49 in pairs(v44:GetDescendants()) do
            if v49:IsA("ParticleEmitter") and v49:GetAttribute("Emit") then
                v49:Emit(v49:GetAttribute("Emit"));
            end;
        end;
        wait(0.85);
        l_CollectionService_0:RemoveTag(v44, "Structure");
        for _, v51 in pairs(v44:GetDescendants()) do
            if v51:IsA("BasePart") then
                v51.Transparency = 1;
                v51.CanCollide = false;
                v51.CanQuery = false;
            elseif v51:IsA("Highlight") then
                v51:Destroy();
            elseif v51:IsA("ParticleEmitter") then
                v51.Enabled = false;
            elseif v51:IsA("Texture") then
                v51:Destroy();
            end;
        end;
        wait(10);
        v45();
    end;
    local function v57(v53) --[[ Line: 150 ]] --[[ Name: getNestModel ]]
        -- upvalues: v6 (copy), v21 (copy), v19 (copy), v26 (ref)
        local v54 = v53 and v53:GetAttribute("TreasureMapNest");
        local v55 = nil;
        if v54 then
            local v56 = v6.GetObjectFromName(v54);
            if v56 then
                v55 = v56.TreasureMap;
            end;
        end;
        return v54 and v55 and v21[v54] and v21[v54]:Clone() or v21[v19]:Clone(), v55 or v26, v54;
    end;
    v0.GetNests = function() --[[ Line: 172 ]] --[[ Name: GetNests ]]
        -- upvalues: v32 (copy)
        return v32;
    end;
    v0.GetClosest = function(_) --[[ Line: 176 ]] --[[ Name: GetClosest ]]
        -- upvalues: v0 (copy), v29 (copy)
        local v59 = v0.GetNests();
        if not v59 then
            return;
        elseif not v29.PrimaryPart then
            return;
        else
            local v60 = nil;
            local v61 = 9000000000;
            for _, v63 in pairs(v59) do
                local l_Magnitude_0 = (v29.PrimaryPart.Position - v63.CFrame.Position).Magnitude;
                if l_Magnitude_0 < v61 then
                    v60 = v63;
                    v61 = l_Magnitude_0;
                end;
            end;
            return v60;
        end;
    end;
    local function v75(v65, v66) --[[ Line: 201 ]] --[[ Name: createNest ]]
        -- upvalues: v57 (copy), l_CollectionService_0 (copy), v14 (copy), l_Eggs_0 (copy), v32 (copy), v8 (copy), v20 (copy), v9 (copy), v43 (copy), v52 (copy), v31 (ref), v10 (copy), v17 (copy), v34 (copy), v29 (copy), v35 (ref), l_ContentProvider_0 (copy), v12 (copy), v21 (copy)
        local v67, v68, v69 = v57(v66);
        if v69 then
            v67:SetAttribute("SpecialNest", true);
        end;
        v67:SetPrimaryPartCFrame(v65.Nest.Value);
        l_CollectionService_0:AddTag(v67, "Structure");
        v14.new(v67, {
            ObjectType = "EggNest", 
            ObjectValue = v66
        });
        v67.Parent = l_Eggs_0:WaitForChild("ActiveNodes");
        v32[v67] = {
            Model = v67, 
            CFrame = v65.Nest.Value
        };
        local l_Position_0 = v67.EggModel.PrimaryPart.Position;
        local v71 = nil;
        local v72 = nil;
        v71 = v8.new(v67.EggModel, {
            NodeType = "Eggs", 
            Local = true, 
            IsValentines = v69, 
            NestValue = v66, 
            RequiredBoosts = v69 and 3 or v20.NestBoostsRequired or 3, 
            OnHarvest = function() --[[ Line: 233 ]] --[[ Name: OnHarvest ]]
                -- upvalues: v9 (ref), v68 (copy), l_Position_0 (copy), v43 (ref), v65 (copy), v52 (ref), v67 (copy), v71 (ref), v32 (ref), v31 (ref), v72 (ref), v10 (ref)
                v9.new({
                    Name = v68, 
                    Amount = 1
                }, l_Position_0, function() --[[ Line: 234 ]]
                    -- upvalues: v43 (ref), v65 (ref), v52 (ref), v67 (ref), v71 (ref), v32 (ref), v31 (ref)
                    v43(v65.Name, function() --[[ Line: 235 ]]
                        -- upvalues: v52 (ref), v67 (ref), v71 (ref), v32 (ref), v31 (ref)
                        task.spawn(v52, v67, function() --[[ Line: 237 ]]
                            -- upvalues: v67 (ref), v71 (ref)
                            v67:Destroy();
                            if v71.Destroy then
                                v71:Destroy();
                            end;
                        end);
                        v32[v67] = nil;
                        if v31 == v67 then
                            v31 = nil;
                        end;
                    end);
                end, true, 1000);
                if v72 then
                    v9.new({
                        Name = v72.Name, 
                        Amount = v72.Amount
                    }, l_Position_0, function() --[[ Line: 253 ]]
                        -- upvalues: v10 (ref)
                        v10.GetRemoteFunction("GiveExtraNestDropRemote"):InvokeServer();
                    end, true, 1000);
                end;
            end, 
            OnStarted = function() --[[ Line: 259 ]] --[[ Name: OnStarted ]]
                -- upvalues: v17 (ref), v34 (ref), v65 (copy), v72 (ref)
                v17.StartedHarvestingEgg = true;
                local v73, v74 = v34:InvokeServer(v65.Name);
                if v73 then
                    v72 = v74;
                end;
            end, 
            CheckBeforeRun = function() --[[ Line: 268 ]] --[[ Name: CheckBeforeRun ]]
                -- upvalues: v29 (ref), v68 (copy)
                if not v29:_getItemIntValue(v68) then
                    return;
                else
                    return true;
                end;
            end
        });
        if not v35 then
            v35 = true;
            l_ContentProvider_0:PreloadAsync(v12.ToList(v21));
        end;
        return v67, v71;
    end;
    local function _(v76) --[[ Line: 288 ]] --[[ Name: spawnEgg ]]
        -- upvalues: v7 (copy), v75 (copy), v31 (ref)
        local l_FirstChild_0 = v7.Eggs:FindFirstChild((tostring(v76.Value)));
        if not l_FirstChild_0 then
            return;
        else
            local v78, v79 = v75(l_FirstChild_0, v76);
            v31 = v78;
            return v78, v79;
        end;
    end;
    task.spawn(function() --[[ Line: 304 ]]
        -- upvalues: v29 (copy), v7 (copy), v75 (copy), v31 (ref)
        for _, v82 in pairs(v29.SettingsFolder:WaitForChild("CurrentEggs"):GetChildren()) do
            if tonumber(v82.Name) then
                local v83 = nil;
                local v84 = nil;
                do
                    local l_v83_0, l_v84_0 = v83, v84;
                    v82:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 309 ]]
                        -- upvalues: l_v84_0 (ref), l_v83_0 (ref), v82 (copy), v7 (ref), v75 (ref), v31 (ref)
                        task.wait();
                        if l_v84_0 then
                            if l_v84_0.Destroy then
                                l_v84_0:Destroy();
                            end;
                            l_v84_0 = nil;
                        end;
                        if l_v83_0 then
                            if not l_v83_0:GetAttribute("Hiding") then
                                l_v83_0:Destroy();
                            end;
                            l_v83_0 = nil;
                        end;
                        local l_v82_0 = v82;
                        local l_FirstChild_1 = v7.Eggs:FindFirstChild((tostring(l_v82_0.Value)));
                        local v89, v90;
                        if not l_FirstChild_1 then
                            v89 = nil;
                            v90 = nil;
                        else
                            local v91, v92 = v75(l_FirstChild_1, l_v82_0);
                            v31 = v91;
                            v89 = v91;
                            v90 = v92;
                        end;
                        l_v83_0 = v89;
                        l_v84_0 = v90;
                    end);
                    v82:GetAttributeChangedSignal("TreasureMapNest"):Connect(function() --[[ Line: 325 ]]
                        -- upvalues: l_v84_0 (ref), l_v83_0 (ref), v82 (copy), v7 (ref), v75 (ref), v31 (ref)
                        task.wait();
                        if l_v84_0 then
                            l_v84_0:Destroy();
                            l_v84_0 = nil;
                        end;
                        if l_v83_0 then
                            if not l_v83_0:GetAttribute("Hiding") then
                                l_v83_0:Destroy();
                            end;
                            l_v83_0 = nil;
                        end;
                        local l_v82_1 = v82;
                        local l_FirstChild_2 = v7.Eggs:FindFirstChild((tostring(l_v82_1.Value)));
                        local v95, v96;
                        if not l_FirstChild_2 then
                            v95 = nil;
                            v96 = nil;
                        else
                            local v97, v98 = v75(l_FirstChild_2, l_v82_1);
                            v31 = v97;
                            v95 = v97;
                            v96 = v98;
                        end;
                        l_v83_0 = v95;
                        l_v84_0 = v96;
                        for _, v100 in l_v83_0.Base:GetChildren() do
                            if v100.ClassName == "ParticleEmitter" then
                                v100:Emit(v100:GetAttribute("Emit") or 1);
                            elseif v100.ClassName == "Sound" then
                                v100:Play();
                            end;
                        end;
                    end);
                    task.spawn(function() --[[ Line: 346 ]]
                        -- upvalues: l_v83_0 (ref), l_v84_0 (ref), v82 (copy), v7 (ref), v75 (ref), v31 (ref)
                        local l_v82_2 = v82;
                        local l_FirstChild_3 = v7.Eggs:FindFirstChild((tostring(l_v82_2.Value)));
                        local v103, v104;
                        if not l_FirstChild_3 then
                            v103 = nil;
                            v104 = nil;
                        else
                            local v105, v106 = v75(l_FirstChild_3, l_v82_2);
                            v31 = v105;
                            v103 = v105;
                            v104 = v106;
                        end;
                        l_v83_0 = v103;
                        l_v84_0 = v104;
                    end);
                end;
            end;
        end;
    end);
    return v0;
end;