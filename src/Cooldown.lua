
-- Roblox Dev Toolkit
-- Reusable Cooldown Module

local Cooldown = {}

local activeCooldowns = {}

function Cooldown.Start(player, cooldownName, duration)
    local userId = player.UserId
    activeCooldowns[userId] = activeCooldowns[userId] or {}

    if activeCooldowns[userId][cooldownName] then
        return false
    end

    activeCooldowns[userId][cooldownName] = true

    task.delay(duration, function()
        if activeCooldowns[userId] then
            activeCooldowns[userId][cooldownName] = nil
        end
    end)

    return true
end

function Cooldown.IsActive(player, cooldownName)
    local userId = player.UserId

    return activeCooldowns[userId]
        and activeCooldowns[userId][cooldownName] == true
        or false
end

function Cooldown.ClearPlayer(player)
    activeCooldowns[player.UserId] = nil
end

return Cooldown
