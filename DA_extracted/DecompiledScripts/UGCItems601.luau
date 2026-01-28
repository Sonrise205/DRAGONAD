local l_AvatarEditorService_0 = game:GetService("AvatarEditorService");
local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_InsertService_0 = game:GetService("InsertService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("Table");
local v6 = l_Sonar_0("Constants");
local v7 = l_RunService_0:IsServer();
local v8 = {
    {
        ItemId = 14978831251, 
        AffectedDragons = {
            "Khepera"
        }, 
        Modifiers = {
            GrowthTime = -600, 
            HungerRate = -1
        }, 
        DisplayRenderScale = 1
    }, 
    {
        ItemId = 14978769739, 
        AffectedDragons = {
            "Yulereinn"
        }, 
        Modifiers = {
            FlySpeed = 3, 
            WalkSpeed = 3
        }
    }, 
    {
        ItemId = 14978775367, 
        AffectedDragons = {
            "Scrawei"
        }, 
        Modifiers = {
            Health = 150
        }
    }, 
    {
        ItemId = 15027066866, 
        AffectedDragons = {
            "Mother Dragon"
        }, 
        Modifiers = {
            GrowthTime = -1800, 
            ExpBoost = 10
        }
    }, 
    {
        ItemId = 15355900574, 
        AffectedDragons = {
            "Mother Dragon"
        }, 
        Modifiers = {
            FlySpeed = 4, 
            WalkSpeed = 4
        }
    }, 
    {
        ItemId = {
            15031207727, 
            16800463178, 
            16800476227, 
            16800489667
        }, 
        AffectedDragons = {
            "Veidreki"
        }, 
        Modifiers = {
            BreathDamage = 5
        }
    }, 
    {
        ItemId = {
            15031204341, 
            16800468417, 
            16800494465, 
            16800483165
        }, 
        AffectedDragons = {
            "Veidreki"
        }, 
        Modifiers = {
            Health = 100
        }, 
        DisplayRenderScale = 1
    }, 
    {
        ItemId = 15037397403, 
        AffectedDragons = {
            "Taihoa"
        }, 
        Modifiers = {
            Health = 50
        }
    }, 
    {
        ItemId = 15037387542, 
        AffectedDragons = {
            "Taihoa"
        }, 
        Modifiers = {
            BreathCapacity = 2, 
            BreathDamage = 5
        }
    }, 
    {
        ItemId = {
            15037287166, 
            15355592346
        }, 
        AffectedDragons = {
            "Saurium"
        }, 
        Modifiers = {
            BreathCapacity = 1, 
            BreathDamage = 5
        }
    }, 
    {
        ItemId = 15037273058, 
        AffectedDragons = {
            "Glacegar"
        }, 
        Modifiers = {
            BiteDamage = 50, 
            BiteCooldown = -1
        }
    }, 
    {
        ItemId = 15041146440, 
        AffectedDragons = {
            "Zinthros"
        }, 
        Modifiers = {
            GrowthTime = -1800, 
            ExpBoost = 10
        }
    }, 
    {
        ItemId = 15047763921, 
        AffectedDragons = {
            "Paladianos"
        }, 
        Modifiers = {
            FlySpeed = 2, 
            WalkSpeed = 2
        }
    }, 
    {
        ItemId = 15050616759, 
        AffectedDragons = {
            "Dummy"
        }, 
        Modifiers = {
            FlySpeed = 3, 
            WalkSpeed = 3
        }
    }, 
    {
        ItemId = 15862440323, 
        AffectedDragons = {
            "Paladianos"
        }, 
        Modifiers = {
            Health = 100
        }
    }, 
    {
        ItemId = 15861475404, 
        AffectedDragons = {
            "Paladianos"
        }, 
        Modifiers = {
            ExpBoost = 10
        }
    }, 
    {
        ItemId = 15861530015, 
        AffectedDragons = {
            "Oroalas"
        }, 
        Modifiers = {
            Health = 100
        }
    }, 
    {
        ItemId = 15861541267, 
        AffectedDragons = {
            "Oroalas"
        }, 
        Modifiers = {
            ExpBoost = 10
        }
    }, 
    {
        ItemId = 15861512571, 
        AffectedDragons = {
            "Ladonix"
        }, 
        Modifiers = {
            Health = 100
        }
    }, 
    {
        ItemId = 15861506630, 
        AffectedDragons = {
            "Ladonix"
        }, 
        Modifiers = {
            ExpBoost = 10
        }
    }, 
    {
        ItemId = {
            16468031648, 
            {
                ItemId = 18305963886
            }, 
            {
                ItemId = 18305949171
            }
        }, 
        AffectedDragons = {
            "Fulong"
        }, 
        Modifiers = {
            FlySpeed = 10
        }
    }, 
    {
        ItemId = 17105857723, 
        AffectedDragons = {
            "Gaulyra"
        }, 
        Modifiers = {
            ExpBoost = 10, 
            Health = 500, 
            WalkSpeed = 5
        }
    }, 
    {
        ItemId = 17746518778, 
        AffectedDragons = {
            "Cybernid"
        }, 
        Modifiers = {
            FlySpeed = 3, 
            Health = 500
        }
    }, 
    {
        ItemId = 17746507263, 
        AffectedDragons = {
            "Cybernid"
        }, 
        Modifiers = {
            ExpBoost = 10, 
            HungerRate = -1
        }
    }, 
    {
        ItemId = 17746414568, 
        AffectedDragons = {
            "Xerthos"
        }, 
        Modifiers = {
            BiteDamage = 50, 
            BreathCapacity = 5, 
            BreathDamage = 10
        }
    }, 
    {
        ItemId = {
            18910405160, 
            74083090249752, 
            83630759675762, 
            117515566178429, 
            118100874196047, 
            138801570807019, 
            80190547165078
        }, 
        AffectedDragons = {
            "Quahtona"
        }, 
        Modifiers = {
            FlySpeed = 6, 
            HungerRate = -1.5
        }
    }, 
    {
        ItemId = 113669419352619, 
        AffectedDragons = {
            "Stellaris"
        }, 
        Modifiers = {
            FlySpeed = 5, 
            Health = 250, 
            GrowthTime = -2400
        }
    }
};
local v9 = {
    Items = {}
};
local function v13(v10) --[[ Line: 280 ]] --[[ Name: getItemCategory ]]
    -- upvalues: v6 (copy)
    for v11, v12 in pairs(v6.UGCShop.AccessoryCategories) do
        if table.find(v12.AccessoryTypes, v10) then
            return v11;
        end;
    end;
    return "Head";
end;
v9.MeshIdsToItem = {};
v9.Loaded = false;
local v14 = {};
local v15 = 0;
for v16, v17 in ipairs(v8) do
    local l_ipairs_0 = ipairs;
    local v19 = typeof(v17.ItemId) == "table" and v17.ItemId or {
        v17.ItemId
    };
    for _, v21 in l_ipairs_0(v19) do
        v15 = v15 + 1;
        v9.Items[v15] = v5.Copy(v17);
        if typeof(v21) == "table" then
            v9.Items[v15].New = v21.New;
            v21 = v21.ItemId;
        end;
        v9.Items[v15].ItemId = v21;
        v9.Items[v15].Index = v15;
        v9.Items[v15].EntryIndex = v16;
        table.insert(v14, v21);
    end;
end;
task.defer(function() --[[ Line: 313 ]]
    -- upvalues: l_AvatarEditorService_0 (copy), v14 (copy), v7 (copy), l_InsertService_0 (copy), v9 (copy), v13 (copy)
    local v22 = nil;
    local v23 = false;
    repeat
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 337 ]]
            -- upvalues: v22 (ref), l_AvatarEditorService_0 (ref), v14 (ref)
            v22 = l_AvatarEditorService_0:GetBatchItemDetails(v14, 1);
        end);
        if not l_status_0 then
            if not v23 then
                v23 = true;
                warn("UGCItems Failed To Get BatchItemDetails, trying again: ", l_result_0);
            end;
            task.wait(1);
        end;
    until l_status_0;
    local v26 = tick();
    for v27, v28 in ipairs(v22) do
        if v7 then
            repeat
                local l_status_1, l_result_1 = pcall(l_InsertService_0.LoadAsset, l_InsertService_0, v28.Id);
                if l_status_1 and l_result_1 then
                    local v31 = l_result_1:GetChildren()[1];
                    if not v28.Name then
                        warn("ItemDetails returned no Name field", v31, "/", v28.Id, "/", v28);
                        v28.Name = v31.Name;
                    end;
                    v31.Name = v28.Name;
                    v31.Parent = script;
                    v9.Items[v27].Accessory = v31;
                    l_result_1:Destroy();
                else
                    task.wait(1);
                end;
            until l_status_1;
        else
            v9.Items[v27].Accessory = script:WaitForChild(v28.Name, 9000000000);
        end;
        v9.Items[v27].Index = v27;
        v9.Items[v27].Category = v13(v28.AssetType);
        v9.Items[v27].ItemDetails = v28;
    end;
    if v7 then
        print("UGCItems Inserted / Took: ", tick() - v26);
    end;
    local v32 = {};
    for _, v34 in ipairs(v9.Items) do
        local l_MeshId_0 = v34.Accessory.Handle:FindFirstChildOfClass("SpecialMesh").MeshId;
        local l_TextureId_0 = v34.Accessory.Handle:FindFirstChildOfClass("SpecialMesh").TextureId;
        v34.MeshId = l_MeshId_0;
        v34.TextureId = l_TextureId_0;
        v32[l_MeshId_0 .. "_" .. l_TextureId_0] = v34;
    end;
    v9.MeshIdsToItem = v32;
    v9.Loaded = true;
end);
return v9;