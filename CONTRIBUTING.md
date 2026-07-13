# Contributing / Contribuir

🇬🇧 English below · 🇪🇸 Español mas abajo

## English

Thanks for considering a contribution! This is a small Windows PowerShell toolkit, so contributions are easy to review and test.

**Good first contributions:**
- Add a new UI language (copy the pattern in `scripts/lang.ps1` and the `$T`/`$Script:Msg` tables in each script).
- Add a missing menu/background entry to the catalog in `scripts/2-convertir-reemplazar.ps1`.
- Improve auto-detection for uncommon Steam library setups.
- Report or fix a bug in the Bink format detection (`Get-BinkTipo` in `scripts/comun.ps1`).

**Before opening a PR:**
1. Syntax-check every changed `.ps1` with PowerShell's parser:
   ```powershell
   [System.Management.Automation.Language.Parser]::ParseFile('path\to\file.ps1', [ref]$null, [ref]$null)
   ```
2. Test both languages (`0 - CHOOSE LANGUAGE`) end to end on a real or simulated MCC install.
3. Keep console text ASCII-only (no accented characters) so it displays correctly on any Windows console/codepage.
4. Avoid single-letter PowerShell variable names that collide case-insensitively with existing ones (`$r`/`$R`, `$c`/`$C`, etc. are literally the same variable in PowerShell — this bit us once already).
5. Match the existing bilingual pattern: every user-facing string should have an `EN` and `ES` entry in the relevant `$T`/`$Script:Msg` table, never a hardcoded literal in the script body.

**Reporting issues:** include your Windows version, whether Halo MCC is on the default Steam library or a custom one, and the exact console output.

## Español

Gracias por considerar contribuir! Este es un kit pequeño de PowerShell para Windows, asi que las contribuciones son faciles de revisar y probar.

**Buenas primeras contribuciones:**
- Agregar un nuevo idioma de interfaz (copia el patron de `scripts/lang.ps1` y las tablas `$T`/`$Script:Msg` de cada script).
- Agregar una entrada de menu/fondo faltante al catalogo en `scripts/2-convertir-reemplazar.ps1`.
- Mejorar la deteccion automatica para configuraciones poco comunes de bibliotecas de Steam.
- Reportar o arreglar un bug en la deteccion de formato Bink (`Get-BinkTipo` en `scripts/comun.ps1`).

**Antes de abrir un PR:**
1. Verifica la sintaxis de cada `.ps1` modificado con el parser de PowerShell:
   ```powershell
   [System.Management.Automation.Language.Parser]::ParseFile('ruta\al\archivo.ps1', [ref]$null, [ref]$null)
   ```
2. Prueba ambos idiomas (`0 - CHOOSE LANGUAGE`) de principio a fin en una instalacion real o simulada de MCC.
3. Manten el texto de consola en ASCII puro (sin acentos) para que se vea bien en cualquier consola/codepage de Windows.
4. Evita nombres de variable de una sola letra en PowerShell que colisionen sin distinguir mayusculas/minusculas con otras existentes (`$r`/`$R`, `$c`/`$C`, etc. son literalmente la misma variable en PowerShell — esto ya nos causo un bug real).
5. Sigue el patron bilingue existente: cada texto visible para el usuario debe tener una entrada `EN` y `ES` en la tabla `$T`/`$Script:Msg` correspondiente, nunca un texto fijo en el cuerpo del script.

**Reportar problemas:** incluye tu version de Windows, si Halo MCC esta en la biblioteca de Steam por defecto o en una personalizada, y la salida exacta de la consola.
