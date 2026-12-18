@echo off
setlocal

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Searching for installed Paste Empty Folder (MSI)...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$roots = @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*');" ^
  "$apps = @(Get-ItemProperty -Path $roots -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -eq 'Paste Empty Folder' -and $_.UninstallString -match '(?i)msiexec' });" ^
  "Add-Type -AssemblyName System.Windows.Forms;" ^
  "if ($apps.Count -eq 0) {" ^
  "  [System.Windows.Forms.MessageBox]::Show('Paste Empty Folder (MSI) is not installed on this computer.', 'Uninstall MSI', 'OK', 'Information') | Out-Null;" ^
  "  exit 0;" ^
  "}" ^
  "$failed = 0;" ^
  "foreach ($app in $apps) {" ^
  "  $code = $app.PSChildName;" ^
  "  Write-Host ('Uninstalling ' + $code + '...');" ^
  "  $p = Start-Process -FilePath 'msiexec.exe' -ArgumentList @('/x', $code, '/qb', '/norestart') -Wait -PassThru;" ^
  "  if ($p.ExitCode -ne 0 -and $p.ExitCode -ne 3010) { $failed++ }" ^
  "}" ^
  "if ($failed -eq 0) {" ^
  "  [System.Windows.Forms.MessageBox]::Show('Paste Empty Folder (MSI) has been uninstalled successfully.', 'Uninstall MSI', 'OK', 'Information') | Out-Null;" ^
  "  exit 0;" ^
  "} else {" ^
  "  [System.Windows.Forms.MessageBox]::Show('Uninstall failed or was canceled. Check permissions and try again.', 'Uninstall MSI', 'OK', 'Warning') | Out-Null;" ^
  "  exit 1;" ^
  "}"

if %errorlevel% neq 0 pause
exit /b %errorlevel%
