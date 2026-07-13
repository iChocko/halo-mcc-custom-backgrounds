# =====================================================================
#  comun.ps1 - Funciones compartidas / shared functions
#  NO ejecutes este archivo directamente / do NOT run this file directly.
#  (Textos sin acentos a proposito / text has no accents on purpose,
#   so it displays correctly on any PC/console)
# =====================================================================

. (Join-Path $PSScriptRoot 'lang.ps1')

$Script:KitVersion      = '2.0.0'
$Script:AppId           = '976730'
$Script:ProcesoMcc      = 'MCC-Win64-Shipping'
$Script:ArchivoMenu     = 'FMS_MainMenu_v2.bk2'
$Script:PaginaRad       = 'http://www.radgametools.com/bnkdown.htm'

$Script:KitRoot         = Split-Path -Parent $PSScriptRoot
$Script:CarpetaVideo    = Join-Path $Script:KitRoot 'PUT-YOUR-VIDEO-HERE - PON-TU-VIDEO-AQUI'
$Script:ConfigFile      = Join-Path $PSScriptRoot 'config.txt'
$Script:CarpetaRespaldo = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'MCC_Respaldo_Fondos'
$Script:LogFile         = Join-Path $Script:KitRoot 'kit-log.txt'

# ------------------------- log de depuracion / debug log -------------------------

# Todo lo que ve el usuario (y varios detalles extra) queda en kit-log.txt.
# Everything the user sees (plus extra detail) is appended to kit-log.txt.
function Write-Log([string]$Texto) {
    try {
        $linea = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  ' + $Texto
        Add-Content -Path $Script:LogFile -Value $linea -Encoding UTF8 -ErrorAction Stop
    } catch { }
}

function Start-KitLog([string]$NombreScript) {
    Write-Log ('============ ' + $NombreScript + ' | kit v' + $Script:KitVersion + ' ============')
    Write-Log ('Idioma/Language: ' + $Script:Idioma + ' | PowerShell ' + $PSVersionTable.PSVersion + ' | ' + [Environment]::OSVersion.VersionString)
    Write-Log ('KitRoot: ' + $Script:KitRoot)
    Write-Log ('Usuario/User: ' + $env:USERNAME + ' | Admin: ' + ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))
}

# Resumen de un archivo para el log: tamano | tipo Bink | fecha de modificacion.
# One-line file summary for the log: size | Bink type | last write time.
function Get-FileStamp([string]$Ruta) {
    if (-not (Test-Path -LiteralPath $Ruta)) { return 'NO EXISTE / MISSING' }
    $f = Get-Item -LiteralPath $Ruta
    return ('{0:N0} bytes | {1} | mod {2:yyyy-MM-dd HH:mm:ss}' -f $f.Length, (Get-BinkTipo $Ruta), $f.LastWriteTime)
}

# Copia origen -> destino y VERIFICA que el destino realmente quedo igual al
# origen (mismo tamano). Devuelve $false si la copia "paso" pero no cambio nada.
# Copies source -> destination and VERIFIES the destination really matches the
# source (same size). Returns $false if the copy "worked" but nothing changed.
# Lanza excepcion en errores de permisos (el que llama decide reintentar como admin).
function Instalar-Verificado([string]$Origen, [string]$Destino) {
    Write-Log ('COPY origen/src : ' + $Origen + ' [' + (Get-FileStamp $Origen) + ']')
    Write-Log ('COPY destino/dst (antes/before): ' + $Destino + ' [' + (Get-FileStamp $Destino) + ']')
    Copy-Item -LiteralPath $Origen -Destination $Destino -Force -ErrorAction Stop
    Write-Log ('COPY destino/dst (despues/after): ' + $Destino + ' [' + (Get-FileStamp $Destino) + ']')
    $src = Get-Item -LiteralPath $Origen
    $dst = Get-Item -LiteralPath $Destino -ErrorAction SilentlyContinue
    if (-not $dst -or $dst.Length -ne $src.Length) {
        Write-Log 'COPY VERIFICACION FALLO / VERIFY FAILED: el destino no coincide con el origen (size mismatch)'
        return $false
    }
    return $true
}

if ($Script:Idioma -eq 'EN') {
    $Script:Msg = @{
        Cerrando          = 'Closing the game, please wait...'
        RespaldoExiste    = 'The backup of the original background already exists: {0}'
        OrigenNoExiste    = "Could not find the game's original file: {0}"
        SinEspacio        = 'Not enough free space on drive {0}: to save the backup ({1} MB).'
        GuardandoRespaldo = 'Saving backup of the original background ({0} MB). This can take 1-2 minutes...'
        ErrorCopiaResp    = 'Could not copy the backup: {0}'
        RespaldoGuardado  = 'Backup saved to: {0}'
        PresionaEnter     = 'Press ENTER to close this window'
    }
} else {
    $Script:Msg = @{
        Cerrando          = 'Cerrando el juego, espera unos segundos...'
        RespaldoExiste    = 'El respaldo del fondo original ya existe: {0}'
        OrigenNoExiste    = 'No se encontro el archivo original del juego: {0}'
        SinEspacio        = 'No hay espacio libre suficiente en la unidad {0}: para guardar el respaldo ({1} MB).'
        GuardandoRespaldo = 'Guardando respaldo del fondo original ({0} MB). Puede tardar 1-2 minutos...'
        ErrorCopiaResp    = 'No se pudo copiar el respaldo: {0}'
        RespaldoGuardado  = 'Respaldo guardado en: {0}'
        PresionaEnter     = 'Presiona ENTER para cerrar esta ventana'
    }
}

