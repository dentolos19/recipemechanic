# Product Specifications

## Purpose

Recipe Mechanic makes it easy to change the crafting recipes of Scrap Mechanic's survival mode. It loads the game's recipe JSON files, shows each recipe with readable item names instead of raw IDs, and saves the edited recipes back for the game to use.

## Users

- **Players**: Change recipe outputs, costs, and crafting times in their own game.
- **Modders**: Look up item IDs and prepare recipe files for custom setups.

## Core Features

- **Game Folder**: Select `ScrapMechanic.exe` once; the game folder is remembered in `RecipeMechanic.settings.json` next to the app.
- **Recipe Files**: List the `cookbot.json`, `craftbot.json`, `dispenser.json`, `hideout.json` (Trader), and `workbench.json` files found in `Survival/CraftingRecipes`, or browse to any recipe JSON file.
- **Item Names**: Merge the English item descriptions from `Data/Gui/Language/English/InventoryItemDescriptions.json` and `Survival/Gui/Language/English/inventoryDescriptions.json` to name every item.
- **Recipe List**: Show each recipe's item ID, name, and description, with search across all three.
- **Recipe Editing**: Add a recipe, replacing an existing one for the same item after confirmation, or edit its output item, output quantity, crafting duration, and ingredients.
- **Bulk Editing**: Edit several selected recipes or all recipes at once; values shared by every recipe are prefilled, and only the fields that are filled in are applied.
- **Recipe Removal**: Remove the selected recipes after confirmation.
- **Item Browser**: List every in-game item with search, and copy item or recipe IDs from the context menu.
- **Saving**: Save to the opened file or save as a new JSON file, with a comment noting that Recipe Mechanic edited it.
- **Steam Shortcuts**: Open the Steam backup wizard or verify the game files through `steam://` links.

## Scope

- Recipes follow the game's format in [`Models/Data/`](src/RecipeMechanic/Models/Data/): `itemId`, `quantity`, `craftTime`, and `ingredientList`.
- The app runs on Windows with the game installed through Steam.

### Out of Scope

- Item descriptions are read only; the app does not edit item names, descriptions, or other game data.
- Only English item descriptions are loaded.
- The app does not back up recipe files before saving; players use the Steam backup wizard or verify the game files instead.
- There is no automatic update, mod packaging, or Steam Workshop publishing.
