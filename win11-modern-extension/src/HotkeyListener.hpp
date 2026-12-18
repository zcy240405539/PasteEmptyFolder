#pragma once

#include <windows.h>
#include <shlobj.h>
#include <shobjidl.h>
#include <exdisp.h>
#include <shlwapi.h>
#include <wrl/client.h>
#include <string>
#include "PasteLogic.hpp"
#include "ToastWindow.hpp"

namespace PasteEmpty {

namespace hotkey_detail {

constexpr UINT kHotkeyId = 0x5045; // 'PE'
constexpr UINT kWmDelayedCheck = WM_APP + 1;
constexpr const wchar_t* kWndClass = L"PasteEmptyFolderHotkeyWnd";
constexpr const wchar_t* kMutexName = L"Local\\PasteEmptyFolderHotkeyMutex";

struct HotkeyState {
    HWND hwnd = nullptr;
    bool hotkeyRegistered = false;
    bool hasClipboardFolders = false;
    HWINEVENTHOOK fgHook = nullptr;
};

inline bool IsDesktopWindow(HWND hwnd) {
    if (!hwnd) return false;
    wchar_t cls[64]{};
    GetClassNameW(hwnd, cls, 64);
    if (wcscmp(cls, L"Progman") == 0) {
        return true;
    }
    if (wcscmp(cls, L"WorkerW") == 0) {
        return FindWindowExW(hwnd, nullptr, L"SHELLDLL_DefView", nullptr) != nullptr;
    }
    return false;
}

inline bool IsExplorerWindow(HWND hwnd) {
    if (!hwnd) return false;
    wchar_t cls[64]{};
    GetClassNameW(hwnd, cls, 64);
    return wcscmp(cls, L"CabinetWClass") == 0;
}

inline bool IsEditControlFocused(HWND fgHwnd) {
    DWORD tid = GetWindowThreadProcessId(fgHwnd, nullptr);
    GUITHREADINFO gti{};
    gti.cbSize = sizeof(gti);
    if (!GetGUIThreadInfo(tid, &gti) || !gti.hwndFocus) return false;
    wchar_t cls[64]{};
    GetClassNameW(gti.hwndFocus, cls, 64);
    return _wcsicmp(cls, L"Edit") == 0 || _wcsicmp(cls, L"RichEditD2DPT") == 0;
}

inline bool ClipboardHasFolder() {
    if (!IsClipboardFormatAvailable(CF_HDROP)) return false;
    auto folders = GetClipboardFolders();
    return !folders.empty();
}

inline std::wstring GetActiveExplorerPath(HWND fgHwnd) {
    if (IsDesktopWindow(fgHwnd)) {
        PWSTR deskPath = nullptr;
        if (SUCCEEDED(SHGetKnownFolderPath(FOLDERID_Desktop, 0, nullptr, &deskPath)) && deskPath) {
            std::wstring res = TrimTrailingSlash(deskPath);
            CoTaskMemFree(deskPath);
            return res;
        }
        return L"";
    }

    if (!IsExplorerWindow(fgHwnd)) return L"";

    // Handle Windows 11 multi-tab File Explorer by locating the active tab window
    HWND activeTab = FindWindowExW(fgHwnd, nullptr, L"ShellTabWindowClass", nullptr);

    HRESULT hrInit = CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);
    bool needUninit = SUCCEEDED(hrInit);
    std::wstring result;

