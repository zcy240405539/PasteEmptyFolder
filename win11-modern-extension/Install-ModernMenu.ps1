<#
.SYNOPSIS
    Builds (if needed), packs a self-contained PasteEmptyFolder.msix, self-signs it, and installs it.
    Requires Windows 10/11 SDK (makeappx.exe / signtool.exe) and Administrator privileges.
#>
param(
    [string]$BuildDir = "$PSScriptRoot\build"
)

$ErrorActionPreference = 'Stop'

# Ensure elevated
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Requesting Administrator privileges (please accept the UAC prompt)..."
    $proc = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit $proc.ExitCode
}

$logFile = Join-Path $env:TEMP 'PasteEmptyFolder_install.log'
Start-Transcript -Path $logFile -Force | Out-Null
try {
    $distDir = Join-Path $PSScriptRoot 'dist'
    New-Item -Path $distDir -ItemType Directory -Force | Out-Null

    $dllPath = Join-Path $distDir 'PasteEmptyFolderExt.dll'
    $hostPath = Join-Path $distDir 'PasteEmptyFolderHost.exe'
    if (-not (Test-Path $dllPath) -or -not (Test-Path $hostPath)) {
        if (-not (Get-Command cmake -ErrorAction SilentlyContinue)) {
            throw "CMake and MSVC Build Tools (or prebuilt binaries in dist/) are required."
        }
        cmake -S $PSScriptRoot -B $BuildDir -A x64
        cmake --build $BuildDir --config Release
        Copy-Item "$BuildDir\Release\PasteEmptyFolderExt.dll" $dllPath -Force
        Copy-Item "$BuildDir\Release\PasteEmptyFolderHost.exe" $hostPath -Force
    }

    # Stage self-contained MSIX layout (manifest + assets + binaries)
    $stageDir = Join-Path $PSScriptRoot 'msix_stage'
    if (Test-Path $stageDir) { Remove-Item $stageDir -Recurse -Force }
    Copy-Item (Join-Path $PSScriptRoot 'package') $stageDir -Recurse -Force
    Copy-Item $dllPath $stageDir -Force
    Copy-Item $hostPath $stageDir -Force

    $assetsDir = Join-Path $stageDir 'Assets'
    New-Item -Path $assetsDir -ItemType Directory -Force | Out-Null
    $pngBytes = [Convert]::FromBase64String('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=')
    foreach ($name in @('StoreLogo.png', 'Square150x150Logo.png', 'Square44x44Logo.png')) {
        $p = Join-Path $assetsDir $name
        if (-not (Test-Path $p)) { [System.IO.File]::WriteAllBytes($p, $pngBytes) }
    }

    $sdkBin = Get-ChildItem 'C:\Program Files (x86)\Windows Kits\10\bin' -Directory -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending |
        Where-Object { Test-Path (Join-Path $_.FullName 'x64\makeappx.exe') } |
        Select-Object -First 1

    if (-not $sdkBin) {
        throw "Windows 10/11 SDK (makeappx.exe / signtool.exe) is required."
    }

    $makeappx = Join-Path $sdkBin.FullName 'x64\makeappx.exe'
    $signtool = Join-Path $sdkBin.FullName 'x64\signtool.exe'
    $msixPath = Join-Path $PSScriptRoot 'PasteEmptyFolder.msix'

    & $makeappx pack /d $stageDir /p $msixPath /nv /o
    Remove-Item $stageDir -Recurse -Force

    $cert = Get-ChildItem Cert:\LocalMachine\My | Where-Object { $_.Subject -eq 'CN=PasteEmptyFolder' -and $_.HasPrivateKey } | Select-Object -First 1
    if (-not $cert) {
        $cert = New-SelfSignedCertificate -Type Custom -Subject 'CN=PasteEmptyFolder' -KeyUsage DigitalSignature -FriendlyName 'PasteEmptyFolder Dev Cert' -CertStoreLocation 'Cert:\LocalMachine\My' -TextExtension @('2.5.29.37={text}1.3.6.1.5.5.7.3.3', '2.5.29.19={text}') -NotAfter (Get-Date).AddYears(5)
    }
    $cerFile = Join-Path $PSScriptRoot 'PasteEmptyFolder.cer'
    Export-Certificate -Cert $cert -FilePath $cerFile | Out-Null
    if (-not (Get-ChildItem Cert:\LocalMachine\TrustedPeople | Where-Object { $_.Thumbprint -eq $cert.Thumbprint })) {
        Import-Certificate -FilePath $cerFile -CertStoreLocation 'Cert:\LocalMachine\TrustedPeople' | Out-Null
    }
    if (-not (Get-ChildItem Cert:\LocalMachine\Root | Where-Object { $_.Thumbprint -eq $cert.Thumbprint })) {
        Import-Certificate -FilePath $cerFile -CertStoreLocation 'Cert:\LocalMachine\Root' | Out-Null
    }

    & $signtool sign /sm /fd SHA256 /sha1 $cert.Thumbprint $msixPath

    Get-AppxPackage -Name 'PasteEmptyFolder.ShellExtension' | Remove-AppxPackage -ErrorAction SilentlyContinue
    Add-AppxPackage -Path $msixPath

    Write-Host "Installed self-contained PasteEmptyFolder.msix successfully! Restart Explorer if it does not appear immediately."
} finally {
    Stop-Transcript | Out-Null
}
