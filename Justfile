set dotenv-load
set dotenv-filename := dotenv_file
set dotenv-override

environment := ""
dotenv_file := if environment == "" { ".env" } else { ".env." + environment }

setup: install

install:
    dotnet restore

start:
    dotnet run --project src/RecipeMechanic

build:
    dotnet build

check:
    dotnet format && dotnet build
