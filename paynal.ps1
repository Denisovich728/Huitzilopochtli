# Paynal (Windows PowerShell) — Gestor de paquetes para Proyecto Huitzilopochtli
param(
    [Parameter(Position = 0)]
    [string]$Comando = "ayuda",
    [Parameter(Position = 1)]
    [string]$Paquete = "",
    [Parameter(Position = 2)]
    [string]$Version = ""
)

$ErrorActionPreference = "Stop"
$Raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
$Repo = if ($env:HUITZI_REPO) { $env:HUITZI_REPO } else { "Denisovich728/Huitzilopochtli" }
$Rama = if ($env:HUITZI_RAMA) { $env:HUITZI_RAMA } else { "main" }
$ZipUrl = "https://github.com/$Repo/archive/refs/heads/$Rama.zip"
$AmaxcaliUrl = "https://raw.githubusercontent.com/$Repo/$Rama/amaxcali.txt"

function Mostrar-Ayuda {
    Write-Host "Paynal — Gestor de paquetes para Proyecto Huitzilopochtli ($Repo@$Rama)"
    Write-Host "Uso:"
    Write-Host "  paynal.ps1 instalar <paquete> [reciente|vX.Y]  (o 'todo' / 'todos')"
    Write-Host "  paynal.ps1 actualizar [paquete]"
    Write-Host "  paynal.ps1 quitar <paquete>"
    Write-Host "  paynal.ps1 listar"
    Write-Host "  paynal.ps1 versiones"
    Write-Host "  paynal.ps1 usar <reciente|vX.Y>"
}

function Leer-Amaxcali {
    $texto = ""
    try {
        $resp = Invoke-WebRequest -Uri $AmaxcaliUrl -UseBasicParsing -TimeoutSec 5
        $texto = $resp.Content
    } catch {
        $localPath = Join-Path $Raiz "amaxcali.txt"
        if (Test-Path $localPath) {
            $texto = Get-Content -Raw -Path $localPath
        }
    }
    if (-not $texto) { throw "No se pudo leer amaxcali.txt ni en línea ni localmente." }
    $lista = @()
    foreach ($linea in ($texto -split "`r?`n")) {
        $l = $linea.Trim()
        if (-not $l -or $l.StartsWith("#")) { continue }
        $partes = $l -split '\|', 4
        if ($partes.Count -ge 4) {
            $lista += [PSCustomObject]@{
                Paquete = $partes[0]
                Carpeta = $partes[1]
                Version = $partes[2]
                Desc    = $partes[3]
            }
        }
    }
    return $lista
}

function Obtener-Repo([string]$TmpDir) {
    $ZipPath = Join-Path $TmpDir "repo.zip"
    Write-Host "Descargando desde $ZipUrl..."
    Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing
    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    $Sub = Get-ChildItem -Path $TmpDir -Directory | Select-Object -First 1
    return $Sub.FullName
}

function Seleccionar-VersionCompilador([string]$VerReq) {
    $vdir = Join-Path $Raiz "xochiquetzal\versiones"
    if (-not (Test-Path $vdir)) { throw "No existe $vdir. Instala primero 'compilador'." }
    $dirs = Get-ChildItem -Path $vdir -Directory | Where-Object { $_.Name -match '^v\d+' } | Sort-Object Name
    $target = if ($VerReq -eq "reciente" -or -not $VerReq) {
        ($dirs | Select-Object -Last 1).Name
    } else {
        $VerReq
    }
    if (-not $target -or -not (Test-Path (Join-Path $vdir $target))) {
        throw "La versión '$VerReq' no existe en $vdir."
    }
    Set-Content -Path (Join-Path $vdir "ACTUAL") -Value $target -NoNewline
    Write-Host "[OK] versión activa del compilador: $target"
}

function Aplicar-Paquete([string]$SrcRoot, [string]$Pkg, [string]$Carpeta, [string]$VerReq = "") {
    if ($Pkg -eq "compilador") {
        $Dst = Join-Path $Raiz "xochiquetzal"
        if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
        Copy-Item -Recurse -Force (Join-Path $SrcRoot "xochiquetzal") $Dst
        $srcAmax = Join-Path $SrcRoot "amaxcali.txt"
        if (Test-Path $srcAmax) { Copy-Item -Force $srcAmax (Join-Path $Raiz "amaxcali.txt") }
        Write-Host "[OK] compilador instalado en $Dst"
        if ($VerReq) { Seleccionar-VersionCompilador $VerReq }
    } elseif ($Pkg -eq "escritorio") {
        foreach ($d in @("extras", "assets")) {
            $s = Join-Path $SrcRoot $d
            $dst = Join-Path $Raiz $d
            if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
            if (Test-Path $s) { Copy-Item -Recurse -Force $s $dst }
        }
        Write-Host "[OK] escritorio (recursos .hu) instalado"
    } else {
        $Src = Join-Path $SrcRoot $Carpeta
        if (-not (Test-Path $Src)) { throw "El paquete '$Pkg' no existe en el repositorio." }
        $Dst = Join-Path $Raiz $Carpeta
        if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
        Copy-Item -Recurse -Force $Src $Dst
        Write-Host "[OK] $Pkg instalado en $Dst"
    }
}

