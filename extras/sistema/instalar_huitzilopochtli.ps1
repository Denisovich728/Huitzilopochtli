# Instalador Paynal-first de Proyecto Huitzilopochtli para Windows (PowerShell)
$ErrorActionPreference = "Stop"
$Repo = if ($env:HUITZI_REPO) { $env:HUITZI_REPO } else { "Denisovich728/Huitzilopochtli" }
$Rama = if ($env:HUITZI_RAMA) { $env:HUITZI_RAMA } else { "main" }
$Destino = if ($env:HUITZI_HOME) { $env:HUITZI_HOME } else { Join-Path $env:USERPROFILE ".huitzilopochtli" }
$RawBase = "https://raw.githubusercontent.com/$Repo/$Rama"

New-Item -ItemType Directory -Force -Path $Destino | Out-Null

Write-Host "1/3 Descargando Paynal..."
$PaynalPath = Join-Path $Destino "paynal.ps1"
Invoke-WebRequest -Uri "$RawBase/paynal.ps1" -OutFile $PaynalPath -UseBasicParsing

$BatPath = Join-Path $Destino "paynal.cmd"
"@echo off`r`npowershell -NoProfile -ExecutionPolicy Bypass -File `"%~dp0paynal.ps1`" %*`r`n" | Set-Content -Path $BatPath -Encoding ASCII

$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not ($UserPath -split ";" | Where-Object { $_ -eq $Destino })) {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$Destino", "User")
    $env:Path = "$env:Path;$Destino"
}

Write-Host "2/3 Instalando compilador y tenoch vía Paynal..."
& powershell -NoProfile -ExecutionPolicy Bypass -File $PaynalPath instalar compilador
& powershell -NoProfile -ExecutionPolicy Bypass -File $PaynalPath instalar tenoch

Write-Host "3/3 Instalación lista en $Destino"
Write-Host "Abre una nueva terminal y usa: paynal listar | paynal instalar todo reciente | paynal versiones | paynal usar v1.0"
