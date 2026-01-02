local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TextChatService_0 = game:GetService("TextChatService");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v5 = l_Sonar_0("ClassicNameColors");
local v6 = l_Sonar_0("PlayerDisplayClass");
local v7 = l_Sonar_0("PlayerWrapper");
local v8 = l_Sonar_0("RemoteUtils");
local v9 = l_Sonar_0("SettingsUtils");
local v10 = l_Sonar_0("T");
local v11 = l_Sonar_0("TitlesService");
local v12 = l_Sonar_0("TranslationHelper");
local v13 = l_Sonar_0("DisplayUtils");
l_Sonar_0("ChatConfig");
local v14 = l_Sonar_0("Constants");
local l_BubbleDuration_0 = l_TextChatService_0.BubbleChatConfiguration.BubbleDuration;
local l_Configs_0 = l_Sonar_0(l_ReplicatedStorage_0:WaitForChild("Gamebeast")):GetService("Configs");
local v17 = {};
l_Configs_0:Observe("ChatFilter", function(v18) --[[ Line: 34 ]]
    -- upvalues: v17 (ref)
    v17 = string.split(v18, ",");
end);
local v19 = v8.GetRemoteEvent("BroadcastChatMessage");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local function _(v21) --[[ Line: 43 ]] --[[ Name: GetWrapperFromTextChatMessage ]]
    -- upvalues: l_Players_0 (copy), v7 (copy)
    local l_TextSource_0 = v21.TextSource;
    if not l_TextSource_0 then
        return;
    else
        local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(l_TextSource_0.UserId);
        if not l_l_Players_0_PlayerByUserId_0 then
            return;
        else
            return v7.getWrapperFromPlayer(l_l_Players_0_PlayerByUserId_0);
        end;
    end;
end;
local function v34(v25, v26, v27) --[[ Line: 58 ]] --[[ Name: HandleWhisperPrefix ]]
    -- upvalues: v14 (copy), l_LocalPlayer_0 (copy), v12 (copy), v5 (copy), l_Players_0 (copy)
    local v28 = v14.PresetColors.White.TextColor:ToHex();
    if not (l_LocalPlayer_0 == v25) then
        return string.format("<font color='#%s'><b>[%s]</b></font>", v28, v12.Translate("From")) .. " " .. string.format("<font color='#%s'><b>%s</b></font>", v5(v25):ToHex(), v26);
    else
        local l_TextChannel_0 = v27.TextChannel;
        if not l_TextChannel_0 then
            return "";
        else
            local v30 = nil;
            for _, v32 in l_TextChannel_0:GetDescendants() do
                if v32:IsA("TextSource") then
                    local l_UserId_0 = v32.UserId;
                    if l_UserId_0 ~= l_LocalPlayer_0.UserId then
                        v30 = l_Players_0:GetPlayerByUserId(l_UserId_0);
                        break;
                    end;
                end;
            end;
            if not v30 then
                v30 = {
                    DisplayName = v12.Translate("Unknown")
                };
            end;
            return string.format("<font color='#%s'><b>[%s]</b></font>", v28, (("%* %*"):format(v12.Translate("To"), (string.gsub(v30.DisplayName, ":", ""))))) .. ":";
        end;
    end;