$Catalogo = Leer-Amaxcali

switch ($Comando.ToLower()) {
    { $_ -in @("instalar", "install") } {
        $esTodo = ($Paquete -in @("todo", "todos"))
        $item = $Catalogo | Where-Object { $_.Paquete -eq $Paquete } | Select-Object -First 1
        if (-not $esTodo -and -not $item) {
            throw "Paquete inválido '$Paquete'. Usa 'paynal.ps1 listar'."
        }
        $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("paynal_" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $Tmp | Out-Null
        try {
            $SrcRoot = Obtener-Repo $Tmp
            if ($esTodo) {
                $verEff = if ($Version) { $Version } else { "reciente" }
                foreach ($p in $Catalogo) {
                    $v = if ($p.Paquete -eq "compilador") { $verEff } else { "" }
                    Aplicar-Paquete $SrcRoot $p.Paquete $p.Carpeta $v
                }
            } else {
                Aplicar-Paquete $SrcRoot $item.Paquete $item.Carpeta $Version
            }
        } finally {
            if (Test-Path $Tmp) { Remove-Item -Recurse -Force $Tmp }
        }
    }
    { $_ -in @("actualizar", "update") } {
        if ($Paquete) {
            & $MyInvocation.MyCommand.Path "instalar" $Paquete $Version
            exit 0
        }
        $Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("paynal_" + [System.Guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $Tmp | Out-Null
        try {
            $SrcRoot = Obtener-Repo $Tmp
            foreach ($p in $Catalogo) {
                $DirCheck = if ($p.Paquete -eq "escritorio") { Join-Path $Raiz "extras" } else { Join-Path $Raiz $p.Carpeta }
                if (Test-Path $DirCheck) { Aplicar-Paquete $SrcRoot $p.Paquete $p.Carpeta }
            }
        } finally {
            if (Test-Path $Tmp) { Remove-Item -Recurse -Force $Tmp }
        }
    }
    { $_ -in @("quitar", "remove") } {
        if ($Paquete -in @("uxmal", "chichen", "chacmultun", "texcoco", "tepexi", "tezcatlipoca", "ejemplos")) {
            $Dst = Join-Path $Raiz $Paquete
            if (Test-Path $Dst) { Remove-Item -Recurse -Force $Dst }
            Write-Host "[OK] $Paquete eliminado"
        } else {
            throw "Paquete no removible o desconocido: '$Paquete'"
        }
    }
    { $_ -in @("listar", "list") } {
        Write-Host "=== Paquetes de Proyecto Huitzilopochtli ($Repo@$Rama) ==="
        Write-Host ("{0,-14} {1,-8} {2,-14} {3}" -f "PAQUETE", "VER", "ESTADO", "DESCRIPCION")
        foreach ($p in $Catalogo) {
            $DirCheck = if ($p.Paquete -eq "escritorio") { Join-Path $Raiz "extras" } else { Join-Path $Raiz $p.Carpeta }
            $Estado = if (Test-Path $DirCheck) { "instalado" } else { "no instalado" }
            Write-Host ("{0,-14} {1,-8} {2,-14} {3}" -f $p.Paquete, $p.Version, $Estado, $p.Desc)
        }
    }
    { $_ -in @("versiones", "versions") } {
        $vdir = Join-Path $Raiz "xochiquetzal\versiones"
        $actualFile = Join-Path $vdir "ACTUAL"
        $actual = if (Test-Path $actualFile) { (Get-Content -Raw $actualFile).Trim() } else { "" }
        Write-Host "=== Versiones de Xochiquetzal ==="
        if (Test-Path $vdir) {
            Get-ChildItem -Path $vdir -Directory | Where-Object { $_.Name -match '^v\d+' } | Sort-Object Name | ForEach-Object {
                if ($_.Name -eq $actual) { Write-Host "  * $($_.Name) (activa)" }
                else { Write-Host "    $($_.Name)" }
            }
        } else {
            Write-Host "  (compilador no instalado)"
        }
    }
    { $_ -in @("usar", "use") } {
        if (-not $Paquete) { throw "Indica una versión: 'paynal.ps1 usar v0.17' o 'reciente'." }
        Seleccionar-VersionCompilador $Paquete
    }
    default { Mostrar-Ayuda }
}
