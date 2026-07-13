# =====================================================================
#  PASO 2 / STEP 2: CONVERTIR Y REEMPLAZAR / CONVERT AND REPLACE
#  - Toma el video de PUT-YOUR-VIDEO-HERE / Takes the video from PUT-YOUR-VIDEO-HERE
#  - Lo convierte al formato del juego (Bink 1) / Converts it to the game's format (Bink 1)
#  - Te deja ELEGIR EN QUE MENUS instalarlo (ENTER = solo menu principal,
#    TODOS/ALL = todos, o numeros separados por comas)
#  - Lets you CHOOSE WHICH MENUS to install it in (ENTER = main menu only,
#    ALL = everything, or comma-separated numbers)
#  - Respalda cada original y VERIFICA cada copia / Backs up each original
#    and VERIFIES every copy actually landed
#  - Todo queda registrado en kit-log.txt / Everything is logged to kit-log.txt
# =====================================================================

. (Join-Path $PSScriptRoot 'comun.ps1')

if ($Script:Idioma -eq 'EN') {
    $T = @{
        Titulo           = 'HALO MCC - STEP 2: CONVERT AND REPLACE BACKGROUNDS'
        JuegoNoEnc       = 'Halo MCC not found. Run "1 - PREPARE EVERYTHING" first.'
        JuegoEnc         = 'Game found: {0}'
        MultiInstalacion = 'NOTE: {0} MCC installs were detected on this PC. Using: {1}'
        MultiInstalacion2= 'If the game does not show your video, check kit-log.txt: you may be playing the OTHER install.'
        JuegoAbiertoAv   = 'The game is open and Windows will not allow changing backgrounds while it runs.'
        CerrarAhora      = '  Do you want me to close it now? (Y/N)'
        NoSePudoCerrar   = 'Could not close the game. Close it yourself and run this file again.'
        JuegoCerrado     = 'Game closed.'
        SinProblema      = 'No problem: close the game and double-click this file again.'
        NoHayVideo       = 'There is no video in the PUT-YOUR-VIDEO-HERE folder.'
        PonVideo         = 'Put your video there (MP4 recommended) and run this file again.'
        RutaExacta       = 'Exact path: {0}'
        EncontradoConv   = 'Found an already-converted video in the correct format: {0}'
        EsBink2          = 'The file "{0}" is in Bink 2 format and the game would show it as BLACK.'
        Reconvirtiendo   = "No problem: I'll reconvert your original video to the correct format (Bink 1)."
        NecesitoOriginal = 'I need your original video (MP4) to reconvert it to the correct format.'
        PonMp4En         = 'Put the MP4 in: {0} and run this file again.'
        OConviertelo     = 'Or convert it yourself in RAD Video Tools, making sure "Output file" ends in .bik'
        NoValido         = 'The file "{0}" does not look like a valid Bink video; I will ignore it.'
        PonOriginalCarp  = 'Put your original video (MP4) in the folder and run this file again.'
        VideoEncontrado  = 'Video found: {0} ({1} MB)'
        RadNoInstalado   = 'RAD Video Tools is not installed (it is the free converter).'
        Descargalo       = 'Download it from the official page: {0}'
        InstalaloVuelve  = 'Install it and double-click this file again.'
        AbrirPagina      = '  Do you want to open the download page now? (Y/N)'
        ConvirtiendoFmt  = "Converting your video to the game's format (Bink 1)..."
        AbriraVentana    = 'A converter window will open:'
        SiProgreso       = '   - If it shows a progress bar: just wait for it to finish.'
        SiOpciones       = '   - If it shows options: do NOT change anything and click the "Bink" button.'
        ConvertidorError = 'The converter returned an error: {0}'
        ConversionOk     = 'Conversion finished: {0} ({1} MB)'
        ConversionFallo  = "The automatic conversion did not create the file. Let's do it manually (3 clicks):"
        Manual1          = '1. In the window that is about to open, find and select your video:'
        Manual2          = '2. Click the "Bink it!" button.'
        Manual3          = '3. VERY IMPORTANT: in "Output file" the name must end in .bik'
        Manual3b         = '   (NOT .bk2, or the background will look black). Then click "Bink".'
        Manual4          = '4. When it finishes, close the program and double-click this file again.'
        NoQuedoBink1     = 'The converted file is not in Bink 1 format; I will not install it to avoid a black background.'
        ConviertelDeNuevo= 'Convert it in RAD Video Tools with "Output file" ending in .bik and run this file again.'
        EnQueMenus       = '  In which menus do you want your video?'
        OpcionEnter1     = '  Press ENTER for the MAIN MENU only (the classic), type ALL to put it'
        OpcionEnter2     = '  everywhere, numbers separated by commas (e.g. 2,12,14), or C to cancel.'
        TuEleccion       = '  Your choice'
        Cancelado        = 'Cancelled. Nothing was changed.'
        NoEntendi        = 'I did not understand "{0}". Use numbers from 1 to {1}, ALL, or just ENTER.'
        Elegiste         = 'You chose {0} menu(s).'
        SeRespaldaran    = 'Missing originals will be backed up first (up to {0} MB in Documents\MCC_Respaldo_Fondos).'
        SeInstalara      = 'Your video ({0} MB) will be installed in every menu you chose.'
        Continuar        = '  Continue? (ENTER = Yes / N = cancel)'
        Instalado        = 'Installed and verified: {0}'
        VerifFallo       = 'The copy did NOT stick on "{0}" (file unchanged after copying). See kit-log.txt.'
        PermisosBloqueo  = "Windows blocked the copy inside the game's folder (missing permissions)."
        ReintentarAdmin  = '  Do you want to retry as ADMINISTRATOR? (you will choose the menus again) (Y/N)'
        FalloEn          = 'Failed on "{0}": {1}'
        YaTiene          = '  [ALREADY HAS YOUR VIDEO]'
        ListoMenus       = 'DONE! Your video was installed and verified in {0} menu(s).'
        ParaVolver       = 'To put EVERYTHING back to normal: double-click "3 - RESTORE ORIGINAL".'
        NoSePudoEn       = 'Could not install in: {0}'
        LogHint          = 'Detailed log (attach it if you report a problem): {0}'
        AbrirJuegoAhora  = '  Do you want to open the game now to see it? (Y/N)'
        GMenusGenerales  = 'GENERAL MENUS'
        GPestanas        = 'TABS FOR EACH GAME'
        GPlaylists       = 'WHEN CHOOSING A MATCHMAKING PLAYLIST'
        GTemporadas      = 'SEASON BACKGROUNDS (Game Settings)'
        GOtros           = 'OTHER (advanced)'
    }
} else {
    $T = @{
        Titulo           = 'HALO MCC - PASO 2: CONVERTIR Y REEMPLAZAR FONDOS'
        JuegoNoEnc       = 'No se encontro Halo MCC. Ejecuta primero "1 - PREPARAR TODO".'
        JuegoEnc         = 'Juego encontrado: {0}'
        MultiInstalacion = 'OJO: se detectaron {0} instalaciones de MCC en esta PC. Usando: {1}'
        MultiInstalacion2= 'Si el juego no muestra tu video, revisa kit-log.txt: quiza juegas en la OTRA instalacion.'
        JuegoAbiertoAv   = 'El juego esta abierto y Windows no permite cambiar los fondos mientras corre.'
        CerrarAhora      = '  Quieres que lo cierre ahora? (S/N)'
        NoSePudoCerrar   = 'No se pudo cerrar el juego. Cierralo tu mismo y vuelve a ejecutar este archivo.'
        JuegoCerrado     = 'Juego cerrado.'
        SinProblema      = 'Sin problema: cierra el juego y vuelve a dar doble clic a este archivo.'
        NoHayVideo       = 'No hay ningun video en la carpeta PON-TU-VIDEO-AQUI.'
        PonVideo         = 'Pon tu video ahi (MP4 recomendado) y vuelve a ejecutar este archivo.'
        RutaExacta       = 'Ruta exacta: {0}'
        EncontradoConv   = 'Se encontro un video ya convertido y en formato correcto: {0}'
        EsBink2          = 'El archivo "{0}" esta en formato Bink 2 y el juego lo mostraria NEGRO.'
        Reconvirtiendo   = 'No pasa nada: voy a reconvertir tu video original al formato correcto (Bink 1).'
        NecesitoOriginal = 'Necesito tu video original (MP4) para reconvertirlo al formato correcto.'
        PonMp4En         = 'Pon el MP4 en: {0} y vuelve a ejecutar este archivo.'
        OConviertelo     = 'O conviertelo tu mismo en RAD Video Tools cuidando que el "Output file" termine en .bik'
        NoValido         = 'El archivo "{0}" no parece un video Bink valido; lo voy a ignorar.'
        PonOriginalCarp  = 'Pon tu video original (MP4) en la carpeta y vuelve a ejecutar este archivo.'
        VideoEncontrado  = 'Video encontrado: {0} ({1} MB)'
        RadNoInstalado   = 'RAD Video Tools no esta instalado (es el convertidor, gratis).'
        Descargalo       = 'Descargalo de la pagina oficial: {0}'
        InstalaloVuelve  = 'Instalalo y vuelve a dar doble clic a este archivo.'
        AbrirPagina      = '  Quieres abrir la pagina de descarga ahora? (S/N)'
        ConvirtiendoFmt  = 'Convirtiendo tu video al formato del juego (Bink 1)...'
        AbriraVentana    = 'Se abrira una ventana del convertidor:'
        SiProgreso       = '   - Si muestra una barra de progreso: solo espera a que termine.'
        SiOpciones       = '   - Si muestra opciones: NO cambies nada y presiona el boton "Bink".'
        ConvertidorError = 'El convertidor dio un error: {0}'
        ConversionOk     = 'Conversion terminada: {0} ({1} MB)'
        ConversionFallo  = 'La conversion automatica no genero el archivo. Vamos a hacerlo manual (3 clics):'
        Manual1          = '1. En la ventana que se va a abrir, busca y selecciona tu video:'
        Manual2          = '2. Presiona el boton "Bink it!".'
        Manual3          = '3. MUY IMPORTANTE: en "Output file" el nombre debe terminar en .bik'
        Manual3b         = '   (NO en .bk2, o el fondo se vera negro). Luego presiona "Bink".'
        Manual4          = '4. Cuando termine, cierra el programa y vuelve a dar doble clic a este archivo.'
        NoQuedoBink1     = 'El archivo convertido no quedo en formato Bink 1; no lo voy a instalar para evitar el fondo negro.'
        ConviertelDeNuevo= 'Conviertelo en RAD Video Tools con "Output file" terminando en .bik y vuelve a ejecutar este archivo.'
        EnQueMenus       = '  En que menus quieres ver tu video?'
        OpcionEnter1     = '  Presiona ENTER para SOLO el menu principal (lo clasico), escribe TODOS'
        OpcionEnter2     = '  para ponerlo en todo, numeros separados por comas (ej: 2,12,14), o C para cancelar.'
        TuEleccion       = '  Tu eleccion'
        Cancelado        = 'Cancelado. No se cambio nada.'
        NoEntendi        = 'No entendi "{0}". Usa numeros del 1 al {1}, TODOS, o solo ENTER.'
        Elegiste         = 'Elegiste {0} menu(s).'
        SeRespaldaran    = 'Primero se respaldaran los originales que falten (hasta {0} MB en Documentos\MCC_Respaldo_Fondos).'
        SeInstalara      = 'Tu video ({0} MB) se instalara en cada menu elegido.'
        Continuar        = '  Continuar? (ENTER = Si / N = cancelar)'
        Instalado        = 'Instalado y verificado: {0}'
        VerifFallo       = 'La copia NO quedo en "{0}" (el archivo no cambio despues de copiar). Revisa kit-log.txt.'
        PermisosBloqueo  = 'Windows bloqueo la copia dentro de la carpeta del juego (faltan permisos).'
        ReintentarAdmin  = '  Quieres reintentar como ADMINISTRADOR? (elegiras los menus de nuevo) (S/N)'
        FalloEn          = 'Fallo en "{0}": {1}'
        YaTiene          = '  [YA TIENE TU VIDEO]'
        ListoMenus       = 'LISTO! Tu video quedo instalado y verificado en {0} menu(s).'
        ParaVolver       = 'Para volver TODO a la normalidad: doble clic en "3 - RESTAURAR ORIGINAL".'
        NoSePudoEn       = 'No se pudo instalar en: {0}'
        LogHint          = 'Log detallado (adjuntalo si reportas un problema): {0}'
        AbrirJuegoAhora  = '  Quieres abrir el juego ahora para verlo? (S/N)'
        GMenusGenerales  = 'MENUS GENERALES'
        GPestanas        = 'PESTANAS DE CADA JUEGO'
        GPlaylists       = 'AL ELEGIR PLAYLIST DE MATCHMAKING'
        GTemporadas      = 'FONDOS DE TEMPORADA (Ajustes del juego)'
        GOtros           = 'OTROS (avanzado)'
    }
}

