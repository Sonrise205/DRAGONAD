local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Sonar_0 = require(l_ReplicatedStorage_0:WaitForChild("Sonar"));
local v2 = l_Sonar_0("GuiManager");
local v3 = l_Sonar_0("GuiUtils");
local v4 = l_Sonar_0("GuidebookGui");
local l_DynamicNPCGui_0 = v3.GetPlayerGui("DynamicNPCGui", "GuidebookGui").DynamicNPCGui;
return {
    Text = "I need help!", 
    Dialog = {
        {
            Dialog = {
                {
                    Dialog = "For comprehensive help with Dragon Adventures, I'll direct you to our Guidebook! There you'll find guides, tutorials, and answers to frequently asked questions about all aspects of the game.", 
                    Choices = {
                        {
                            Text = "Open Guidebook", 
                            OnDialog = function() --[[ Line: 24 ]] --[[ Name: OnDialog ]]
                                -- upvalues: l_DynamicNPCGui_0 (copy), v2 (copy), v4 (copy)
                                local l_BottomFrame_0 = l_DynamicNPCGui_0.ContainerFrame.BottomFrame;
                                local v7 = v2.GetFrameFromInstance(l_BottomFrame_0);
                                assert(v7, "FrameData not found for DynamicNpcFrame");
                                v7.IgnoreCallbacks = true;
                                v4:Open("Tutorials", nil, function() --[[ Line: 31 ]]
                                    -- upvalues: v7 (copy), v2 (ref)
                                    v7.IgnoreCallbacks = false;
                                    v2.OpenPreviousMainFrame({
                                        Blur = false
                                    });
                                end);
                            end, 
                            Dialog = "Did you find everything you need?"
                        }, 
                        {
                            Text = "Quick tips for new players", 
                            Dialog = "Start by exploring Origins World, collect eggs from nests, hatch and raise your dragons at your Plot, and don't forget to check your Missions tab for daily and weekly goals!"
                        }, 
                        {
                            Text = "Thanks!", 
                            Dialog = ""
                        }
                    }
                }
            }
        }
    }
};