#include <windows.h>
#include <shlobj.h>
#include <shobjidl_core.h>
#include <shlwapi.h>
#include <wrl/implements.h>
#include <wrl/module.h>
#include "PasteLogic.hpp"

using namespace Microsoft::WRL;

static HMODULE g_hModule = nullptr;

namespace {

std::wstring SanitizeArg(const std::wstring& s) {
    std::wstring out = s;
    for (auto& ch : out) {
        if (ch == L'"') ch = L'\'';
    }
    return out;
}

void SpawnToastProcess(int kind, const std::wstring& title, const std::wstring& body) {
    wchar_t modPath[MAX_PATH]{};
    if (!GetModuleFileNameW(g_hModule, modPath, MAX_PATH)) return;
    std::wstring hostExe = modPath;
    size_t slash = hostExe.find_last_of(L"\\/");
    if (slash == std::wstring::npos) return;
    hostExe = hostExe.substr(0, slash + 1) + L"PasteEmptyFolderHost.exe";

    std::wstring cmd = L"\"" + hostExe + L"\" --toast " + std::to_wstring(kind)
        + L" \"" + SanitizeArg(title) + L"\" \"" + SanitizeArg(body) + L"\"";

    STARTUPINFOW si{};
    si.cb = sizeof(si);
    PROCESS_INFORMATION pi{};
    if (CreateProcessW(nullptr, &cmd[0], nullptr, nullptr, FALSE, CREATE_NO_WINDOW, nullptr, nullptr, &si, &pi)) {
        CloseHandle(pi.hThread);
        CloseHandle(pi.hProcess);
    }
}

} // namespace

// {7D9E2C41-5A8B-4E12-9F3A-6B1C8D4E2F01}
static const CLSID CLSID_PasteEmptyFolderCommand =
{ 0x7d9e2c41, 0x5a8b, 0x4e12, { 0x9f, 0x3a, 0x6b, 0x1c, 0x8d, 0x4e, 0x2f, 0x01 } };

class DECLSPEC_UUID("7D9E2C41-5A8B-4E12-9F3A-6B1C8D4E2F01") PasteEmptyFolderCommand final
    : public RuntimeClass<RuntimeClassFlags<ClassicCom>, IExplorerCommand, IObjectWithSite> {
public:
    IFACEMETHODIMP GetTitle(IShellItemArray*, LPWSTR* ppszName) override {
        return SHStrDupW(PasteEmpty::GetLocalizedStrings().menuTitle, ppszName);
    }

    IFACEMETHODIMP GetIcon(IShellItemArray*, LPWSTR* ppszIcon) override {
        return SHStrDupW(L"shell32.dll,4", ppszIcon);
    }

    IFACEMETHODIMP GetToolTip(IShellItemArray*, LPWSTR* ppszInfotip) override {
        *ppszInfotip = nullptr;
        return E_NOTIMPL;
    }

    IFACEMETHODIMP GetCanonicalName(GUID* pguidCommandName) override {
        *pguidCommandName = CLSID_PasteEmptyFolderCommand;
        return S_OK;
    }

    IFACEMETHODIMP GetState(IShellItemArray*, BOOL, EXPCMDSTATE* pCmdState) override {
        *pCmdState = ECS_ENABLED;
        return S_OK;
    }

    IFACEMETHODIMP Invoke(IShellItemArray* psiItemArray, IBindCtx*) override {
        std::wstring destRoot;

        if (psiItemArray) {
            DWORD count = 0;
            if (SUCCEEDED(psiItemArray->GetCount(&count)) && count > 0) {
                ComPtr<IShellItem> item;
                if (SUCCEEDED(psiItemArray->GetItemAt(0, &item))) {
                    PWSTR rawPath = nullptr;
                    if (SUCCEEDED(item->GetDisplayName(SIGDN_FILESYSPATH, &rawPath)) && rawPath) {
                        destRoot = PasteEmpty::TrimTrailingSlash(rawPath);
                        CoTaskMemFree(rawPath);
                    }
                }
            }
        }

        if (destRoot.empty() && m_site) {
            ComPtr<IServiceProvider> sp;
            if (SUCCEEDED(m_site.As(&sp))) {
                ComPtr<IFolderView> fv;
                if (SUCCEEDED(sp->QueryService(SID_SFolderView, IID_PPV_ARGS(&fv)))) {
                    ComPtr<IPersistFolder2> pf;
                    if (SUCCEEDED(fv->GetFolder(IID_PPV_ARGS(&pf)))) {
                        LPITEMIDLIST pidl = nullptr;
                        if (SUCCEEDED(pf->GetCurFolder(&pidl)) && pidl) {
                            wchar_t buf[MAX_PATH]{};
                            if (SHGetPathFromIDListW(pidl, buf)) {
                                destRoot = PasteEmpty::TrimTrailingSlash(buf);
                            }
                            CoTaskMemFree(pidl);
                        }
                    }
                }
            }
        }

        if (destRoot.empty() || !PasteEmpty::IsDirectory(destRoot)) {
            return E_FAIL;
        }

        PasteEmpty::PasteEmptyFoldersTo(destRoot, SpawnToastProcess);
        return S_OK;
    }

    IFACEMETHODIMP GetFlags(EXPCMDFLAGS* pFlags) override {
        *pFlags = ECF_DEFAULT;
        return S_OK;
    }

    IFACEMETHODIMP EnumSubCommands(IEnumExplorerCommand** ppEnum) override {
        *ppEnum = nullptr;
        return E_NOTIMPL;
    }

    IFACEMETHODIMP SetSite(IUnknown* pUnkSite) override {
        m_site = pUnkSite;
        return S_OK;
    }

    IFACEMETHODIMP GetSite(REFIID riid, void** ppvSite) override {
        return m_site ? m_site.CopyTo(riid, ppvSite) : E_FAIL;
    }

private:
    ComPtr<IUnknown> m_site;
};

CoCreatableClass(PasteEmptyFolderCommand);

STDAPI DllGetClassObject(REFCLSID rclsid, REFIID riid, void** ppv) {
    return Module<InProc>::GetModule().GetClassObject(rclsid, riid, ppv);
}

STDAPI DllCanUnloadNow() {
    return Module<InProc>::GetModule().Terminate() ? S_OK : S_FALSE;
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD ul_reason_for_call, LPVOID) {
    if (ul_reason_for_call == DLL_PROCESS_ATTACH) {
        g_hModule = hModule;
        DisableThreadLibraryCalls(hModule);
    }
    return TRUE;
}
