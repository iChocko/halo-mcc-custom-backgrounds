# =====================================================================
#  PASO 1 / STEP 1: PREPARAR TODO / PREPARE EVERYTHING
#  - Encuentra Halo MCC / Finds Halo MCC on this PC
#  - Respalda el fondo original / Backs up the original background
#  - Revisa el convertidor RAD Video Tools / Checks the RAD Video Tools converter
#  - Abre la carpeta del video / Opens the video folder
# =====================================================================

. (Join-Path $PSScriptRoot 'comun.ps1')

if ($Script:Idioma -eq 'EN') {
    $T = @{
        Titulo        = 'HALO MCC - STEP 1: PREPARE EVERYTHING'
        Buscando      = 'Looking for Halo: The Master Chief Collection on this PC...'
        NoEncontrado  = 'Halo MCC installed via Steam was not found on this PC.'
        InstalaJuego  = 'Install the game from Steam and double-click this file again.'
        JuegoEncont   = 'Game found.'
        CarpetaFondos = 'Game background folder: {0}'
        Abierto1      = "The game is currently open. It doesn't matter for THIS step,"
        Abierto2      = 'but in STEP 2 (replacing the background) you will need to close it.'
        RadInstalado  = 'The RAD Video Tools converter is already installed: {0}'
        FaltaRad1     = "You need to install RAD Video Tools (free). It's the official program that"
        FaltaRad2     = "converts your MP4 video to the .bk2 format the game uses."
        PaginaOficial = 'Official page: {0}'
        InstruccRad   = 'There, download "RAD Video Tools", open the installer and click Next until done.'
        AbrirPagina   = '  Do you want to open the download page now? (Y/N)'
        AbriendoCarp  = 'Opening the folder where you should put your custom video...'
        RutaExacta    = 'Exact path: {0}'
        SigPasos      = '  ------------------ NEXT STEPS ------------------'
        Paso1         = '1. If RAD Video Tools was missing, install it (page that opened).'
        Paso2         = '2. Get your MP4 video (see the GUIDE file for ideas).'
        Paso3         = '3. Put your video in the folder that just opened.'
        Paso4         = '4. Double-click: "2 - CONVERT AND REPLACE"'
    }
} else {
    $T = @{
        Titulo        = 'HALO MCC - PASO 1: PREPARAR TODO'
        Buscando      = 'Buscando Halo: The Master Chief Collection en esta PC...'
        NoEncontrado  = 'No se encontro Halo MCC instalado con Steam en esta PC.'
        InstalaJuego  = 'Instala el juego desde Steam y vuelve a dar doble clic a este archivo.'
        JuegoEncont   = 'Juego encontrado.'
        CarpetaFondos = 'Carpeta de fondos del juego: {0}'
        Abierto1      = 'El juego esta abierto en este momento. Para ESTE paso no importa,'
        Abierto2      = 'pero en el PASO 2 (reemplazar el fondo) si tendras que cerrarlo.'
        RadInstalado  = 'El convertidor RAD Video Tools ya esta instalado: {0}'
        FaltaRad1     = 'Falta instalar RAD Video Tools (gratis). Es el programa oficial que'
        FaltaRad2     = 'convierte tu video MP4 al formato .bk2 que usa el juego.'
        PaginaOficial = 'Pagina oficial: {0}'
        InstruccRad   = 'Ahi descarga "RAD Video Tools", abre el instalador y dale Siguiente hasta terminar.'
        AbrirPagina   = '  Quieres abrir la pagina de descarga ahora? (S/N)'
        AbriendoCarp  = 'Abriendo la carpeta donde debes poner tu video personalizado...'
        RutaExacta    = 'Ruta exacta: {0}'
        SigPasos      = '  ------------------ SIGUIENTES PASOS ------------------'
        Paso1         = '1. Si falto RAD Video Tools, instalalo (pagina que se abrio).'
        Paso2         = '2. Consigue tu video MP4 (hay ideas en el archivo GUIA).'
        Paso3         = '3. Pon tu video en la carpeta que se acaba de abrir.'
        Paso4         = '4. Doble clic en: "2 - CONVERTIR Y REEMPLAZAR"'
    }
}

Write-Titulo $T.Titulo
Start-KitLog 'PASO 1 / STEP 1 - PREPARAR / PREPARE'

# --- 1. Buscar el juego / Find the game ---
Write-Host ('  ' + $T.Buscando)
$movies = Get-MccMovies
if (-not $movies) {
    Write-Err $T.NoEncontrado
    Write-Info $T.InstalaJuego
    Pausa-Final
    exit 1
}
Write-Ok $T.JuegoEncont
Write-Info ($T.CarpetaFondos -f $movies)
Write-Host ''

# --- 2. Avisar si el juego esta abierto / Warn if the game is open ---
if (Test-JuegoAbierto) {
    Write-Aviso $T.Abierto1
    Write-Aviso $T.Abierto2
    Write-Host ''
}

# --- 3. Respaldo del fondo original / Back up the original background ---
if (-not (Asegurar-Respaldo $movies)) {
    Pausa-Final
    exit 1
}
Write-Host ''

# --- 4. Convertidor RAD Video Tools ---
$rad = Get-RadTool
if ($rad) {
    Write-Ok ($T.RadInstalado -f $rad)
} else {
    Write-Aviso $T.FaltaRad1
    Write-Aviso $T.FaltaRad2
    Write-Info ($T.PaginaOficial -f $Script:PaginaRad)
    Write-Info $T.InstruccRad
    $r = Read-Host $T.AbrirPagina
    if ($r -match '^[sSyY]') { Start-Process $Script:PaginaRad }
}
Write-Host ''

# --- 5. Abrir la carpeta donde va el video / Open the video folder ---
if (-not (Test-Path $Script:CarpetaVideo)) {
    New-Item -ItemType Directory -Path $Script:CarpetaVideo -Force | Out-Null
}
Write-Ok $T.AbriendoCarp
Write-Info ($T.RutaExacta -f $Script:CarpetaVideo)
Start-Process explorer.exe -ArgumentList ('"' + $Script:CarpetaVideo + '"')

Write-Host ''
Write-Host $T.SigPasos -ForegroundColor Cyan
Write-Info $T.Paso1
Write-Info $T.Paso2
Write-Info $T.Paso3
Write-Info $T.Paso4
Pausa-Final
