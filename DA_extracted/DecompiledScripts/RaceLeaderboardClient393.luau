local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("TimeUtils");
local _ = l_Sonar_0("RemoteUtils");
local v5 = l_Sonar_0("GameUtils");
local v6 = l_Sonar_0("Maid");
local _ = l_Sonar_0("ContextualUtils");
local _ = l_Sonar_0("PlayerWrapper");
local v9 = l_Sonar_0("PlayerUtils");
local v10 = l_Sonar_0("ViewportUtils");
local v11 = l_Sonar_0("MinigameService");
local v12 = l_Sonar_0("GuiUtils");
local _ = l_Sonar_0("Constants");
local v14 = {
    "FlyingRace", 
    "GroundRace"
};
local v15 = {
    [1] = {
        TextColor = Color3.fromRGB(255, 221, 70), 
        TextStrokeColor = Color3.fromRGB(91, 77, 0), 
        LayoutOrder = 2, 
        Name = "1st", 
        UIScale = 1
    }, 
    [2] = {
        TextColor = Color3.fromRGB(215, 215, 215), 
        TextStrokeColor = Color3.fromRGB(83, 83, 83), 
        LayoutOrder = 1, 
        Name = "2nd", 
        UIScale = 0.9
    }, 
    [3] = {
        TextColor = Color3.fromRGB(173, 111, 69), 
        TextStrokeColor = Color3.fromRGB(86, 37, 29), 
        LayoutOrder = 3, 
        Name = "3rd", 
        UIScale = 0.8
    }, 
    Other = {
        TextColor = Color3.fromRGB(189, 178, 217), 
        TextStrokeColor = Color3.fromRGB(48, 31, 84), 
        LayoutOrder = 3, 
        UIScale = 0.8
    }
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_Sonar_0("PlayerWrapper").GetClient();
local v18 = v5.GetWorkspaceInteraction("Races");
for _, v20 in pairs(v14) do
    local v21 = v11.GetMinigameDataFolder(v20);
    local v22 = {};
    local l_LeaderboardGui_0 = v18[v20]:WaitForChild("LeaderboardGui");
    v12.ParentToWorkspaceGui(l_LeaderboardGui_0);
    local function v34(v24) --[[ Line: 69 ]] --[[ Name: createEntry ]]
        -- upvalues: v6 (copy), l_LeaderboardGui_0 (copy), v15 (copy), l_LocalPlayer_0 (copy), v9 (copy), v3 (copy), v10 (copy), v22 (copy)
        local v25 = v6.new();
        local v26 = l_LeaderboardGui_0.ContainerFrame.ScrollingFrame.Default:Clone();
        local function v30() --[[ Line: 74 ]] --[[ Name: setPositionLabel ]]
            -- upvalues: v24 (copy), v15 (ref), v26 (copy)
            local v27 = tonumber(v24.Name);
            local v28 = v15[v27] or v15.Other;
            local v29 = v28.Name or v27 .. "th";
            v26.PositionLabel.Text = v29;
            v26.PositionLabel.TextColor3 = v28.TextColor;
            v26.PositionLabel.UIStroke.Color = v28.TextStrokeColor;
            v26.LayoutOrder = v27;
        end;
        v25:GiveTask(v24:GetPropertyChangedSignal("Name"):Connect(v30));
        local v31 = tonumber(v24.Name);
        local v32 = v15[v31] or v15.Other;
        local v33 = v32.Name or v31 .. "th";
        v26.PositionLabel.Text = v33;
        v26.PositionLabel.TextColor3 = v32.TextColor;
        v26.PositionLabel.UIStroke.Color = v32.TextStrokeColor;
        v26.LayoutOrder = v31;
        v26.BackgroundColor3 = v24:GetAttribute("UserId") == l_LocalPlayer_0.UserId and Color3.fromRGB(90, 217, 21) or v26.BackgroundColor3;
        v26.PlayerLabel.Text = v24:GetAttribute("Player");
        v26.PlayerImageLabel.Image = v9.GetUserThumbnail(v24:GetAttribute("UserId"), Enum.ThumbnailType.HeadShot);
        v26.TimeLabel.Text = v3.FormatString(v24:GetAttribute("Time"));
        v26.DragonLabel.Image = "";
        v25:GiveTask(v10.CreateDragonViewport(v26.DragonLabel, {
            Species = v24:GetAttribute("Species"), 
            Age = "Elder", 
            NoShadow = true
        }));
        v26.Visible = true;
        v26.Parent = l_LeaderboardGui_0.ContainerFrame.ScrollingFrame;
        v25:GiveTask(v26);
        v22[v24] = v25;
        l_LeaderboardGui_0.ContainerFrame.EmptyLabel.Visible = false;
    end;
    local function v36(v35) --[[ Line: 110 ]] --[[ Name: removeEntry ]]
        -- upvalues: v22 (copy)
        if v22[v35] then
            v22[v35]:Destroy();
            v22[v35] = nil;
        end;
    end;
    v21.Leaderboard.ChildAdded:Connect(v34);
    v21.Leaderboard.ChildRemoved:Connect(v36);
    for _, v38 in pairs(v21.Leaderboard:GetChildren()) do
        v34(v38);
    end;
end;
return v0;