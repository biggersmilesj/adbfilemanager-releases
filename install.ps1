# ADB Workbench — One-Line Public Release Installer (Windows PowerShell)
# Downloads the compiled portable package from the public releases repository (no Python or source code needed).
# Share command:
#   irm https://github.com/biggersmilesj/adbfilemanager-releases/releases/latest/download/install.ps1 | iex

$ErrorActionPreference = "Stop"
$PublicReleaseRepo = "biggersmilesj/adbfilemanager-releases"
$InstallDir = Join-Path $env:USERPROFILE "ADB_Workbench"
$TempZip = Join-Path $env:TEMP "ADB_FileManager_Windows.zip"

Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host "   ADB Workbench — Portable Installer (Public Release)" -ForegroundColor Green
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Check ADB (optional warning only)
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    Write-Host "Android Platform Tools (adb) not found. The app will offer to download it." -ForegroundColor Yellow
    Write-Host ""
}

# 2. Download compiled Windows release ZIP
Write-Host "[*] Downloading latest release from $PublicReleaseRepo..." -ForegroundColor Cyan
if (Test-Path $TempZip) { Remove-Item $TempZip -Force }
$release = Invoke-RestMethod -Uri "https://api.github.com/repos/$PublicReleaseRepo/releases/latest" -UseBasicParsing
$asset = $release.assets | Where-Object { $_.name -eq "ADB_FileManager_Windows.zip" } | Select-Object -First 1
if (-not $asset -or "$($asset.digest)" -notmatch "^sha256:[0-9a-f]{64}$") { throw "GitHub gave no checksum for the download. Please try again later." }
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $TempZip -UseBasicParsing
if ("sha256:" + (Get-FileHash $TempZip -Algorithm SHA256).Hash.ToLower() -ne $asset.digest) {
    Remove-Item $TempZip -Force
    throw "The downloaded file is damaged or was changed on the way. Nothing was installed."
}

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
