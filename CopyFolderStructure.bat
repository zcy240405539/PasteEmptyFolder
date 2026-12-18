@echo off
set "BAT_PATH=%~f0"
set "WORK_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$b=[System.IO.File]::ReadAllBytes($env:BAT_PATH);$u=New-Object System.Text.UTF8Encoding($false,$true);try{$s=$u.GetString($b)}catch{$s=[System.Text.Encoding]::Default.GetString($b)};$c=($s -split '\r?\n'|Select-Object -Skip 5)-join [Environment]::NewLine;Invoke-Expression $c"
exit /b
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$I18n = @{
    'en'      = @{ Title = 'Copy Folder Structure'; Sub = 'Duplicate directories only — no files copied'; NoDirs = 'No subfolders found in the current directory.'; CurDir = 'Folder: {0}'; Tip = 'Select folders to duplicate (all checked by default):'; SuffixLbl = 'Suffix:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Language:'; Toggle = 'Toggle All'; Start = 'Copy Structure'; Copying = 'Copying...'; Cancel = 'Cancel'; EmptySuf = 'Suffix cannot be empty.'; BadSuf = 'Suffix contains invalid filename characters.'; NoneSel = 'Please select at least one folder.'; OkTitle = 'Created {0} folder structure(s)'; FailTitle = 'Completed: {0} created, {1} failed'; SkipTag = 'skipped (exists)' }
    'zh-Hans' = @{ Title = '复制文件夹结构'; Sub = '仅复制目录层级，不复制任何文件'; NoDirs = '当前目录下没有找到子文件夹。'; CurDir = '当前目录：{0}'; Tip = '选择要复制结构的文件夹（默认全选）：'; SuffixLbl = '后缀：'; DefSuffix = '_仅目录'; LangLbl = '语言：'; Toggle = '全选/反选'; Start = '开始复制'; Copying = '处理中...'; Cancel = '取消'; EmptySuf = '后缀不能为空。'; BadSuf = '后缀包含非法文件名字符。'; NoneSel = '请至少选择一个文件夹。'; OkTitle = '已新建 {0} 个目录结构'; FailTitle = '完成：成功 {0} 个，失败 {1} 个'; SkipTag = '已跳过（已存在）' }
    'zh-Hant' = @{ Title = '複製資料夾結構'; Sub = '僅複製目錄層級，不複製任何檔案'; NoDirs = '目前目錄下沒有找到子資料夾。'; CurDir = '目前目錄：{0}'; Tip = '選擇要複製結構的資料夾（預設全選）：'; SuffixLbl = '後綴：'; DefSuffix = '_僅目錄'; LangLbl = '語言：'; Toggle = '全選/反選'; Start = '開始複製'; Copying = '處理中...'; Cancel = '取消'; EmptySuf = '後綴不可為空。'; BadSuf = '後綴包含無效字元。'; NoneSel = '請至少選擇一個資料夾。'; OkTitle = '已建立 {0} 個目錄結構'; FailTitle = '完成：成功 {0} 個，失敗 {1} 個'; SkipTag = '已略過（已存在）' }
    'ja'      = @{ Title = 'フォルダ構造をコピー'; Sub = 'ファイルを含まずディレクトリのみ複製します'; NoDirs = '現在のフォルダにサブフォルダがありません。'; CurDir = 'フォルダ：{0}'; Tip = '複製するフォルダを選択（既定で全選択）：'; SuffixLbl = '接尾辞：'; DefSuffix = '_EmptyDirs'; LangLbl = '言語：'; Toggle = '全選択/解除'; Start = 'コピー開始'; Copying = '処理中...'; Cancel = 'キャンセル'; EmptySuf = '接尾辞は空にできません。'; BadSuf = 'ファイル名に使えない文字が含まれています。'; NoneSel = '少なくとも1つのフォルダを選択してください。'; OkTitle = '{0} 個の構造を作成しました'; FailTitle = '完了：成功 {0}、失敗 {1}'; SkipTag = 'スキップ（既存）' }
    'ko'      = @{ Title = '폴더 구조 복사'; Sub = '파일 없이 디렉터리 구조만 복제합니다'; NoDirs = '현재 폴더에 하위 폴더가 없습니다.'; CurDir = '폴더: {0}'; Tip = '복제할 폴더 선택(기본 전체 선택):'; SuffixLbl = '접미사:'; DefSuffix = '_EmptyDirs'; LangLbl = '언어:'; Toggle = '전체 전환'; Start = '복사 시작'; Copying = '처리 중...'; Cancel = '취소'; EmptySuf = '접미사는 비워 둘 수 없습니다.'; BadSuf = '잘못된 파일 이름 문자가 포함되어 있습니다.'; NoneSel = '최소 한 개의 폴더를 선택하세요.'; OkTitle = '{0}개 폴더 구조 생성 완료'; FailTitle = '완료: 성공 {0}, 실패 {1}'; SkipTag = '건너뜀(기존)' }
    'es'      = @{ Title = 'Copiar estructura de carpetas'; Sub = 'Duplica solo directorios, sin copiar archivos'; NoDirs = 'No hay subcarpetas en el directorio actual.'; CurDir = 'Carpeta: {0}'; Tip = 'Selecciona las carpetas a duplicar:'; SuffixLbl = 'Sufijo:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Idioma:'; Toggle = 'Invertir'; Start = 'Copiar'; Copying = 'Copiando...'; Cancel = 'Cancelar'; EmptySuf = 'El sufijo no puede estar vacío.'; BadSuf = 'El sufijo contiene caracteres no válidos.'; NoneSel = 'Selecciona al menos una carpeta.'; OkTitle = '{0} estructura(s) creada(s)'; FailTitle = 'Completado: {0} ok, {1} error(es)'; SkipTag = 'omitida' }
    'fr'      = @{ Title = 'Copier l''arborescence'; Sub = 'Duplique uniquement les dossiers, sans fichiers'; NoDirs = 'Aucun sous-dossier trouvé.'; CurDir = 'Dossier : {0}'; Tip = 'Sélectionnez les dossiers à dupliquer :'; SuffixLbl = 'Suffixe :'; DefSuffix = '_EmptyDirs'; LangLbl = 'Langue :'; Toggle = 'Tout cocher'; Start = 'Copier'; Copying = 'Copie...'; Cancel = 'Annuler'; EmptySuf = 'Le suffixe ne peut pas être vide.'; BadSuf = 'Caractères invalides dans le suffixe.'; NoneSel = 'Sélectionnez au moins un dossier.'; OkTitle = '{0} structure(s) créée(s)'; FailTitle = 'Terminé : {0} ok, {1} échec(s)'; SkipTag = 'ignoré' }
    'de'      = @{ Title = 'Ordnerstruktur kopieren'; Sub = 'Nur Verzeichnisse duplizieren — keine Dateien'; NoDirs = 'Keine Unterordner gefunden.'; CurDir = 'Ordner: {0}'; Tip = 'Zu duplizierende Ordner wählen:'; SuffixLbl = 'Suffix:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Sprache:'; Toggle = 'Umschalten'; Start = 'Kopieren'; Copying = 'Kopiere...'; Cancel = 'Abbrechen'; EmptySuf = 'Suffix darf nicht leer sein.'; BadSuf = 'Ungültige Dateinamenzeichen.'; NoneSel = 'Bitte mindestens einen Ordner wählen.'; OkTitle = '{0} Struktur(en) erstellt'; FailTitle = 'Fertig: {0} ok, {1} Fehler'; SkipTag = 'übersprungen' }
    'pt'      = @{ Title = 'Copiar estrutura de pastas'; Sub = 'Duplica apenas diretórios, sem arquivos'; NoDirs = 'Nenhuma subpasta encontrada.'; CurDir = 'Pasta: {0}'; Tip = 'Selecione as pastas para duplicar:'; SuffixLbl = 'Sufixo:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Idioma:'; Toggle = 'Alternar'; Start = 'Copiar'; Copying = 'Copiando...'; Cancel = 'Cancelar'; EmptySuf = 'O sufixo não pode estar vazio.'; BadSuf = 'Caracteres inválidos no sufixo.'; NoneSel = 'Selecione pelo menos uma pasta.'; OkTitle = '{0} estrutura(s) criada(s)'; FailTitle = 'Concluído: {0} ok, {1} falha(s)'; SkipTag = 'ignorada' }
    'ru'      = @{ Title = 'Копировать структуру папок'; Sub = 'Только каталоги, без копирования файлов'; NoDirs = 'Подпапки не найдены.'; CurDir = 'Папка: {0}'; Tip = 'Выберите папки для копирования:'; SuffixLbl = 'Суффикс:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Язык:'; Toggle = 'Выбрать все'; Start = 'Копировать'; Copying = 'Копирование...'; Cancel = 'Отмена'; EmptySuf = 'Суффикс не может быть пустым.'; BadSuf = 'Недопустимые символы в суффиксе.'; NoneSel = 'Выберите хотя бы одну папку.'; OkTitle = 'Создано структур: {0}'; FailTitle = 'Готово: {0} успешно, {1} ошибок'; SkipTag = 'пропущено' }
    'it'      = @{ Title = 'Copia struttura cartelle'; Sub = 'Duplica solo le directory, senza file'; NoDirs = 'Nessuna sottocartella trovata.'; CurDir = 'Cartella: {0}'; Tip = 'Seleziona le cartelle da duplicare:'; SuffixLbl = 'Suffisso:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Lingua:'; Toggle = 'Inverti'; Start = 'Copia'; Copying = 'Copia...'; Cancel = 'Annulla'; EmptySuf = 'Il suffisso non può essere vuoto.'; BadSuf = 'Caratteri non validi.'; NoneSel = 'Seleziona almeno una cartella.'; OkTitle = '{0} strutture create'; FailTitle = 'Completato: {0} ok, {1} errori'; SkipTag = 'ignorata' }
    'nl'      = @{ Title = 'Mappenstructuur kopiëren'; Sub = 'Alleen mappen dupliceren — geen bestanden'; NoDirs = 'Geen submappen gevonden.'; CurDir = 'Map: {0}'; Tip = 'Selecteer mappen om te dupliceren:'; SuffixLbl = 'Achtervoegsel:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Taal:'; Toggle = 'Wisselen'; Start = 'Kopiëren'; Copying = 'Bezig...'; Cancel = 'Annuleren'; EmptySuf = 'Achtervoegsel mag niet leeg zijn.'; BadSuf = 'Ongeldige tekens.'; NoneSel = 'Selecteer minstens één map.'; OkTitle = '{0} structuur(en) gemaakt'; FailTitle = 'Klaar: {0} ok, {1} mislukt'; SkipTag = 'overgeslagen' }
    'pl'      = @{ Title = 'Kopiuj strukturę folderów'; Sub = 'Tylko katalogi — bez kopiowania plików'; NoDirs = 'Brak podfolderów.'; CurDir = 'Folder: {0}'; Tip = 'Wybierz foldery do powielenia:'; SuffixLbl = 'Przyrostek:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Język:'; Toggle = 'Przełącz'; Start = 'Kopiuj'; Copying = 'Kopiowanie...'; Cancel = 'Anuluj'; EmptySuf = 'Przyrostek nie może być pusty.'; BadSuf = 'Nieprawidłowe znaki.'; NoneSel = 'Wybierz co najmniej jeden folder.'; OkTitle = 'Utworzono struktur: {0}'; FailTitle = 'Gotowe: {0} ok, {1} błędów'; SkipTag = 'pominięto' }
    'tr'      = @{ Title = 'Klasör Yapısını Kopyala'; Sub = 'Yalnızca dizinleri çoğalt — dosya kopyalama'; NoDirs = 'Alt klasör bulunamadı.'; CurDir = 'Klasör: {0}'; Tip = 'Çoğaltılacak klasörleri seçin:'; SuffixLbl = 'Sonek:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Dil:'; Toggle = 'Tümü'; Start = 'Kopyala'; Copying = 'Kopyalanıyor...'; Cancel = 'İptal'; EmptySuf = 'Sonek boş olamaz.'; BadSuf = 'Geçersiz karakterler.'; NoneSel = 'En az bir klasör seçin.'; OkTitle = '{0} yapı oluşturuldu'; FailTitle = 'Bitti: {0} başarılı, {1} hata'; SkipTag = 'atlandı' }
    'ar'      = @{ Title = 'نسخ بنية المجلدات'; Sub = 'نسخ المجلدات فقط بدون ملفات'; NoDirs = 'لم يتم العثور على مجلدات فرعية.'; CurDir = 'المجلد: {0}'; Tip = 'حدد المجلدات المطلوب نسخ بنيتها:'; SuffixLbl = 'اللاحقة:'; DefSuffix = '_EmptyDirs'; LangLbl = 'اللغة:'; Toggle = 'تحديد الكل'; Start = 'بدء النسخ'; Copying = 'جارٍ النسخ...'; Cancel = 'إلغاء'; EmptySuf = 'لا يمكن ترك اللاحقة فارغة.'; BadSuf = 'أحرف غير صالحة.'; NoneSel = 'يرجى تحديد مجلد واحد على الأقل.'; OkTitle = 'تم إنشاء {0} بنية مجلد'; FailTitle = 'تم: {0} نجاح، {1} فشل'; SkipTag = 'تم التخطي' }
    'vi'      = @{ Title = 'Sao chép cấu trúc thư mục'; Sub = 'Chỉ sao chép thư mục — không chép tệp'; NoDirs = 'Không có thư mục con nào.'; CurDir = 'Thư mục: {0}'; Tip = 'Chọn thư mục cần sao chép cấu trúc:'; SuffixLbl = 'Hậu tố:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Ngôn ngữ:'; Toggle = 'Chọn hết'; Start = 'Bắt đầu'; Copying = 'Đang chép...'; Cancel = 'Hủy'; EmptySuf = 'Hậu tố không được để trống.'; BadSuf = 'Ký tự không hợp lệ.'; NoneSel = 'Chọn ít nhất một thư mục.'; OkTitle = 'Đã tạo {0} cấu trúc thư mục'; FailTitle = 'Xong: {0} thành công, {1} lỗi'; SkipTag = 'đã bỏ qua' }
    'th'      = @{ Title = 'คัดลอกโครงสร้างโฟลเดอร์'; Sub = 'คัดลอกเฉพาะโฟลเดอร์ ไม่รวมไฟล์'; NoDirs = 'ไม่พบโฟลเดอร์ย่อย'; CurDir = 'โฟลเดอร์: {0}'; Tip = 'เลือกโฟลเดอร์ที่ต้องการคัดลอก:'; SuffixLbl = 'คำต่อท้าย:'; DefSuffix = '_EmptyDirs'; LangLbl = 'ภาษา:'; Toggle = 'เลือกทั้งหมด'; Start = 'เริ่มคัดลอก'; Copying = 'กำลังทำ...'; Cancel = 'ยกเลิก'; EmptySuf = 'คำต่อท้ายต้องไม่ว่างเปล่า'; BadSuf = 'อักขระไม่ถูกต้อง'; NoneSel = 'โปรดเลือกอย่างน้อย 1 โฟลเดอร์'; OkTitle = 'สร้างโครงสร้างแล้ว {0} รายการ'; FailTitle = 'เสร็จ: สำเร็จ {0}, ล้มเหลว {1}'; SkipTag = 'ข้ามแล้ว' }
    'id'      = @{ Title = 'Salin Struktur Folder'; Sub = 'Hanya duplikasi direktori — tanpa file'; NoDirs = 'Tidak ada subfolder.'; CurDir = 'Folder: {0}'; Tip = 'Pilih folder untuk diduplikasi:'; SuffixLbl = 'Akhiran:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Bahasa:'; Toggle = 'Pilih Semua'; Start = 'Salin'; Copying = 'Menyalin...'; Cancel = 'Batal'; EmptySuf = 'Akhiran tidak boleh kosong.'; BadSuf = 'Karakter tidak valid.'; NoneSel = 'Pilih minimal satu folder.'; OkTitle = '{0} struktur dibuat'; FailTitle = 'Selesai: {0} ok, {1} gagal'; SkipTag = 'dilewati' }
    'uk'      = @{ Title = 'Копіювати структуру тек'; Sub = 'Лише каталоги — без файлів'; NoDirs = 'Підтек не знайдено.'; CurDir = 'Тека: {0}'; Tip = 'Виберіть теки для копіювання:'; SuffixLbl = 'Суфікс:'; DefSuffix = '_EmptyDirs'; LangLbl = 'Мова:'; Toggle = 'Усі'; Start = 'Копіювати'; Copying = 'Копіювання...'; Cancel = 'Скасувати'; EmptySuf = 'Суфікс не може бути порожнім.'; BadSuf = 'Недійсні символи.'; NoneSel = 'Виберіть хоча б одну теку.'; OkTitle = 'Створено структур: {0}'; FailTitle = 'Готово: {0} успішно, {1} помилок'; SkipTag = 'пропущено' }
    'hi'      = @{ Title = 'फ़ोल्डर संरचना कॉपी करें'; Sub = 'केवल डायरेक्टरी कॉपी — कोई फ़ाइल नहीं'; NoDirs = 'कोई सबफ़ोल्डर नहीं मिला।'; CurDir = 'फ़ोल्डर: {0}'; Tip = 'कॉपी करने के लिए फ़ोल्डर चुनें:'; SuffixLbl = 'प्रत्यय:'; DefSuffix = '_EmptyDirs'; LangLbl = 'भाषा:'; Toggle = 'सभी चुनें'; Start = 'कॉपी करें'; Copying = 'कॉपी हो रहा है...'; Cancel = 'रद्द करें'; EmptySuf = 'प्रत्यय खाली नहीं हो सकता।'; BadSuf = 'अमान्य वर्ण।'; NoneSel = 'कम से कम एक फ़ोल्डर चुनें।'; OkTitle = '{0} संरचनाएं बनाई गईं'; FailTitle = 'पूर्ण: {0} सफल, {1} विफल'; SkipTag = 'छोड़ा गया' }
}

