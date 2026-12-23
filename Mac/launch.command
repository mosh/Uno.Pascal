#!/bin/bash
set -eu
cd "$(dirname "$0")"
export DOTNET_CLI_HOME="$(dirname "$PWD")/.cache"
export NUGET_PACKAGES="$DOTNET_CLI_HOME/packages"
export DOTNET_EnableDiagnostics=0
dotnet msbuild Runtime.proj -restore -t:Stage
cp "$NUGET_PACKAGES"/{uno.winrt,uno.foundation}/7.0.65/uno-runtime/net10.0/generic/*.dll out/
dotnet "${EBUILD_DLL:-/Applications/Fire.app/Contents/Resources/EBuild.dll}" Nepenthe.elements --intermediatebasefolder:"$PWD/obj-pas" --output-folder:"$PWD/out" --no-cache
# Use .NET's application-directory probing for the staged NuGet dependencies.
if [ -f out/Nepenthe.deps.json ]; then mv -f out/Nepenthe.deps.json obj-pas/; fi
exec dotnet out/Nepenthe.dll
