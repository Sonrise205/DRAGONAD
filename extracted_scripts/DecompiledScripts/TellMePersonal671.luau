return {
    Text = "Who are you?", 
    Dialog = {
        {
            CanChoose = function(v0, v1, v2) --[[ Line: 5 ]] --[[ Name: CanChoose ]]
                return not v2.IsShopUnlocked(v1, v0.Type);
            end, 
            Dialog = {
                {
                    Dialog = "Come back and see me when you have unlocked Prehistoric World. I'll be waiting."
                }, 
                {
                    Dialog = "You are not yet ready. There is much to learn beyond these lands. Journey to Prehistoric World, and return to me when you've seen all it has to offer."
                }, 
                {
                    Dialog = "Prehistoric World holds secrets that even a Dragon Knight cannot ignore. Unlock it and return."
                }, 
                {
                    Dialog = "Power lies beyond your reach\226\128\148 for now. Return when the path opens to you. Perhaps you will find it in Prehistoric World."
                }, 
                {
                    Dialog = "Do not waste my time. There is nothing I can offer you yet. Return when you've ventured as far as Prehistoric World."
                }
            }
        }, 
        {
            CanChoose = function(v3, v4, v5) --[[ Line: 28 ]] --[[ Name: CanChoose ]]
                return v5.IsShopUnlocked(v4, v3.Type);
            end, 
            Standing = "Stranger", 
            Dialog = {
                {
                    Dialog = "I am Valeria, Dragon Knight and protector of all in Dragonaria."
                }, 
                {
                    Dialog = "Dragonaria is not kind to the unprepared. Keep your wits about you, {player1}."
                }, 
                {
                    Dialog = "If you are here seeking power, know this\226\128\148 power without wisdom is a curse."
                }, 
                {
                    Dialog = "Many come through these lands thinking themselves strong. Few leave with that same belief."
                }, 
                {
                    Dialog = "Dragons do not tolerate weakness. If you wish to stand among them, prove your worth."
                }
            }
        }, 
        {
            CanChoose = function(v6, v7, v8) --[[ Line: 52 ]] --[[ Name: CanChoose ]]
                return v8.IsShopUnlocked(v7, v6.Type);
            end, 
            Standing = "Friend", 
            Dialog = {
                {
                    Dialog = "You again, {player1}. I trust your journey has been eventful?"
                }, 
                {
                    Dialog = "There is more to Dragonaria than what meets the eye. You seem to be learning that."
                }, 
                {
                    Dialog = "A dragon\226\128\153s loyalty is not given freely. Neither is mine. But you are making progress."
                }, 
                {
                    Dialog = "You are starting to understand the ways of this land. That is... commendable."
                }, 
                {
                    Dialog = "I\226\128\153ve seen many travelers, but few who return as often as you do, {player1}."
                }
            }
        }, 
        {
            CanChoose = function(v9, v10, v11) --[[ Line: 76 ]] --[[ Name: CanChoose ]]
                return v11.IsShopUnlocked(v10, v9.Type);
            end, 
            Standing = "Trusted", 
            Dialog = {
                {
                    Dialog = "You've proven yourself capable\226\128\148 but Dragonaria's dangers are not so easily tamed."
                }, 
                {
                    Dialog = "Few understand the bond between Dragon Knight and dragon. Fewer still are worthy of it, {player1}."
                }, 
                {
                    Dialog = "Strength alone means nothing without wisdom. Both will be tested here."
                }, 
                {
                    Dialog = "You're starting to understand what it takes. Don't grow complacent."
                }, 
                {
                    Dialog = "I watch those who walk these lands carefully. You've caught my attention, {player1}."
                }
            }
        }, 
        {
            CanChoose = function(v12, v13, v14) --[[ Line: 100 ]] --[[ Name: CanChoose ]]
                return v14.IsShopUnlocked(v13, v12.Type);
            end, 
            Standing = "Esteemed", 
            Dialog = {
                {
                    Dialog = "You're stronger than most who pass through here. That... is worth acknowledging."
                }, 
                {
                    Dialog = "Dragons trust those who earn it. You've taken the first steps\226\128\148 don't falter now, {player1}."
                }, 
                {
                    Dialog = "I see potential in you. Perhaps there is more to your journey than meets the eye."
                }, 
                {
                    Dialog = "You've come far, but there is always another trial ahead. Be ready."
                }, 
                {
                    Dialog = "It is rare to find someone who does not break under pressure. You're holding up well, {player1}."
                }
            }
        }, 
        {
            CanChoose = function(v15, v16, v17) --[[ Line: 124 ]] --[[ Name: CanChoose ]]
                return v17.IsShopUnlocked(v16, v15.Type);
            end, 
            Standing = "Legend", 
            Dialog = {
                {
                    Dialog = "You've come far. Perhaps Dragonaria has found a worthy defender after all."
                }, 
                {
                    Dialog = "Not many earn my trust. Fewer still hold onto it. You may be an exception, {player1}."
                }, 
                {
                    Dialog = "If you ever need a Dragon Knight at your side... perhaps you already have one watching over you, {player1}."
                }, 
                {
                    Dialog = "You've proven to be more than just another traveler. That is no small feat, {player1}."
                }, 
                {
                    Dialog = "If the dragons trust you, perhaps I should as well. For now, you've earned my respect."
                }
            }
        }
    }
};