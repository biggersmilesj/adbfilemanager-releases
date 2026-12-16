# ADB Workbench v8.9.6+1 — Official Windows Releases

Portable Windows distribution for **ADB Workbench** (no Python installation required).
Source code is kept private; compiled Windows binaries and the portable installer are published here.

[![GitHub release](https://img.shields.io/github/v/release/biggersmilesj/adbfilemanager-releases?include_prereleases&style=flat-square)](https://github.com/biggersmilesj/adbfilemanager-releases/releases)

## Quick Install (PowerShell)

```powershell
irm https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest/download/install.ps1 | iex
```

Downloads `ADB_FileManager_Windows.zip` into `%USERPROFILE%\ADB_Workbench`, cleans previous runtime DLLs, creates a Desktop shortcut, and launches `ADB_FileManager_Package.exe`.

## Manual Download

1. Download **`ADB_FileManager_Windows.zip`** from the [Latest Release](https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest).
2. Extract the ZIP folder anywhere on Windows.
3. Run **`ADB_FileManager_Package.exe`** (or `run.bat`) to launch the workbench.

## Highlights in v8.9.6+1

- **Clean 7-Tab Workspace**: Simplified navigation across **Connect Phone**, **Browse Files**, **Backup & Restore**, **WhatsApp**, **Apps & Bloatware**, **Cleaner**, and **Screen Mirror**, with persistent **Saved Backups** and **Active Jobs** drawers.
- **3-Tier Turbo Transfer Engine**: **Shizuku-Next** (`uid=2000` raw TCP socket), **Helper APK** direct socket, and **4-Stream ADB Tar** / direct socket transfers with automatic size-based routing.
- **Connect Phone Hub**: Simultaneous USB & Wi-Fi Debugging (mDNS discovery, QR pairing, 6-digit pairing code, direct IP:Port, and 1-click TCP/IP 5555 switch).
- **Master Backup, Selective Restore & Two-Way Delta Sync**: Bundle user apps (base + split APKs + optional `Android/data` / `OBB`) and selected `/sdcard` folders into one restore point, selectively restore, and skip unchanged files.
- **WhatsApp Migration Studio**: Scoped-storage-aware (`/sdcard/Android/media/...`) tar-stream transfer for WhatsApp & WhatsApp Business with split-APK extraction and `.crypt14`/`.crypt15` checks.
- **Browse Files, Bloatware Inspector & Screen Mirror**: Subfolder search, rename/delete, OEM/telemetry bloatware detection (`Bloatware` filter + safety notes), safe cache cleaner, and live screen preview.
- **1-Click Auto Update & Public Share**: Reliable GitHub update detection, in-place **1-Click Auto Update & Restart**, and QR/ZIP sharing.

## Prerequisites

- **Android Platform Tools (`adb.exe`)** installed or extracted on your Windows `PATH` (`C:\adb\adb.exe` etc.).
- **USB Debugging** or **Wireless Debugging** enabled in Android Developer Options.
