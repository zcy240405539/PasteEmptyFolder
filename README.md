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
| **`PasteEmptyFolder-Win11-Setup.zip`** (contains `PasteEmptyFolder.msix` + `PasteEmptyFolder.cer` + `Install.bat`) | **Windows 11** modern right-click menu (`App extensions` / `Customize menu`) + `Ctrl+Shift+V` | Extract ZIP and double-click **`Install.bat`** (accept UAC). Uninstall via **`Uninstall.bat`**. |
| **`PasteEmptyFolder-x64.msi`** | **Windows 7 / 8 / 10 / 11** or systems without `.msix` support (LTSC / Server) + `Ctrl+Shift+V` | Double-click **`PasteEmptyFolder-x64.msi`** directly — no certificate needed! Uninstall from Settings / Control Panel. |
| **`PasteEmptyFolder_Installer.bat`** | Zero-admin portable setup (`HKCU` classic menu, modern Fluent UI) | Double-click and click **Install / Update**. |
| **`CopyFolderStructure.bat`** | Duplicate subfolders in place inside one folder (modern Fluent UI) | Drop into a folder and double-click. |

### How to Use & Keyboard Shortcut
1. Select one or more folders in File Explorer or on the Desktop and press **`Ctrl + C`**.
2. **Shortcut (`Ctrl + Shift + V`)**: Works directly inside **File Explorer** (including multi-tab Win11 Explorer) and on the **Desktop**.
   - **Zero impact & no conflicts**: Uses event-driven `AddClipboardFormatListener` + `EVENT_SYSTEM_FOREGROUND` + `RegisterHotKey` (no low-level keyboard hook, 0% CPU when idle).
   - `Ctrl + Shift + V` is **only registered** when folders are copied in the clipboard **and** File Explorer or Desktop is focused — browsers, Office, VS Code, and other apps keep their normal shortcut behavior.
3. **Context Menu**:
   - On **Windows 11 (`.msix`)**: Right-click → open **`App extensions`** → **Paste Empty Folder** (can be pinned to the main menu via **`Customize menu`**).
   - On **`.msi` / `.bat`**: Hold `Shift + Right-Click` (or click **Show more options**) on Windows 11.
4. Modern **Windows 11 Fluent toast notifications** show localized success/failure status and auto-dismiss after 2.8 seconds (click to close early).

### Uninstall the `.msi` Version
1. **Windows Settings / Control Panel (Recommended)**: Open **Settings → Apps → Installed apps** (or **Control Panel → Programs and Features**), find **Paste Empty Folder**, and click **Uninstall**.
2. **Original `.msi` File**: Right-click `PasteEmptyFolder-x64.msi` → **Uninstall**, or run `msiexec /x PasteEmptyFolder-x64.msi`.
3. **Repo Helper Script**: Run [`win11-modern-extension/Uninstall-MSI.bat`](win11-modern-extension/Uninstall-MSI.bat).

### 20 Supported Languages (Auto-follows System Language)
English, 简体中文, 繁體中文, 日本語, 한국어, Español, Français, Deutsch, Português, Русский, Italiano, Nederlands, Polski, Türkçe, العربية, Tiếng Việt, ไทย, Bahasa Indonesia, Українська, हिन्दी.

---

## 简体中文

在 Windows 资源管理器与桌面中**只复制/粘贴文件夹结构，不复制里面的任何文件** —— 下载即可一键安装使用，无需 VC++ 运行库或任何开发环境。

### 下载与一键安装

打开 **[Releases 最新版本页面](https://github.com/zcy240405539/PasteEmptyFolder/releases/latest)**，按你的系统选择对应的安装包：

| 安装包 | 适用系统 | 安装方式 |
| --- | --- | --- |
| **`PasteEmptyFolder-Win11-Setup.zip`**（内含 `PasteEmptyFolder.msix` + `PasteEmptyFolder.cer` + `Install.bat`） | **Windows 11** 新版右键菜单（`App extensions` / `Customize menu`）+ **`Ctrl+Shift+V`** | 解压后双击 **`Install.bat`**（允许 UAC）即可自动导入证书并安装；双击 **`Uninstall.bat`** 卸载。 |
| **`PasteEmptyFolder-x64.msi`** | **Windows 7 / 8 / 10 / 11** 及不支持 `.msix` 的精简版 / LTSC / Server 系统 + **`Ctrl+Shift+V`** | **直接双击安装即可，无需证书**；在系统「应用 / 控制面板」中一键卸载。 |
| **`PasteEmptyFolder_Installer.bat`** | 免管理员权限版（写入当前用户 `HKCU` 传统菜单，现代 Fluent 界面） | 双击后点击 **安装 / 更新**。 |
| **`CopyFolderStructure.bat`** | 原地批量复制同目录文件夹结构（现代 Fluent 界面） | 放入目标目录双击运行。 |

### 使用方法与快捷键
1. 在资源管理器或桌面上选中一个或多个文件夹并按 **`Ctrl + C`** 复制。
2. **快捷键 `Ctrl + Shift + V`**（`.msix` 与 `.msi` 版默认开启，随登录自动启动）：
   - 在 **文件资源管理器**（支持 Win11 多标签页）和 **桌面** 均可直接使用。
   - **对系统影响极小、不冲突、无键盘钩子**：采用事件驱动的 `AddClipboardFormatListener` + `EVENT_SYSTEM_FOREGROUND` + `RegisterHotKey`（空闲时 0% CPU，不使用敏感的低级键盘钩子 `WH_KEYBOARD_LL`）。
   - **仅在剪贴板中是文件夹且前台为资源管理器/桌面时才注册** `Ctrl + Shift + V`；切换到浏览器、Word、VS Code 等其他软件或复制文本/文件时自动释放，完全不影响其他快捷键。
3. **右键菜单**：
   - **Windows 11（`.msix` 版）**：右键后请展开 **`App extensions`（应用扩展）** 即可找到 **粘贴空文件夹**（可在 **`Customize menu`** 固定到第一层）。
   - **`.msi` / `.bat` 版**：Windows 11 用户按 `Shift + 右键`（或点击 **显示更多选项**）可见。
4. 现代 **Windows 11 Fluent 屏幕提示（Toast）**：自动跟随系统深浅色与语言显示成功/失败状态，2.8 秒自动淡出，无需点击确定。

### 卸载 `.msi` 版本的方法
1. **系统设置 / 控制面板（推荐）**：打开 **设置 → 应用 → 已安装的应用**（或 **控制面板 → 程序和功能**），找到 **Paste Empty Folder** 点击 **卸载**。
2. **使用原 `.msi` 安装包**：右键 `PasteEmptyFolder-x64.msi` → **卸载**，或执行 `msiexec /x PasteEmptyFolder-x64.msi`。
3. **仓库脚本**：可下载运行 [`win11-modern-extension/Uninstall-MSI.bat`](win11-modern-extension/Uninstall-MSI.bat)。

### 支持 20 种常用语言（自动跟随系统语言）
English、简体中文、繁體中文、日本語、한국어、Español、Français、Deutsch、Português、Русский、Italiano、Nederlands、Polski、Türkçe、العربية、Tiếng Việt、ไทย、Bahasa Indonesia、Українська、हिन्दी。