end;
local function v49(v35, v36) --[[ Line: 100 ]] --[[ Name: AddTagsToMessage ]]
    -- upvalues: l_TextChatService_0 (copy), v11 (copy), v34 (copy), v5 (copy), v13 (copy)
    local v37 = l_TextChatService_0.ChatWindowConfiguration:DeriveNewMessageProperties();
    local l_Player_0 = v36.Player;
    local v39 = v35.TextChannel and string.find(v35.TextChannel.Name, "Whisper");
    local l_DisplayName_0 = l_Player_0.DisplayName;
    local v41 = v11.GetChatMessageColor(l_Player_0);
    local v42 = v35.Translation ~= "";
    local v43 = if v39 then v34(l_Player_0, l_DisplayName_0, v35) else string.format("<font color='#%s'><b>%s</b></font>", v5(l_Player_0):ToHex(), l_DisplayName_0);
    local v44 = string.format("<font color='#%s'>%s</font>", v41:ToHex(), v35.Translation);
    local v45 = string.format("<font color='#%s'>%s</font>", v41:ToHex(), v35.Text);
    local l_Value_0 = v36.PlayerData.Titles.Title.Value;
    local v47 = false;
    if l_Value_0 ~= "" then
        v47 = v11.GetTitleFromName(l_Value_0);
    end;
    l_Value_0 = v47 and v13.GetDisplayName(l_Value_0, v47);
    if not v47 or v39 then
        v37.PrefixText = v43;
        v37.Text = v45;
        v37.Translation = if v42 then v44 else "";
        return v37;
    else
        v37.Translation = if v42 then v43 .. " " .. v44 else "";
        v37.Text = v43 .. " " .. v45;
        v37.PrefixTextProperties = l_TextChatService_0.ChatWindowConfiguration:DeriveNewMessageProperties();
        v37.PrefixText = string.format("<font color='#%s'><b>[%s]</b></font>", v47.TextColor:ToHex(), l_Value_0);
        local l_Gradient_0 = v47.Gradient;
        if l_Gradient_0 then
            l_Gradient_0:Clone().Parent = v37.PrefixTextProperties;
        end;
        return v37;
    end;
end;
local function v54(v50) --[[ Line: 144 ]] --[[ Name: OnChatWindowAdded ]]
    -- upvalues: l_Players_0 (copy), v7 (copy), v49 (copy)
    local l_TextSource_1 = v50.TextSource;
    local v52;
    if not l_TextSource_1 then
        v52 = nil;
    else
        local l_l_Players_0_PlayerByUserId_1 = l_Players_0:GetPlayerByUserId(l_TextSource_1.UserId);
        v52 = if not l_l_Players_0_PlayerByUserId_1 then nil else v7.getWrapperFromPlayer(l_l_Players_0_PlayerByUserId_1);
    end;
    if not v52 then
        return;
    else
        return (v49(v50, v52));
    end;
end;
local function v60(v55) --[[ Line: 153 ]] --[[ Name: OnIncomingMessage ]]
    -- upvalues: l_LocalPlayer_0 (copy), v17 (ref)
    local l_TextSource_2 = v55.TextSource;
    if not l_TextSource_2 then
        return;
    else
        if l_TextSource_2.UserId ~= l_LocalPlayer_0.UserId then
            local v57 = v55.Text:lower();
            for _, v59 in v17 do
                if string.find(v57, v59:lower()) then
                    v55.Text = "";
                    return;
                end;
            end;
        end;
        return;
    end;
end;
l_TextChatService_0.OnChatWindowAdded = v54;
l_TextChatService_0.OnIncomingMessage = v60;
local function v66(v61) --[[ Line: 174 ]] --[[ Name: ShouldShowBroadcastedMessage ]]
    -- upvalues: v9 (copy), l_LocalPlayer_0 (copy), v10 (copy)
    if v61 == nil then
        return true;
    else
        local v62 = v9.GetSetting(l_LocalPlayer_0, "ChatLootNotifications");
        if v62 == "Everyone" then
            return true;
        elseif v62 == "NoOne" then
            return false;
        elseif v62 == "Friends" then
            local v63 = tonumber(v61);
            if not v10.number(v63) then
                warn((("UserId %* could not be converted into a number."):format(v63)));
                return false;
            else
                local l_status_0, l_result_0 = pcall(function() --[[ Line: 198 ]]
                    -- upvalues: l_LocalPlayer_0 (ref), v63 (copy)
                    return l_LocalPlayer_0:IsFriendsWith(v63);
                end);
                return l_status_0 and l_result_0;
            end;
        else
            warn("RequestSettings is not exhaustive for ShouldShowBroadcastedMessage.");
            return true;
        end;
    end;