$LangNames = [ordered]@{
    'auto' = 'Auto (System)'; 'en' = 'English'; 'zh-Hans' = '简体中文'; 'zh-Hant' = '繁體中文'; 'ja' = '日本語'; 'ko' = '한국어'
    'es' = 'Español'; 'fr' = 'Français'; 'de' = 'Deutsch'; 'pt' = 'Português'; 'ru' = 'Русский'; 'it' = 'Italiano'
    'nl' = 'Nederlands'; 'pl' = 'Polski'; 'tr' = 'Türkçe'; 'ar' = 'العربية'; 'vi' = 'Tiếng Việt'; 'th' = 'ไทย'
    'id' = 'Bahasa Indonesia'; 'uk' = 'Українська'; 'hi' = 'हिन्दी'
}

function Get-SystemLangKey {
    $c = [System.Globalization.CultureInfo]::CurrentUICulture
    if ($c.Name -match '^zh-(TW|HK|MO|Hant)') { return 'zh-Hant' }
    if ($c.Name -match '^zh') { return 'zh-Hans' }
    $two = $c.TwoLetterISOLanguageName.ToLowerInvariant()
    if ($I18n.ContainsKey($two)) { return $two }
    return 'en'
}

function Get-IsLightTheme {
    try {
        $v = (Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' -Name 'AppsUseLightTheme' -ErrorAction Stop).AppsUseLightTheme
        return ($v -ne 0)
    } catch { return $true }
}

function Enable-FluentWindow($win, [bool]$isLight) {
    try {
        if (-not ('Win11DwmUi' -as [type])) {
            Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public static class Win11DwmUi { [DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int val, int size); }'
        }
        $darkFlag = if ($isLight) { 0 } else { 1 }
        [void][Win11DwmUi]::DwmSetWindowAttribute($win.Handle, 20, [ref]$darkFlag, 4)
        $round = 2
        [void][Win11DwmUi]::DwmSetWindowAttribute($win.Handle, 33, [ref]$round, 4)
    } catch {}
}

function Show-FluentToast([string]$kind, [string]$title, [string]$body, [int]$durationMs = 2800) {
    $light = Get-IsLightTheme
    $bgC = if ($light) { [System.Drawing.Color]::FromArgb(249, 249, 249) } else { [System.Drawing.Color]::FromArgb(44, 44, 44) }
    $bdC = if ($light) { [System.Drawing.Color]::FromArgb(220, 220, 220) } else { [System.Drawing.Color]::FromArgb(68, 68, 68) }
    $ttC = if ($light) { [System.Drawing.Color]::FromArgb(24, 24, 24) }    else { [System.Drawing.Color]::FromArgb(255, 255, 255) }
    $byC = if ($light) { [System.Drawing.Color]::FromArgb(92, 92, 92) }    else { [System.Drawing.Color]::FromArgb(200, 200, 200) }
    $acC = switch ($kind) {
        'Success' { [System.Drawing.Color]::FromArgb(15, 123, 15) }
        'Warning' { [System.Drawing.Color]::FromArgb(196, 43, 28) }
        default   { [System.Drawing.Color]::FromArgb(0, 120, 212) }
    }

    $w = 356; $h = if (($body -split "`n").Count -ge 2) { 88 } else { 72 }
    $work = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
    $x = $work.Right - $w - 16; $targetY = $work.Bottom - $h - 16; $startY = $targetY + 18

    $tf = New-Object System.Windows.Forms.Form
    $tf.FormBorderStyle = 'None'; $tf.ShowInTaskbar = $false; $tf.TopMost = $true
    $tf.StartPosition = 'Manual'; $tf.Location = New-Object System.Drawing.Point($x, $startY)
    $tf.Size = New-Object System.Drawing.Size($w, $h); $tf.BackColor = $bgC; $tf.Opacity = 0.0
    $tf.GetType().GetProperty('DoubleBuffered', [System.Reflection.BindingFlags]'Instance,NonPublic').SetValue($tf, $true, $null)
    $script:tp = 0.0
    $tf.Add_Paint({
        param($s, $e)
        $g = $e.Graphics; $g.SmoothingMode = 'AntiAlias'
        $b = New-Object System.Drawing.SolidBrush($acC); $g.FillEllipse($b, 16, [int](($h - 28)/2), 28, 28); $b.Dispose()
        $p = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 2.2); $p.StartCap = 'Round'; $p.EndCap = 'Round'; $p.LineJoin = 'Round'
        $cx = 30.0; $cy = $h / 2.0
        if ($kind -eq 'Success') { $g.DrawLines($p, [System.Drawing.PointF[]]@((New-Object System.Drawing.PointF(($cx-5.5),($cy+0.5))),(New-Object System.Drawing.PointF(($cx-1.5),($cy+4.5))),(New-Object System.Drawing.PointF(($cx+6),($cy-4.5))))) }
        elseif ($kind -eq 'Warning') { $g.DrawLine($p, $cx, ($cy-6), $cx, ($cy+1.5)); $wb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White); $g.FillEllipse($wb, ($cx-1.4), ($cy+4.2), 2.8, 2.8); $wb.Dispose() }
        else { $wb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White); $g.FillEllipse($wb, ($cx-1.4), ($cy-6.2), 2.8, 2.8); $wb.Dispose(); $g.DrawLine($p, $cx, ($cy-1.2), $cx, ($cy+5.6)) }
        $p.Dispose()
        $pw = [int]($w * (1.0 - $script:tp)); if ($pw -gt 0) { $pb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(190, $acC.R, $acC.G, $acC.B)); $g.FillRectangle($pb, 0, $h - 3, $pw, 3); $pb.Dispose() }
        $bp = New-Object System.Drawing.Pen($bdC, 1); $g.DrawRectangle($bp, 0, 0, $w - 1, $h - 1); $bp.Dispose()
    })

    $lt = New-Object System.Windows.Forms.Label; $lt.Text = $title; $lt.ForeColor = $ttC; $lt.BackColor = 'Transparent'
    $lt.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.6, [System.Drawing.FontStyle]::Bold)
    $lt.Location = New-Object System.Drawing.Point(58, 12); $lt.Size = New-Object System.Drawing.Size(($w - 72), 22); $lt.AutoEllipsis = $true
    $tf.Controls.Add($lt)

    $lb = New-Object System.Windows.Forms.Label; $lb.Text = $body; $lb.ForeColor = $byC; $lb.BackColor = 'Transparent'
    $lb.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 8.8)
    $lb.Location = New-Object System.Drawing.Point(58, 34); $lb.Size = New-Object System.Drawing.Size(($w - 72), ($h - 44)); $lb.AutoEllipsis = $true
    $tf.Controls.Add($lb)

    $script:tClose = $false; $script:tStart = [Environment]::TickCount; $script:tCloseAt = 0
    $endFn = { if (-not $script:tClose) { $script:tClose = $true; $script:tCloseAt = [Environment]::TickCount } }
    $tf.Add_Click($endFn); $lt.Add_Click($endFn); $lb.Add_Click($endFn)
    $tm = New-Object System.Windows.Forms.Timer; $tm.Interval = 16
    $tm.Add_Tick({
        $now = [Environment]::TickCount; $el = $now - $script:tStart
        if ($script:tClose) {
            $ce = $now - $script:tCloseAt
            if ($ce -ge 240) { $tm.Stop(); $tf.Close(); return }
            $a = 1.0 - ($ce / 240.0); $tf.Opacity = [Math]::Max(0.0, $a * 0.96); $tf.Top = $targetY + [int](10 * (1.0 - $a))
        } elseif ($el -lt 180) {
            $t = $el / 180.0; $ease = 1.0 - [Math]::Pow((1.0 - $t), 3)
            $tf.Opacity = $ease * 0.96; $tf.Top = $startY + [int](($targetY - $startY) * $ease)
        } elseif ($el -lt (180 + $durationMs)) {
            $tf.Opacity = 0.96; $tf.Top = $targetY
            $script:tp = ($el - 180) / [double]$durationMs
            $tf.Invalidate((New-Object System.Drawing.Rectangle(0, $h - 4, $w, 4)))
        } else { & $endFn }
    })
    $tf.Add_Shown({ Enable-FluentWindow $tf $light; $tm.Start() })
    [void]$tf.ShowDialog()
    $tm.Dispose(); $tf.Dispose()
}

