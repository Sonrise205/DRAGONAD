local function _(v0) --[[ Line: 1 ]] --[[ Name: hasOldEasterData ]]
    return v0.PlayerData.EasterEvent2025.TalkedToNPC.Value or v0.PlayerData.EasterEvent2024.TalkedToNPC.Value or v0.PlayerData.EasterEvent2023.SpeakToNPC.Value or v0.PlayerData.EasterEvent2022.OnboardNPCs.Start.Value;
end;
return {
    Dialog = {
        {
            CanChoose = function(_, v3, _) --[[ Line: 11 ]] --[[ Name: CanChoose ]]
                return v3.PlayerData.EasterEvent2025.TalkedToNPC.Value or v3.PlayerData.EasterEvent2024.TalkedToNPC.Value or v3.PlayerData.EasterEvent2023.SpeakToNPC.Value or v3.PlayerData.EasterEvent2022.OnboardNPCs.Start.Value;
            end, 
            Dialog = {
                {
                    Dialog = "Welcome Back {player1}!"
                }
            }
        }, 
        {
            CanChoose = function(_, v6, _) --[[ Line: 21 ]] --[[ Name: CanChoose ]]
                return not (v6.PlayerData.EasterEvent2025.TalkedToNPC.Value or v6.PlayerData.EasterEvent2024.TalkedToNPC.Value or v6.PlayerData.EasterEvent2023.SpeakToNPC.Value or v6.PlayerData.EasterEvent2022.OnboardNPCs.Start.Value);
            end, 
            Dialog = {
                {
                    Dialog = "Welcome {player1}!"
                }
            }
        }
    }
};