$ErrorActionPreference = 'Stop'
Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' | Remove-AppxPackage -ErrorAction SilentlyContinue
Write-Host "Uninstalled PasteEmptyFolder.ShellExtension."