$script:CurrentLangChoice = 'auto'
function T([string]$k) {
    $lk = if ($script:CurrentLangChoice -eq 'auto') { Get-SystemLangKey } else { $script:CurrentLangChoice }
    return $I18n[$lk][$k]
}

$workDir = $env:WORK_DIR
if ($workDir.Length -gt 3) { $workDir = $workDir.TrimEnd('\') }

$dirs = @(Get-ChildItem -LiteralPath $workDir -Directory | Sort-Object Name)
if ($dirs.Count -eq 0) {
    Show-FluentToast 'Info' (T 'Title') (T 'NoDirs') 2800
    exit
}

$isLight = Get-IsLightTheme
$bgWin      = if ($isLight) { [System.Drawing.Color]::FromArgb(243, 243, 243) } else { [System.Drawing.Color]::FromArgb(32, 32, 32) }
$bgCard     = if ($isLight) { [System.Drawing.Color]::FromArgb(255, 255, 255) } else { [System.Drawing.Color]::FromArgb(43, 43, 43) }
$cardBorder = if ($isLight) { [System.Drawing.Color]::FromArgb(229, 229, 229) } else { [System.Drawing.Color]::FromArgb(58, 58, 58) }
$fgText     = if ($isLight) { [System.Drawing.Color]::FromArgb(27, 27, 27) }    else { [System.Drawing.Color]::FromArgb(255, 255, 255) }
$fgMuted    = if ($isLight) { [System.Drawing.Color]::FromArgb(96, 96, 96) }    else { [System.Drawing.Color]::FromArgb(192, 192, 192) }
$accentBg   = if ($isLight) { [System.Drawing.Color]::FromArgb(0, 103, 192) }   else { [System.Drawing.Color]::FromArgb(76, 194, 255) }
$accentFg   = if ($isLight) { [System.Drawing.Color]::White }                   else { [System.Drawing.Color]::FromArgb(20, 20, 20) }
$secBg      = if ($isLight) { [System.Drawing.Color]::FromArgb(251, 251, 251) } else { [System.Drawing.Color]::FromArgb(52, 52, 52) }

$form = New-Object System.Windows.Forms.Form
$form.Size = New-Object System.Drawing.Size(520, 468)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$form.BackColor = $bgWin
$form.ForeColor = $fgText
$form.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.5)

$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 12, [System.Drawing.FontStyle]::Bold)
$lblTitle.ForeColor = $fgText
$lblTitle.Location = New-Object System.Drawing.Point(22, 16)
$lblTitle.Size = New-Object System.Drawing.Size(462, 26)
$form.Controls.Add($lblTitle)