    {
        Microsoft::WRL::ComPtr<IShellWindows> shellWindows;
        if (SUCCEEDED(CoCreateInstance(CLSID_ShellWindows, nullptr, CLSCTX_LOCAL_SERVER, IID_PPV_ARGS(&shellWindows)))) {
            long count = 0;
            shellWindows->get_Count(&count);
            std::wstring fallback;

            for (long i = 0; i < count; ++i) {
                VARIANT varIdx;
                VariantInit(&varIdx);
                varIdx.vt = VT_I4;
                varIdx.lVal = i;

                Microsoft::WRL::ComPtr<IDispatch> disp;
                if (FAILED(shellWindows->Item(varIdx, &disp)) || !disp) continue;

                Microsoft::WRL::ComPtr<IWebBrowserApp> webApp;
                if (FAILED(disp.As(&webApp))) continue;

                SHANDLE_PTR hwndPtr = 0;
                if (FAILED(webApp->get_HWND(&hwndPtr))) continue;
                if (reinterpret_cast<HWND>(hwndPtr) != fgHwnd) continue;

                Microsoft::WRL::ComPtr<IServiceProvider> sp;
                if (FAILED(webApp.As(&sp))) continue;

                Microsoft::WRL::ComPtr<IShellBrowser> browser;
                if (FAILED(sp->QueryService(SID_STopLevelBrowser, IID_PPV_ARGS(&browser)))) continue;

                HWND browserHwnd = nullptr;
                browser->GetWindow(&browserHwnd);

                Microsoft::WRL::ComPtr<IShellView> shellView;
                if (FAILED(browser->QueryActiveShellView(&shellView))) continue;

                Microsoft::WRL::ComPtr<IFolderView> folderView;
                if (FAILED(shellView.As(&folderView))) continue;

                Microsoft::WRL::ComPtr<IPersistFolder2> persistFolder;
                if (FAILED(folderView->GetFolder(IID_PPV_ARGS(&persistFolder)))) continue;

                LPITEMIDLIST pidl = nullptr;
                if (SUCCEEDED(persistFolder->GetCurFolder(&pidl)) && pidl) {
                    wchar_t pathBuf[MAX_PATH]{};
                    if (SHGetPathFromIDListW(pidl, pathBuf)) {
                        std::wstring cur = TrimTrailingSlash(pathBuf);
                        if (activeTab && browserHwnd == activeTab) {
                            result = cur;
                            CoTaskMemFree(pidl);
                            break;
                        }
                        if (fallback.empty()) fallback = cur;
                    }
                    CoTaskMemFree(pidl);
                }
            }

            if (result.empty()) result = fallback;
        }
    }

    if (needUninit) CoUninitialize();
    return result;
}

inline void UpdateHotkeyRegistration(HotkeyState& st) {
    HWND fg = GetForegroundWindow();
    bool inShell = IsExplorerWindow(fg) || IsDesktopWindow(fg);
    bool shouldEnable = inShell && st.hasClipboardFolders;

    if (shouldEnable && !st.hotkeyRegistered) {
        if (RegisterHotKey(st.hwnd, kHotkeyId, MOD_CONTROL | MOD_SHIFT | MOD_NOREPEAT, 'V')) {
            st.hotkeyRegistered = true;
        }
    } else if (!shouldEnable && st.hotkeyRegistered) {
        UnregisterHotKey(st.hwnd, kHotkeyId);
        st.hotkeyRegistered = false;
    }
}

inline HotkeyState* g_state = nullptr;

inline void CALLBACK OnForegroundChanged(HWINEVENTHOOK, DWORD, HWND, LONG, LONG, DWORD, DWORD) {
    if (g_state && g_state->hwnd) {
        PostMessageW(g_state->hwnd, kWmDelayedCheck, 0, 0);
    }
}

inline void SpawnToastAsync(int kind, const std::wstring& title, const std::wstring& body) {
    wchar_t exePath[MAX_PATH]{};
    if (!GetModuleFileNameW(nullptr, exePath, MAX_PATH)) return;

    auto sanitize = [](const std::wstring& s) {
        std::wstring out = s;
        for (auto& ch : out) {
            if (ch == L'"') ch = L'\'';
        }
        return out;
    };

    std::wstring cmd = L"\"" + std::wstring(exePath) + L"\" --toast "
        + std::to_wstring(kind) + L" \"" + sanitize(title) + L"\" \"" + sanitize(body) + L"\"";

    STARTUPINFOW si{};
    si.cb = sizeof(si);
    PROCESS_INFORMATION pi{};
    if (CreateProcessW(nullptr, &cmd[0], nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, nullptr, &si, &pi)) {
        CloseHandle(pi.hThread);
        CloseHandle(pi.hProcess);
    }
}

inline LRESULT CALLBACK HotkeyWndProc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
        case WM_CLIPBOARDUPDATE:
            if (g_state) {
                g_state->hasClipboardFolders = ClipboardHasFolder();
                UpdateHotkeyRegistration(*g_state);
            }
            return 0;

