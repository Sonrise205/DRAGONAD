return {
    Dialog = {
        {
            CanChoose = function(v0, v1, v2) --[[ Line: 4 ]] --[[ Name: CanChoose ]]
                return not v2.IsShopUnlocked(v1, v0.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Hi, Adventurer."
                }
            }
        }, 
        {
            CanChoose = function(v3, v4, v5) --[[ Line: 15 ]] --[[ Name: CanChoose ]]
                return v5.IsShopUnlocked(v4, v3.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Hey, {player1}."
                }, 
                {
                    Dialog = "Howdy, {player1}."
                }
            }
        }
    }
};