$lblSub = New-Object System.Windows.Forms.Label
$lblSub.ForeColor = $fgMuted
$lblSub.Location = New-Object System.Drawing.Point(22, 44)
$lblSub.Size = New-Object System.Drawing.Size(462, 20)
$form.Controls.Add($lblSub)

$lblPath = New-Object System.Windows.Forms.Label
$lblPath.ForeColor = $fgMuted
$lblPath.Location = New-Object System.Drawing.Point(22, 68)
$lblPath.Size = New-Object System.Drawing.Size(462, 20)
$lblPath.AutoEllipsis = $true
$form.Controls.Add($lblPath)

$cardPanel = New-Object System.Windows.Forms.Panel
$cardPanel.Location = New-Object System.Drawing.Point(22, 94)
$cardPanel.Size = New-Object System.Drawing.Size(460, 224)
$cardPanel.BackColor = $bgCard
$cardPanel.Add_Paint({
    param($s, $e)
    $pen = New-Object System.Drawing.Pen($cardBorder, 1)
    $e.Graphics.DrawRectangle($pen, 0, 0, $s.Width - 1, $s.Height - 1)
    $pen.Dispose()
})
$form.Controls.Add($cardPanel)

$lblTip = New-Object System.Windows.Forms.Label
$lblTip.ForeColor = $fgText
$lblTip.Location = New-Object System.Drawing.Point(14, 10)
$lblTip.Size = New-Object System.Drawing.Size(432, 20)
$cardPanel.Controls.Add($lblTip)

