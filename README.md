# Paste Empty Folder

A lightweight Windows utility to copy and paste folder structures **without copying any files**.

## Features
- **Zero-dependency Installer (`PasteEmptyFolder_Installer.bat`)**: Adds `Paste Empty Folder` to File Explorer's classic context menu (`HKCU`, no administrator privileges required).
- **Standalone Folder Structure Duplicator (`CopyFolderStructure.bat`)**: Place in any directory and double-click to duplicate subfolders in place without files.
- **Windows 11 Modern Context Menu Extension (`win11-modern-extension/`)**: Native C++ `IExplorerCommand` COM DLL + Sparse MSIX package so the command appears directly in Windows 11's modern context menu / `App extensions` / `Customize menu`.
- **20 Languages (Auto-follows System UI Language)**:
  English, 简体中文, 繁體中文, 日本語, 한국어, Español, Français, Deutsch, Português, Русский, Italiano, Nederlands, Polski, Türkçe, العربية, Tiếng Việt, ไทย, Bahasa Indonesia, Українська, हिन्दी.

## Quick Start (Zero-Dependency Version)
1. Double-click `PasteEmptyFolder_Installer.bat` and click **Install / Update**.
2. Select folder(s) in File Explorer and press `Ctrl+C`.
3. In Windows 11, hold `Shift + Right-Click` (or click **Show more options**) and choose **Paste Empty Folder**.

## Building the Native Windows 11 Modern Extension
Requires **CMake**, **Visual Studio C++ Build Tools**, and **Windows 10/11 SDK** (or push to GitHub to build automatically via `.github/workflows/build.yml`):

```powershell
cd win11-modern-extension
.\Install-ModernMenu.ps1
```

To uninstall:
```powershell
.\Uninstall-ModernMenu.ps1
```
