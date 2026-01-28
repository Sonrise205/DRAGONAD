local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local _ = l_Sonar_0("PlayerWrapper");
local v3 = l_Sonar_0("EventService");
local v4 = v3.IsActiveEvent("EventChristmas") and v3.GetService("EventChristmas");
local _ = l_Sonar_0("WorldService");
local function _() --[[ Line: 11 ]] --[[ Name: isWinterAirdropActive ]]
    -- upvalues: v3 (copy), l_ReplicatedStorage_0 (copy), v4 (copy)
    if v3.InWorld("EventChristmas") then
        return l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild(v4.WinterPresent.WeatherEvent).Value;
    else
        return false;
    end;
end;
local function v8(v7) --[[ Line: 19 ]] --[[ Name: isOnFirstStep ]]
    return v7.QuestsWrapper:GetQuest("WinterAirdrop"):CanDoTask(1, 1);
end;
return {
    Dialog = {
        {
            CanChoose = function(_, v10, _) --[[ Line: 27 ]] --[[ Name: CanChoose ]]
                -- upvalues: v8 (copy)
                return v8(v10);
            end, 
            Dialog = {
                {
                    Dialog = "Hey {player1}! Welcome to the Winter Wonderland World! Can you help me out?"
                }
            }
        }, 
        {
            CanChoose = function(_, v13, _) --[[ Line: 37 ]] --[[ Name: CanChoose ]]
                -- upvalues: v3 (copy), l_ReplicatedStorage_0 (copy), v4 (copy)
                return not v13.QuestsWrapper:GetQuest("WinterAirdrop"):CanDoTask(1, 1) and not if v3.InWorld("EventChristmas") then l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild(v4.WinterPresent.WeatherEvent).Value else false;
            end, 
            Dialog = {
                {
                    Dialog = "Hey {player1}! Welcome to the Winter Wonderland World! I'm helping Santa deliver presents this year."
                }
            }
        }, 
        {
            CanChoose = function(_, v16, _) --[[ Line: 47 ]] --[[ Name: CanChoose ]]
                -- upvalues: v3 (copy), l_ReplicatedStorage_0 (copy), v4 (copy)
                local v18 = not v16.QuestsWrapper:GetQuest("WinterAirdrop"):CanDoTask(1, 1);
                if v18 then
                    if v3.InWorld("EventChristmas") then
                        return l_ReplicatedStorage_0:WaitForChild("WeatherSettings"):WaitForChild(v4.WinterPresent.WeatherEvent).Value;
                    else
                        return false;
                    end;
                else
                    return v18;
                end;
            end, 
            Dialog = {
                {
                    Dialog = "Hey {player1}! I'm out delivering presents right now, but I have a second to chat!"
                }
            }
        }
    }
};