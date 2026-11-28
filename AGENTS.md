# Agent Instructions

Recipe Mechanic is a WPF desktop app for viewing and editing Scrap Mechanic crafting recipe files. It runs on Windows only; the single project lives in [`src/RecipeMechanic/`](src/RecipeMechanic/).

## Commands

- `just setup`: Prepare the project by running `just install`.
- `just install`: Restore the NuGet packages for the solution.
- `just start`: Build and run the app. Works on Windows only.
- `just build`: Build the solution.
- `just check`: Format with `dotnet format`, then build.

## Stack

.NET 8 and WPF with CommunityToolkit.Mvvm and the Extended WPF Toolkit, built with the `dotnet` CLI from [`RecipeMechanic.sln`](RecipeMechanic.sln).

## Rules

- To build or check on Linux or macOS, set `EnableWindowsTargeting=true` in the environment, such as `EnableWindowsTargeting=true just check`. The app itself cannot run there.
- Keep the recipe JSON property names in [`Models/Data/`](src/RecipeMechanic/Models/Data/) matching the game's files, since the app writes them back into the game folder.

## Documentation

- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
- [Canary Builds](docs/guides/canary.md)
