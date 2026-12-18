# Paste Empty Folder

[![Latest Release](https://img.shields.io/github/v/release/zcy240405539/PasteEmptyFolder?label=Download%20Latest%20Release&color=2ea44f)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%2F%2011%20x64-0078D6)](#)
[![Languages](https://img.shields.io/badge/Languages-20-orange)](#)

**[Download Installer / 前往下载最新安装包 (Releases)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)**

[English](#english) | [简体中文](#简体中文)

---

## English

Copy and paste folder structures in Windows File Explorer **without copying any files** — zero SDK or compiler required.

### Download & One-Click Install

1. Open **[Releases (Latest)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)** and download **`PasteEmptyFolder-Win11-Setup.zip`** (or download **`PasteEmptyFolder.msix`** + **`PasteEmptyFolder.cer`** directly).
2. Extract the ZIP and double-click **`Install.bat`** (accept the UAC prompt).
   - It trusts the included certificate (`PasteEmptyFolder.cer`) and installs the self-contained **`PasteEmptyFolder.msix`** automatically in one click.
   - *(Tip: After installing `PasteEmptyFolder.cer`, double-clicking `PasteEmptyFolder.msix` directly also works via Windows App Installer.)*
3. **How to use**: Select folder(s) → `Ctrl+C` → right-click inside a target folder (or on a folder icon) → click **Paste Empty Folder** (also under **App extensions** / **Customize menu** on Windows 11). If it doesn't show immediately, restart `explorer.exe`.
4. **Uninstall**: Double-click **`Uninstall.bat`**.

### Alternative Zero-Admin Scripts (Also in Release)
- **`PasteEmptyFolder_Installer.bat`**: Classic right-click menu (`HKCU`, no admin required; press `Shift + Right-Click` on Windows 11).
- **`CopyFolderStructure.bat`**: Drop into any folder and double-click to duplicate subfolders in place without files.

### 20 Supported Languages (Auto-follows System Language)
English, 简体中文, 繁體中文, 日本語, 한국어, Español, Français, Deutsch, Português, Русский, Italiano, Nederlands, Polski, Türkçe, العربية, Tiếng Việt, ไทย, Bahasa Indonesia, Українська, हिन्दी.

### Build from Source (Optional)
```powershell
cd win11-modern-extension
.\Install-ModernMenu.ps1
```
Requires CMake, Visual Studio C++ Build Tools, and Windows 10/11 SDK.

---

## 简体中文

在 Windows 资源管理器中**只复制/粘贴文件夹结构，不复制里面的任何文件** —— 普通电脑下载即可一键安装使用，无需安装任何开发环境。

### 下载与一键安装（推荐）

1. 点击打开 **[Releases 最新版本页面](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)**，下载 **`PasteEmptyFolder-Win11-Setup.zip`**（页面同时提供独立的 **`PasteEmptyFolder.msix`** 与 **`PasteEmptyFolder.cer`**）。
2. 解压 ZIP 后，直接双击运行 **`Install.bat`**（在弹出的 UAC 窗口点击允许/是）。
   - 脚本会自动导入配套证书 `PasteEmptyFolder.cer` 并一键安装独立完整版 **`PasteEmptyFolder.msix`**（已静态链接运行库，无需 VC++ 运行库或 Windows SDK）。
   - *（提示：导入 `PasteEmptyFolder.cer` 后，也可以直接双击 `PasteEmptyFolder.msix` 通过系统应用安装程序安装。）*
3. **使用方法**：选中文件夹按 `Ctrl+C` 复制 → 在目标文件夹空白处（或文件夹图标上）右键 → 点击 **粘贴空文件夹**（Windows 11 新版菜单中也可在 **App extensions** 查看，或在 **Customize menu** 固定到第一层）。若未立即显示，在任务管理器重启一次 `explorer.exe`。
4. **卸载方式**：双击 **`Uninstall.bat`** 即可卸载。

### 免管理员权限备选脚本（Release 页面同步提供）
- **`PasteEmptyFolder_Installer.bat`**：添加到传统右键菜单（无需管理员权限；Windows 11 中按 `Shift + 右键` 可见）。
- **`CopyFolderStructure.bat`**：放到任意文件夹内双击运行，弹窗勾选同目录文件夹并原地生成仅含目录的新文件夹。

### 支持 20 种常用语言（自动跟随系统语言）
English、简体中文、繁體中文、日本語、한국어、Español、Français、Deutsch、Português、Русский、Italiano、Nederlands、Polski、Türkçe、العربية、Tiếng Việt、ไทย、Bahasa Indonesia、Українська、हिन्दी。

### 从源码自行编译（可选）
```powershell
cd win11-modern-extension
.\Install-ModernMenu.ps1
```
需要安装 CMake、Visual Studio C++ Build Tools 和 Windows 10/11 SDK。