$listBox = New-Object System.Windows.Forms.CheckedListBox
$listBox.BorderStyle = 'None'
$listBox.BackColor = $bgCard
$listBox.ForeColor = $fgText
$listBox.Location = New-Object System.Drawing.Point(14, 34)
$listBox.Size = New-Object System.Drawing.Size(432, 178)
$listBox.CheckOnClick = $true
$cardPanel.Controls.Add($listBox)

$lblSuffix = New-Object System.Windows.Forms.Label
$lblSuffix.ForeColor = $fgMuted
$lblSuffix.Location = New-Object System.Drawing.Point(22, 334)
$lblSuffix.Size = New-Object System.Drawing.Size(70, 24)
$form.Controls.Add($lblSuffix)

$txtSuffix = New-Object System.Windows.Forms.TextBox
$txtSuffix.BackColor = $bgCard
$txtSuffix.ForeColor = $fgText
$txtSuffix.BorderStyle = 'FixedSingle'
$txtSuffix.Location = New-Object System.Drawing.Point(94, 331)
$txtSuffix.Size = New-Object System.Drawing.Size(150, 24)
$form.Controls.Add($txtSuffix)

$btnSelectAll = New-Object System.Windows.Forms.Button
$btnSelectAll.FlatStyle = 'Flat'
$btnSelectAll.FlatAppearance.BorderSize = 1
$btnSelectAll.FlatAppearance.BorderColor = $cardBorder
$btnSelectAll.BackColor = $secBg
$btnSelectAll.ForeColor = $fgText
$btnSelectAll.Cursor = 'Hand'
$btnSelectAll.Location = New-Object System.Drawing.Point(370, 329)
$btnSelectAll.Size = New-Object System.Drawing.Size(112, 28)
$btnSelectAll.Add_Click({
    $allChecked = ($listBox.CheckedItems.Count -eq $listBox.Items.Count)
    for ($i = 0; $i -lt $listBox.Items.Count; $i++) { $listBox.SetItemChecked($i, -not $allChecked) }
})
$form.Controls.Add($btnSelectAll)

