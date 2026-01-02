local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v3 = l_Sonar_0("Button3D");
local v4 = l_Sonar_0("Dictionary");
local v5 = l_Sonar_0("GuiUtils");
local v6 = l_Sonar_0("Maid");
local v7 = l_Sonar_0("Mutex");
local v8 = l_Sonar_0("NotificationsClient");
local v9 = l_Sonar_0("TimeFormat");
local v10 = l_Sonar_0("TimeUtils");
local v11 = l_Sonar_0("WebsiteGameEventsService");
local v12 = l_Sonar_0("Constants");
local l_UpcomingEvents_0 = v5.GetPlayerGui().UpdateLogGui.ContainerFrame.UpcomingEvents;
local l_NoEvents_0 = l_UpcomingEvents_0.Inlay.NoEvents;
local v15 = v5.GetTemplate(l_UpcomingEvents_0.EventList.Default);
local v16 = {};
local v17 = {};
local function _() --[[ Line: 39 ]] --[[ Name: updateEventsFrameVisibility ]]
    -- upvalues: v4 (copy), v16 (copy), l_UpcomingEvents_0 (copy), l_NoEvents_0 (copy)
    local v18 = not v4.IsEmpty(v16);
    l_UpcomingEvents_0.Visible = v18;
    l_NoEvents_0.Visible = not v18;
end;
local function v28() --[[ Line: 45 ]] --[[ Name: updateAllEventLayoutOrders ]]
    -- upvalues: v4 (copy), v16 (copy), v11 (copy), l_UpcomingEvents_0 (copy)
    local v22 = v4.ValuesMap(v16, function(_, v21) --[[ Line: 47 ]]
        -- upvalues: v11 (ref)
        return v11.GetEventData(v21);
    end);
    table.sort(v22, function(v23, v24) --[[ Line: 51 ]]
        return v23.StartTime < v24.StartTime;
    end);
    for v25, v26 in v22 do
        local l_FirstChild_0 = l_UpcomingEvents_0.EventList:FindFirstChild(v26.Id);
        if l_FirstChild_0 then
            l_FirstChild_0.LayoutOrder = v25;
        end;
    end;
end;
local function v37(v29, v30) --[[ Line: 64 ]] --[[ Name: updateStartedState ]]
    -- upvalues: v11 (copy), v10 (copy)
    local v31 = v11.HasEventStarted(v29.Id);
    local v32 = v11.IsGoingToEvent(v29.Id);
    local v33 = v10.Get();
    local v34 = v29.StartTime - v33;
    if v31 then
        v30.UpperLabel.ViewButton.Visible = false;
        v30.UpperLabel.Title.Visible = true;
        v30.UpperLabel.Title.Text = "NOW!";
        return;
    elseif v32 then
        v30.UpperLabel.ViewButton.Visible = false;
        v30.UpperLabel.Title.Visible = true;
        v30.UpperLabel.Title.Text = "Subscribed!";
        return;
    elseif v34 > 0 and v34 <= 300 then
        v30.UpperLabel.ViewButton.Visible = false;
        v30.UpperLabel.Title.Visible = true;
        local v35 = math.floor(v34 / 60);
        local v36 = math.floor(v34 % 60);
        if v35 > 0 then
            v30.UpperLabel.Title.Text = ("Starts in %*m %*s"):format(v35, v36);
            return;
        else
            v30.UpperLabel.Title.Text = ("Starts in %*s"):format(v36);
            return;
        end;
    else
        v30.UpperLabel.ViewButton.Visible = true;
        v30.UpperLabel.Title.Visible = false;
        return;
    end;
end;
local function v43() --[[ Line: 97 ]] --[[ Name: processTimeTrackedEvents ]]
    -- upvalues: v10 (copy), v17 (copy), v37 (copy)
    local v38 = v10.Get();
    for v39 = #v17, 1, -1 do
        local v40 = v17[v39];
        local l_StartTime_0 = v40.eventData.StartTime;
        local v42 = l_StartTime_0 - v38;
        if v42 > 0 and v42 <= 300 then
            v37(v40.eventData, v40.EventFrame);
        end;
        if l_StartTime_0 <= v38 and v38 - 1 < l_StartTime_0 then
            v37(v40.eventData, v40.EventFrame);
            table.remove(v17, v39);
        end;
    end;