# ------------------------- utilidades de pantalla / screen helpers -------------------------

function Write-Titulo([string]$Texto) {
    Write-Host ''
    Write-Host ('=' * 66) -ForegroundColor Cyan
    Write-Host ('   ' + $Texto) -ForegroundColor Cyan
    Write-Host ('=' * 66) -ForegroundColor Cyan
    Write-Host ''
}

# Cada mensaje visible tambien queda registrado en kit-log.txt.
# Every visible message is also recorded in kit-log.txt.
function Write-Ok([string]$t)    { Write-Host ('  [OK] ' + $t) -ForegroundColor Green;  Write-Log ('[OK] ' + $t) }
function Write-Aviso([string]$t) { Write-Host ('  [!]  ' + $t) -ForegroundColor Yellow; Write-Log ('[!]  ' + $t) }
function Write-Err([string]$t)   { Write-Host ('  [X]  ' + $t) -ForegroundColor Red;    Write-Log ('[X]  ' + $t) }
function Write-Info([string]$t)  { Write-Host ('   -   ' + $t);                          Write-Log ('[i]  ' + $t) }

function Pausa-Final {
    Write-Host ''
    Read-Host $Script:Msg.PresionaEnter | Out-Null
}

# ------------------------- deteccion del juego / game detection -------------------------

