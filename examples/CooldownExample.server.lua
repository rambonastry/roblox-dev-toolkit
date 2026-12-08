
-- Roblox Dev Toolkit
-- Cooldown System Example

local Players = game:GetService("Players")

-- Place the Cooldown Module inside ServerScriptService
local Cooldown = require(game.ServerScriptService.Cooldown)

Players.PlayerAdded:Connect(function(player)
    print(player.Name .. " joined the game")
end)

Players.PlayerRemoving:Connect(function(player)
    Cooldown.ClearPlayer(player)
end)

local function useAbility(player)
    if not Cooldown.Start(player, "Fireball", 5) then
        print("Ability is still on cooldown!")
        return
    end

    print(player.Name .. " used Fireball!")
end

-- Example usage:
-- useAbility(player)
