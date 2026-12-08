param([string]$LibrariesDir = 'E:/Games/Minecraft/Modrinth/meta/libraries')
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$deps = @(
  'net/minecraft/client/1.21.1-20240808.144430/client-1.21.1-20240808.144430-srg.jar',
  'net/neoforged/fancymodloader/loader/4.0.45/loader-4.0.45.jar',
  'net/fabricmc/sponge-mixin/0.16.4+mixin.0.8.7/sponge-mixin-0.16.4+mixin.0.8.7.jar',
  'net/neoforged/mergetool/2.0.0/mergetool-2.0.0-api.jar'
) | ForEach-Object { Join-Path $LibrariesDir $_ }
foreach ($dep in $deps) { if (-not (Test-Path -LiteralPath $dep)) { throw "Missing dependency: $dep" } }
New-Item -ItemType Directory -Force build, dist | Out-Null
javac -proc:none --release 21 -cp ($deps -join ';') -d build src/compat/DragonCameraCompat.java src/compat/LeawindMixin.java
if ($LASTEXITCODE -ne 0) { throw 'Compilation failed' }
Copy-Item resources/* build -Recurse -Force
jar --create --file dist/dragon-camera-compat-1.0.0.jar -C build .
if ($LASTEXITCODE -ne 0) { throw 'Packaging failed' }
