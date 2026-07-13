# =====================================================================
#  PASO 0 (OPCIONAL): CAMBIAR DE IDIOMA / CHANGE LANGUAGE
# =====================================================================

. (Join-Path $PSScriptRoot 'lang.ps1')

$Global:MCC_Idioma = Preguntar-Idioma
Set-IdiomaGuardado $Global:MCC_Idioma

Write-Host ''
if ($Global:MCC_Idioma -eq 'EN') {
    Write-Host '  [OK] Language set to English. You can now use the other scripts.' -ForegroundColor Green
} else {
    Write-Host '  [OK] Idioma configurado a Espanol. Ya puedes usar los demas scripts.' -ForegroundColor Green
}
Write-Host ''
Read-Host '  ENTER / Presiona ENTER' | Out-Null
