# 0001. .NET and WPF Desktop App

- Status: Accepted
- Date: 2026-11-28

## Context

The shared conventions prefer TypeScript web applications with TanStack Start and Bun, or Python with uv. Recipe Mechanic edits recipe files inside a local Scrap Mechanic installation, a Windows game distributed through Steam, so it needs direct file system access, native file dialogs, and `steam://` links on the player's machine.

## Decision

Keep the app as a .NET 8 WPF desktop application in C#, built with the `dotnet` CLI from [`RecipeMechanic.sln`](../../RecipeMechanic.sln), with `dotnet format` for formatting. The `Justfile` wraps `dotnet restore`, `dotnet run`, `dotnet build`, and `dotnet format`. A TypeScript web app was not chosen because a browser cannot read and write the game folder directly, and a migration is out of scope for this archived project.

## Consequences

- The app runs on Windows only. On Linux and macOS, `EnableWindowsTargeting=true` lets the project restore, format, and build, but not run.
- There is no `packages.lock.json`, so `just install` runs `dotnet restore` without locked mode.
- Releases come from the GitHub Actions canary workflow on a Windows runner. See [Canary Builds](../guides/canary.md).
