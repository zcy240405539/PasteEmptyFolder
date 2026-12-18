@echo off
setlocal
set "DIR=%~dp0"
set "CER=%DIR%PasteEmptyFolder.cer"
set "MSIX=%DIR%PasteEmptyFolder.msix"

if not exist "%MSIX%" (
    echo [ERROR] PasteEmptyFolder.msix not found next to Install.bat.
    pause
    exit /b 1
)

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Installing Paste Empty Folder...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$cer='%CER%'; $msix='%MSIX%';" ^
  "$oldPkg = Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' -ErrorAction SilentlyContinue;" ^
  "if ($oldPkg) { $oldHost = Join-Path $oldPkg.InstallLocation 'PasteEmptyFolderHost.exe'; if (Test-Path $oldHost) { Start-Process -FilePath $oldHost -ArgumentList '--stop-hotkey' -WindowStyle Hidden -Wait -ErrorAction SilentlyContinue } }" ^
  "if (Test-Path -LiteralPath $cer) {" ^
  "  $c = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($cer);" ^
  "  if (-not (Get-ChildItem Cert:\LocalMachine\TrustedPeople | Where-Object { $_.Thumbprint -eq $c.Thumbprint })) { Import-Certificate -FilePath $cer -CertStoreLocation 'Cert:\LocalMachine\TrustedPeople' | Out-Null }" ^
  "  if (-not (Get-ChildItem Cert:\LocalMachine\Root | Where-Object { $_.Thumbprint -eq $c.Thumbprint })) { Import-Certificate -FilePath $cer -CertStoreLocation 'Cert:\LocalMachine\Root' | Out-Null }" ^
  "}" ^
  "Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' | Remove-AppxPackage -ErrorAction SilentlyContinue;" ^
  "Add-AppxPackage -Path $msix;" ^
  "$pkg = Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension';" ^
  "if ($pkg) {" ^
  "  $hostExe = Join-Path $pkg.InstallLocation 'PasteEmptyFolderHost.exe';" ^
  "  if (Test-Path $hostExe) {" ^
  "    Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name 'PasteEmptyFolderHotkey' -Value ('\"' + $hostExe + '\" --hotkey');" ^
  "    Start-Process -FilePath $hostExe -ArgumentList '--hotkey' -WindowStyle Hidden;" ^
  "  }" ^
  "}" ^
  "Add-Type -AssemblyName System.Windows.Forms;" ^
  "$nl = [Environment]::NewLine;" ^
  "$msg = 'Installed successfully!' + $nl + $nl + 'How to use on Windows 11:' + $nl + '1. Select folder(s) and press Ctrl+C.' + $nl + '2. Press Ctrl+Shift+V inside File Explorer or on the Desktop (only active when folder(s) are copied).' + $nl + '3. Or right-click -> App extensions -> Paste Empty Folder (pin it in Customize menu).' + $nl + $nl + 'If the menu does not appear immediately, restart Windows Explorer.';" ^
  "[System.Windows.Forms.MessageBox]::Show($msg, 'Paste Empty Folder', 'OK', 'Information') | Out-Null"

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Installation failed. Please make sure you extracted the entire ZIP before running Install.bat.
    pause
    exit /b 1
)
exit /b 0
