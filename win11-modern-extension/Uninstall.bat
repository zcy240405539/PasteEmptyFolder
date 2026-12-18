@echo off
setlocal
echo Uninstalling Paste Empty Folder...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' | Remove-AppxPackage -ErrorAction SilentlyContinue;" ^
  "Add-Type -AssemblyName System.Windows.Forms;" ^
  "[System.Windows.Forms.MessageBox]::Show('Paste Empty Folder has been uninstalled.', 'Paste Empty Folder', 'OK', 'Information') | Out-Null"
exit /b 0
