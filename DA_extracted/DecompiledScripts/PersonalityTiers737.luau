local v0 = {
    Good = {
        P = 5, 
        Personalities = {
            "Happy", 
            "Brave", 
            "Feisty", 
            "Inspired", 
            "Contented"
        }
    }, 
    Neutral = {
        P = 40, 
        Personalities = {
            "Serene", 
            "Hyperactive", 
            "Grumpy", 
            "Goofy", 
            "Sensitive"
        }
    }, 
    Bad = {
        P = 55, 
        Personalities = {
            "Sad", 
            "Lazy", 
            "Fearful", 
            "Uninspired", 
            "Greedy"
        }
    }
};
for v1, v2 in pairs(v0) do
    v2.Name = v1;
end;
return v0;