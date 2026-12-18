#pragma once

#include <windows.h>
#include <shellapi.h>
#include <string>
#include <vector>

namespace PasteEmpty {

using ToastFn = void (*)(int kind, const std::wstring& title, const std::wstring& body);
// kind: 0 = Success, 1 = Info, 2 = Warning

struct LangStrings {
    const wchar_t* menuTitle;
    const wchar_t* copySuffix;
    const wchar_t* noFoldersMsg;
    const wchar_t* subfolderErr;
    const wchar_t* usageMsg;
    const wchar_t* pastedFmt;       // single %d: succeeded count
    const wchar_t* pasteFailedFmt;  // single %d: failed count
    const wchar_t* pastePartialFmt; // two %d: succeeded, failed
    const wchar_t* copyErrorMsg;
};

inline const LangStrings& GetLocalizedStrings() {
    LANGID lang = GetUserDefaultUILanguage();
    WORD primary = PRIMARYLANGID(lang);
    WORD sub = SUBLANGID(lang);

    static const LangStrings kEn = { L"Paste Empty Folder", L" - Copy", L"Copy folder(s) with Ctrl+C first.", L"Cannot paste a folder into its own subfolder.", L"Copy folder(s) with Ctrl+C, then right-click to paste structure only.", L"Pasted %d folder structure(s)", L"Failed to paste %d folder(s)", L"Pasted %d, failed %d", L"Permission denied or path error." };
    static const LangStrings kZhHans = { L"粘贴空文件夹", L" - 副本", L"请先选中文件夹并按 Ctrl+C 复制。", L"不能将文件夹粘贴到其自身子文件夹中。", L"选中文件夹按 Ctrl+C，再右键选择「粘贴空文件夹」。", L"已粘贴 %d 个空文件夹结构", L"有 %d 个文件夹粘贴失败", L"成功 %d 个，失败 %d 个", L"权限不足或路径错误。" };
    static const LangStrings kZhHant = { L"貼上空資料夾", L" - 複本", L"請先選取資料夾並按 Ctrl+C 複製。", L"無法將資料夾貼到其自身的子資料夾中。", L"選取資料夾按 Ctrl+C，再按右鍵選擇「貼上空資料夾」。", L"已貼上 %d 個空資料夾結構", L"有 %d 個資料夾貼上失敗", L"成功 %d 個，失敗 %d 個", L"權限不足或路徑錯誤。" };
    static const LangStrings kJa = { L"空のフォルダを貼り付け", L" - コピー", L"先にフォルダを Ctrl+C でコピーしてください。", L"自身のサブフォルダ内には貼り付けできません。", L"Ctrl+C でコピー後、右クリックメニューから実行してください。", L"%d 個のフォルダ構造を貼り付けました", L"%d 個のフォルダの貼り付けに失敗しました", L"成功 %d 個、失敗 %d 個", L"アクセス拒否またはパスエラーです。" };
    static const LangStrings kKo = { L"빈 폴더 붙여넣기", L" - 복사본", L"먼저 폴더를 선택해 Ctrl+C로 복사하세요.", L"자신의 하위 폴더에는 붙여넣을 수 없습니다.", L"Ctrl+C로 복사한 뒤 오른쪽 클릭 메뉴에서 실행하세요.", L"%d개의 폴더 구조를 붙여넣었습니다", L"%d개 폴더 붙여넣기 실패", L"성공 %d개, 실패 %d개", L"권한이 없거나 경로 오류입니다." };
    static const LangStrings kEs = { L"Pegar carpeta vacía", L" - Copia", L"Copia primero una carpeta con Ctrl+C.", L"No se puede pegar dentro de su propia subcarpeta.", L"Copia carpetas con Ctrl+C y usa el menú contextual.", L"%d estructura(s) de carpetas pegadas", L"Error al pegar %d carpeta(s)", L"Pegadas %d, fallidas %d", L"Permiso denegado o error de ruta." };
    static const LangStrings kFr = { L"Coller le dossier vide", L" - Copie", L"Copiez d'abord un dossier avec Ctrl+C.", L"Impossible de coller dans un sous-dossier du dossier source.", L"Copiez des dossiers avec Ctrl+C puis utilisez le menu contextuel.", L"%d structure(s) de dossier collée(s)", L"Échec du collage de %d dossier(s)", L"Réussis : %d, échecs : %d", L"Accès refusé ou erreur de chemin." };
    static const LangStrings kDe = { L"Leeren Ordner einfügen", L" - Kopie", L"Bitte zuerst Ordner mit Strg+C kopieren.", L"Kann nicht in eigenen Unterordner eingefügt werden.", L"Ordner mit Strg+C kopieren und Kontextmenü verwenden.", L"%d Ordnerstruktur(en) eingefügt", L"Einfügen von %d Ordner(n) fehlgeschlagen", L"Erfolgreich: %d, fehlgeschlagen: %d", L"Zugriff verweigert oder Pfadfehler." };
    static const LangStrings kPt = { L"Colar pasta vazia", L" - Cópia", L"Copie uma pasta com Ctrl+C primeiro.", L"Não é possível colar dentro da própria subpasta.", L"Copie pastas com Ctrl+C e use o menu de contexto.", L"%d estrutura(s) de pasta colada(s)", L"Falha ao colar %d pasta(s)", L"Coladas: %d, falhas: %d", L"Permissão negada ou erro de caminho." };
    static const LangStrings kRu = { L"Вставить пустую папку", L" - копия", L"Сначала скопируйте папку через Ctrl+C.", L"Нельзя вставить папку в собственную подпапку.", L"Скопируйте папки (Ctrl+C) и выберите пункт меню.", L"Вставлено структур папок: %d", L"Ошибка вставки папок: %d", L"Готово: %d, ошибок: %d", L"Нет доступа или ошибка пути." };
    static const LangStrings kIt = { L"Incolla cartella vuota", L" - Copia", L"Copia prima una cartella con Ctrl+C.", L"Impossibile incollare nella propria sottocartella.", L"Copia le cartelle con Ctrl+C e usa il menu contestuale.", L"%d struttura/e di cartelle incollata/e", L"Impossibile incollare %d cartella/e", L"Incollate: %d, errori: %d", L"Accesso negato o errore di percorso." };
    static const LangStrings kNl = { L"Lege map plakken", L" - Kopie", L"Kopieer eerst een map met Ctrl+C.", L"Kan niet in eigen submap worden geplakt.", L"Kopieer mappen met Ctrl+C en gebruik het contextmenu.", L"%d mappenstructuur(en) geplakt", L"Plakken mislukt voor %d map(pen)", L"Geslaagd: %d, mislukt: %d", L"Toegang geweigerd of padfout." };
    static const LangStrings kPl = { L"Wklej pusty folder", L" - Kopia", L"Najpierw skopiuj folder przez Ctrl+C.", L"Nie można wkleić do własnego podfolderu.", L"Skopiuj foldery (Ctrl+C) i użyj menu kontekstowego.", L"Wklejono struktur folderów: %d", L"Nie udało się wkleić folderów: %d", L"Wklejono: %d, błędy: %d", L"Brak uprawnień lub błąd ścieżki." };
    static const LangStrings kTr = { L"Boş Klasör Yapıştır", L" - Kopya", L"Önce Ctrl+C ile bir klasör kopyalayın.", L"Kendi alt klasörünün içine yapıştırılamaz.", L"Klasörleri Ctrl+C ile kopyalayıp sağ tık menüsünü kullanın.", L"%d klasör yapısı yapıştırıldı", L"%d klasör yapıştırılamadı", L"Başarılı: %d, başarısız: %d", L"İzin reddedildi veya yol hatası." };
    static const LangStrings kAr = { L"لصق مجلد فارغ", L" - نسخة", L"انسخ مجلداً باستخدام Ctrl+C أولاً.", L"لا يمكن اللصق داخل مجلد فرعي تابع له.", L"انسخ المجلدات بـ Ctrl+C ثم استخدم قائمة النقر الأيمن.", L"تم لصق %d بنية مجلد", L"فشل لصق %d مجلد", L"نجح %d، فشل %d", L"تم رفض الإذن أو خطأ في المسار." };
    static const LangStrings kVi = { L"Dán thư mục rỗng", L" - Bản sao", L"Hãy sao chép thư mục bằng Ctrl+C trước.", L"Không thể dán vào thư mục con của chính nó.", L"Nhấn Ctrl+C để sao chép thư mục rồi dùng menu chuột phải.", L"Đã dán %d cấu trúc thư mục", L"Không thể dán %d thư mục", L"Thành công: %d, lỗi: %d", L"Không có quyền hoặc lỗi đường dẫn." };
    static const LangStrings kTh = { L"วางโฟลเดอร์ว่าง", L" - สำเนา", L"โปรดคัดลอกโฟลเดอร์ด้วย Ctrl+C ก่อน", L"ไม่สามารถวางลงในโฟลเดอร์ย่อยของตัวเองได้", L"คัดลอกโฟลเดอร์ด้วย Ctrl+C แล้วใช้เมนูคลิกขวา", L"วางโครงสร้างโฟลเดอร์แล้ว %d รายการ", L"วางไม่สำเร็จ %d รายการ", L"สำเร็จ %d, ล้มเหลว %d", L"ไม่มีสิทธิ์หรือเส้นทางไม่ถูกต้อง" };
    static const LangStrings kId = { L"Tempel Folder Kosong", L" - Salinan", L"Salin folder dengan Ctrl+C terlebih dahulu.", L"Tidak dapat menempel ke dalam subfolder sendiri.", L"Salin folder dengan Ctrl+C lalu gunakan menu klik kanan.", L"%d struktur folder ditempel", L"Gagal menempel %d folder", L"Berhasil: %d, gagal: %d", L"Izin ditolak atau kesalahan path." };
    static const LangStrings kUk = { L"Вставити порожню теку", L" - копія", L"Спочатку скопіюйте теку через Ctrl+C.", L"Не можна вставити у власну підтеку.", L"Скопіюйте теки (Ctrl+C) і виберіть пункт меню.", L"Вставлено структур тек: %d", L"Не вдалося вставити тек: %d", L"Готово: %d, помилок: %d", L"Немає доступу або помилка шляху." };
    static const LangStrings kHi = { L"खाली फ़ोल्डर पेस्ट करें", L" - प्रतिलिपि", L"पहले Ctrl+C से फ़ोल्डर कॉपी करें।", L"अपने ही सबफ़ोल्डर में पेस्ट नहीं किया जा सकता।", L"फ़ोल्डर Ctrl+C से कॉपी करके राइट-क्लिक मेनू उपयोग करें।", L"%d फ़ोल्डर संरचनाएं पेस्ट की गईं", L"%d फ़ोल्डर पेस्ट करने में विफल", L"सफल: %d, विफल: %d", L"अनुमति अस्वीकृत या पथ त्रुटि।" };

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

inline std::wstring FormatCount(const wchar_t* fmt, int count) {
    wchar_t buf[256]{};
    wsprintfW(buf, fmt, count);
    return buf;
}

inline std::wstring FormatCount2(const wchar_t* fmt, int a, int b) {
    wchar_t buf[256]{};
    wsprintfW(buf, fmt, a, b);
    return buf;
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

inline bool CopyDirectoriesRecursively(const std::wstring& src, const std::wstring& dst, int depth = 0) {
    if (depth > 64) return true;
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
            if (fd.dwFileAttributes & FILE_ATTRIBUTE_REPARSE_POINT) {
                DWORD tag = fd.dwReserved0;
                // Only skip NTFS symlinks and mount points/junctions to prevent loops;
                // do NOT skip cloud placeholder directories (e.g., OneDrive 0x9000xxxx).
                if (tag == 0xA000000CL /* IO_REPARSE_TAG_SYMLINK */ ||
                    tag == 0xA0000003L /* IO_REPARSE_TAG_MOUNT_POINT */) {
                    continue;
                }
            }
            if (!CopyDirectoriesRecursively(JoinPath(src, fd.cFileName), JoinPath(dst, fd.cFileName), depth + 1)) {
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

inline void PasteEmptyFoldersTo(const std::wstring& rawDestRoot, ToastFn notify = nullptr) {
    const auto& L = GetLocalizedStrings();
    std::wstring destRoot = NormalizePath(rawDestRoot);
    if (destRoot.empty() || !IsDirectory(destRoot)) {
        return;
    }

    auto folders = GetClipboardFolders();
    if (folders.empty()) {
        if (notify) notify(1, L.menuTitle, L.noFoldersMsg);
        return;
    }

    std::vector<std::wstring> created;
    std::vector<std::wstring> failed;
    bool hadSubfolderErr = false;
    bool hadCopyErr = false;

    for (const auto& src : folders) {
        size_t pos = src.find_last_of(L"\\/");
        std::wstring baseName = (pos == std::wstring::npos) ? src : src.substr(pos + 1);
        if (baseName.empty() || (baseName.size() == 2 && baseName[1] == L':')) {
            failed.push_back(src);
            hadCopyErr = true;
            continue;
        }

        std::wstring dst = GetUniqueTarget(destRoot, baseName, L.copySuffix);
        std::wstring srcPrefix = src + L"\\";
        if (_wcsicmp(dst.c_str(), src.c_str()) == 0 ||
            _wcsnicmp(dst.c_str(), srcPrefix.c_str(), srcPrefix.size()) == 0) {
            failed.push_back(baseName);
            hadSubfolderErr = true;
            continue;
        }

        if (CopyDirectoriesRecursively(src, dst)) {
            size_t dp = dst.find_last_of(L"\\/");
            created.push_back(dp == std::wstring::npos ? dst : dst.substr(dp + 1));
        } else {
            failed.push_back(baseName);
            hadCopyErr = true;
        }
    }

    if (!notify) return;

    auto joinPreview = [](const std::vector<std::wstring>& list) {
        std::wstring out;
        for (size_t i = 0; i < list.size() && i < 2; ++i) {
            if (i > 0) out += L"\n";
            out += list[i];
        }
        if (list.size() > 2) {
            out += L" (+" + std::to_wstring(list.size() - 2) + L")";
        }
        return out;
    };

    if (!created.empty() && failed.empty()) {
        std::wstring title = FormatCount(L.pastedFmt, static_cast<int>(created.size()));
        notify(0, title, joinPreview(created));
    } else if (!created.empty() && !failed.empty()) {
        std::wstring title = FormatCount2(L.pastePartialFmt, static_cast<int>(created.size()), static_cast<int>(failed.size()));
        std::wstring body = joinPreview(failed);
        if (hadSubfolderErr && !hadCopyErr) body = L.subfolderErr;
        notify(2, title, body);
    } else if (!failed.empty()) {
        std::wstring title = FormatCount(L.pasteFailedFmt, static_cast<int>(failed.size()));
        std::wstring body = (hadSubfolderErr && !hadCopyErr) ? std::wstring(L.subfolderErr)
                          : (failed.size() == 1 ? (failed[0] + L"\n" + L.copyErrorMsg) : joinPreview(failed));
        notify(2, title, body);
    }
}

} // namespace PasteEmpty
