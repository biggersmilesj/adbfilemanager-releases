# ADB Workbench v8.8.2+1 — Official Windows Releases

Portable Windows distribution for **ADB Workbench** (no Python installation required).
Source code is kept private; compiled Windows builds and the installer are published here.

## Quick Install (PowerShell)

```powershell
irm https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest/download/install.ps1 | iex
```

This downloads `ADB_FileManager_Windows.zip` into `%USERPROFILE%\ADB_Workbench`, creates a Desktop shortcut, and launches `ADB_FileManager_Package.exe`.

## Manual Download

1. Download **`ADB_FileManager_Windows.zip`** from the [Latest Release](https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest).
2. Extract the ZIP folder anywhere on Windows.
3. Run **`ADB_FileManager_Package.exe`** (or `run.bat`) to launch the local web workbench.

## Included in v8.8.2+1

- **Dual USB & Wi-Fi Debugging Hub** on the main landing screen (mDNS device discovery, wireless pair & connect, QR pairing, restart/reconnect controls).
- **WhatsApp Tar-Stream ADB Migration** supporting Android 11+ scoped storage (`Android/media/com.whatsapp/WhatsApp`) and legacy paths (`WhatsApp`), `.crypt14` / `.crypt15` inspection, backup/restore bundles, and direct device-to-device transfer.
- **File Explorer, Transfer Presets, App Inspector & Screen Mirror** in a rebuilt UI.
- **System & Device Checkup + Direct GitHub Share & Update Checker** built into the app.

## Prerequisites

- **Android Platform Tools (`adb.exe`)** available on your Windows `PATH` (for talking to connected Android devices).
- **USB Debugging** or **Wireless Debugging** enabled in Android Developer Options.
