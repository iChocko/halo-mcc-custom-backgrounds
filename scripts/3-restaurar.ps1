# =====================================================================
#  PASO 3 / STEP 3 (OPCIONAL/OPTIONAL): RESTAURAR ORIGINAL / RESTORE ORIGINAL
#  - Regresa TODOS los fondos respaldados / Restores ALL backed-up backgrounds
# =====================================================================

. (Join-Path $PSScriptRoot 'comun.ps1')

if ($Script:Idioma -eq 'EN') {
    $T = @{
        Titulo         = 'HALO MCC - RESTORE THE ORIGINAL BACKGROUND'
        NoEncontrado   = 'Halo MCC installed via Steam was not found on this PC.'
        NoRespaldo     = 'No backup was found in: {0}'
        SolucionAlt    = 'Alternative solution (100% safe, Steam does it):'
        Alt1           = '1. Open Steam and go to your Library.'
        Alt2           = '2. Right-click "Halo: The Master Chief Collection" -> Properties.'
        Alt3           = '3. Go to "Installed Files" -> "Verify integrity of game files".'
        Alt4           = '4. Steam will detect the change and re-download the original background.'
        JuegoAbierto   = 'The game is open and needs to be closed to restore the background.'
        CerrarAhora    = '  Do you want me to close it now? (Y/N)'
        NoSePudoCerrar = 'Could not close the game. Close it yourself and run this file again.'
        JuegoCerrado   = 'Game closed.'
        SinProblema    = 'Close the game and double-click this file again.'
        Restaurando    = 'Found {0} backed-up background(s). Restoring (this can take a few minutes)...'
        Restaurado     = 'Restored and verified: {0}'
        VerifFallo     = 'The restore did NOT stick on "{0}" (file unchanged). See kit-log.txt.'
        LogHint        = 'Detailed log: {0}'
        PermisosBloqueo= "Windows blocked the copy inside the game's folder (missing permissions)."
        ReintentarAdmin= '  Do you want to retry as ADMINISTRATOR? (Y/N)'
        FalloEn        = 'Failed on "{0}": {1}'
        SeRestauraron  = '{0} background(s) restored. The game will look like it always did.'
        NoSePudoRest   = 'Could not restore: {0}'
    }
} else {
    $T = @{
        Titulo         = 'HALO MCC - RESTAURAR EL FONDO ORIGINAL'
        NoEncontrado   = 'No se encontro Halo MCC instalado con Steam en esta PC.'
        NoRespaldo     = 'No se encontro ningun respaldo en: {0}'
        SolucionAlt    = 'Solucion alternativa (100% segura, la hace Steam):'
        Alt1           = '1. Abre Steam y ve a tu Biblioteca.'
        Alt2           = '2. Clic derecho en "Halo: The Master Chief Collection" -> Propiedades.'
        Alt3           = '3. Entra a "Archivos instalados" -> "Verificar integridad de los archivos".'
        Alt4           = '4. Steam detectara el cambio y descargara de nuevo el fondo original.'
        JuegoAbierto   = 'El juego esta abierto y hay que cerrarlo para restaurar el fondo.'
        CerrarAhora    = '  Quieres que lo cierre ahora? (S/N)'
        NoSePudoCerrar = 'No se pudo cerrar el juego. Cierralo tu mismo y vuelve a ejecutar este archivo.'
        JuegoCerrado   = 'Juego cerrado.'
        SinProblema    = 'Cierra el juego y vuelve a dar doble clic a este archivo.'
        Restaurando    = 'Se encontraron {0} fondo(s) respaldado(s). Restaurando (puede tardar unos minutos)...'
        Restaurado     = 'Restaurado y verificado: {0}'
        VerifFallo     = 'La restauracion NO quedo en "{0}" (el archivo no cambio). Revisa kit-log.txt.'
        LogHint        = 'Log detallado: {0}'
        PermisosBloqueo= 'Windows bloqueo la copia dentro de la carpeta del juego (faltan permisos).'
        ReintentarAdmin= '  Quieres reintentar como ADMINISTRADOR? (S/N)'
        FalloEn        = 'Fallo en "{0}": {1}'
        SeRestauraron  = 'Se restauraron {0} fondo(s). El juego volvera a verse como siempre.'
        NoSePudoRest   = 'No se pudo restaurar: {0}'
    }
}

Write-Titulo $T.Titulo
Start-KitLog 'PASO 3 / STEP 3 - RESTAURAR / RESTORE'

# --- 1. Buscar el juego / Find the game ---
$movies = Get-MccMovies
if (-not $movies) {
    Write-Err $T.NoEncontrado
    Pausa-Final
    exit 1
}

# --- 2. Debe existir al menos un respaldo / At least one backup must exist ---
$respaldos = @(Get-ChildItem -Path (Join-Path $Script:CarpetaRespaldo '*.bk2') -File -ErrorAction SilentlyContinue)
if ($respaldos.Count -eq 0) {
    Write-Err ($T.NoRespaldo -f $Script:CarpetaRespaldo)
    Write-Host ''
    Write-Info $T.SolucionAlt
    Write-Info $T.Alt1
    Write-Info $T.Alt2
    Write-Info $T.Alt3
    Write-Info $T.Alt4
    Pausa-Final
    exit 1
}

# --- 3. El juego debe estar cerrado / The game must be closed ---
if (Test-JuegoAbierto) {
    Write-Aviso $T.JuegoAbierto
    $r = Read-Host $T.CerrarAhora
    if ($r -match '^[sSyY]') {
        if (-not (Cerrar-Juego)) {
            Write-Err $T.NoSePudoCerrar
            Pausa-Final
            exit 1
        }
        Write-Ok $T.JuegoCerrado
    } else {
        Write-Info $T.SinProblema
        Pausa-Final
        exit 0
    }
}

# --- 4. Restaurar TODOS los fondos respaldados / Restore ALL backed-up backgrounds ---
Write-Info ($T.Restaurando -f $respaldos.Count)
Write-Host ''
$hechos = 0
$fallidos = @()
foreach ($resp in $respaldos) {
    $destino = Join-Path $movies $resp.Name
    try {
        if (Instalar-Verificado $resp.FullName $destino) {
            Write-Ok ($T.Restaurado -f $resp.Name)
            $hechos++
        } else {
            Write-Err ($T.VerifFallo -f $resp.Name)
            $fallidos += $resp.Name
        }
    } catch {
        if ($_.Exception -is [System.UnauthorizedAccessException] -or $_.Exception.Message -match 'denegad|denied') {
            Write-Aviso $T.PermisosBloqueo
            $r = Read-Host $T.ReintentarAdmin
            if ($r -match '^[sSyY]') {
                Start-Process powershell.exe -Verb RunAs -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"')
                exit 0
            }
        }
        Write-Err ($T.FalloEn -f $resp.Name, $_.Exception.Message)
        $fallidos += $resp.Name
    }
}

Write-Host ''
if ($hechos -gt 0) {
    Write-Ok ($T.SeRestauraron -f $hechos)
}
Write-Info ($T.LogHint -f $Script:LogFile)
if ($fallidos.Count -gt 0) {
    Write-Aviso ($T.NoSePudoRest -f ($fallidos -join ', '))
    Pausa-Final
    exit 1
}
Pausa-Final