$lblLang = New-Object System.Windows.Forms.Label
$lblLang.ForeColor = $fgMuted
$lblLang.Location = New-Object System.Drawing.Point(22, 378)
$lblLang.Size = New-Object System.Drawing.Size(70, 24)
$form.Controls.Add($lblLang)

$cmbLang = New-Object System.Windows.Forms.ComboBox
$cmbLang.DropDownStyle = 'DropDownList'
$cmbLang.FlatStyle = 'Flat'
$cmbLang.BackColor = $bgCard
$cmbLang.ForeColor = $fgText
$cmbLang.Location = New-Object System.Drawing.Point(94, 374)
$cmbLang.Size = New-Object System.Drawing.Size(150, 26)
$langKeysList = @($LangNames.Keys)
foreach ($k in $langKeysList) { [void]$cmbLang.Items.Add($LangNames[$k]) }
$cmbLang.SelectedIndex = 0
$form.Controls.Add($cmbLang)

$btnRun = New-Object System.Windows.Forms.Button
$btnRun.FlatStyle = 'Flat'
$btnRun.FlatAppearance.BorderSize = 0
$btnRun.BackColor = $accentBg
$btnRun.ForeColor = $accentFg
$btnRun.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.2, [System.Drawing.FontStyle]::Bold)
$btnRun.Cursor = 'Hand'
$btnRun.Location = New-Object System.Drawing.Point(270, 370)
$btnRun.Size = New-Object System.Drawing.Size(120, 36)
$form.AcceptButton = $btnRun
$form.Controls.Add($btnRun)

