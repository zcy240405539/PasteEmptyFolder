# Paste Empty Folder

[English](#english) | [简体中文](#简体中文)

---

## English

A lightweight Windows utility to copy and paste folder structures **without copying any files**.

### Features
- **Zero-dependency Installer (`PasteEmptyFolder_Installer.bat`)**: Adds `Paste Empty Folder` to File Explorer's classic context menu (`HKCU`, no administrator privileges required).
- **Standalone Folder Structure Duplicator (`CopyFolderStructure.bat`)**: Place in any directory and double-click to duplicate subfolders in place without files.
- **Windows 11 Modern Context Menu Extension (`win11-modern-extension/`)**: Native C++ `IExplorerCommand` COM DLL (`com:SurrogateServer`) + Sparse MSIX package so the command appears directly in Windows 11's modern context menu / **App extensions** / **Customize menu**.
- **20 Languages (Auto-follows System UI Language)**:
  English, 简体中文, 繁體中文, 日本語, 한국어, Español, Français, Deutsch, Português, Русский, Italiano, Nederlands, Polski, Türkçe, العربية, Tiếng Việt, ไทย, Bahasa Indonesia, Українська, हिन्दी.

### Quick Start (Zero-Dependency Version)
1. Double-click `PasteEmptyFolder_Installer.bat` and click **Install / Update**.
2. Select folder(s) in File Explorer and press `Ctrl+C`.
3. In Windows 11, hold `Shift + Right-Click` (or click **Show more options**) and choose **Paste Empty Folder**.
4. To uninstall, run `PasteEmptyFolder_Installer.bat` again and click **Uninstall**.

### Windows 11 Modern Context Menu Extension
Requires **Windows 10/11 SDK** (`makeappx.exe` / `signtool.exe`), plus either **CMake + Visual Studio C++ Build Tools** for local compilation or the prebuilt `PasteEmptyFolder-x64` artifact from **GitHub Actions** (`.github/workflows/build.yml`). Administrator privileges are required to trust the local self-signed certificate and register the sparse package.

```powershell
cd win11-modern-extension
.\Install-ModernMenu.ps1
```

After installation:
- Copy folder(s) with `Ctrl+C`, then right-click inside a target folder (or on a folder icon) and look for **Paste Empty Folder** (localized to your system language) in the modern context menu or **App extensions**.
- In Windows 11 builds with **Customize menu**, you can pin it inline to the top-level menu.
- If it does not appear immediately, restart `explorer.exe` in Task Manager.

To uninstall:
```powershell
.\Uninstall-ModernMenu.ps1
```

---

## 简体中文

一个轻量级 Windows 小工具，用于**只复制/粘贴文件夹目录结构，不复制里面的任何文件**。

### 功能特性
- **零依赖安装程序（`PasteEmptyFolder_Installer.bat`）**：向资源管理器传统右键菜单添加“粘贴空文件夹”（写入 `HKCU`，无需管理员权限）。
- **同目录批量复制弹窗脚本（`CopyFolderStructure.bat`）**：放到任意目录中双击运行，弹窗选择同目录子文件夹并原地生成仅含目录结构的新文件夹。
- **Windows 11 新版现代右键菜单扩展（`win11-modern-extension/`）**：原生 C++ `IExplorerCommand` COM DLL（`com:SurrogateServer`）+ Sparse MSIX 稀疏包，直接集成到 Windows 11 新版右键菜单 / **App extensions** / **Customize menu**。
- **支持 20 种常用语言（自动跟随系统 UI 语言）**：
  English、简体中文、繁體中文、日本語、한국어、Español、Français、Deutsch、Português、Русский、Italiano、Nederlands、Polski、Türkçe、العربية、Tiếng Việt、ไทย、Bahasa Indonesia、Українська、हिन्दी。

### 快速开始（零依赖版）
1. 双击运行 `PasteEmptyFolder_Installer.bat`，点击 **Install / Update**（或对应系统语言按钮）。
2. 在资源管理器中选中一个或多个文件夹并按 `Ctrl+C` 复制。
3. 在目标位置按 `Shift + 右键`（或点击 **显示更多选项 / Show more options**），选择 **粘贴空文件夹 / Paste Empty Folder**。
4. 如需卸载，再次双击 `PasteEmptyFolder_Installer.bat` 并点击 **Uninstall**。

### 安装 Windows 11 新版右键菜单扩展
需要 **Windows 10/11 SDK**（提供 `makeappx.exe` 与 `signtool.exe`），以及以下任一方式获取二进制文件：
- 本地编译：安装 **CMake** 和 **Visual Studio C++ Build Tools**；
- 云端预编译：从本仓库 **GitHub Actions** 页面下载自动构建产物 `PasteEmptyFolder-x64`，将其中的 `PasteEmptyFolderExt.dll` 和 `PasteEmptyFolderHost.exe` 放入 `win11-modern-extension/dist/`。

安装脚本会自动请求管理员权限，用于导入本地自签名证书并注册 Sparse MSIX 包：

```powershell
cd win11-modern-extension
.\Install-ModernMenu.ps1
```

安装完成后：
- 选中文件夹按 `Ctrl+C` 复制，在目标文件夹空白处或文件夹图标上右键，即可在新版右键菜单或 **App extensions** 子菜单中看到对应系统语言的菜单项（简体中文为“粘贴空文件夹”）。
- 如果你的 Windows 11 右键菜单底部有 **Customize menu**，可以将其固定为第一层内联显示。
- 若未立即出现，在任务管理器中重启一次 **Windows 资源管理器（`explorer.exe`）** 即可。

卸载命令：
```powershell
.\Uninstall-ModernMenu.ps1
```
