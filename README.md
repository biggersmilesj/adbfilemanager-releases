# ADB Workbench v9.0.0 — Official Windows Releases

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

## Highlights in v9.0.0

- **Move to New Phone**: connect the old and the new phone and copy folders, apps and contacts across. Files the new phone already has are skipped, nothing is overwritten, and every file's size is checked after it arrives.
- **Backup & Restore**: each phone is recognised by its hardware ID and has its own folder, `<backup folder>/<phone name>/`. Only new or changed files are copied, and nothing is ever removed from a backup. A restore skips files the phone already has and keeps newer ones.
- **Contacts, SMS and call history**: saved as readable files, with contact photos. Contacts are imported on the new phone with a tap; SMS and call history are added to it directly. Picture messages (MMS) are not included. Nothing is installed on the phone for this.
- **Free Up Space**: temporary files, exact duplicate photos and videos, and apps not used lately.
- **WhatsApp**: back up, restore or move chats and media for WhatsApp and WhatsApp Business. Try WhatsApp's own *Transfer chats* first.
- **Keeps going**: when the cable or Wi-Fi drops, the app waits, reconnects and carries on. Large videos continue where they stopped.
- **Manage Apps**: save, freeze or remove apps, and open their page to clear the cache, or erase their data. Apps the phone needs are protected, and frozen or removed built-in apps can be brought back.
- **Browse Files, Screen Mirror**: everyday tools for a connected phone.
- **Picture guide** for turning on USB debugging on Samsung, Xiaomi, Realme, OPPO, OnePlus, vivo and other phones.
- **Checked updates**: an update is installed only when it matches the checksum published on GitHub.
- **USB or Wi-Fi**: a cable is fastest. Wi-Fi pairing works by QR code or 6-digit code. *Home > Advanced > Test Copy Speed* picks the fastest method that copies correctly on that phone.
- **ADB included on request**: if ADB is missing, the app offers to download it from Google.

Apps move without their logins or private data, because Android does not let any PC tool read them.

Versions up to 8.9.6 could install a helper app called *ADB Workbench Helper* on the phone. It is discontinued and unsafe on shared Wi-Fi. Uninstall it if you still have it.

## Prerequisites

- Windows. ADB is downloaded from Google on first use if it is missing.
- **USB Debugging** or **Wireless Debugging** enabled in Android Developer Options.
