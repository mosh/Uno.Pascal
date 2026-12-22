# Uno.Pascal
Apple Silicon Mac with .NET 10 SDK and RemObjects Fire. Set EBUILD_DLL if Fire is installed elsewhere.
Run ./Native/launch.command from the project root. First launch downloads NuGet packages to .cache. Keep Native and Pascal together. For a clean move, omit .cache, Native/obj, Native/obj-pas and Native/out.
NEPENTHE_CHECK=1 ./Native/launch.command checks compilation and host construction without opening the window.
