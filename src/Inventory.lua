
-- Roblox Dev Toolkit
-- Inventory Management System

local Inventory = {}

local inventories = {}

local function getInventory(player)
    local userId = player.UserId

    inventories[userId] = inventories[userId] or {}

    return inventories[userId]
end

function Inventory.AddItem(player, itemName, amount)
    if typeof(itemName) ~= "string" or itemName == "" then
        return false
    end

    if typeof(amount) ~= "number"
        or amount <= 0
        or amount % 1 ~= 0 then
        return false
    end

    local inventory = getInventory(player)

    inventory[itemName] = (inventory[itemName] or 0) + amount

    return true
end

function Inventory.RemoveItem(player, itemName, amount)
    if typeof(itemName) ~= "string" or itemName == "" then
        return false
    end

    if typeof(amount) ~= "number"
        or amount <= 0
        or amount % 1 ~= 0 then
        return false
    end

    local inventory = getInventory(player)
    local currentAmount = inventory[itemName] or 0

    if currentAmount < amount then
        return false
    end

    inventory[itemName] = currentAmount - amount

    if inventory[itemName] == 0 then
        inventory[itemName] = nil
    end

    return true
end

function Inventory.GetItemCount(player, itemName)
    local inventory = getInventory(player)

    return inventory[itemName] or 0
end

function Inventory.GetInventory(player)
    local inventory = getInventory(player)
    local copy = {}

    for itemName, amount in pairs(inventory) do
        copy[itemName] = amount
    end

    return copy
end

function Inventory.ClearPlayer(player)
    inventories[player.UserId] = nil
end

return Inventory
