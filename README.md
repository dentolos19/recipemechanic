<img alt="Recipe Mechanic" src="banner.png">

---

Recipe Mechanic is a Windows desktop tool for viewing and editing the crafting recipe files of [Scrap Mechanic](https://www.scrapmechanic.com). It is for players who want to change what the Craftbot, Cookbot, Dispenser, Workbench, or Trader produces and what it costs, without editing JSON by hand.

The app reads the recipe files and item descriptions straight from the game folder, shows each recipe with its in-game item name, and writes the edited recipes back as JSON. See the [demo](docs/demo.gif).

## Features

- **Recipe Files**: Open the Cookbot, Craftbot, Dispenser, Trader, and Workbench recipes from the game folder, or any recipe JSON file.
- **Recipe Editing**: Add, edit, and remove recipes, including the output item, quantity, crafting duration, and ingredients.
- **Bulk Editing**: Apply the same changes to several selected recipes or to every recipe at once.
- **Item Browser**: Search every in-game item by ID, name, or description and copy its ID.
- **Steam Shortcuts**: Launch the Steam backup wizard, or verify the game files to restore the original recipes.

## Tech Stack

- [.NET](https://dotnet.microsoft.com) 8 with [WPF](https://learn.microsoft.com/dotnet/desktop/wpf/) for the Windows desktop app.
- [CommunityToolkit.Mvvm](https://learn.microsoft.com/dotnet/communitytoolkit/mvvm/) for the main view model.
- [Extended WPF Toolkit](https://github.com/xceedsoftware/wpftoolkit) for watermark text boxes and numeric inputs.

## Getting Started

### Prerequisites

- [Windows](https://www.microsoft.com/windows) 10 or newer
- [.NET SDK](https://dotnet.microsoft.com/download) 8.0 or newer
- [Just](https://just.systems)
- [Scrap Mechanic](https://store.steampowered.com/app/387990/Scrap_Mechanic/) installed through Steam

### Setup

1. Run `just setup` to restore the NuGet packages.

   ```sh
   just setup
   ```

2. Run `just start` to build and open the app.

   ```sh
   just start
   ```

3. Choose **File** > **Open**, browse to `ScrapMechanic.exe`, and pick a recipe file.

## Documentation

- [Agent Instructions](AGENTS.md)
- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
- [Canary Builds](docs/guides/canary.md)

## License

Licensed under the [MIT License](LICENSE).
