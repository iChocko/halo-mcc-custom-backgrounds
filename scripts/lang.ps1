# =====================================================================
#  lang.ps1
#  ES: Detecta o pregunta el idioma (Espanol/English) y expone
#      $Script:Idioma ('ES' o 'EN') para que el resto de scripts
#      construyan sus textos en el idioma correcto.
#  EN: Detects or asks the language (Spanish/English) and exposes
#      $Script:Idioma ('ES' or 'EN') so the rest of the scripts can
#      build their text in the right language.
# =====================================================================

$Script:IdiomaFile = Join-Path $PSScriptRoot 'idioma.txt'

function Get-IdiomaGuardado {
    if (Test-Path $Script:IdiomaFile) {
        $v = Get-Content $Script:IdiomaFile -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($v -eq 'EN' -or $v -eq 'ES') { return $v }
    }
    return $null
}

function Set-IdiomaGuardado([string]$Valor) {
    Set-Content -Path $Script:IdiomaFile -Value $Valor -Encoding ASCII
}

function Preguntar-Idioma {
    Write-Host ''
    Write-Host ('=' * 66) -ForegroundColor Cyan
    Write-Host '   Selecciona idioma  /  Select language' -ForegroundColor Cyan
    Write-Host ('=' * 66) -ForegroundColor Cyan
    Write-Host ''
    Write-Host '   [1] Espanol'
    Write-Host '   [2] English'
    Write-Host ''
    $sugerido = if ((Get-Culture).Name -like 'es*') { '1' } else { '2' }
    $r = Read-Host ('   Elige 1 o 2  /  Choose 1 or 2  (ENTER = ' + $sugerido + ')')
    if (-not $r -or -not $r.Trim()) { $r = $sugerido }
    if ($r.Trim() -eq '2') { return 'EN' }
    return 'ES'
}

# Se ejecuta una sola vez por proceso (variable Global), aunque varios
# scripts hagan dot-source de este archivo en la misma sesion.
if (-not $Global:MCC_Idioma) {
    $guardado = Get-IdiomaGuardado
    if ($guardado) {
        $Global:MCC_Idioma = $guardado
    } else {
        $Global:MCC_Idioma = Preguntar-Idioma
        Set-IdiomaGuardado $Global:MCC_Idioma
    }
}
$Script:Idioma = $Global:MCC_Idioma