Write-Titulo $T.Titulo
Start-KitLog 'PASO 2 / STEP 2 - CONVERTIR Y REEMPLAZAR / CONVERT AND REPLACE'

# --- 1. Buscar el juego / Find the game ---
$movies = Get-MccMovies
if (-not $movies) {
    Write-Err $T.JuegoNoEnc
    Pausa-Final
    exit 1
}
Write-Ok ($T.JuegoEnc -f $movies)
Write-Host ''

# --- 2. Buscar el video del usuario / Find the user's video ---
if (-not (Test-Path $Script:CarpetaVideo)) {
    New-Item -ItemType Directory -Path $Script:CarpetaVideo -Force | Out-Null
}

# Archivos ya convertidos (.bik o .bk2) y videos normales
$conv = Get-ChildItem -Path (Join-Path $Script:CarpetaVideo '*') -Include @('*.bik', '*.bk2') -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1

$extensiones = @('*.mp4', '*.mov', '*.mkv', '*.avi', '*.wmv', '*.webm')
$video = Get-ChildItem -Path (Join-Path $Script:CarpetaVideo '*') -Include $extensiones -File -ErrorAction SilentlyContinue |
         Sort-Object LastWriteTime -Descending | Select-Object -First 1

if ($conv)  { Write-Log ('Convertido encontrado / converted found: ' + $conv.FullName + ' [' + (Get-FileStamp $conv.FullName) + ']') }
if ($video) { Write-Log ('Video fuente / source video: ' + $video.FullName + ' [' + (Get-FileStamp $video.FullName) + ']') }

