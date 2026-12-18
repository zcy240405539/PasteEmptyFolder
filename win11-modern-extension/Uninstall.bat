@echo off
setlocal
echo Uninstalling Paste Empty Folder...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$pkg = Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' -ErrorAction SilentlyContinue;" ^
  "if ($pkg) { $hostExe = Join-Path $pkg.InstallLocation 'PasteEmptyFolderHost.exe'; if (Test-Path $hostExe) { Start-Process -FilePath $hostExe -ArgumentList '--stop-hotkey' -WindowStyle Hidden -Wait -ErrorAction SilentlyContinue } }" ^
  "Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name 'PasteEmptyFolderHotkey' -ErrorAction SilentlyContinue;" ^
  "Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' | Remove-AppxPackage -ErrorAction SilentlyContinue;" ^
  "Add-Type -AssemblyName System.Windows.Forms;" ^
  "[System.Windows.Forms.MessageBox]::Show('Paste Empty Folder has been uninstalled.', 'Paste Empty Folder', 'OK', 'Information') | Out-Null"
exit /b 0
