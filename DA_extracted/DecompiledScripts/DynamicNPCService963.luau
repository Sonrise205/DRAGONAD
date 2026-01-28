local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("DataUtils");
local v4 = l_Sonar_0("GameUtils");
local v5 = l_Sonar_0("PlayerWrapper");
local v6 = l_Sonar_0("StorageUtils");
local v7 = l_Sonar_0("TimeUtils");
local v8 = l_Sonar_0("WorldService");
local v9 = game:GetService("RunService"):IsServer();
local v10 = l_Sonar_0(v6.Get("Quests"));
local v11 = l_Sonar_0(game.ReplicatedStorage.Storage.DynamicNPCs.DynamicNPCs);
local v12 = {
    Stranger = 0, 
    Friend = 1000, 
    Trusted = 2500, 
    Esteemed = 4500, 
    Legend = 7500
};
local v13 = {};
for v14 in v12 do
    table.insert(v13, v14);
end;
table.sort(v13, function(v15, v16) --[[ Line: 39 ]]
    -- upvalues: v12 (copy)
    return v12[v15] < v12[v16];
end);
v0.GetStandingFromBond = function(v17) --[[ Line: 43 ]] --[[ Name: GetStandingFromBond ]]
    -- upvalues: v13 (copy), v12 (copy)
    local v18 = v13[1];
    for _, v20 in v13 do
        if v17 >= v12[v20] then
            v18 = v20;
        else
            break;
        end;
    end;
    return v18;
end;
v0.GetStanding = function(v21, v22) --[[ Line: 55 ]] --[[ Name: GetStanding ]]
    -- upvalues: v0 (copy)
    return v0.GetStandingFromBond(v0.GetBond(v21, v22));
end;
v0.UpdateStandingBar = function(v23, v24, v25) --[[ Line: 59 ]] --[[ Name: UpdateStandingBar ]]
    -- upvalues: v0 (copy), l_ReplicatedStorage_0 (copy)
    local v26 = v0.GetBond(v23, v24);
    local v27 = v0.GetStanding(v23, v24);
    local v28 = v0.Standings[v27];
    local v29 = v0.IndexedStandings[(table.find(v0.IndexedStandings, v27) or 0) + 1];
    local v30 = v29 and v0.Standings[v29] or v0.MaxBond;
    local l_MoveBar_0 = v25:WaitForChild("MoveBar");
    local l_UIGradient_0 = l_MoveBar_0:FindFirstChildOfClass("UIGradient");
    if l_UIGradient_0 then
        l_UIGradient_0:Destroy();
    end;
    l_ReplicatedStorage_0.Assets.Gradients.Standings[v27]:Clone().Parent = l_MoveBar_0;
    local l_StandingLabel_0 = v25:FindFirstChild("StandingLabel");
    if l_StandingLabel_0 then
        l_StandingLabel_0.Text = v27;
    end;
    v25.MoveBar.Size = UDim2.fromScale(math.clamp((v26 - v28) / (v30 - v28), 0, 1), 1);
end;
v0.GetAll = function() --[[ Line: 85 ]] --[[ Name: GetAll ]]
    -- upvalues: v11 (copy)
    return v11.NPCs;
end;
v0.GetByName = function(v34) --[[ Line: 89 ]] --[[ Name: GetByName ]]
    -- upvalues: v11 (copy)
    return v11.NPCs[v34];
end;
v0.GetNPCDataFolder = function(v35, v36) --[[ Line: 93 ]] --[[ Name: GetNPCDataFolder ]]
    return v35.DynamicNPCData[v36];
end;
v0.GetAmountForInteraction = function(v37, v38) --[[ Line: 97 ]] --[[ Name: GetAmountForInteraction ]]
    -- upvalues: v11 (copy)
    v37 = v11.Interactions[v37];
    if type(v37) == "table" then
        return v37[v38];
    else
        return v37;
    end;
end;
v0.HasCompletedInteraction = function(v39, v40, v41) --[[ Line: 106 ]] --[[ Name: HasCompletedInteraction ]]
    -- upvalues: v0 (copy)
    return v0.GetInteractionValue(v39, v40, v41).Value;
end;
v0.GetInteractionValue = function(v42, v43, v44) --[[ Line: 110 ]] --[[ Name: GetInteractionValue ]]
    -- upvalues: v0 (copy)
    return v0.GetNPCDataFolder(v42, v43).Interactions[v44];
