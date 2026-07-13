<div align="center">

# 🎮 Halo MCC — Fondos Personalizados

**Pon tu propio video como fondo del menu de Halo: The Master Chief Collection, como los streamers.**

No necesitas saber programar. Los scripts de doble clic hacen todo: encuentran tu juego, respaldan el original, convierten tu video y lo instalan.

🇪🇸 **Español** &nbsp;|&nbsp; 🇬🇧 [English](README.md)

![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-5ec26a)
![Plataforma: Windows](https://img.shields.io/badge/plataforma-Windows-6fc3df)
![PRs bienvenidos](https://img.shields.io/badge/PRs-bienvenidos-e3c352)
![Bilingue](https://img.shields.io/badge/idioma-EN%20%2F%20ES-lightgrey)

![Menu de Halo MCC reproduciendo un fondo animado personalizado, consistente entre el menu principal, el menu multijugador y la pantalla de seleccion de playlist](assets/demo.gif)

<sub>El mismo fondo personalizado, sin volver al original al entrar a Multijugador o elegir una playlist.</sub>

</div>

---

> **Proyecto de fans no oficial.** No afiliado, avalado ni patrocinado por Microsoft o 343 Industries. "Halo" y "Master Chief Collection" son marcas registradas de Microsoft Corporation. Esta herramienta solo reemplaza videos decorativos del menu; no modifica el juego ni los datos de partidas en linea.

## Que es esto

El fondo del menu de MCC es simplemente un archivo de video (`.bk2`, internamente Bink 1) dentro de la carpeta de instalacion del propio juego. Este kit te permite cambiarlo por tu propio video — menu principal, menu multijugador, pantallas de playlist de matchmaking, pestanas de cada juego, fondos de temporada — con respaldos automaticos y restauracion de un clic.

## Inicio rapido

1. **Descarga** este repositorio (Code → Download ZIP, o `git clone`) y descomprimelo donde quieras.
2. Doble clic en **`0 - CHOOSE LANGUAGE - ELEGIR IDIOMA.bat`** y elige Español o English.
3. Doble clic en **`1 - PREPARE EVERYTHING - PREPARAR TODO.bat`** — encuentra tu instalacion de Halo MCC (cualquier biblioteca/disco de Steam), respalda el fondo original, revisa el convertidor gratuito [RAD Video Tools](http://www.radgametools.com/bnkdown.htm) y abre la carpeta donde va tu video.
4. Consigue un video (MP4, ~30s-2min, 1080p+) y ponlo en **`PUT-YOUR-VIDEO-HERE - PON-TU-VIDEO-AQUI`**.
5. Doble clic en **`2 - CONVERT AND REPLACE - CONVERTIR Y REEMPLAZAR.bat`** — convierte tu video y muestra una lista numerada de todos los menus del juego. Presiona **ENTER** para solo el menu principal, escribe **`TODOS`** para ponerlo en todo (menu multijugador, pantallas de playlist de matchmaking, pestanas de cada juego, fondos de temporada), o escribe numeros especificos como `2,12,14`. Cada copia se **verifica en disco** antes de que el script reporte exito.
6. Te arrepentiste? Doble clic en **`3 - RESTORE ORIGINAL - RESTAURAR ORIGINAL.bat`** para dejar todo exactamente como estaba.

Guia completa paso a paso con ideas de donde conseguir video y solucion de problemas: abre **[`GUIDE - GUIA (double-click - doble clic).html`](<GUIDE - GUIA (double-click - doble clic).html>)** en tu navegador.

## Caracteristicas

- 🔍 **Detecta automaticamente** tu instalacion de Halo MCC en cualquier biblioteca/disco de Steam — sin rutas manuales — y avisa si tienes mas de una instalacion de MCC (causa clasica de "no cambio nada").
- 💾 **Respaldos automaticos** antes de tocar cualquier cosa (`Documentos\MCC_Respaldo_Fondos`).
- 🛡️ **Proteccion anti-pantalla-negra**: verifica que el archivo convertido sea Bink 1 real antes de instalarlo (la causa #1 de un fondo de menu negro).
- ✅ **Instalaciones verificadas**: despues de cada copia, el script vuelve a leer el archivo en disco y solo reporta exito si realmente cambio — se acabaron los "listo!" falsos.
- 📋 **Log de depuracion**: cada ejecucion agrega el detalle completo (rutas, tamanos, tipos Bink, estados antes/despues) a `kit-log.txt` — adjuntalo al reportar un problema.
- 🌐 **Totalmente bilingue en tiempo de ejecucion**: cada mensaje y pregunta de los scripts esta en español o ingles, no solo la documentacion.
- 🎬 **Mas alla del menu principal**: 30+ fondos de menus/playlists/temporadas que puedes elegir individualmente o todos a la vez, desde el mismo script.
- ↩️ **Restauracion de un clic** para todo lo que hayas cambiado.
- 🪟 Solo PowerShell + lanzadores `.bat` — nada que instalar, nada que compilar.

## Estructura del repositorio

```
assets/demo.gif                                GIF de demostracion usado en este README
0 - CHOOSE LANGUAGE - ELEGIR IDIOMA.bat        Elegir Español o English
1 - PREPARE EVERYTHING - PREPARAR TODO.bat     Encontrar juego, respaldar, revisar convertidor
2 - CONVERT AND REPLACE - ....bat              Convertir + elegir menus + instalacion verificada
3 - RESTORE ORIGINAL - ....bat                 Restaurar todos los fondos respaldados
GUIDE - GUIA (double-click - doble clic).html  Guia completa bilingue + preguntas frecuentes
PUT-YOUR-VIDEO-HERE - PON-TU-VIDEO-AQUI/       Aqui pones tu video
scripts/                                       Implementacion en PowerShell
kit-log.txt                                    Log de depuracion (se crea al primer uso)
```

## Por que es seguro

- Solo se reemplaza un **video decorativo del menu** — no se toca el juego, las partidas guardadas ni los datos en linea.
- Cada archivo original se respalda **antes** de sobrescribirlo.
- Si algo sale mal: `3 - RESTORE ORIGINAL` revierte todo, o usa *Propiedades → Archivos instalados → Verificar integridad de los archivos* de Steam como reinicio total.

## Contribuir

Issues y PRs son bienvenidos — nuevas traducciones de idioma, mas entradas de menus, soporte de rutas de Steam en macOS/Linux (via Proton), o mejoras generales a los scripts. Ve [CONTRIBUTING.md](CONTRIBUTING.md).

## Licencia

[MIT](LICENSE) — usalo como quieras, sin garantia.
