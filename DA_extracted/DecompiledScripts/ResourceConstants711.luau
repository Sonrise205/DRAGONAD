return require(game:GetService("ReplicatedStorage"):WaitForChild("Nevermore"))("Table").ReadOnly({
    REMOTE_EVENT_STORAGE_NAME = "RemoteEvents", 
    REMOTE_FUNCTION_STORAGE_NAME = "RemoteFunctions"
});