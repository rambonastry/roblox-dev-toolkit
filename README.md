
# Roblox Dev Toolkit

A collection of reusable Luau modules designed to help Roblox developers build games more efficiently.

## Features

- **Cooldown System** – Manage player ability and action cooldowns.
- **Inventory System** – Add, remove, count and clear player inventory items.

## Installation

1. Download or clone this repository.
2. Open your Roblox Studio project.
3. Place the required ModuleScripts inside `ServerScriptService`.
4. Rename the ModuleScripts to `Cooldown` and `Inventory`.

## Cooldown System

Start a cooldown:

```lua
local Cooldown = require(game.ServerScriptService.Cooldown)

local success = Cooldown.Start(player, "Fireball", 5)

if success then
    print("Ability activated!")
end
```

Check whether a cooldown is active:

```lua
if Cooldown.IsActive(player, "Fireball") then
    print("Please wait!")
end
```

## Inventory System

Add an item:

```lua
local Inventory = require(game.ServerScriptService.Inventory)

Inventory.AddItem(player, "Sword", 3)
```

Check item quantity:

```lua
local amount = Inventory.GetItemCount(player, "Sword")
print(amount)
```

Remove an item:

```lua
Inventory.RemoveItem(player, "Sword", 1)
```

## Project Structure

```text
roblox-dev-toolkit/
├── src/
│   ├── Cooldown.lua
│   └── Inventory.lua
├── examples/
├── tests/
└── README.md
```

## Testing

The modules include test scripts for checking their basic functionality in Roblox Studio.

## License

MIT License