function Get-SteamPath {
    $llaves = @(
        @{ Ruta = 'HKCU:\Software\Valve\Steam';                 Prop = 'SteamPath'   },
        @{ Ruta = 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam';     Prop = 'InstallPath' },
        @{ Ruta = 'HKLM:\SOFTWARE\Valve\Steam';                 Prop = 'InstallPath' }
    )
    foreach ($k in $llaves) {
        try {
            $v = (Get-ItemProperty -Path $k.Ruta -ErrorAction Stop).($k.Prop)
            if ($v) { return ($v -replace '/', '\') }
        } catch { }
    }
    return $null
}

# Devuelve ...\mcc\content\movies buscando en TODAS las bibliotecas de Steam.
# Registra en el log cada biblioteca revisada y avisa si hay MAS DE UNA
# instalacion de MCC (causa clasica de "cambie el fondo y no se ve").
# Searches ALL Steam libraries and returns ...\mcc\content\movies. Logs every
# library checked and warns if MORE THAN ONE MCC install exists (classic cause
# of "I changed the background but nothing looks different").
function Get-MccMovies {
    $steam = Get-SteamPath
    Write-Log ('Steam: ' + $(if ($steam) { $steam } else { 'NO ENCONTRADO / NOT FOUND' }))
    if (-not $steam) { return $null }

    $bibliotecas = @($steam)
    $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
    if (Test-Path $vdf) {
        $raw = Get-Content $vdf -Raw -ErrorAction SilentlyContinue
        foreach ($m in [regex]::Matches($raw, '"path"\s+"([^"]+)"')) {
            $bibliotecas += ($m.Groups[1].Value -replace '\\\\', '\')
        }
    }

    # Deduplicar SIN distinguir mayusculas (el registro y el .vdf devuelven la
    # misma ruta con distinta capitalizacion). Case-insensitive dedup: the
    # registry and the .vdf can return the same path with different casing.
    $encontrados = @()
    $vistas = @{}
    foreach ($lib in $bibliotecas) {
        $clave = $lib.TrimEnd('\').ToLowerInvariant()
        if ($vistas.ContainsKey($clave)) { continue }
        $vistas[$clave] = $true
        $installDir = 'Halo The Master Chief Collection'
        $manifest = Join-Path $lib ('steamapps\appmanifest_' + $Script:AppId + '.acf')
        if (Test-Path $manifest) {
            $m = [regex]::Match((Get-Content $manifest -Raw), '"installdir"\s+"([^"]+)"')
            if ($m.Success) { $installDir = $m.Groups[1].Value }
        }
        $movies = Join-Path $lib ('steamapps\common\' + $installDir + '\mcc\content\movies')
        $existe = Test-Path (Join-Path $movies $Script:ArchivoMenu)
        Write-Log ('Biblioteca/Library: ' + $lib + ' -> MCC: ' + $(if ($existe) { 'SI/YES (' + $movies + ')' } else { 'no' }))
        if ($existe) { $encontrados += $movies }
    }

    if ($encontrados.Count -gt 1) {
        Write-Log ('AVISO/WARNING: se detectaron ' + $encontrados.Count + ' instalaciones de MCC / MCC installs detected: ' + ($encontrados -join ' ;; '))
    }
    if ($encontrados.Count -eq 0) { return $null }

    # Si el config.txt apunta a una instalacion valida, respetarla (pero ya
    # quedo registrado en el log si existen otras).
    if (Test-Path $Script:ConfigFile) {
        $cache = Get-Content $Script:ConfigFile -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($cache -and ($encontrados -contains $cache)) {
            Write-Log ('Usando instalacion del config.txt / using cached install: ' + $cache)
            return $cache
        }
    }
    Set-Content -Path $Script:ConfigFile -Value $encontrados[0] -Encoding ASCII
    return $encontrados[0]
}

# ------------------------- juego abierto / cerrar - game running / close -------------------------

function Test-JuegoAbierto {
    return [bool](Get-Process -Name $Script:ProcesoMcc -ErrorAction SilentlyContinue)
}

function Cerrar-Juego {
    $procs = Get-Process -Name $Script:ProcesoMcc -ErrorAction SilentlyContinue
    if (-not $procs) { return $true }
    Write-Info $Script:Msg.Cerrando
    $procs | ForEach-Object { [void]$_.CloseMainWindow() }
    $procs | Wait-Process -Timeout 20 -ErrorAction SilentlyContinue
    $procs = Get-Process -Name $Script:ProcesoMcc -ErrorAction SilentlyContinue
    if ($procs) {
        $procs | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 3
    }
    return (-not (Test-JuegoAbierto))
}

# ------------------------- RAD Video Tools -------------------------

function Get-RadTool {
    $candidatos = @()
    if (${env:ProgramFiles(x86)}) {
        $candidatos += (Join-Path ${env:ProgramFiles(x86)} 'RADVideo\radvideo64.exe')
        $candidatos += (Join-Path ${env:ProgramFiles(x86)} 'RADVideo\radvideo32.exe')
    }
    if ($env:ProgramFiles) {
        $candidatos += (Join-Path $env:ProgramFiles 'RADVideo\radvideo64.exe')
        $candidatos += (Join-Path $env:ProgramFiles 'RADVideo\radvideo32.exe')
    }
    foreach ($c in $candidatos) { if (Test-Path $c) { return $c } }
    return $null
}

# ------------------------- formato Bink / Bink format -------------------------

# El menu de MCC usa videos Bink 1 (aunque la extension diga .bk2).
# Un Bink 2 real se ve NEGRO en el menu.
# MCC's menu uses Bink 1 videos (even though the extension says .bk2).
# A real Bink 2 file shows up BLACK in the menu.
#   'BIK' -> Bink 1 (correcto / correct)
#   'KB2' -> Bink 2 (fondo negro / black background)
function Get-BinkTipo([string]$Ruta) {
    try {
        $fs = [System.IO.File]::OpenRead($Ruta)
        $buf = New-Object byte[] 3
        [void]$fs.Read($buf, 0, 3)
        $fs.Close()
        $magic = -join ($buf | ForEach-Object { [char]$_ })
        if ($magic -eq 'BIK') { return 'BINK1' }
        if ($magic -eq 'KB2') { return 'BINK2' }
        return 'OTRO'
    } catch {
        return 'OTRO'
    }
}

# ------------------------- respaldo / backup -------------------------

# Copia un fondo original a Documentos\MCC_Respaldo_Fondos (si no existe ya).
# Copies an original background to Documents\MCC_Respaldo_Fondos (if not already there).
# Sin segundo parametro respalda el menu principal / defaults to the main menu file.
function Asegurar-Respaldo([string]$Movies, [string]$Archivo) {
    if (-not $Archivo) { $Archivo = $Script:ArchivoMenu }
    $origen  = Join-Path $Movies $Archivo
    $destino = Join-Path $Script:CarpetaRespaldo $Archivo

    if (Test-Path $destino) {
        Write-Ok ($Script:Msg.RespaldoExiste -f $destino)
        return $true
    }
    if (-not (Test-Path $origen)) {
        Write-Err ($Script:Msg.OrigenNoExiste -f $origen)
        return $false
    }
    if (-not (Test-Path $Script:CarpetaRespaldo)) {
        New-Item -ItemType Directory -Path $Script:CarpetaRespaldo -Force | Out-Null
    }

    $tamMB = [math]::Round((Get-Item $origen).Length / 1MB)
    $unidad = (Get-Item $Script:CarpetaRespaldo).PSDrive
    if ($unidad -and $unidad.Free -lt ((Get-Item $origen).Length * 1.1)) {
        Write-Err ($Script:Msg.SinEspacio -f $unidad.Name, $tamMB)
        return $false
    }

    Write-Info ($Script:Msg.GuardandoRespaldo -f $tamMB)
    Write-Log ('BACKUP origen/src: ' + $origen + ' [' + (Get-FileStamp $origen) + ']')
    try {
        Copy-Item -LiteralPath $origen -Destination $destino -Force -ErrorAction Stop
    } catch {
        Write-Err ($Script:Msg.ErrorCopiaResp -f $_.Exception.Message)
        return $false
    }
    Write-Log ('BACKUP destino/dst: ' + $destino + ' [' + (Get-FileStamp $destino) + ']')
    Write-Ok ($Script:Msg.RespaldoGuardado -f $destino)
    return $true
}
