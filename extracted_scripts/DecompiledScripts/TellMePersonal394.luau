return {
    Text = "Who are you?", 
    CanChoose = function(_, v1) --[[ Line: 3 ]] --[[ Name: CanChoose ]]
        return v1.EventData.TalkedToNPC.Value;
    end, 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "I'm Maurice! I live here in Easter World! The Corruption continues to affect us, please help us stop it from taking over!"
                }
            }
        }
    }
};