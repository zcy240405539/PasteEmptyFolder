#include <windows.h>
#include <shellapi.h>
#include "PasteLogic.hpp"

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int) {
    int argc = 0;
    LPWSTR* argv = CommandLineToArgvW(GetCommandLineW(), &argc);
    if (argv) {
        if (argc >= 3 && _wcsicmp(argv[1], L"--paste") == 0) {
            std::wstring target = argv[2];
            LocalFree(argv);
            PasteEmpty::PasteEmptyFoldersTo(target);
            return 0;
        }
        LocalFree(argv);
    }

    const auto& L = PasteEmpty::GetLocalizedStrings();
    MessageBoxW(nullptr, L.usageMsg, L.menuTitle, MB_OK | MB_ICONINFORMATION);
    return 0;
}