if (-not $conv -and -not $video) {
    Write-Err $T.NoHayVideo
    Write-Info $T.PonVideo
    Write-Info ($T.RutaExacta -f $Script:CarpetaVideo)
    Start-Process explorer.exe -ArgumentList ('"' + $Script:CarpetaVideo + '"')
    Pausa-Final
    exit 1
}

# Si ya hay un archivo convertido mas reciente que el video, revisarlo.
# IMPORTANTE: el menu del juego solo reproduce Bink 1 ('BIK'); un Bink 2
# real ('KB2') se ve NEGRO, aunque el original del juego se llame .bk2.
$listo = $null
if ($conv -and ((-not $video) -or ($conv.LastWriteTime -ge $video.LastWriteTime))) {
    $tipo = Get-BinkTipo $conv.FullName
    if ($tipo -eq 'BINK1') {
        $listo = $conv.FullName
        Write-Ok ($T.EncontradoConv -f $conv.Name)
    } elseif ($tipo -eq 'BINK2') {
        Write-Aviso ($T.EsBink2 -f $conv.Name)
        if ($video) {
            Write-Info $T.Reconvirtiendo
        } else {
            Write-Err $T.NecesitoOriginal
            Write-Info ($T.PonMp4En -f $Script:CarpetaVideo)
            Write-Info $T.OConviertelo
            Pausa-Final
            exit 1
        }
    } else {
        Write-Aviso ($T.NoValido -f $conv.Name)
        if (-not $video) {
            Write-Err $T.PonOriginalCarp
            Pausa-Final
            exit 1
        }
    }
}

