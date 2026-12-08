
-- Roblox Dev Toolkit
-- Cooldown System Tests

local Cooldown = require(
    game.ServerScriptService.Cooldown
)

local player = {
    UserId = 987654
}

local function test(name, callback)
    local success, err = pcall(callback)

    if success then
        print("[PASS] " .. name)
    else
        warn("[FAIL] " .. name .. ": " .. tostring(err))
    end
end

test("First cooldown starts successfully", function()
    assert(Cooldown.Start(player, "Fireball", 10))
end)

test("Second cooldown cannot start", function()
    assert(not Cooldown.Start(player, "Fireball", 10))
end)

test("Active cooldown is detected", function()
    assert(Cooldown.IsActive(player, "Fireball"))
end)

test("Player cooldown can be cleared", function()
    Cooldown.ClearPlayer(player)
    assert(not Cooldown.IsActive(player, "Fireball"))
end)

test("Cooldown can restart after clearing", function()
    assert(Cooldown.Start(player, "Fireball", 10))
end)

Cooldown.ClearPlayer(player)

print("Cooldown tests completed!")
