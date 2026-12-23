# Uno.Pascal

## Windows x64

Install the .NET 10 SDK and RemObjects Elements with Oxygene. If Elements is installed outside its default location, set `EBUILD_DLL` to the full path of `EBuild.dll`.

From the repository root, run the following in PowerShell.

```powershell
.\Windows\launch.cmd
```

The launcher uses RemoteSigned for its PowerShell process only. Your saved execution policy stays unchanged.

The script restores Uno Platform 7.0.65 into `.cache`, stages the Win32 and Skia dependencies in `Windows/out`, compiles the Oxygene application with EBuild and starts it. Run `.\Windows\launch.cmd -Check` to build and construct the host without opening a window.

Both projects compile `Native/Start.pas` and `Pascal/Controls.pas`. The Windows project defines `WIN32_HOST` to select `UseWin32()`. The macOS project uses `UseMacOS()`.

### Running in Water

On a fresh checkout, run `.\Windows\launch.cmd -Check` once to stage the Uno dependencies. Open `Windows\Nepenthe.sln` in Water and press Ctrl+R. If Water reports access denied for `Nepenthe.dll`, close the running application and stop the debug session before rebuilding.

## macOS
Apple Silicon Mac with .NET 10 SDK and RemObjects Fire. Set EBUILD_DLL if Fire is installed elsewhere.
Run ./Native/launch.command from the project root. First launch downloads NuGet packages to .cache. Keep Native and Pascal together. For a clean move, omit .cache, Native/obj, Native/obj-pas and Native/out.
NEPENTHE_CHECK=1 ./Native/launch.command checks compilation and host construction without opening the window.