# --- 3. Convertir MP4 -> BIK si hace falta / Convert MP4 -> BIK if needed ---
if (-not $listo) {
    Write-Info ($T.VideoEncontrado -f $video.Name, [math]::Round($video.Length / 1MB))

    $rad = Get-RadTool
    Write-Log ('RAD Video Tools: ' + $(if ($rad) { $rad } else { 'NO INSTALADO / NOT INSTALLED' }))
    if (-not $rad) {
        Write-Err $T.RadNoInstalado
        Write-Info ($T.Descargalo -f $Script:PaginaRad)
        Write-Info $T.InstalaloVuelve
        $r = Read-Host $T.AbrirPagina
        if ($r -match '^[sSyY]') { Start-Process $Script:PaginaRad }
        Pausa-Final
        exit 1
    }

    # OJO: la salida debe ser .bik (Bink 1). Si se pide .bk2, RAD genera
    # Bink 2 y el menu del juego lo muestra NEGRO.
    $salida = [System.IO.Path]::ChangeExtension($video.FullName, '.bik')
    if (Test-Path $salida) { Remove-Item -LiteralPath $salida -Force -ErrorAction SilentlyContinue }

    Write-Info $T.ConvirtiendoFmt
    Write-Info $T.AbriraVentana
    Write-Info $T.SiProgreso
    Write-Info $T.SiOpciones
    Write-Host ''

    $argumentos = 'binkc "' + $video.FullName + '" "' + $salida + '"'
    Write-Log ('Comando conversion / convert command: ' + $rad + ' ' + $argumentos)
    try {
        Start-Process -FilePath $rad -ArgumentList $argumentos -Wait -ErrorAction Stop
    } catch {
        Write-Aviso ($T.ConvertidorError -f $_.Exception.Message)
    }
    Write-Log ('Resultado conversion / conversion result: ' + $salida + ' [' + (Get-FileStamp $salida) + ']')

    if ((Test-Path $salida) -and ((Get-Item $salida).Length -gt 1MB) -and ((Get-BinkTipo $salida) -eq 'BINK1')) {
        $listo = $salida
        Write-Ok ($T.ConversionOk -f (Split-Path $salida -Leaf), [math]::Round((Get-Item $salida).Length / 1MB))
    } else {
        # Plan B: hacerlo con la ventana normal del programa
        Write-Aviso $T.ConversionFallo
        Write-Info $T.Manual1
        Write-Info ('     ' + $video.FullName)
        Write-Info $T.Manual2
        Write-Info $T.Manual3
        Write-Info $T.Manual3b
        Write-Info $T.Manual4
        Start-Process -FilePath $rad
        Pausa-Final
        exit 1
    }
    Write-Host ''
}

