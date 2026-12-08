
-- Roblox Dev Toolkit
-- Inventory System Tests

local Inventory = require(
    game.ServerScriptService.Inventory
)

local player = {
    UserId = 123456
}

local function test(name, callback)
    local success, err = pcall(callback)

    if success then
        print("[PASS] " .. name)
    else
        warn("[FAIL] " .. name .. ": " .. tostring(err))
    end
end

test("Add item", function()
    Inventory.ClearPlayer(player)

    assert(Inventory.AddItem(player, "Sword", 2))
    assert(Inventory.GetItemCount(player, "Sword") == 2)
end)

test("Remove item", function()
    assert(Inventory.RemoveItem(player, "Sword", 1))
    assert(Inventory.GetItemCount(player, "Sword") == 1)
end)

test("Cannot remove more items than owned", function()
    assert(not Inventory.RemoveItem(player, "Sword", 5))
    assert(Inventory.GetItemCount(player, "Sword") == 1)
end)

test("Get inventory", function()
    local items = Inventory.GetInventory(player)

    assert(items.Sword == 1)
end)

test("Clear inventory", function()
    Inventory.ClearPlayer(player)

    assert(Inventory.GetItemCount(player, "Sword") == 0)
end)

print("Inventory tests completed!")
