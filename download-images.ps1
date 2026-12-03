# Downloads every image the old WordPress site uses into .\images\
# Run from the site folder:  powershell -ExecutionPolicy Bypass -File .\download-images.ps1
# Works in Windows PowerShell 5.1 and PowerShell 7+.

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'   # makes Invoke-WebRequest much faster in 5.1

Set-Location -Path $PSScriptRoot
$base   = 'https://www.electrificationcollaboration.com/wp-content/uploads'
$outDir = Join-Path $PSScriptRoot 'images'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$ok = 0; $failed = @()
Get-Content (Join-Path $PSScriptRoot 'images.txt') | Where-Object { $_.Trim() } | ForEach-Object {
    $rel  = $_.Trim()
    $name = Split-Path $rel -Leaf
    $dest = Join-Path $outDir $name
    Write-Host "-> images\$name"
    try {
        Invoke-WebRequest -Uri "$base/$rel" -OutFile $dest -UseBasicParsing
        $ok++
    } catch {
        Write-Warning "Failed: $rel ($($_.Exception.Message))"
        $failed += $rel
    }
}

Write-Host "`nDone: $ok downloaded, $($failed.Count) failed."
if ($failed.Count) { $failed | ForEach-Object { Write-Host "  $_" } }
