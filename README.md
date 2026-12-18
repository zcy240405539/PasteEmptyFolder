# Paste Empty Folder

[![Latest Release](https://img.shields.io/github/v/release/zcy240405539/PasteEmptyFolder?label=Download%20Latest%20Release&color=2ea44f)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)
[![Platform](https://img.shields.io/badge/Platform-Windows%207%20%2F%208%20%2F%2010%20%2F%2011%20x64-0078D6)](#)
[![Languages](https://img.shields.io/badge/Languages-20-orange)](#)

**[Download Installer / 前往下载最新安装包 (Releases)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)**

[English](#english) | [简体中文](#简体中文)

---

## English

Copy and paste folder structures in Windows File Explorer **without copying any files** — zero SDK or runtime required.

### Download & One-Click Install

Go to **[Releases (Latest)](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)** and pick the installer for your Windows version:

| Installer | Best For | How to Install |
| --- | --- | --- |
| **`PasteEmptyFolder-Win11-Setup.zip`** (contains **`PasteEmptyFolder.msix`** + `PasteEmptyFolder.cer` + `Install.bat`) | **Windows 11** modern right-click menu (`App extensions` / `Customize menu`) | Extract ZIP and double-click **`Install.bat`** (accept UAC). Uninstall via **`Uninstall.bat`**. |
| **`PasteEmptyFolder-x64.msi`** | **Windows 7 / 8 / 10 / 11** or systems without `.msix` support (e.g., LTSC / Server) | Double-click **`PasteEmptyFolder-x64.msi`** directly — no certificate needed! Uninstall from Settings / Control Panel. |
| **`PasteEmptyFolder_Installer.bat`** | Zero-admin portable setup (`HKCU` classic menu) | Double-click and click **Install / Update**. |
| **`CopyFolderStructure.bat`** | Duplicate subfolders in place inside one folder | Drop into a folder and double-click. |

> **Note**: Both `.msi` and `.msix` are statically linked (`/MT`) — no VC++ Redistributable required. On Windows 11 with the `.msi` version, hold `Shift + Right-Click` (or click **Show more options**) to see the classic menu item.

### How to Use
1. Select one or more folders in File Explorer and press `Ctrl+C`.
2. Right-click inside a target folder (or on a folder icon).
3. On **Windows 11**, open **`App extensions`** in the right-click menu to find **Paste Empty Folder** (localized to your system language). You can also pin it directly to the top-level menu via **`Customize menu`**.
4. If the menu item does not appear right away, restart `explorer.exe` in Task Manager.

### Uninstall the `.msi` Version
Choose any of the following methods:
1. **Windows Settings / Control Panel (Recommended)**: Open **Settings → Apps → Installed apps** (or **Control Panel → Programs and Features**), find **Paste Empty Folder**, and click **Uninstall**.
2. **One-Click Tool (`Uninstall-MSI.bat`)**: Download **`Uninstall-MSI.bat`** from **[Releases](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)** (or from `win11-modern-extension/Uninstall-MSI.bat`) and double-click it. It finds the installed MSI ProductCode automatically and removes it without needing the original `.msi` file.
3. **Using the Original `.msi` File**: Right-click `PasteEmptyFolder-x64.msi` → **Uninstall**, or run:
   ```powershell
   msiexec /x PasteEmptyFolder-x64.msi
   ```
4. **Silent Command-Line Uninstall (PowerShell, Admin)**:
   ```powershell
   Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue |
     Where-Object { $_.DisplayName -eq 'Paste Empty Folder' -and $_.UninstallString -match '(?i)msiexec' } |
     ForEach-Object { Start-Process msiexec.exe -ArgumentList '/x', $_.PSChildName, '/qn', '/norestart' -Wait }
   ```

### 20 Supported Languages (Auto-follows System Language)
English, 简体中文, 繁體中文, 日本語, 한국어, Español, Français, Deutsch, Português, Русский, Italiano, Nederlands, Polski, Türkçe, العربية, Tiếng Việt, ไทย, Bahasa Indonesia, Українська, हिन्दी.

---

## 简体中文

在 Windows 资源管理器中**只复制/粘贴文件夹结构，不复制里面的任何文件** —— 下载即可一键安装使用，无需 VC++ 运行库或任何开发环境。

### 下载与一键安装

打开 **[Releases 最新版本页面](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)**，按你的系统选择对应的安装包：

| 安装包 | 适用系统 | 安装方式 |
| --- | --- | --- |
| **`PasteEmptyFolder-Win11-Setup.zip`**（内含 **`PasteEmptyFolder.msix`** + `PasteEmptyFolder.cer` + `Install.bat`） | **Windows 11** 新版右键菜单（`App extensions` / `Customize menu`） | 解压后双击 **`Install.bat`**（允许 UAC）即可自动导入证书并安装；双击 **`Uninstall.bat`** 卸载。 |
| **`PasteEmptyFolder-x64.msi`** | **Windows 7 / 8 / 10 / 11** 及不支持 `.msix` 的精简版 / LTSC / Server 系统 | **直接双击安装即可，无需证书**；在系统「应用 / 控制面板」中一键卸载。 |
| **`PasteEmptyFolder_Installer.bat`** | 免管理员权限版（写入当前用户 `HKCU` 传统菜单） | 双击后点击 **安装 / 更新**。 |
| **`CopyFolderStructure.bat`** | 原地批量复制同目录文件夹结构 | 放入目标目录双击运行。 |

> **提示**：`.msi` 与 `.msix` 均已静态链接运行库（`/MT`），在干净系统上直接可用。使用 `.msi` 版时，Windows 11 用户需按 `Shift + 右键`（或点击 **显示更多选项**）看到传统右键菜单项。

### 使用方法
1. 在资源管理器中选中一个或多个文件夹并按 `Ctrl+C` 复制。
2. 在目标文件夹空白处（或文件夹图标上）点击鼠标右键。
3. 在 **Windows 11** 中，请展开右键菜单里的 **`App extensions`（应用扩展）** 即可找到 **粘贴空文件夹**（自动跟随系统语言显示）；也可以点击 **`Customize menu`** 将其固定到第一层右键菜单。
4. 若安装后未立即显示，在任务管理器重启一次 `explorer.exe`。

### 卸载 `.msi` 版本的方法
以下任选一种方式即可：
1. **系统设置 / 控制面板（推荐）**：打开 **设置 → 应用 → 已安装的应用**（或 **控制面板 → 程序和功能**），找到 **Paste Empty Folder** 点击 **卸载**。
2. **一键卸载工具（`Uninstall-MSI.bat`）**：从 **[Releases](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)** 下载 **`Uninstall-MSI.bat`**（仓库路径：`win11-modern-extension/Uninstall-MSI.bat`）并双击运行，脚本会自动查找已安装的 MSI 产品代码并卸载，无需保留原 `.msi` 安装包。
3. **使用原 `.msi` 安装包**：右键 `PasteEmptyFolder-x64.msi` → **卸载（Uninstall）**，或执行：
   ```powershell
   msiexec /x PasteEmptyFolder-x64.msi
   ```
4. **管理员静默卸载命令（PowerShell）**：
   ```powershell
   Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue |
     Where-Object { $_.DisplayName -eq 'Paste Empty Folder' -and $_.UninstallString -match '(?i)msiexec' } |
     ForEach-Object { Start-Process msiexec.exe -ArgumentList '/x', $_.PSChildName, '/qn', '/norestart' -Wait }
   ```

### 支持 20 种常用语言（自动跟随系统语言）
English、简体中文、繁體中文、日本語、한국어、Español、Français、Deutsch、Português、Русский、Italiano、Nederlands、Polski、Türkçe、العربية、Tiếng Việt、ไทย、Bahasa Indonesia、Українська、हिन्दी。