end;
local function v77(v67, v68, v69) --[[ Line: 209 ]] --[[ Name: DisplayBroadcastedMessage ]]
    -- upvalues: v10 (copy), v66 (copy), l_TextChatService_0 (copy), v14 (copy)
    local v70, v71 = v10.string(v67);
    if not v70 then
        warn("DisplayBroadcastedMessage: ", v71);
        return;
    elseif not v66(v69) then
        return;
    else
        local l_RBXSystem_0 = l_TextChatService_0:WaitForChild("TextChannels"):WaitForChild("RBXSystem");
        local v73 = v68 and v14.TextChatData[v68];
        if v68 and not v73 then
            warn("Could not find data for id: ", v68);
        end;
        if not v73 then
            v73 = {};
        end;
        local v74 = v73.NameColor or Color3.fromRGB(85, 150, 255);
        local v75 = v73.ChatColor or Color3.fromRGB(255, 208, 66);
        local v76 = v73.Title or "Server";
        l_RBXSystem_0:DisplaySystemMessage(string.format("<font color='#%s'><b>[%s]</b></font>", v74:ToHex(), v76) .. " " .. string.format("<font color='#%s'><b>%s</b></font>", v75:ToHex(), v67));
        return;
    end;
end;
v19.OnClientEvent:Connect(v77);
l_TextChatService_0.OnBubbleAdded = function(v78) --[[ Line: 244 ]] --[[ Name: OnBubbleAdded ]]
    -- upvalues: l_Players_0 (copy), v7 (copy), v6 (copy), l_BubbleDuration_0 (copy)
    local l_TextSource_3 = v78.TextSource;
    local v80;
    if not l_TextSource_3 then
        v80 = nil;
    else
        local l_l_Players_0_PlayerByUserId_2 = l_Players_0:GetPlayerByUserId(l_TextSource_3.UserId);
        v80 = if not l_l_Players_0_PlayerByUserId_2 then nil else v7.getWrapperFromPlayer(l_l_Players_0_PlayerByUserId_2);
    end;
    if not v80 then
        return;
    else
        l_TextSource_3 = v6:Get(v80.Character);
        if not l_TextSource_3 then
            return;
        else
            local function _(v82) --[[ Line: 255 ]] --[[ Name: SetChatting ]]
                -- upvalues: l_TextSource_3 (copy)
                l_TextSource_3.Chatting = v82;
                l_TextSource_3.ChattedSignal:Fire();
            end;
            l_TextSource_3.Chatting = true;
            l_TextSource_3.ChattedSignal:Fire();
            v80.Maid.TextChatBubbleDisappearDuration = task.delay(l_BubbleDuration_0 + 0.6, function() --[[ Line: 262 ]]
                -- upvalues: l_TextSource_3 (copy)
                l_TextSource_3.Chatting = false;
                l_TextSource_3.ChattedSignal:Fire();
            end);
            return;
        end;
    end;
end;
v0.DisplayBroadcastedMessage = v77;
task.defer(function() --[[ Line: 270 ]] --[[ Name: HandleShowChannelTabs ]]
    -- upvalues: l_TextChatService_0 (copy), l_LocalPlayer_0 (copy)
    local l_TextChannels_0 = l_TextChatService_0:WaitForChild("TextChannels");
    local function v88() --[[ Line: 273 ]] --[[ Name: onTextChannelChanged ]]
        -- upvalues: l_TextChannels_0 (copy), l_LocalPlayer_0 (ref), l_TextChatService_0 (ref)
        local v85 = false;
        for _, v87 in l_TextChannels_0:GetChildren() do
            if not (v87.Name:sub(1, 3) == "RBX") and v87:FindFirstChild(l_LocalPlayer_0.Name) then
                v85 = true;
                break;
            end;
        end;
        l_TextChatService_0.ChannelTabsConfiguration.Enabled = v85;
    end;
    l_TextChannels_0.DescendantAdded:Connect(v88);
    l_TextChannels_0.DescendantRemoving:Connect(function() --[[ Line: 294 ]]
        -- upvalues: v88 (copy)
        task.defer(v88);
    end);
    v88();
end);
return v0;