end;
v0.GetBondValue = function(v45, v46) --[[ Line: 114 ]] --[[ Name: GetBondValue ]]
    -- upvalues: v0 (copy)
    return v0.GetNPCDataFolder(v45, v46).Bond;
end;
v0.GetBond = function(v47, v48) --[[ Line: 118 ]] --[[ Name: GetBond ]]
    -- upvalues: v0 (copy)
    if v0.GetByName(v48).ForceMaxBond then
        return 99999;
    else
        return v0.GetBondValue(v47, v48).Value;
    end;
end;
v0.IsShopUnlocked = function(v49, v50) --[[ Line: 127 ]] --[[ Name: IsShopUnlocked ]]
    -- upvalues: v0 (copy), v8 (copy)
    local v51 = v0.GetByName(v50);
    if not v51.Shop then
        return false;
    else
        if v51.Shop.RequireWorldsUnlocked then
            for _, v53 in v51.Shop.RequireWorldsUnlocked do
                if not v8.HasPlayerUnlockedWorld(v49.PlayerData, v53) then
                    return false;
                end;
            end;
        end;
        return true;
    end;
end;
v0.CanBondWithNPC = function(v54) --[[ Line: 143 ]] --[[ Name: CanBondWithNPC ]]
    -- upvalues: v0 (copy)
    return v0.GetByName(v54).BondPointsForFull;
end;
v0.AdjustBond = function(v55, v56, v57) --[[ Line: 148 ]] --[[ Name: AdjustBond ]]
    -- upvalues: v0 (copy), v7 (copy)
    local v58 = v0.GetNPCDataFolder(v55, v56);
    v58.Bond.Value = math.clamp(v58.Bond.Value + v57, 0, 99999);
    v58.BondTime.Value = v7.Get();
end;
v0.Init = function(_) --[[ Line: 154 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), v12 (copy), v13 (copy), v10 (copy), v11 (copy), v4 (copy), v5 (copy), v9 (copy), v7 (copy)
    v0.BondingLossPerDay = 1;
    v0.MaxLossFromDays = 1000;
    v0.MaxBond = 99999;
    v0.Standings = v12;
    v0.IndexedStandings = v13;
    local v60 = {};
    for v61, v62 in pairs(v10) do
        if v62.NPC then
            if not v60[v62.NPC] then
                v60[v62.NPC] = {};
            end;
            table.insert(v60[v62.NPC], v61);
            v62.StandingIncrease = v62.StandingIncrease or 150;
            v62.StandingLossAbandon = v62.StandingLossAbandon or 20;
        end;
    end;
    for v63, v64 in pairs(v11.NPCs) do
        v64.Quests = v60[v63] or nil;
    end;
    for _, v66 in pairs(v11.NPCs) do
        if v66.Shop then
            for v67, v68 in v66.Shop.Items do
                if not v68.LayoutOrder then
                    if v4.GetObjectFromName(v67).ProductId then
                        v68.LayoutOrder = -100;
                    elseif v68.Standing then
                        v68.LayoutOrder = v12[v68.Standing];
                    else
                        v68.LayoutOrder = 0;
                    end;
                end;
            end;
        end;
    end;
    v5.bindToPlayers(function(v69) --[[ Line: 201 ]]
        -- upvalues: v5 (ref), v9 (ref), v0 (ref), v7 (ref)
        local v70 = v5.getWrapperFromPlayer(v69);
        if not v70 then
            return;
        else
            if v9 then
                for _, v72 in pairs(v0.GetAll()) do
                    local l_Value_0 = v0.GetNPCDataFolder(v70, v72.Name).BondTime.Value;
                    if l_Value_0 ~= 0 then
                        local v74 = math.clamp(math.floor((v7.Get() - l_Value_0) / v7.DayCycle) * v0.BondingLossPerDay, 0, v0.MaxLossFromDays);
                        v0.AdjustBond(v70, v72.Name, -v74);
                    end;
                end;
            end;
            return;
        end;
    end);
end;
v0:Init();
if v3.DataTemplate then
    for _, v76 in pairs(v0.GetAll()) do
        local v77 = v3.CreateDataValueFromType("DynamicNPCs");
        v77.Name = v76.Name;
        v77.Parent = v3.DataTemplate.DynamicNPCs;
        if not v76.Quests then
            v77.Quest:Destroy();
        end;
    end;
end;
return v0;