$btnCancel = New-Object System.Windows.Forms.Button
$btnCancel.FlatStyle = 'Flat'
$btnCancel.FlatAppearance.BorderSize = 1
$btnCancel.FlatAppearance.BorderColor = $cardBorder
$btnCancel.BackColor = $secBg
$btnCancel.ForeColor = $fgText
$btnCancel.Cursor = 'Hand'
$btnCancel.Location = New-Object System.Drawing.Point(398, 370)
$btnCancel.Size = New-Object System.Drawing.Size(84, 36)
$btnCancel.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
$form.CancelButton = $btnCancel
$form.Controls.Add($btnCancel)

$applyLang = {
    $form.Text = T 'Title'
    $lblTitle.Text = T 'Title'
    $lblSub.Text = T 'Sub'
    $lblPath.Text = (T 'CurDir') -f $workDir
    $lblTip.Text = T 'Tip'
    $lblSuffix.Text = T 'SuffixLbl'
    $lblLang.Text = T 'LangLbl'
    $btnSelectAll.Text = T 'Toggle'
    $btnRun.Text = T 'Start'
    $btnCancel.Text = T 'Cancel'
    $defSuf = T 'DefSuffix'
    $txtSuffix.Text = $defSuf
    $listBox.Items.Clear()
    foreach ($d in $dirs) {
        [void]$listBox.Items.Add($d.Name, (-not $d.Name.EndsWith($defSuf)))
    }
}

