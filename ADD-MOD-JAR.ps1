$ErrorActionPreference = "Stop"
$project = Join-Path $HOME "Downloads\GENOCIDE_Fabric_1.21.11"
$libs = Join-Path $project "build\libs"
$jar = Get-ChildItem $libs -Filter "*.jar" -File |
    Where-Object { $_.Name -notmatch "sources|dev|javadoc" } |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

if (-not $jar) {
    throw "No compiled JAR found in $libs. Run .\gradlew.bat build first."
}

$destination = Join-Path $PSScriptRoot "GENOCIDE-1.0.0.jar"
Copy-Item $jar.FullName $destination -Force
Write-Host "Website download file ready:" -ForegroundColor Green
Write-Host $destination
Write-Host "Open index.html to test the download button."
