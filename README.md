# Uno.Pascal

Nepenthe is a Uno Platform desktop application written in RemObjects Elements Oxygene (Object Pascal) for .NET 10.

## Repository layout

- `Pascal/Start.pas` initializes ICU, builds the Uno host and opens the application window. Windows defines `WIN32_HOST` to select `UseWin32()`. macOS uses `UseMacOS()`.
- `Pascal/Controls.pas` loads `Pascal/MainPage.xaml` from the embedded resource `Deck.MainPage.xaml` and connects the button handler.
- `Mac/` and `Windows/` each contain a `Nepenthe.sln` solution, a `Nepenthe.elements` project, a `Runtime.proj` for platform dependencies and launch scripts.
- `global.json` selects the .NET 10 SDK.

## Prerequisites

Install the .NET 10 SDK (10.0.100 or a later 10.0 feature band) and RemObjects Elements with Oxygene. Use Fire on Apple Silicon macOS (`osx-arm64`) or Water on x64 Windows (`win-x64`). If Elements is installed outside its default location, set `EBUILD_DLL` to the full path of `EBuild.dll`.

Run the commands below from the repository root. The first build needs NuGet access. Each launcher restores packages into `.cache/packages/`, stages the platform runtime in its own `out/` directory and compiles the shared sources with EBuild. Check mode initializes ICU and constructs the host without opening a window. Run the regular launcher to exercise XAML loading and the button.

## macOS

### Build and run

In Terminal, run this command from the repository root.

```sh
./Mac/launch.command
```

If you're already in the `Mac/` directory, run `./launch.command`. You can also double-click `launch.command` in Finder.

### Check the build without opening a window

From the repository root, run the launcher in check mode.

```sh
NEPENTHE_CHECK=1 ./Mac/launch.command
```

### Open in Fire

1. Run the build check above once to prepare the Uno dependencies.
2. Open `Mac/Nepenthe.sln` in Fire.

## Windows

Build and launch from PowerShell.

```powershell
.\Windows\launch.cmd
```

The launcher sets RemoteSigned only for its PowerShell process. To check the build and prepare dependencies for Water, run the following command.

```powershell
.\Windows\launch.cmd -Check
```

Open `Windows\Nepenthe.sln` in Water and press Ctrl+R. If Water reports access denied for `Nepenthe.dll`, close the running application and stop the debug session before rebuilding.