$cmbLang.Add_SelectedIndexChanged({
    $script:CurrentLangChoice = $langKeysList[$cmbLang.SelectedIndex]
    & $applyLang
})
& $applyLang

$btnRun.Add_Click({
    $suffix = $txtSuffix.Text.Trim()
    if ([string]::IsNullOrEmpty($suffix)) {
        Show-FluentToast 'Warning' (T 'Title') (T 'EmptySuf') 2800; return
    }
    if ($suffix.IndexOfAny([System.IO.Path]::GetInvalidFileNameChars()) -ge 0) {
        Show-FluentToast 'Warning' (T 'Title') (T 'BadSuf') 2800; return
    }
    if ($listBox.CheckedItems.Count -eq 0) {
        Show-FluentToast 'Info' (T 'Title') (T 'NoneSel') 2600; return
    }

    $btnRun.Enabled = $false
    $btnRun.Text = T 'Copying'
    $form.Refresh()

    $ok = 0
    $notes = New-Object System.Collections.Generic.List[string]
    $fails = 0

    foreach ($name in $listBox.CheckedItems) {
        $src = Join-Path -Path $workDir -ChildPath $name
        $dstName = "$name$suffix"
        $dst = Join-Path -Path $workDir -ChildPath $dstName
        if (Test-Path -LiteralPath $dst) {
            $notes.Add("$dstName ($(T 'SkipTag'))")
            continue
        }
        & robocopy $src $dst /E /XF * /R:1 /W:1 /NFL /NDL /NJH /NJS /NC /NS /NP | Out-Null
        if ($LASTEXITCODE -lt 8) { $ok++; $notes.Add($dstName) } else { $fails++; $notes.Add($name) }
    }

    $form.Hide()
    $bodyText = if ($notes.Count -le 2) { $notes -join "`n" } else { ($notes[0..1] -join "`n") + " (+" + ($notes.Count - 2) + ")" }
    if ($fails -gt 0) {
        Show-FluentToast 'Warning' ((T 'FailTitle') -f $ok, $fails) $bodyText 3400
    } else {
        Show-FluentToast 'Success' ((T 'OkTitle') -f $ok) $bodyText 2800
    }
    $form.Close()
})

$form.Add_Shown({ Enable-FluentWindow $form $isLight; $form.Activate() })
[void]$form.ShowDialog()
