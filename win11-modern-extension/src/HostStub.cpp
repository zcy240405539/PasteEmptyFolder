#include <windows.h>

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int) {
    MessageBoxW(
        nullptr,
        L"Paste Empty Folder shell extension is registered.\n"
        L"Copy folder(s) with Ctrl+C, then right-click in File Explorer and choose 'Paste Empty Folder'.",
        L"Paste Empty Folder",
        MB_OK | MB_ICONINFORMATION
    );
    return 0;
}
