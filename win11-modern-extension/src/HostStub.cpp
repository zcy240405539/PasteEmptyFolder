#include <windows.h>
#include <shellapi.h>
#include "PasteLogic.hpp"
#include "ToastWindow.hpp"
#include "HotkeyListener.hpp"

namespace {

void ShowToastCallback(int kind, const std::wstring& title, const std::wstring& body) {
    PasteEmpty::ToastKind tk = PasteEmpty::ToastKind::Success;
    if (kind == 1) tk = PasteEmpty::ToastKind::Info;
    else if (kind == 2) tk = PasteEmpty::ToastKind::Warning;
    PasteEmpty::ShowToastNow(tk, title, body);
}

} // namespace

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int) {
    SetProcessDPIAware();

    int argc = 0;
    LPWSTR* argv = CommandLineToArgvW(GetCommandLineW(), &argc);
    if (argv) {
        if (argc >= 2 && _wcsicmp(argv[1], L"--hotkey") == 0) {
            LocalFree(argv);
            return PasteEmpty::RunHotkeyListener();
        }
        if (argc >= 2 && _wcsicmp(argv[1], L"--stop-hotkey") == 0) {
            LocalFree(argv);
            PasteEmpty::StopHotkeyListener();
            return 0;
        }
        if (argc >= 3 && _wcsicmp(argv[1], L"--paste") == 0) {
            std::wstring target = argv[2];
            LocalFree(argv);
            PasteEmpty::PasteEmptyFoldersTo(target, ShowToastCallback);
            return 0;
        }
        if (argc >= 5 && _wcsicmp(argv[1], L"--toast") == 0) {
            int kind = _wtoi(argv[2]);
            std::wstring title = argv[3];
            std::wstring body = argv[4];
            LocalFree(argv);
            ShowToastCallback(kind, title, body);
            return 0;
        }
        LocalFree(argv);
    }

    const auto& L = PasteEmpty::GetLocalizedStrings();
    PasteEmpty::ShowToastNow(PasteEmpty::ToastKind::Info, L.menuTitle, L.usageMsg);
    return 0;
}