        case kWmDelayedCheck:
            if (g_state) {
                UpdateHotkeyRegistration(*g_state);
            }
            return 0;

        case WM_HOTKEY:
            if (wp == kHotkeyId && g_state) {
                HWND fg = GetForegroundWindow();
                if ((IsExplorerWindow(fg) || IsDesktopWindow(fg)) && !IsEditControlFocused(fg)) {
                    std::wstring dest = GetActiveExplorerPath(fg);
                    if (!dest.empty() && IsDirectory(dest)) {
                        PasteEmptyFoldersTo(dest, SpawnToastAsync);
                    }
                }
            }
            return 0;

        case WM_DESTROY:
            if (g_state) {
                if (g_state->hotkeyRegistered) {
                    UnregisterHotKey(hwnd, kHotkeyId);
                    g_state->hotkeyRegistered = false;
                }
                RemoveClipboardFormatListener(hwnd);
                if (g_state->fgHook) {
                    UnhookWinEvent(g_state->fgHook);
                    g_state->fgHook = nullptr;
                }
            }
            PostQuitMessage(0);
            return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

} // namespace hotkey_detail

inline void StopHotkeyListener() {
    HWND existing = FindWindowW(hotkey_detail::kWndClass, nullptr);
    if (existing) {
        PostMessageW(existing, WM_CLOSE, 0, 0);
        Sleep(150);
    }
}

inline int RunHotkeyListener() {
    HANDLE hMutex = CreateMutexW(nullptr, TRUE, hotkey_detail::kMutexName);
    if (!hMutex || GetLastError() == ERROR_ALREADY_EXISTS) {
        if (hMutex) CloseHandle(hMutex);
        return 0;
    }

    HINSTANCE hInst = GetModuleHandleW(nullptr);
    WNDCLASSEXW wc{};
    wc.cbSize = sizeof(wc);
    wc.lpfnWndProc = hotkey_detail::HotkeyWndProc;
    wc.hInstance = hInst;
    wc.lpszClassName = hotkey_detail::kWndClass;
    RegisterClassExW(&wc);

    hotkey_detail::HotkeyState st;
    hotkey_detail::g_state = &st;

    // Message-only window: zero UI, zero polling, event-driven only
    st.hwnd = CreateWindowExW(
        0,
        hotkey_detail::kWndClass,
        L"PasteEmptyFolderHotkey",
        0,
        0, 0, 0, 0,
        HWND_MESSAGE, nullptr, hInst, nullptr
    );

    if (st.hwnd) {
        AddClipboardFormatListener(st.hwnd);
        st.fgHook = SetWinEventHook(
            EVENT_SYSTEM_FOREGROUND, EVENT_SYSTEM_FOREGROUND,
            nullptr,
            hotkey_detail::OnForegroundChanged,
            0, 0,
            WINEVENT_OUTOFCONTEXT | WINEVENT_SKIPOWNPROCESS
        );
        st.hasClipboardFolders = hotkey_detail::ClipboardHasFolder();
        hotkey_detail::UpdateHotkeyRegistration(st);

        MSG msg;
        while (GetMessageW(&msg, nullptr, 0, 0) > 0) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }

    hotkey_detail::g_state = nullptr;
    CloseHandle(hMutex);
    return 0;
}

} // namespace PasteEmpty
