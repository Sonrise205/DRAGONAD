local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v4 = l_Sonar_0("DisplayUtils");
local v5 = l_Sonar_0("DragonService");
local v6 = l_Sonar_0("FormatNumber");
local v7 = l_Sonar_0("GuiManager");
local v8 = l_Sonar_0("GuiUtils");
local v9 = l_Sonar_0("PromptClient");
local v10 = l_Sonar_0("RemoteUtils");
local v11 = l_Sonar_0("StorageUtils");
local v12 = l_Sonar_0("TitlesService");
local v13 = l_Sonar_0("Constants");
local v14 = l_Sonar_0(v11.Get("EventEggLeaderboardRewards"));
local l_CosmeticTraits_0 = l_Sonar_0(v11.Get("Genetics")).CosmeticTraits;
local l_Audio_0 = l_ReplicatedStorage_0.Assets.Audio;
local v17 = l_Sonar_0("PlayerWrapper").GetClient();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local function v21() --[[ Line: 27 ]] --[[ Name: getLeaderboardPosition ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy)
    for _, v20 in l_ReplicatedStorage_0:WaitForChild("EventEggsCollectedLeaderboard"):GetChildren() do
        if v20.Value == l_LocalPlayer_0.UserId then
            return (tonumber(v20.Name));
        end;
    end;
end;
local _ = function() --[[ Line: 35 ]] --[[ Name: init ]]
    -- upvalues: v7 (copy), v17 (copy), v13 (copy), v21 (copy), v9 (copy), v10 (copy), l_Audio_0 (copy), v6 (copy), v8 (copy), v14 (copy), v12 (copy), v5 (copy), l_CosmeticTraits_0 (copy), v4 (copy)
    while task.wait(1) and v7.MainFrameOpen do

    end;
    local l_ClaimedEggLeaderboardReward_0 = v17.PlayerData.HalloweenEvent2025:FindFirstChild("ClaimedEggLeaderboardReward");
    if not l_ClaimedEggLeaderboardReward_0 or l_ClaimedEggLeaderboardReward_0.Value then
        return;
    elseif v13.InTutorial then
        return;
    else
        local v23 = v21();
        if v23 then
            v9.Prompt({
                Type = "EggLeaderboardReward", 
                Run = function() --[[ Line: 55 ]] --[[ Name: Run ]]
                    -- upvalues: v10 (ref), l_Audio_0 (ref)
                    v10.GetRemoteFunction("ClaimEventLeaderboardReward"):InvokeServer();
                    l_Audio_0.Relic:Play();
                    return true;
                end, 
                Cancel = function() --[[ Line: 60 ]] --[[ Name: Cancel ]]
                    return true;
                end, 
                Setup = function(v24, _) --[[ Line: 63 ]] --[[ Name: Setup ]]
                    -- upvalues: v6 (ref), v23 (copy), v8 (ref), v14 (ref), v12 (ref), v5 (ref), l_CosmeticTraits_0 (ref), v4 (ref), v13 (ref)
                    v24.RankLabel.Text = v6.GetOrdinalOfNumber(v23);
                    v8.CreateDropShadowLabel(v24.RankLabel);
                    for _, v27 in v24.Frame:GetChildren() do
                        if v27:IsA("ImageButton") then
                            local v28 = nil;
                            for _, v30 in v14 do
                                if v30.Threshold == tonumber(v27.Name) then
                                    v28 = v30;
                                end;
                            end;
                            if v28.ItemType == "Title" then
                                local v31 = v12.GetTitleFromName(v28.Data);
                                v12.AddTitleDataToLabel(v27.TitleNameLabel.UpperLabel, v31);
                                v27.TitleNameLabel.Text = v28.Data;
                                v27.TitleNameLabel.UpperLabel.Text = v27.TitleNameLabel.Text;
                            elseif v28.ItemType == "Dragon" then
                                local v32 = v5.GetSpeciesFromName(v28.Data.Species);
                                local v33 = l_CosmeticTraits_0[v28.Data.CosmeticTrait or ""];
                                v27.NameLabel.Text = v4.GetDisplayName(v28.Data.Species, v32);
                                v27.NameLabel.UpperLabel.Text = v27.NameLabel.Text;
                                local l_TextColor_0 = v32.Rarity.TextColor;
                                local l_TextStrokeColor_0 = v32.Rarity.TextStrokeColor;
                                v27.NameLabel.TextColor3 = l_TextStrokeColor_0;
                                v27.NameLabel.UpperLabel.TextColor3 = l_TextColor_0;
                                v27.NameLabel.TextStrokeColor3 = l_TextStrokeColor_0;
                                v27.NameLabel.UpperLabel.TextStrokeColor3 = l_TextStrokeColor_0;
                                v27.ItemLabel.HoverUpLabel.Image = string.format(v13.AssetString, v32.Image);
                                v27.CosmeticTrait.Image = v33 and v33.Image or "";
                            end;
                            v27.Visible = v23 <= tonumber(v27.Name);
                        end;
                    end;
                end
            });
        end;
        return;
    end;
end;
return v0;