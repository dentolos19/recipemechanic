# Design System

## Framework

- The interface is WPF XAML in [`src/RecipeMechanic/Views/`](src/RecipeMechanic/Views/), with code-behind event handlers for actions.
- [`MainViewModel`](src/RecipeMechanic/Models/Views/MainViewModel.cs) uses CommunityToolkit.Mvvm observable properties for the recipe and item lists and the status bar text.
- The Extended WPF Toolkit provides `WatermarkTextBox` for search fields and `IntegerUpDown` for numeric inputs.

## Styling

- Controls use the default Windows WPF theme; no custom colors, fonts, or styles are defined.
- [`Resources/Assets.xaml`](src/RecipeMechanic/Resources/Assets.xaml) holds shared resources, currently only the app icon image.
- The app icon is a Scrap Mechanic character portrait in [`Resources/Icon.ico`](src/RecipeMechanic/Resources/Icon.ico) and [`Resources/Assets/Icon.png`](src/RecipeMechanic/Resources/Assets/Icon.png).

## Layout

- The main window has a menu bar (**File**, **Edit**, **Game**), two tabs (**Manage Recipes** and **All Items**), and a status bar with the item count, recipe count, opened file, and app version.
- Each tab has a search box above a `ListView` with ID, Name, and Description columns. An empty list shows a centered hint to open a recipe file.
- Dialogs open centered on their owner, cannot be resized, and size to their content at 400 pixels wide.
- Spacing uses 10-pixel window margins and 5-pixel gaps between rows and columns.

## Components

- **Open Recipe File**: A game path picker, a list of the game's recipe files, and a custom file picker with **Continue**.
- **Manage Recipe**: Output item combo box, output quantity and crafting duration inputs, and an ingredient list with **Add Ingredient**, **Modify Ingredient**, and **Remove Ingredient** buttons.
- **Manage Ingredient**: An item combo box, a quantity input, and **Continue** on one row.
- Messages and confirmations use `MessageBox` with the title `Recipe Mechanic`.