# --- 3.5 Revision final del formato / Final format check (safety lock) ---
if ((Get-BinkTipo $listo) -ne 'BINK1') {
    Write-Err $T.NoQuedoBink1
    Write-Info $T.ConviertelDeNuevo
    Pausa-Final
    exit 1
}
$listoItem = Get-Item -LiteralPath $listo
Write-Log ('Video listo para instalar / ready to install: ' + $listo + ' [' + (Get-FileStamp $listo) + ']')

# --- 4. Catalogo de menus del juego / Catalog of the game's menus ---
# Cada entrada: F = archivo del juego, N_ES/N_EN = nombre, G = clave de grupo
$catalogo = @(
    @{ F = 'FMS_MainMenu_v2.bk2';          N_ES = 'Menu principal';                     N_EN = 'Main menu';                          G = 'GMenusGenerales' },
    @{ F = 'FMS_mp_bg.bk2';                N_ES = 'Menu multijugador / matchmaking';    N_EN = 'Multiplayer / matchmaking menu';     G = 'GMenusGenerales' },
    @{ F = 'FMS_player_customization.bk2'; N_ES = 'Personalizacion del Spartan';        N_EN = 'Spartan customization';              G = 'GMenusGenerales' },
    @{ F = 'FMS_postmatch_bg.bk2';         N_ES = 'Resultados despues de la partida';   N_EN = 'Post-match results';                 G = 'GMenusGenerales' },
    @{ F = 'FMS_cr_bg.bk2';                N_ES = 'Partidas personalizadas (cr)';       N_EN = 'Custom games (cr)';                  G = 'GMenusGenerales' },
    @{ F = 'FMS_h1_bg.bk2';                N_ES = 'Pestana Halo: Combat Evolved';       N_EN = 'Halo: Combat Evolved tab';           G = 'GPestanas' },
    @{ F = 'FMS_h2_bg.bk2';                N_ES = 'Pestana Halo 2';                     N_EN = 'Halo 2 tab';                         G = 'GPestanas' },
    @{ F = 'FMS_h3_bg.bk2';                N_ES = 'Pestana Halo 3';                     N_EN = 'Halo 3 tab';                         G = 'GPestanas' },
    @{ F = 'FMS_h3odst_bg.bk2';            N_ES = 'Pestana Halo 3: ODST';               N_EN = 'Halo 3: ODST tab';                   G = 'GPestanas' },
    @{ F = 'FMS_hr_bg.bk2';                N_ES = 'Pestana Halo: Reach';                N_EN = 'Halo: Reach tab';                    G = 'GPestanas' },
    @{ F = 'FMS_h4_bg.bk2';                N_ES = 'Pestana Halo 4';                     N_EN = 'Halo 4 tab';                         G = 'GPestanas' },
    @{ F = 'HCEVignette.bk2';              N_ES = 'Playlist Halo CE';                   N_EN = 'Halo CE playlist';                   G = 'GPlaylists' },
    @{ F = 'Halo CE Anniversary.bk2';      N_ES = 'Playlist Halo CE Anniversary';       N_EN = 'Halo CE Anniversary playlist';       G = 'GPlaylists' },
    @{ F = 'H2Vignette.bk2';               N_ES = 'Playlist Halo 2';                    N_EN = 'Halo 2 playlist';                    G = 'GPlaylists' },
    @{ F = 'Halo 2 Anniversary.bk2';       N_ES = 'Playlist Halo 2 Anniversary';        N_EN = 'Halo 2 Anniversary playlist';        G = 'GPlaylists' },
    @{ F = 'H3Vignette.bk2';               N_ES = 'Playlist Halo 3';                    N_EN = 'Halo 3 playlist';                    G = 'GPlaylists' },
    @{ F = 'H3ODSTVignette.bk2';           N_ES = 'Playlist Halo 3: ODST';              N_EN = 'Halo 3: ODST playlist';              G = 'GPlaylists' },
    @{ F = 'HaloReachVignette.bk2';        N_ES = 'Playlist Halo: Reach';               N_EN = 'Halo: Reach playlist';               G = 'GPlaylists' },
    @{ F = 'H4Vignette.bk2';               N_ES = 'Playlist Halo 4';                    N_EN = 'Halo 4 playlist';                    G = 'GPlaylists' },
    @{ F = 'CovenantWar.bk2';              N_ES = 'Vignette Guerra del Covenant';       N_EN = 'Covenant War vignette';              G = 'GPlaylists' },
    @{ F = 'FloodVignette.bk2';            N_ES = 'Vignette Flood';                     N_EN = 'Flood vignette';                     G = 'GPlaylists' },
    @{ F = 'HaloRingVignette.bk2';         N_ES = 'Vignette Anillo Halo';               N_EN = 'Halo Ring vignette';                 G = 'GPlaylists' },
    @{ F = 'WarthogVignette.bk2';          N_ES = 'Vignette Warthog';                   N_EN = 'Warthog vignette';                   G = 'GPlaylists' },
    @{ F = 'YapyapVignette.bk2';           N_ES = 'Vignette Yapyap';                    N_EN = 'Yapyap vignette';                    G = 'GPlaylists' },
    @{ F = 'NOBLE.bk2';                    N_ES = 'Temporada 1: Noble';                 N_EN = 'Season 1: Noble';                    G = 'GTemporadas' },
    @{ F = 'SPARK.bk2';                    N_ES = 'Temporada 2: Spark';                 N_EN = 'Season 2: Spark';                    G = 'GTemporadas' },
    @{ F = 'RECON.bk2';                    N_ES = 'Temporada 3: Recon';                 N_EN = 'Season 3: Recon';                    G = 'GTemporadas' },
    @{ F = 'RECLAIMER.bk2';                N_ES = 'Temporada 4: Reclaimer';             N_EN = 'Season 4: Reclaimer';                G = 'GTemporadas' },
    @{ F = 'ANVIL.bk2';                    N_ES = 'Temporada 5: Anvil';                 N_EN = 'Season 5: Anvil';                    G = 'GTemporadas' },
    @{ F = 'RAVEN.bk2';                    N_ES = 'Temporada 6: Raven';                 N_EN = 'Season 6: Raven';                    G = 'GTemporadas' },
    @{ F = 'ELITE.bk2';                    N_ES = 'Temporada 7: Elite';                 N_EN = 'Season 7: Elite';                    G = 'GTemporadas' },
    @{ F = 'MYTHIC.bk2';                   N_ES = 'Temporada 8: Mythic';                N_EN = 'Season 8: Mythic';                   G = 'GTemporadas' }
)

