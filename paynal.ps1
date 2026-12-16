# Paynal (Windows PowerShell) — Gestor de paquetes para Proyecto Huitzilopochtli
param(
    [Parameter(Position = 0)]
    [string]$Comando = "ayuda",
    [Parameter(Position = 1)]
    [string]$Paquete = ""
)

$ErrorActionPreference = "Stop"
$Raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
$Repo = if ($env:HUITZI_REPO) { $env:HUITZI_REPO } else { "Denisovich728/Huizilopochtli" }
$Rama = if ($env:HUITZI_RAMA) { $env:HUITZI_RAMA } else { "main" }
$ZipUrl = "https://github.com/$Repo/archive/refs/heads/$Rama.zip"
$Validos = @("compilador", "tenoch", "uxmal", "chichen", "chacmultun", "ejemplos", "todos")

function Mostrar-Ayuda {
    Write-Host "Paynal — Gestor de paquetes para Proyecto Huitzilopochtli ($Repo@$Rama)"
    Write-Host "Uso:"
    Write-Host "  paynal.ps1 instalar <paquete>   (compilador, tenoch, uxmal, chichen, chacmultun, ejemplos, todos)"
    Write-Host "  paynal.ps1 actualizar [paquete]"
    Write-Host "  paynal.ps1 quitar <paquete>"
    Write-Host "  paynal.ps1 listar"
}

function Obtener-Repo([string]$TmpDir) {
    $ZipPath = Join-Path $TmpDir "repo.zip"
    Write-Host "Descargando desde $ZipUrl..."
    Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing
    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    $Sub = Get-ChildItem -Path $TmpDir -Directory | Select-Object -First 1
    return $Sub.FullName
}

function Aplicar-Paquete([string]$SrcRoot, [string]$Pkg) {
    if ($Pkg -eq "compilador") {
        $Dst = Join-Path $Raiz "xochiquetzal"
        if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
        Copy-Item -Recurse -Force (Join-Path $SrcRoot "xochiquetzal") $Dst
        Write-Host "[OK] compilador instalado en $Dst"
    } else {
        $Src = Join-Path $SrcRoot $Pkg
        if (-not (Test-Path $Src)) { throw "El paquete '$Pkg' no existe en el repositorio." }
        $Dst = Join-Path $Raiz $Pkg
        if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
        Copy-Item -Recurse -Force $Src $Dst
        Write-Host "[OK] $Pkg instalado en $Dst"
    }
}

switch ($Comando.ToLower()) {
    { $_ -in @("instalar", "install") } {
        if (-not $Paquete -or ($Validos -notcontains $Paquete)) {
            throw "Paquete inválido '$Paquete'. Usa 'paynal.ps1 listar'."
        }
        $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("paynal_" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $Tmp | Out-Null
        try {
            $SrcRoot = Obtener-Repo $Tmp
            if ($Paquete -eq "todos") {
                foreach ($p in @("compilador", "tenoch", "uxmal", "chichen", "chacmultun", "ejemplos")) {
                    Aplicar-Paquete $SrcRoot $p
                }
            } else {
                Aplicar-Paquete $SrcRoot $Paquete
            }
        } finally {
            if (Test-Path $Tmp) { Remove-Item -Recurse -Force $Tmp }
        }
    }
    { $_ -in @("actualizar", "update") } {
        if ($Paquete) {
            & $MyInvocation.MyCommand.Path "instalar" $Paquete
            exit 0
        }
        $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("paynal_" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $Tmp | Out-Null
        try {
            $SrcRoot = Obtener-Repo $Tmp
            foreach ($p in @("compilador", "tenoch", "uxmal", "chichen", "chacmultun", "ejemplos")) {
                $DirCheck = if ($p -eq "compilador") { Join-Path $Raiz "xochiquetzal" } else { Join-Path $Raiz $p }
                if (Test-Path $DirCheck) { Aplicar-Paquete $SrcRoot $p }
            }
        } finally {
            if (Test-Path $Tmp) { Remove-Item -Recurse -Force $Tmp }
        }
    }
    { $_ -in @("quitar", "remove") } {
        if ($Paquete -in @("uxmal", "chichen", "chacmultun", "ejemplos")) {
            $Dst = Join-Path $Raiz $Paquete
            if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
            Write-Host "[OK] $Paquete eliminado"
        } else {
            throw "Paquete no removible o desconocido: '$Paquete'"
        }
    }
    { $_ -in @("listar", "list") } {
        Write-Host "=== Paquetes de Proyecto Huitzilopochtli ($Repo@$Rama) ==="
        foreach ($p in @("compilador", "tenoch", "uxmal", "chichen", "chacmultun", "ejemplos")) {
            $DirCheck = if ($p -eq "compilador") { Join-Path $Raiz "xochiquetzal" } else { Join-Path $Raiz $p }
            $Estado = if (Test-Path $DirCheck) { "instalado" } else { "no instalado" }
            Write-Host ("{0,-14} {1,-14} {2}" -f $p, $Estado, $DirCheck)
        }
    }
    default { Mostrar-Ayuda }
}
