param([switch]$Check)
$ErrorActionPreference = 'Stop'
$previousCheck = $env:NEPENTHE_CHECK
Push-Location $PSScriptRoot
try {
    $dotnet = (Get-Command dotnet.exe -ErrorAction SilentlyContinue).Source
    if (!$dotnet) { $dotnet = "$env:ProgramFiles\dotnet\dotnet.exe" }
    $ebuild = $env:EBUILD_DLL
    if (!$ebuild) {
        $ebuild = "${env:ProgramFiles(x86)}\RemObjects Software\Elements\Bin\EBuild.dll"
    }
    $packages = Join-Path $PSScriptRoot '..\.cache\packages'
    & $dotnet msbuild Runtime.proj -restore -t:Stage "-p:RestorePackagesPath=$packages"
    if ($LASTEXITCODE) { throw 'Uno runtime staging failed' }

    & $dotnet $ebuild Nepenthe.elements "--intermediatebasefolder:$PWD\obj-pas" "--output-folder:$PWD\out" --no-cache
    if ($LASTEXITCODE) { throw 'EBuild failed' }

    # Let .NET probe the staged runtime assemblies beside Nepenthe.dll.
    if (Test-Path out/Nepenthe.deps.json) {
        Move-Item out/Nepenthe.deps.json obj-pas/ -Force
    }
    if ($Check) { $env:NEPENTHE_CHECK = '1' }
    & $dotnet out/Nepenthe.dll
    if ($LASTEXITCODE) { throw "Nepenthe exited with code $LASTEXITCODE" }
} finally {
    $env:NEPENTHE_CHECK = $previousCheck
    Pop-Location
}

