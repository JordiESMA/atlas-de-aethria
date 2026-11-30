param(
    [string]$BuildFolder = 'Build/Candidate/AtlasDeAethria',
    [string]$OutputFolder = 'Build/Entrega-1.2.1'
)
$ErrorActionPreference = 'Stop'
$atlasRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
Set-Location -LiteralPath $atlasRoot
$atlasBuildPath = (Resolve-Path -LiteralPath $BuildFolder).Path
$atlasOutputPath = [IO.Path]::GetFullPath((Join-Path $atlasRoot $OutputFolder))
if (-not $atlasOutputPath.StartsWith($atlasRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'La salida debe estar dentro del proyecto.'
}
$atlasService = Join-Path $atlasBuildPath 'Atlas de Aethria_Data/StreamingAssets/P2PHost/index.js'
$atlasHash = (Get-FileHash -LiteralPath 'server/index.js' -Algorithm SHA256).Hash
foreach ($atlasFile in @('Assets/StreamingAssets/P2PHost/index.js', $atlasService)) {
    if ((Get-FileHash -LiteralPath $atlasFile -Algorithm SHA256).Hash -ne $atlasHash) {
        throw "Servicio desincronizado: $atlasFile. Recompila con Atlas/Build Windows Player."
    }
}
New-Item -ItemType Directory -Path $atlasOutputPath -Force | Out-Null
$atlasStage = Join-Path $atlasOutputPath 'contenido'
if (Test-Path -LiteralPath $atlasStage) { throw 'La carpeta de preparación ya existe. Elige otra salida para evitar mezclar versiones.' }
New-Item -ItemType Directory -Path $atlasStage | Out-Null
Copy-Item -LiteralPath $atlasBuildPath -Destination (Join-Path $atlasStage 'AtlasDeAethria') -Recurse
Copy-Item -LiteralPath 'documentacion' -Destination $atlasStage -Recurse
Copy-Item -LiteralPath 'server' -Destination $atlasStage -Recurse
@'
ATLAS DE AETHRIA 1.2.1 - ENTREGA

Extrae todo el ZIP y abre AtlasDeAethria/Atlas de Aethria.exe.
El juego necesita los archivos que tiene al lado. No requiere Unity ni instalar Node.js.

Documentacion academica: documentacion/README.md.
Reglas actualizadas: documentacion/06_Regles_1.2.md.
Guion de exposicion: documentacion/04_Guio_exposicio.md.

La carpeta server incluye el servicio y lanzadores de diagnostico.
Para jugar en local no necesitas abrir puertos ni iniciar el servicio.
En P2P el juego inicia el servicio del anfitrion automaticamente.
'@ | Set-Content -LiteralPath (Join-Path $atlasStage 'LEEME.txt') -Encoding utf8
Copy-Item -LiteralPath (Join-Path $atlasStage 'LEEME.txt') -Destination (Join-Path $atlasStage 'AtlasDeAethria/LEEME.txt')
Add-Type -AssemblyName System.IO.Compression.FileSystem
$atlasGameZip = Join-Path $atlasOutputPath 'Atlas-de-Aethria-P2P-Entrega.zip'
$atlasDocsZip = Join-Path $atlasOutputPath 'Atlas-de-Aethria-Documentacion.zip'
[IO.Compression.ZipFile]::CreateFromDirectory($atlasStage, $atlasGameZip, [IO.Compression.CompressionLevel]::Optimal, $false)
# Create the documentation ZIP from the same staged snapshot; include its directory.
$atlasArchive = [IO.Compression.ZipFile]::Open($atlasDocsZip, [IO.Compression.ZipArchiveMode]::Create)
try {
    $atlasDocs = Join-Path $atlasStage 'documentacion'
    foreach ($atlasFile in Get-ChildItem -LiteralPath $atlasDocs -File -Recurse) {
        $atlasEntry = 'documentacion/' + $atlasFile.FullName.Substring($atlasDocs.Length + 1).Replace('\', '/')
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($atlasArchive, $atlasFile.FullName, $atlasEntry) | Out-Null
    }
} finally { $atlasArchive.Dispose() }
$atlasArchive = [IO.Compression.ZipFile]::OpenRead($atlasGameZip)
try {
    $atlasEntries = @($atlasArchive.Entries | ForEach-Object { $_.FullName.Replace('\', '/') })
    foreach ($atlasRequired in @('AtlasDeAethria/Atlas de Aethria.exe', 'AtlasDeAethria/UnityPlayer.dll', 'AtlasDeAethria/Atlas de Aethria_Data/Managed/Assembly-CSharp.dll', 'AtlasDeAethria/Atlas de Aethria_Data/StreamingAssets/P2PHost/node.exe', 'documentacion/README.md', 'documentacion/01_Memoria.md', 'documentacion/03_Extractes_converses.md', 'documentacion/04_Guio_exposicio.md', 'server/index.js')) {
        if ($atlasRequired -notin $atlasEntries) { throw "Falta en el ZIP: $atlasRequired" }
    }
    Write-Output "ZIP verificado: $($atlasEntries.Count) entradas. Juego y documentacion separados."
} finally { $atlasArchive.Dispose() }
@($atlasGameZip, $atlasDocsZip) | ForEach-Object {
    $atlasSum = Get-FileHash -LiteralPath $_ -Algorithm SHA256
    "$($atlasSum.Hash.ToLowerInvariant())  $([IO.Path]::GetFileName($_))"
} | Set-Content -LiteralPath (Join-Path $atlasOutputPath 'SHA256SUMS.txt') -Encoding ascii
Write-Output "Entrega preparada en $atlasOutputPath"
