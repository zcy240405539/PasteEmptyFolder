#pragma once

#include <windows.h>
#include <shellapi.h>
#include <string>
#include <vector>

namespace PasteEmpty {

struct LangStrings {
    const wchar_t* menuTitle;
    const wchar_t* copySuffix;
    const wchar_t* noFoldersMsg;
    const wchar_t* subfolderErr;
    const wchar_t* usageMsg;
};

inline const LangStrings& GetLocalizedStrings() {
    LANGID lang = GetUserDefaultUILanguage();
    WORD primary = PRIMARYLANGID(lang);
    WORD sub = SUBLANGID(lang);

    static const LangStrings kEn = { L"Paste Empty Folder", L" - Copy", L"No copied folders found in the clipboard.\nSelect folder(s) and press Ctrl+C first.", L"Cannot paste a folder into its own subfolder.", L"Paste Empty Folder is installed.\nSelect folder(s) with Ctrl+C, then right-click in File Explorer and choose 'Paste Empty Folder'." };
    static const LangStrings kZhHans = { L"粘贴空文件夹", L" - 副本", L"剪贴板中没有复制的文件夹。\n请先选中文件夹并按 Ctrl+C 复制。", L"不能将文件夹粘贴到其自身子文件夹中。", L"粘贴空文件夹已安装。\n请先选中文件夹按 Ctrl+C，再在资源管理器右键选择「粘贴空文件夹」。" };
    static const LangStrings kZhHant = { L"貼上空資料夾", L" - 複本", L"剪貼簿中沒有複製的資料夾。\n請先選取資料夾並按 Ctrl+C 複製。", L"無法將資料夾貼到其自身的子資料夾中。", L"貼上空資料夾已安裝。\n請先選取資料夾按 Ctrl+C，再在檔案總管按右鍵選擇「貼上空資料夾」。" };
    static const LangStrings kJa = { L"空のフォルダを貼り付け", L" - コピー", L"クリップボードにコピーされたフォルダがありません。\n先に Ctrl+C でコピーしてください。", L"自身のサブフォルダ内には貼り付けできません。", L"空のフォルダを貼り付けはインストール済みです。\nフォルダを Ctrl+C でコピー後、右クリックメニューから実行してください。" };
    static const LangStrings kKo = { L"빈 폴더 붙여넣기", L" - 복사본", L"클립보드에 복사된 폴더가 없습니다.\n먼저 폴더를 선택해 Ctrl+C를 누르세요.", L"자신의 하위 폴더에는 붙여넣을 수 없습니다.", L"빈 폴더 붙여넣기가 설치되었습니다.\n폴더를 Ctrl+C로 복사한 뒤 오른쪽 클릭 메뉴에서 실행하세요." };
    static const LangStrings kEs = { L"Pegar carpeta vacía", L" - Copia", L"No hay carpetas copiadas en el portapapeles.\nPulsa Ctrl+C primero.", L"No se puede pegar dentro de su propia subcarpeta.", L"Pegar carpeta vacía está instalado.\nCopia carpetas con Ctrl+C y usa el menú contextual." };
    static const LangStrings kFr = { L"Coller le dossier vide", L" - Copie", L"Aucun dossier dans le presse-papiers.\nCopiez d'abord avec Ctrl+C.", L"Impossible de coller dans un sous-dossier du dossier source.", L"Coller le dossier vide est installé.\nCopiez des dossiers avec Ctrl+C puis utilisez le menu contextuel." };
    static const LangStrings kDe = { L"Leeren Ordner einfügen", L" - Kopie", L"Keine kopierten Ordner in der Zwischenablage.\nBitte zuerst Strg+C drücken.", L"Kann nicht in eigenen Unterordner eingefügt werden.", L"Leeren Ordner einfügen ist installiert.\nKopieren Sie Ordner mit Strg+C und nutzen Sie das Kontextmenü." };
    static const LangStrings kPt = { L"Colar pasta vazia", L" - Cópia", L"Nenhuma pasta na área de transferência.\nCopie com Ctrl+C primeiro.", L"Não é possível colar dentro da própria subpasta.", L"Colar pasta vazia está instalado.\nCopie pastas com Ctrl+C e use o menu de contexto." };
    static const LangStrings kRu = { L"Вставить пустую папку", L" - копия", L"В буфере обмена нет скопированных папок.\nСначала нажмите Ctrl+C.", L"Нельзя вставить папку в собственную подпапку.", L"Вставить пустую папку установлено.\nСкопируйте папки (Ctrl+C) и выберите пункт в контекстном меню." };
    static const LangStrings kIt = { L"Incolla cartella vuota", L" - Copia", L"Nessuna cartella negli appunti.\nCopia prima con Ctrl+C.", L"Impossibile incollare nella propria sottocartella.", L"Incolla cartella vuota è installato.\nCopia le cartelle con Ctrl+C e usa il menu contestuale." };
    static const LangStrings kNl = { L"Lege map plakken", L" - Kopie", L"Geen mappen op het klembord.\nKopieer eerst met Ctrl+C.", L"Kan niet in eigen submap worden geplakt.", L"Lege map plakken is geïnstalleerd.\nKopieer mappen met Ctrl+C en gebruik het contextmenu." };
    static const LangStrings kPl = { L"Wklej pusty folder", L" - Kopia", L"Brak folderów w schowku.\nNajpierw skopiuj przez Ctrl+C.", L"Nie można wkleić do własnego podfolderu.", L"Wklej pusty folder jest zainstalowany.\nSkopiuj foldery (Ctrl+C) i użyj menu kontekstowego." };
    static const LangStrings kTr = { L"Boş Klasör Yapıştır", L" - Kopya", L"Panoda klasör yok.\nÖnce Ctrl+C ile kopyalayın.", L"Kendi alt klasörünün içine yapıştırılamaz.", L"Boş Klasör Yapıştır kurulu.\nKlasörleri Ctrl+C ile kopyalayıp sağ tık menüsünü kullanın." };
    static const LangStrings kAr = { L"لصق مجلد فارغ", L" - نسخة", L"لا توجد مجلدات في الحافظة.\nانسخ مجلداً باستخدام Ctrl+C أولاً.", L"لا يمكن اللصق داخل مجلد فرعي تابع له.", L"تم تثبيت لصق مجلد فارغ.\nانسخ المجلدات بـ Ctrl+C ثم استخدم قائمة النقر الأيمن." };
    static const LangStrings kVi = { L"Dán thư mục rỗng", L" - Bản sao", L"Không có thư mục trong bộ nhớ tạm.\nHãy nhấn Ctrl+C trước.", L"Không thể dán vào thư mục con của chính nó.", L"Dán thư mục rỗng đã được cài đặt.\nNhấn Ctrl+C để sao chép thư mục rồi dùng menu chuột phải." };
    static const LangStrings kTh = { L"วางโฟลเดอร์ว่าง", L" - สำเนา", L"ไม่มีโฟลเดอร์ในคลิปบอร์ด\nโปรดกด Ctrl+C ก่อน", L"ไม่สามารถวางลงในโฟลเดอร์ย่อยของตัวเองได้", L"ติดตั้งวางโฟลเดอร์ว่างแล้ว\nคัดลอกโฟลเดอร์ด้วย Ctrl+C แล้วใช้เมนูคลิกขวา" };
    static const LangStrings kId = { L"Tempel Folder Kosong", L" - Salinan", L"Tidak ada folder di papan klip.\nTekan Ctrl+C terlebih dahulu.", L"Tidak dapat menempel ke dalam subfolder sendiri.", L"Tempel Folder Kosong telah terpasang.\nSalin folder dengan Ctrl+C lalu gunakan menu klik kanan." };
    static const LangStrings kUk = { L"Вставити порожню теку", L" - копія", L"У буфері обміну немає тек.\nСпочатку натисніть Ctrl+C.", L"Не можна вставити у власну підтеку.", L"Вставити порожню теку встановлено.\nСкопіюйте теки (Ctrl+C) і виберіть пункт у контекстному меню." };
    static const LangStrings kHi = { L"खाली फ़ोल्डर पेस्ट करें", L" - प्रतिलिपि", L"क्लिपबोर्ड में कोई फ़ोल्डर नहीं है।\nपहले Ctrl+C दबाएं।", L"अपने ही सबफ़ोल्डर में पेस्ट नहीं किया जा सकता।", L"खाली फ़ोल्डर पेस्ट करें इंस्टॉल है।\nफ़ोल्डर Ctrl+C से कॉपी करके राइट-क्लिक मेनू उपयोग करें।" };

    switch (primary) {
        case LANG_CHINESE:
            return (sub == SUBLANG_CHINESE_TRADITIONAL || sub == SUBLANG_CHINESE_HONGKONG || sub == SUBLANG_CHINESE_MACAU)
                ? kZhHant : kZhHans;
        case LANG_JAPANESE:   return kJa;
        case LANG_KOREAN:     return kKo;
        case LANG_SPANISH:    return kEs;
        case LANG_FRENCH:     return kFr;
        case LANG_GERMAN:     return kDe;
        case LANG_PORTUGUESE: return kPt;
        case LANG_RUSSIAN:    return kRu;
        case LANG_ITALIAN:    return kIt;
        case LANG_DUTCH:      return kNl;
        case LANG_POLISH:     return kPl;
        case LANG_TURKISH:    return kTr;
        case LANG_ARABIC:     return kAr;
        case LANG_VIETNAMESE: return kVi;
        case LANG_THAI:       return kTh;
        case LANG_INDONESIAN: return kId;
        case LANG_UKRAINIAN:  return kUk;
        case LANG_HINDI:      return kHi;
        default:              return kEn;
    }
}

inline bool PathExists(const std::wstring& path) {
    return GetFileAttributesW(path.c_str()) != INVALID_FILE_ATTRIBUTES;
}

inline bool IsDirectory(const std::wstring& path) {
    DWORD attr = GetFileAttributesW(path.c_str());
    return (attr != INVALID_FILE_ATTRIBUTES) && (attr & FILE_ATTRIBUTE_DIRECTORY);
}

inline std::wstring TrimTrailingSlash(const std::wstring& p) {
    std::wstring res = p;
    while (res.size() > 3 && (res.back() == L'\\' || res.back() == L'/')) {
        res.pop_back();
    }
    return res;
}

inline std::wstring NormalizePath(const std::wstring& raw) {
    if (raw.empty()) return L"";
    DWORD needed = GetFullPathNameW(raw.c_str(), 0, nullptr, nullptr);
    if (needed == 0) return TrimTrailingSlash(raw);
    std::wstring buf(needed, L'\0');
    DWORD len = GetFullPathNameW(raw.c_str(), needed, &buf[0], nullptr);
    if (len == 0) return TrimTrailingSlash(raw);
    buf.resize(len);
    return TrimTrailingSlash(buf);
}

inline std::wstring JoinPath(const std::wstring& base, const std::wstring& child) {
    if (base.empty()) return child;
    if (base.back() == L'\\' || base.back() == L'/') return base + child;
    return base + L"\\" + child;
}

inline std::wstring GetUniqueTarget(const std::wstring& destRoot, const std::wstring& name, const wchar_t* copySuffix) {
    std::wstring candidate = JoinPath(destRoot, name);
    if (!PathExists(candidate)) return candidate;

    std::wstring copyCand = JoinPath(destRoot, name + copySuffix);
    if (!PathExists(copyCand)) return copyCand;

    for (int i = 2; ; ++i) {
        std::wstring numbered = JoinPath(destRoot, name + copySuffix + L" (" + std::to_wstring(i) + L")");
        if (!PathExists(numbered)) return numbered;
    }
}

inline bool CopyDirectoriesRecursively(const std::wstring& src, const std::wstring& dst) {
    if (!CreateDirectoryW(dst.c_str(), nullptr)) {
        if (GetLastError() != ERROR_ALREADY_EXISTS) return false;
    }

    std::wstring pattern = JoinPath(src, L"*");
    WIN32_FIND_DATAW fd{};
    HANDLE hFind = FindFirstFileW(pattern.c_str(), &fd);
    if (hFind == INVALID_HANDLE_VALUE) return true;

    do {
        if (wcscmp(fd.cFileName, L".") == 0 || wcscmp(fd.cFileName, L"..") == 0) continue;
        if (fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) {
            if (fd.dwFileAttributes & FILE_ATTRIBUTE_REPARSE_POINT) continue;
            if (!CopyDirectoriesRecursively(JoinPath(src, fd.cFileName), JoinPath(dst, fd.cFileName))) {
                FindClose(hFind);
                return false;
            }
        }
    } while (FindNextFileW(hFind, &fd));

    FindClose(hFind);
    return true;
}

inline std::vector<std::wstring> GetClipboardFolders() {
    std::vector<std::wstring> folders;
    if (!OpenClipboard(nullptr)) return folders;

    HANDLE hDrop = GetClipboardData(CF_HDROP);
    if (hDrop) {
        HDROP drop = static_cast<HDROP>(GlobalLock(hDrop));
        if (drop) {
            UINT count = DragQueryFileW(drop, 0xFFFFFFFF, nullptr, 0);
            for (UINT i = 0; i < count; ++i) {
                UINT len = DragQueryFileW(drop, i, nullptr, 0);
                if (len > 0) {
                    std::wstring path(len + 1, L'\0');
                    if (DragQueryFileW(drop, i, &path[0], len + 1) > 0) {
                        path.resize(len);
                        if (IsDirectory(path)) {
                            folders.push_back(TrimTrailingSlash(path));
                        }
                    }
                }
            }
            GlobalUnlock(hDrop);
        }
    }
    CloseClipboard();
    return folders;
}

inline void PasteEmptyFoldersTo(const std::wstring& rawDestRoot) {
    const auto& L = GetLocalizedStrings();
    std::wstring destRoot = NormalizePath(rawDestRoot);
    if (destRoot.empty() || !IsDirectory(destRoot)) {
        return;
    }

    auto folders = GetClipboardFolders();
    if (folders.empty()) {
        MessageBoxW(nullptr, L.noFoldersMsg, L.menuTitle, MB_OK | MB_ICONINFORMATION);
        return;
    }

    for (const auto& src : folders) {
        size_t pos = src.find_last_of(L"\\/");
        std::wstring baseName = (pos == std::wstring::npos) ? src : src.substr(pos + 1);
        if (baseName.empty() || (baseName.size() == 2 && baseName[1] == L':')) {
            continue;
        }

        std::wstring dst = GetUniqueTarget(destRoot, baseName, L.copySuffix);
        std::wstring srcPrefix = src + L"\\";
        if (_wcsicmp(dst.c_str(), src.c_str()) == 0 ||
            _wcsnicmp(dst.c_str(), srcPrefix.c_str(), srcPrefix.size()) == 0) {
            MessageBoxW(nullptr, L.subfolderErr, L.menuTitle, MB_OK | MB_ICONWARNING);
            continue;
        }

        CopyDirectoriesRecursively(src, dst);
    }
}

} // namespace PasteEmpty