# Archivos que NUNCA se tocan / files that are NEVER touched
$excluidos = @('FMS_logo_343_7_1_.bk2', 'FMS_logo_microsoft_7_1_.bk2', 'FMS_loading.bk2', 'mainmenu_off.bk2')

# Quedarnos solo con los que existen en esta instalacion / keep only what exists here
$items = @()
foreach ($entrada in $catalogo) {
    if (Test-Path (Join-Path $movies $entrada.F)) {
        $nombre = if ($Script:Idioma -eq 'EN') { $entrada.N_EN } else { $entrada.N_ES }
        $items += @{ F = $entrada.F; N = $nombre; G = $T[$entrada.G] }
    }
}
# Agregar cualquier otro .bk2 no catalogado (grupo OTROS/OTHER)
$conocidos = @($catalogo | ForEach-Object { $_.F }) + $excluidos
Get-ChildItem -Path (Join-Path $movies '*.bk2') -File | Where-Object { $conocidos -notcontains $_.Name -and $_.Length -gt 1MB } | ForEach-Object {
    $items += @{ F = $_.Name; N = $_.Name; G = $T.GOtros }
}

# --- 5. Mostrar la lista numerada por grupos / Show the numbered list by group ---
Write-Host $T.EnQueMenus -ForegroundColor Cyan
$i = 0
$grupoActual = ''
foreach ($it in $items) {
    $i++
    if ($it.G -ne $grupoActual) {
        $grupoActual = $it.G
        Write-Host ''
        Write-Host ('  --- ' + $grupoActual + ' ---') -ForegroundColor Yellow
    }
    $marca = ''
    $destino = Join-Path $movies $it.F
    if ((Get-Item $destino).Length -eq $listoItem.Length) { $marca = $T.YaTiene }
    Write-Host ('   ' + $i.ToString().PadLeft(2) + '. ' + $it.N + $marca)
}
Write-Host ''
Write-Host $T.OpcionEnter1 -ForegroundColor Cyan
Write-Host $T.OpcionEnter2 -ForegroundColor Cyan
$respuesta = Read-Host $T.TuEleccion
Write-Log ('Eleccion del usuario / user choice: "' + $respuesta + '"')

