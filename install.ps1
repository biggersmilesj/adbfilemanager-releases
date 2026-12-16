# ADB Workbench — One-Line Public Release Installer (Windows PowerShell)
# Downloads the compiled portable package from the public releases repository (no Python or source code needed).
# Share command:
#   irm https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest/download/install.ps1 | iex

$ErrorActionPreference = "Stop"
$PublicReleaseRepo = "biggersmilesj/adbfilemanager-releases"
$InstallDir = Join-Path $env:USERPROFILE "ADB_Workbench"
$ZipUrl = "https://github.com/$PublicReleaseRepo/releases/latest/download/ADB_FileManager_Windows.zip"
$TempZip = Join-Path $env:TEMP "ADB_FileManager_Windows.zip"

Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host "   ADB Workbench — Portable Installer (Public Release)" -ForegroundColor Green
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Check ADB (optional warning only)
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    Write-Host "[WARN] Android Platform Tools (adb) not found on PATH." -ForegroundColor Yellow
    Write-Host "       Download from: https://developer.android.com/tools/releases/platform-tools" -ForegroundColor Gray
    Write-Host ""
}

# 2. Download compiled Windows release ZIP
Write-Host "[*] Downloading latest release from $PublicReleaseRepo..." -ForegroundColor Cyan
if (Test-Path $TempZip) { Remove-Item $TempZip -Force }
Invoke-WebRequest -Uri $ZipUrl -OutFile $TempZip -UseBasicParsing

# 3. Extract to ~/ADB_Workbench
Write-Host "[*] Installing to $InstallDir..." -ForegroundColor Cyan
if (Test-Path $InstallDir) {
    Get-Process -Name "ADB_FileManager_Package" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 400
    $internalDir = Join-Path $InstallDir "_internal"
    if (Test-Path $internalDir) { Remove-Item $internalDir -Recurse -Force -ErrorAction SilentlyContinue }
}
New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
Expand-Archive -Path $TempZip -DestinationPath $InstallDir -Force
Remove-Item $TempZip -Force -ErrorAction SilentlyContinue

$VerFile = Join-Path $InstallDir "VERSION"
$InstalledVer = if (Test-Path $VerFile) { (Get-Content $VerFile -Raw).Trim() } else { "latest" }
Write-Host "[+] Installed ADB Workbench v$InstalledVer" -ForegroundColor Green

# 4. Create Desktop Shortcut if executable exists
$ExePath = Join-Path $InstallDir "ADB_FileManager_Package.exe"
if (Test-Path $ExePath) {
    try {
        $DesktopDir = [Environment]::GetFolderPath("Desktop")
        $ShortcutPath = Join-Path $DesktopDir "ADB Workbench.lnk"
        $WshShell = New-Object -ComObject WScript.Shell
        $Shortcut = $WshShell.CreateShortcut($ShortcutPath)
        $Shortcut.TargetPath = $ExePath
        $Shortcut.WorkingDirectory = $InstallDir
        $Shortcut.Description = "ADB Workbench"
        $Shortcut.Save()
        Write-Host "[+] Desktop shortcut created: $ShortcutPath" -ForegroundColor Green
    } catch { }

    Write-Host "[+] Launching ADB Workbench..." -ForegroundColor Green
    Start-Process -FilePath $ExePath -WorkingDirectory $InstallDir
} else {
    Write-Host "[WARN] Executable not found in release archive. Check $InstallDir" -ForegroundColor Yellow
}
