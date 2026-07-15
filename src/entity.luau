local entity = {
    Entities = {},
    Connections = {},
    Players = {}
}

local cloneref = cloneref or function(ref) return ref end
local players = cloneref(game:GetService('Players'))

local insertPlayer = function(player, name)
    name = name or player.Name

    entity.Entities[name] = {
        Player = player,
        Character = nil,
        Alive = true,
    }
    
    entity.Entities[name].Alive = player.Character and player.Character:FindFirstChild('Humanoid') and player.Character.Humanoid.Health > 0 or false

    task.spawn(function()
        repeat
            task.wait()
            entity.Entities[name].Alive = player.Character and player.Character:FindFirstChild('Humanoid') and player.Character.Humanoid.Health > 0 or false
            if not entity.Entities[name].Alive then
                entity.Entities[name].Character = nil
                entity.Entities[name].RootPart = nil
            else
                entity.Entities[name].Character = player.Character
                entity.Entities[name].RootPart = player.Character:FindFirstChild('HumanoidRootPart')
            end
        until not game
    end)

    table.insert(entity.Connections, player.CharacterAdded:Connect(function(v)
        local humanoid = v:WaitForChild('Humanoid')
        local ent = entity.Entities[name]

        if entity.Players[v] then
            entity.Players[v]:Disconnect()
        end

        ent.Alive = humanoid.Health > 0
        ent.Character = v
        ent.RootPart = v:FindFirstChild('HumanoidRootPart')
    end))
end

for i, v in players:GetPlayers() do
    insertPlayer(v)
end 

players.PlayerAdded:Connect(insertPlayer)
insertPlayer(players.LocalPlayer, 'LocalPlayer')

return entity