end;
local function v54(v44) --[[ Line: 117 ]] --[[ Name: onEventAdded ]]
    -- upvalues: v6 (copy), v15 (copy), v9 (copy), v11 (copy), v17 (copy), v37 (copy), v7 (copy), v12 (copy), v8 (copy), v3 (copy), l_UpcomingEvents_0 (copy), v16 (copy), v4 (copy), l_NoEvents_0 (copy), v28 (copy)
    local v45 = v6.new();
    local v46 = v15:Clone();
    v45:GiveTask(v46);
    local l_Id_0 = v44.Id;
    local l_Title_0 = v44.Title;
    local l_StartTime_1 = v44.StartTime;
    local v50 = "rbxassetid://" .. v44.Thumbnails[1];
    v46.Name = l_Id_0;
    v46.UpperLabel.Image = v50;
    v46.Title.Text = ("%*\n%*"):format(l_Title_0, (v9.GetFormattedTime("M. j", l_StartTime_1)));
    if not v11.HasEventStarted(l_Id_0) then
        table.insert(v17, {
            eventData = v44, 
            EventFrame = v46, 
            EventMaid = v45
        });
    end;
    v37(v44, v46);
    local v52 = v7.new(function() --[[ Line: 145 ]]
        -- upvalues: v46 (copy), v12 (ref), v11 (ref), l_Id_0 (copy), v8 (ref), v37 (ref), v44 (copy)
        local l_ViewButton_0 = v46.UpperLabel.ViewButton;
        l_ViewButton_0.UpperLabel.TextLabel.Text = "Loading";
        l_ViewButton_0.UpperLabel.TextLabel.TextColor3 = v12.GreyButtonColor;
        l_ViewButton_0.Image = v12.GreyButtonImage;
        l_ViewButton_0.ImageColor3 = v12.GreyButtonColor;
        l_ViewButton_0.Interactable = false;
        l_ViewButton_0.UpperLabel.Image = v12.GreyButtonUpperImage;
        l_ViewButton_0.UpperLabel.ImageColor3 = v12.GreyButtonUpperColor;
        l_ViewButton_0.UpperLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        l_ViewButton_0:SetAttribute(v12.SelectedAttribute, true);
        if v11.CanPromptEventRsvp(l_Id_0) then
            v11.PromptRsvpToEventAsync(l_Id_0);
        else
            v8.Notify({
                Message = "An error occurred, try viewing this event on the website.", 
                Preset = "Red"
            });
        end;
        v37(v44, v46);
        l_ViewButton_0.UpperLabel.TextLabel.Text = "View";
        l_ViewButton_0.UpperLabel.TextLabel.TextColor3 = Color3.fromRGB(4, 96, 70);
        l_ViewButton_0.Image = "rbxassetid://15169825226";
        l_ViewButton_0.ImageColor3 = Color3.fromRGB(0, 93, 34);
        l_ViewButton_0.Interactable = true;
        l_ViewButton_0.UpperLabel.Image = "rbxassetid://15169825226";
        l_ViewButton_0.UpperLabel.ImageColor3 = Color3.fromRGB(136, 217, 42);
        l_ViewButton_0:SetAttribute(v12.SelectedAttribute, false);
    end);
    v45:GiveTask(v3.new(v46.UpperLabel.ViewButton));
    v3:RegisterClick(v46.UpperLabel.ViewButton, v52);
    v46.Visible = true;
    v46.Parent = l_UpcomingEvents_0.EventList;
    v16[l_Id_0] = v45;
    local v53 = not v4.IsEmpty(v16);
    l_UpcomingEvents_0.Visible = v53;
    l_NoEvents_0.Visible = not v53;
    v28();
end;
local function v58(v55) --[[ Line: 195 ]] --[[ Name: onEventRemoved ]]
    -- upvalues: v17 (copy), v16 (copy), v4 (copy), l_UpcomingEvents_0 (copy), l_NoEvents_0 (copy), v28 (copy)
    for v56 = #v17, 1, -1 do
        if v17[v56].eventData.Id == v55 then
            table.remove(v17, v56);
        end;
    end;
    if not v16[v55] then
        return;
    else
        v16[v55]:Destroy();
        v16[v55] = nil;
        local v57 = not v4.IsEmpty(v16);
        l_UpcomingEvents_0.Visible = v57;
        l_NoEvents_0.Visible = not v57;
        v28();
        return;
    end;
end;
v0.SonarStart = function() --[[ Line: 215 ]] --[[ Name: SonarStart ]]
    -- upvalues: v10 (copy), v43 (copy), v11 (copy), v54 (copy), v58 (copy)
    v10.AttachToTime(v43);
    v11.EventAdded:Connect(v54);
    v11.EventRemoved:Connect(v58);
    for _, v60 in (v11.GetAllEvents()) do
        v54(v60);
    end;
end;
return v0;