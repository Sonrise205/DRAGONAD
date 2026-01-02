local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("ContextualUtils");
local v4 = l_Sonar_0("DisplayUtils");
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("NotificationsClient");
local v8 = l_Sonar_0("PromptClient");
local v9 = l_Sonar_0("RemoteUtils");
local v10 = l_Sonar_0("WorldService");
local v11 = l_Sonar_0("Constants");
local v12 = {
    Success = function() --[[ Line: 21 ]]
        return "A special nest has been revealed!";
    end, 
    Lead = function() --[[ Line: 24 ]]
        return "Use Clue Nodes to find the special nest!";
    end, 
    InvalidWorld = function() --[[ Line: 27 ]]
        return "You can't use this here!";
    end, 
    AlreadyUsed = function() --[[ Line: 30 ]]
        return "You have already used a Treasure Map in this world!";
    end, 
    Busy = function() --[[ Line: 33 ]]
        return "You can't use a Treasure Map right now!";
    end
};
local v13 = l_Sonar_0("PlayerWrapper").GetClient();
local v14 = false;
local v15 = nil;
local function v16() --[[ Line: 48 ]] --[[ Name: clean ]]
    -- upvalues: v15 (ref), v3 (copy)
    if v15 then
        v3.SetGuiWorldspacePointTo();
        v15:Destroy();
        v15 = nil;
    end;
end;
local function v24() --[[ Line: 57 ]] --[[ Name: LeadToClueNode ]]
    -- upvalues: v15 (ref), v13 (copy), v6 (copy), v3 (copy), v7 (copy), v12 (copy), v11 (copy), v16 (copy)
    if v15 then
        return;
    else
        local v17 = {};
        for _, v19 in workspace.Interactions.Nodes.Clues:GetChildren() do
            if next(v19:GetChildren()) then
                table.insert(v17, v19);
            end;
        end;
        local v20 = v13.PrimaryPart and v13.PrimaryPart.Position or Vector3.new(0, 0, 0, 0);
        table.sort(v17, function(v21, v22) --[[ Line: 71 ]]
            -- upvalues: v20 (copy)
            return (v20 - v21.Position).Magnitude < (v20 - v22.Position).Magnitude;
        end);
        local v23 = v17[1];
        if not v23 then
            return;
        else
            v15 = v6.new();
            v3.SetGuiWorldspacePointTo(v23.Position);
            v7.Notify({
                Message = v12.Lead(), 
                Type = "TreasureMapLead", 
                Preset = "Green", 
                KeepVisible = true
            });
            v15:GiveTask(v11.UseClueNodeSignal:Connect(v16));
            v15:GiveTask(v11.HarvestNodeChangedSignal:Connect(v16));
            return;
        end;
    end;
end;
v0.CanUseTreasureMap = function() --[[ Line: 98 ]] --[[ Name: CanUseTreasureMap ]]
    -- upvalues: v14 (ref), v13 (copy), v10 (copy)
    if v14 then
        return "Busy";
    else
        local l_TreasureMap_0 = v13.PlayerData.Worlds[v10.GetWorldName()]:FindFirstChild("TreasureMap");
        if not l_TreasureMap_0 then
            return "InvalidWorld";
        elseif l_TreasureMap_0.Value ~= "" then
            return "AlreadyUsed";
        else
            return true;
        end;
    end;
end;
v0.UseTreasureMap = function(v26) --[[ Line: 117 ]] --[[ Name: UseTreasureMap ]]
    -- upvalues: v0 (copy), v8 (copy), v14 (ref), v9 (copy), v7 (copy), v12 (copy), v24 (copy), v4 (copy), v5 (copy)
    local v27 = v0.CanUseTreasureMap();
    if v27 == true then
        v8.Prompt({
            Type = "YesNo", 
            Run = function() --[[ Line: 122 ]] --[[ Name: Run ]]
                -- upvalues: v14 (ref), v9 (ref), v26 (copy), v7 (ref), v12 (ref), v24 (ref)
                v14 = true;
                task.spawn(function() --[[ Line: 124 ]]
                    -- upvalues: v9 (ref), v26 (ref), v7 (ref), v12 (ref), v24 (ref), v14 (ref)
                    if v9.GetRemoteEvent("UseTreasureMapRemote"):InvokeServer(v26) then
                        v7.Notify({
                            Message = v12.Success(), 
                            Type = "TreasureMapSuccess", 
                            Preset = "Green", 
                            KeepVisible = true
                        });
                        v24();
                    end;
                    v14 = false;
                end);
                return true;
            end, 
            Cancel = function() --[[ Line: 139 ]] --[[ Name: Cancel ]]
                return true;
            end, 
            Setup = function(v28) --[[ Line: 142 ]] --[[ Name: Setup ]]
                -- upvalues: v4 (ref), v26 (copy), v5 (ref)
                v28.DescriptionLabel.Text = string.format("Use %s?", v4.GetDisplayName(v26, v5.GetObjectFromName(v26)));
                v28.Header.HeaderText.Text = "TREASURE MAP";
                v28.Header.HeaderText.UpperLabel.Text = v28.Header.HeaderText.Text;
            end
        });
        return;
    else
        v7.Notify({
            Message = v12[v27] and v12[v27]() or "", 
            Type = "TreasureMapIssue", 
            Preset = "Red"
        });
        return;
    end;
end;
local l_TreasureMap_1 = v13.PlayerData.Worlds[v10.GetWorldName()]:FindFirstChild("TreasureMap");
if l_TreasureMap_1 and l_TreasureMap_1.Value ~= "" then
    if v11.HadIntro then
        v24();
    else
        v11.HadIntroSignal:Connect(function() --[[ Line: 166 ]]
            -- upvalues: v24 (copy)
            task.defer(v24);
        end);
    end;
end;
return v0;