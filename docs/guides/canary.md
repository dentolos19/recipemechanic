# Canary Builds

The [canary workflow](../../.github/workflows/canary.yml) publishes a prerelease build of the app.

## Triggers

- A push to `main` that changes files under `src/`.
- A manual run from the GitHub Actions tab.

## Steps

1. A `windows-latest` runner runs `dotnet publish RecipeMechanic.sln --output build` and zips the output as `recipemechanic.zip`.
2. An `ubuntu-latest` runner replaces the `canary` release, titled `Canary Build`, with the new zip.

## Local Builds

To produce the same output locally on Windows, run the publish command from the repository root. The `.tmp/` folder is ignored by Git.

```sh
dotnet publish RecipeMechanic.sln --output .tmp/build
```

The repository is archived on GitHub, so the workflow no longer runs and no release is currently published.
