<div align="center">

# 🎮 Halo MCC — Custom Backgrounds

**Put your own video as the Halo: The Master Chief Collection menu background — just like the streamers do.**

No coding required. Double-click scripts do everything: find your game, back up the original, convert your video, and install it.

🇬🇧 **English** &nbsp;|&nbsp; 🇪🇸 [Español](README.es.md)

![License: MIT](https://img.shields.io/badge/license-MIT-5ec26a)
![Platform: Windows](https://img.shields.io/badge/platform-Windows-6fc3df)
![PRs welcome](https://img.shields.io/badge/PRs-welcome-e3c352)
![Bilingual](https://img.shields.io/badge/language-EN%20%2F%20ES-lightgrey)

![Halo MCC menu playing a custom animated background, staying consistent across the main menu, multiplayer menu, and matchmaking playlist screen](assets/demo.gif)

<sub>Same custom background, no longer reverting to the original when you open Multiplayer or pick a playlist.</sub>

</div>

---

> **Unofficial fan project.** Not affiliated with, endorsed by, or sponsored by Microsoft or 343 Industries. "Halo" and "Master Chief Collection" are trademarks of Microsoft Corporation. This tool only replaces local decorative menu videos; it does not modify gameplay or online match data.

## What this is

MCC's menu background is just a video file (`.bk2`, internally Bink 1) sitting inside the game's own install folder. This kit lets you swap it for your own video — main menu, multiplayer menu, matchmaking playlist screens, per-game tabs, season backgrounds — with automatic backups and a one-click restore.

## Quick start

1. **Download** this repo (Code → Download ZIP, or `git clone`) and unzip it anywhere.
2. Double-click **`0 - CHOOSE LANGUAGE - ELEGIR IDIOMA.bat`** and pick English or Español.
3. Double-click **`1 - PREPARE EVERYTHING - PREPARAR TODO.bat`** — it finds your Halo MCC install (any Steam library/drive), backs up the original background, checks for the free [RAD Video Tools](http://www.radgametools.com/bnkdown.htm) converter, and opens the folder where your video goes.
4. Get a video (MP4, ~30s–2min, 1080p+) and drop it into **`PUT-YOUR-VIDEO-HERE - PON-TU-VIDEO-AQUI`**.
5. Double-click **`2 - CONVERT AND REPLACE - CONVERTIR Y REEMPLAZAR.bat`** — converts your video and shows a numbered list of every menu the game has. Press **ENTER** for the main menu only, type **`ALL`** to put your video everywhere (multiplayer menu, matchmaking playlist screens, per-game tabs, season backgrounds), or type specific numbers like `2,12,14`. Every copy is **verified on disk** before the script reports success.
6. Changed your mind? Double-click **`3 - RESTORE ORIGINAL - RESTAURAR ORIGINAL.bat`** to put everything back exactly as it was.

Full step-by-step guide with screenshots-style walkthrough, video-source ideas, and troubleshooting: open **[`GUIDE - GUIA (double-click - doble clic).html`](<GUIDE - GUIA (double-click - doble clic).html>)** in your browser.

## Features

- 🔍 **Auto-detects** your Halo MCC install across any Steam library/drive — no manual paths — and warns if you have more than one MCC install (a classic cause of "nothing changed").
- 💾 **Automatic backups** before touching anything (`Documents\MCC_Respaldo_Fondos`).
- 🛡️ **Black-screen protection**: verifies the converted file is real Bink 1 before installing it (the #1 cause of a black menu background).
- ✅ **Verified installs**: after every copy, the script re-reads the file on disk and only reports success if it actually changed — no more false "done!" messages.
- 📋 **Debug log**: every run appends full detail (paths, sizes, Bink types, before/after states) to `kit-log.txt` — attach it when reporting an issue.
- 🌐 **Fully bilingual runtime**: every script prompt and message is in English or Spanish, not just the docs.
- 🎬 **More than the main menu**: 30+ menu/playlist/season backgrounds you can target individually or all at once, from the same script.
- ↩️ **One-click restore** for everything you've changed.
- 🪟 Pure PowerShell + `.bat` launchers — nothing to install, nothing to compile.

## Repository structure

```
assets/demo.gif                                Demo GIF used in this README
0 - CHOOSE LANGUAGE - ELEGIR IDIOMA.bat        Pick English or Español
1 - PREPARE EVERYTHING - PREPARAR TODO.bat     Find game, back up, check converter
2 - CONVERT AND REPLACE - ....bat              Convert + choose menus + verified install
3 - RESTORE ORIGINAL - ....bat                 Restore every backed-up background
GUIDE - GUIA (double-click - doble clic).html  Full bilingual walkthrough + FAQ
PUT-YOUR-VIDEO-HERE - PON-TU-VIDEO-AQUI/       Drop your video here
scripts/                                       PowerShell implementation
kit-log.txt                                    Debug log (created on first run)
```

## Why it's safe

- Only a **decorative menu video** is replaced — no gameplay, save, or online match files are touched.
- Every original file is backed up **before** it's overwritten.
- If something goes wrong: `3 - RESTORE ORIGINAL` reverts everything, or use Steam's *Properties → Installed Files → Verify integrity of game files* as a hard reset.

## Contributing

Issues and PRs welcome — new language translations, more menu entries, macOS/Linux Steam path support (via Proton), or general script hardening. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE) — do whatever you want with it, no warranty.