# --- 6. Interpretar la eleccion / Parse the choice ---
$seleccion = @()
$limpia = if ($respuesta) { $respuesta.Trim() } else { '' }
if (-not $limpia) {
    # ENTER = solo menu principal / main menu only
    for ($k = 0; $k -lt $items.Count; $k++) {
        if ($items[$k].F -eq $Script:ArchivoMenu) { $seleccion = @($k + 1); break }
    }
    if ($seleccion.Count -eq 0) { $seleccion = @(1) }
} elseif ($limpia -match '^(c|cancel|cancelar)$') {
    Write-Info $T.Cancelado
    Pausa-Final
    exit 0
} elseif ($limpia -match '^(t|todos?|a|all)$') {
    $seleccion = 1..$items.Count
} else {
    foreach ($parte in ($limpia -split ',')) {
        $num = 0
        if ([int]::TryParse($parte.Trim(), [ref]$num) -and $num -ge 1 -and $num -le $items.Count) {
            if ($seleccion -notcontains $num) { $seleccion += $num }
        } else {
            Write-Err ($T.NoEntendi -f $parte.Trim(), $items.Count)
            Pausa-Final
            exit 1
        }
    }
}
Write-Log ('Menus seleccionados / selected: ' + (($seleccion | ForEach-Object { $items[$_ - 1].F }) -join ', '))

# --- 7. Resumen y confirmacion / Summary and confirmation (ENTER = yes) ---
$totalRespaldoMB = 0
foreach ($n in $seleccion) {
    $f = Join-Path $movies $items[$n - 1].F
    $totalRespaldoMB += [math]::Round((Get-Item $f).Length / 1MB)
}
Write-Host ''
Write-Ok ($T.Elegiste -f $seleccion.Count)
Write-Info ($T.SeRespaldaran -f $totalRespaldoMB)
Write-Info ($T.SeInstalara -f [math]::Round($listoItem.Length / 1MB))
$r = Read-Host $T.Continuar
if ($r -match '^[nN]') {
    Write-Info $T.Cancelado
    Pausa-Final
    exit 0
}

# --- 8. El juego debe estar cerrado / The game must be closed ---
if (Test-JuegoAbierto) {
    Write-Aviso $T.JuegoAbiertoAv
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
Write-Host ''

# --- 9. Respaldar e instalar (verificado) en cada menu elegido ---
# --- 9. Back up and install (verified) into each chosen menu ---
$hechos = 0
$fallidos = @()
foreach ($n in $seleccion) {
    $item = $items[$n - 1]
    $destino = Join-Path $movies $item.F

    if (-not (Asegurar-Respaldo $movies $item.F)) {
        $fallidos += $item.N
        continue
    }
    try {
        if (Instalar-Verificado $listo $destino) {
            Write-Ok ($T.Instalado -f $item.N)
            $hechos++
        } else {
            Write-Err ($T.VerifFallo -f $item.N)
            $fallidos += $item.N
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
        Write-Err ($T.FalloEn -f $item.N, $_.Exception.Message)
        $fallidos += $item.N
    }
}

# --- 10. Resumen final / Final summary ---
Write-Host ''
if ($hechos -gt 0) {
    Write-Ok ($T.ListoMenus -f $hechos)
    Write-Info $T.ParaVolver
}
if ($fallidos.Count -gt 0) {
    Write-Aviso ($T.NoSePudoEn -f ($fallidos -join ', '))
}
Write-Info ($T.LogHint -f $Script:LogFile)
if ($hechos -gt 0) {
    $r = Read-Host $T.AbrirJuegoAhora
    if ($r -match '^[sSyY]') { Start-Process ('steam://rungameid/' + $Script:AppId) }
}
Pausa-Final
