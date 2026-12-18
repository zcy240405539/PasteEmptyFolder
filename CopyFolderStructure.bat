@echo off
set "BAT_PATH=%~f0"
set "WORK_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$b=[System.IO.File]::ReadAllBytes($env:BAT_PATH);$u=New-Object System.Text.UTF8Encoding($false,$true);try{$s=$u.GetString($b)}catch{$s=[System.Text.Encoding]::Default.GetString($b)};$c=($s -split '\r?\n'|Select-Object -Skip 5)-join [Environment]::NewLine;Invoke-Expression $c"
exit /b
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$I18n = @{
    'en'      = @{ Title = 'Copy Folder Structure (Directories Only)'; NoDirs = "No subfolders found in the current directory:`n{0}"; CurDir = 'Current folder: {0}'; Tip = 'Select folders to duplicate structure only (all checked by default):'; SuffixLbl = 'New folder suffix:'; DefSuffix = '_EmptyDirs'; Toggle = 'Toggle All'; Start = 'Start Copy'; Copying = 'Copying...'; Cancel = 'Cancel'; Notice = 'Notice'; Done = 'Completed'; EmptySuf = 'Suffix cannot be empty.'; BadSuf = 'Suffix contains invalid filename characters.'; NoneSel = 'Please select at least one folder.'; Exists = '{0} (already exists)'; Failed = '{0} (exit code {1})'; Res = "Done!`nCreated folder structures: {0}"; SkipHdr = "`n`nSkipped:`n- "; FailHdr = "`n`nFailed:`n- " }
    'zh-Hans' = @{ Title = '复制文件夹结构（仅目录，不复制文件）'; NoDirs = "当前目录下没有子文件夹：`n{0}"; CurDir = '当前目录：{0}'; Tip = '请选择要复制目录结构的文件夹（默认全选）：'; SuffixLbl = '新文件夹后缀：'; DefSuffix = '_仅目录'; Toggle = '全选/反选'; Start = '开始复制'; Copying = '处理中...'; Cancel = '取消'; Notice = '提示'; Done = '完成'; EmptySuf = '后缀不能为空。'; BadSuf = '后缀包含非法文件名字符。'; NoneSel = '请至少选择一个文件夹。'; Exists = '{0}（已存在）'; Failed = '{0}（退出码 {1}）'; Res = "完成！`n已新建目录结构：{0} 个"; SkipHdr = "`n`n已跳过：`n- "; FailHdr = "`n`n失败：`n- " }
    'zh-Hant' = @{ Title = '複製資料夾結構（僅目錄，不複製檔案）'; NoDirs = "目前目錄下沒有子資料夾：`n{0}"; CurDir = '目前目錄：{0}'; Tip = '請選擇要複製目錄結構的資料夾（預設全選）：'; SuffixLbl = '新資料夾後綴：'; DefSuffix = '_僅目錄'; Toggle = '全選/反選'; Start = '開始複製'; Copying = '處理中...'; Cancel = '取消'; Notice = '提示'; Done = '完成'; EmptySuf = '後綴不可為空。'; BadSuf = '後綴包含無效字元。'; NoneSel = '請至少選擇一個資料夾。'; Exists = '{0}（已存在）'; Failed = '{0}（結束代碼 {1}）'; Res = "完成！`n已建立目錄結構：{0} 個"; SkipHdr = "`n`n已略過：`n- "; FailHdr = "`n`n失敗：`n- " }
    'ja'      = @{ Title = 'フォルダ構造をコピー（ディレクトリのみ）'; NoDirs = "現在のフォルダにサブフォルダがありません：`n{0}"; CurDir = '現在のフォルダ：{0}'; Tip = '構造のみを複製するフォルダを選択（既定で全選択）：'; SuffixLbl = '接尾辞：'; DefSuffix = '_EmptyDirs'; Toggle = 'すべて選択/解除'; Start = 'コピー開始'; Copying = '処理中...'; Cancel = 'キャンセル'; Notice = '通知'; Done = '完了'; EmptySuf = '接尾辞は空にできません。'; BadSuf = 'ファイル名に使えない文字が含まれています。'; NoneSel = '少なくとも1つのフォルダを選択してください。'; Exists = '{0}（既存）'; Failed = '{0}（終了コード {1}）'; Res = "完了！`n作成された構造：{0} 件"; SkipHdr = "`n`nスキップ：`n- "; FailHdr = "`n`n失敗：`n- " }
    'ko'      = @{ Title = '폴더 구조 복사 (디렉터리만)'; NoDirs = "현재 폴더에 하위 폴더가 없습니다:`n{0}"; CurDir = '현재 폴더: {0}'; Tip = '구조만 복제할 폴더 선택(기본 전체 선택):'; SuffixLbl = '새 폴더 접미사:'; DefSuffix = '_EmptyDirs'; Toggle = '전체 선택/해제'; Start = '복사 시작'; Copying = '복사 중...'; Cancel = '취소'; Notice = '알림'; Done = '완료'; EmptySuf = '접미사는 비워 둘 수 없습니다.'; BadSuf = '잘못된 파일 이름 문자가 포함되어 있습니다.'; NoneSel = '최소 한 개의 폴더를 선택하세요.'; Exists = '{0} (이미 존재)'; Failed = '{0} (종료 코드 {1})'; Res = "완료!`n생성된 폴더 구조: {0}"; SkipHdr = "`n`n건너뜀:`n- "; FailHdr = "`n`n실패:`n- " }
    'es'      = @{ Title = 'Copiar estructura de carpetas (solo directorios)'; NoDirs = "No hay subcarpetas en el directorio actual:`n{0}"; CurDir = 'Carpeta actual: {0}'; Tip = 'Selecciona las carpetas a duplicar (todas marcadas):'; SuffixLbl = 'Sufijo nuevo:'; DefSuffix = '_EmptyDirs'; Toggle = 'Invertir'; Start = 'Copiar'; Copying = 'Copiando...'; Cancel = 'Cancelar'; Notice = 'Aviso'; Done = 'Completado'; EmptySuf = 'El sufijo no puede estar vacío.'; BadSuf = 'El sufijo contiene caracteres no válidos.'; NoneSel = 'Selecciona al menos una carpeta.'; Exists = '{0} (ya existe)'; Failed = '{0} (código {1})'; Res = "¡Listo!`nEstructuras creadas: {0}"; SkipHdr = "`n`nOmitidas:`n- "; FailHdr = "`n`nErrores:`n- " }
    'fr'      = @{ Title = 'Copier l''arborescence (dossiers uniquement)'; NoDirs = "Aucun sous-dossier dans le répertoire actuel :`n{0}"; CurDir = 'Dossier actuel : {0}'; Tip = 'Sélectionnez les dossiers à dupliquer :'; SuffixLbl = 'Suffixe :'; DefSuffix = '_EmptyDirs'; Toggle = 'Tout cocher'; Start = 'Copier'; Copying = 'Copie...'; Cancel = 'Annuler'; Notice = 'Avis'; Done = 'Terminé'; EmptySuf = 'Le suffixe ne peut pas être vide.'; BadSuf = 'Caractères invalides dans le suffixe.'; NoneSel = 'Sélectionnez au moins un dossier.'; Exists = '{0} (existe déjà)'; Failed = '{0} (code {1})'; Res = "Terminé !`nStructures créées : {0}"; SkipHdr = "`n`nIgnorés :`n- "; FailHdr = "`n`nÉchecs :`n- " }
    'de'      = @{ Title = 'Ordnerstruktur kopieren (nur Verzeichnisse)'; NoDirs = "Keine Unterordner im aktuellen Verzeichnis:`n{0}"; CurDir = 'Aktueller Ordner: {0}'; Tip = 'Zu duplizierende Ordner wählen:'; SuffixLbl = 'Suffix:'; DefSuffix = '_EmptyDirs'; Toggle = 'Alle umschalten'; Start = 'Kopieren'; Copying = 'Kopiere...'; Cancel = 'Abbrechen'; Notice = 'Hinweis'; Done = 'Fertig'; EmptySuf = 'Suffix darf nicht leer sein.'; BadSuf = 'Ungültige Dateinamenzeichen im Suffix.'; NoneSel = 'Bitte mindestens einen Ordner wählen.'; Exists = '{0} (existiert bereits)'; Failed = '{0} (Exitcode {1})'; Res = "Fertig!`nErstellte Strukturen: {0}"; SkipHdr = "`n`nÜbersprungen:`n- "; FailHdr = "`n`nFehler:`n- " }
    'pt'      = @{ Title = 'Copiar estrutura de pastas (apenas diretórios)'; NoDirs = "Nenhuma subpasta no diretório atual:`n{0}"; CurDir = 'Pasta atual: {0}'; Tip = 'Selecione as pastas para duplicar a estrutura:'; SuffixLbl = 'Sufixo:'; DefSuffix = '_EmptyDirs'; Toggle = 'Alternar tudo'; Start = 'Copiar'; Copying = 'Copiando...'; Cancel = 'Cancelar'; Notice = 'Aviso'; Done = 'Concluído'; EmptySuf = 'O sufixo não pode estar vazio.'; BadSuf = 'O sufixo contém caracteres inválidos.'; NoneSel = 'Selecione pelo menos uma pasta.'; Exists = '{0} (já existe)'; Failed = '{0} (código {1})'; Res = "Concluído!`nEstruturas criadas: {0}"; SkipHdr = "`n`nIgnoradas:`n- "; FailHdr = "`n`nFalhas:`n- " }
    'ru'      = @{ Title = 'Копировать структуру папок (без файлов)'; NoDirs = "В текущей папке нет подпапок:`n{0}"; CurDir = 'Текущая папка: {0}'; Tip = 'Выберите папки для копирования структуры:'; SuffixLbl = 'Суффикс:'; DefSuffix = '_EmptyDirs'; Toggle = 'Выбрать все'; Start = 'Копировать'; Copying = 'Копирование...'; Cancel = 'Отмена'; Notice = 'Уведомление'; Done = 'Готово'; EmptySuf = 'Суффикс не может быть пустым.'; BadSuf = 'Недопустимые символы в суффиксе.'; NoneSel = 'Выберите хотя бы одну папку.'; Exists = '{0} (уже существует)'; Failed = '{0} (код {1})'; Res = "Готово!`nСоздано структур: {0}"; SkipHdr = "`n`nПропущено:`n- "; FailHdr = "`n`nОшибки:`n- " }
    'it'      = @{ Title = 'Copia struttura cartelle (solo directory)'; NoDirs = "Nessuna sottocartella nella directory corrente:`n{0}"; CurDir = 'Cartella corrente: {0}'; Tip = 'Seleziona le cartelle da duplicare:'; SuffixLbl = 'Suffisso:'; DefSuffix = '_EmptyDirs'; Toggle = 'Seleziona tutto'; Start = 'Avvia copia'; Copying = 'Copia...'; Cancel = 'Annulla'; Notice = 'Avviso'; Done = 'Completato'; EmptySuf = 'Il suffisso non può essere vuoto.'; BadSuf = 'Caratteri non validi nel suffisso.'; NoneSel = 'Seleziona almeno una cartella.'; Exists = '{0} (esiste già)'; Failed = '{0} (codice {1})'; Res = "Fatto!`nStrutture create: {0}"; SkipHdr = "`n`nIgnorate:`n- "; FailHdr = "`n`nErrori:`n- " }
    'nl'      = @{ Title = 'Mappenstructuur kopiëren (alleen mappen)'; NoDirs = "Geen submappen gevonden in:`n{0}"; CurDir = 'Huidige map: {0}'; Tip = 'Selecteer mappen om structuur te kopiëren:'; SuffixLbl = 'Achtervoegsel:'; DefSuffix = '_EmptyDirs'; Toggle = 'Alles wisselen'; Start = 'Kopiëren'; Copying = 'Bezig...'; Cancel = 'Annuleren'; Notice = 'Melding'; Done = 'Voltooid'; EmptySuf = 'Achtervoegsel mag niet leeg zijn.'; BadSuf = 'Ongeldige tekens in achtervoegsel.'; NoneSel = 'Selecteer minstens één map.'; Exists = '{0} (bestaat al)'; Failed = '{0} (exitcode {1})'; Res = "Klaar!`nAangemaakte structuren: {0}"; SkipHdr = "`n`nOvergeslagen:`n- "; FailHdr = "`n`nMislukt:`n- " }
    'pl'      = @{ Title = 'Kopiuj strukturę folderów (tylko katalogi)'; NoDirs = "Brak podfolderów w bieżącym katalogu:`n{0}"; CurDir = 'Bieżący folder: {0}'; Tip = 'Wybierz foldery do powielenia struktury:'; SuffixLbl = 'Przyrostek:'; DefSuffix = '_EmptyDirs'; Toggle = 'Zaznacz wszystko'; Start = 'Kopiuj'; Copying = 'Kopiowanie...'; Cancel = 'Anuluj'; Notice = 'Informacja'; Done = 'Gotowe'; EmptySuf = 'Przyrostek nie może być pusty.'; BadSuf = 'Nieprawidłowe znaki w przyrostku.'; NoneSel = 'Wybierz co najmniej jeden folder.'; Exists = '{0} (już istnieje)'; Failed = '{0} (kod {1})'; Res = "Gotowe!`nUtworzono struktur: {0}"; SkipHdr = "`n`nPominięto:`n- "; FailHdr = "`n`nBłędy:`n- " }
    'tr'      = @{ Title = 'Klasör Yapısını Kopyala (Yalnızca Dizinler)'; NoDirs = "Geçerli dizinde alt klasör bulunamadı:`n{0}"; CurDir = 'Geçerli klasör: {0}'; Tip = 'Yapısı kopyalanacak klasörleri seçin:'; SuffixLbl = 'Yeni sonek:'; DefSuffix = '_EmptyDirs'; Toggle = 'Tümünü Seç'; Start = 'Kopyala'; Copying = 'Kopyalanıyor...'; Cancel = 'İptal'; Notice = 'Bilgi'; Done = 'Tamamlandı'; EmptySuf = 'Sonek boş olamaz.'; BadSuf = 'Geçersiz dosya adı karakterleri içeriyor.'; NoneSel = 'En az bir klasör seçin.'; Exists = '{0} (zaten var)'; Failed = '{0} (çıkış kodu {1})'; Res = "Tamamlandı!`nOluşturulan yapı: {0}"; SkipHdr = "`n`nAtlanan:`n- "; FailHdr = "`n`nHatalar:`n- " }
    'ar'      = @{ Title = 'نسخ بنية المجلدات (مجلدات فقط)'; NoDirs = "لم يتم العثور على مجلدات فرعية في:`n{0}"; CurDir = 'المجلد الحالي: {0}'; Tip = 'حدد المجلدات لنسخ بنيتها فقط:'; SuffixLbl = 'اللاحقة الجديدة:'; DefSuffix = '_EmptyDirs'; Toggle = 'تحديد الكل'; Start = 'بدء النسخ'; Copying = 'جارٍ النسخ...'; Cancel = 'إلغاء'; Notice = 'تنبيه'; Done = 'تم'; EmptySuf = 'لا يمكن ترك اللاحقة فارغة.'; BadSuf = 'اللاحقة تحتوي على أحرف غير صالحة.'; NoneSel = 'يرجى تحديد مجلد واحد على الأقل.'; Exists = '{0} (موجود مسبقاً)'; Failed = '{0} (رمز {1})'; Res = "تم!`nتم إنشاء بنية مجلدات: {0}"; SkipHdr = "`n`nتم التخطي:`n- "; FailHdr = "`n`nفشل:`n- " }
    'vi'      = @{ Title = 'Sao chép cấu trúc thư mục (chỉ thư mục)'; NoDirs = "Không có thư mục con nào trong:`n{0}"; CurDir = 'Thư mục hiện tại: {0}'; Tip = 'Chọn thư mục để sao chép cấu trúc:'; SuffixLbl = 'Hậu tố mới:'; DefSuffix = '_EmptyDirs'; Toggle = 'Chọn tất cả'; Start = 'Bắt đầu'; Copying = 'Đang chép...'; Cancel = 'Hủy'; Notice = 'Thông báo'; Done = 'Hoàn tất'; EmptySuf = 'Hậu tố không được để trống.'; BadSuf = 'Hậu tố chứa ký tự không hợp lệ.'; NoneSel = 'Vui lòng chọn ít nhất một thư mục.'; Exists = '{0} (đã tồn tại)'; Failed = '{0} (mã {1})'; Res = "Hoàn tất!`nĐã tạo cấu trúc: {0}"; SkipHdr = "`n`nĐã bỏ qua:`n- "; FailHdr = "`n`nLỗi:`n- " }
    'th'      = @{ Title = 'คัดลอกโครงสร้างโฟลเดอร์ (เฉพาะโฟลเดอร์)'; NoDirs = "ไม่พบโฟลเดอร์ย่อยใน:`n{0}"; CurDir = 'โฟลเดอร์ปัจจุบัน: {0}'; Tip = 'เลือกโฟลเดอร์ที่ต้องการคัดลอกโครงสร้าง:'; SuffixLbl = 'คำต่อท้าย:'; DefSuffix = '_EmptyDirs'; Toggle = 'เลือกทั้งหมด'; Start = 'เริ่มคัดลอก'; Copying = 'กำลังทำ...'; Cancel = 'ยกเลิก'; Notice = 'แจ้งเตือน'; Done = 'เสร็จสิ้น'; EmptySuf = 'คำต่อท้ายต้องไม่ว่างเปล่า'; BadSuf = 'มีอักขระที่ไม่ถูกต้องในชื่อไฟล์'; NoneSel = 'โปรดเลือกอย่างน้อย 1 โฟลเดอร์'; Exists = '{0} (มีอยู่แล้ว)'; Failed = '{0} (รหัส {1})'; Res = "เสร็จสิ้น!`nสร้างโครงสร้างแล้ว: {0}"; SkipHdr = "`n`nข้าม:`n- "; FailHdr = "`n`nล้มเหลว:`n- " }
    'id'      = @{ Title = 'Salin Struktur Folder (Hanya Direktori)'; NoDirs = "Tidak ada subfolder di direktori saat ini:`n{0}"; CurDir = 'Folder saat ini: {0}'; Tip = 'Pilih folder untuk menduplikasi strukturnya:'; SuffixLbl = 'Akhiran baru:'; DefSuffix = '_EmptyDirs'; Toggle = 'Pilih Semua'; Start = 'Mulai Salin'; Copying = 'Menyalin...'; Cancel = 'Batal'; Notice = 'Info'; Done = 'Selesai'; EmptySuf = 'Akhiran tidak boleh kosong.'; BadSuf = 'Akhiran mengandung karakter tidak valid.'; NoneSel = 'Pilih minimal satu folder.'; Exists = '{0} (sudah ada)'; Failed = '{0} (kode {1})'; Res = "Selesai!`nStruktur dibuat: {0}"; SkipHdr = "`n`nDilewati:`n- "; FailHdr = "`n`nGagal:`n- " }
    'uk'      = @{ Title = 'Копіювати структуру тек (без файлів)'; NoDirs = "У поточній теці немає підтек:`n{0}"; CurDir = 'Поточна тека: {0}'; Tip = 'Виберіть теки для копіювання структури:'; SuffixLbl = 'Суфікс:'; DefSuffix = '_EmptyDirs'; Toggle = 'Вибрати всі'; Start = 'Копіювати'; Copying = 'Копіювання...'; Cancel = 'Скасувати'; Notice = 'Сповіщення'; Done = 'Готово'; EmptySuf = 'Суфікс не може бути порожнім.'; BadSuf = 'Недійсні символи у суфіксі.'; NoneSel = 'Виберіть принаймні одну теку.'; Exists = '{0} (вже існує)'; Failed = '{0} (код {1})'; Res = "Готово!`nСтворено структур: {0}"; SkipHdr = "`n`nПропущено:`n- "; FailHdr = "`n`nПомилки:`n- " }
    'hi'      = @{ Title = 'फ़ोल्डर संरचना कॉपी करें (केवल डायरेक्टरी)'; NoDirs = "वर्तमान फ़ोल्डर में कोई सबफ़ोल्डर नहीं मिला:`n{0}"; CurDir = 'वर्तमान फ़ोल्डर: {0}'; Tip = 'संरचना कॉपी करने के लिए फ़ोल्डर चुनें:'; SuffixLbl = 'नया प्रत्यय:'; DefSuffix = '_EmptyDirs'; Toggle = 'सभी चुनें'; Start = 'कॉपी शुरू करें'; Copying = 'कॉपी हो रहा है...'; Cancel = 'रद्द करें'; Notice = 'सूचना'; Done = 'पूर्ण'; EmptySuf = 'प्रत्यय खाली नहीं हो सकता।'; BadSuf = 'अमान्य फ़ाइल नाम वर्ण।'; NoneSel = 'कम से कम एक फ़ोल्डर चुनें।'; Exists = '{0} (पहले से मौजूद)'; Failed = '{0} (कोड {1})'; Res = "पूर्ण!`nनिर्मित संरचनाएं: {0}"; SkipHdr = "`n`nछोड़ा गया:`n- "; FailHdr = "`n`nविफल:`n- " }
}

$c = [System.Globalization.CultureInfo]::CurrentUICulture
$lk = if ($c.Name -match '^zh-(TW|HK|MO|Hant)') { 'zh-Hant' } elseif ($c.Name -match '^zh') { 'zh-Hans' } else { $two = $c.TwoLetterISOLanguageName.ToLowerInvariant(); if ($I18n.ContainsKey($two)) { $two } else { 'en' } }
$L = $I18n[$lk]

$workDir = $env:WORK_DIR
if ($workDir.Length -gt 3) { $workDir = $workDir.TrimEnd('\') }

$dirs = @(Get-ChildItem -LiteralPath $workDir -Directory | Sort-Object Name)
if ($dirs.Count -eq 0) {
    [System.Windows.Forms.MessageBox]::Show(($L.NoDirs -f $workDir), $L.Title, 'OK', 'Information') | Out-Null
    exit
}

$form = New-Object System.Windows.Forms.Form
$form.Text = $L.Title
$form.Size = New-Object System.Drawing.Size(480, 400)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$form.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.5)

$lblPath = New-Object System.Windows.Forms.Label
$lblPath.Text = $L.CurDir -f $workDir
$lblPath.Location = New-Object System.Drawing.Point(16, 14)
$lblPath.Size = New-Object System.Drawing.Size(435, 22)
$lblPath.AutoEllipsis = $true
$form.Controls.Add($lblPath)

$lblTip = New-Object System.Windows.Forms.Label
$lblTip.Text = $L.Tip
$lblTip.Location = New-Object System.Drawing.Point(16, 40)
$lblTip.Size = New-Object System.Drawing.Size(435, 20)
$form.Controls.Add($lblTip)

$listBox = New-Object System.Windows.Forms.CheckedListBox
$listBox.Location = New-Object System.Drawing.Point(16, 64)
$listBox.Size = New-Object System.Drawing.Size(432, 195)
$listBox.CheckOnClick = $true
foreach ($d in $dirs) {
    $checked = -not $d.Name.EndsWith($L.DefSuffix)
    [void]$listBox.Items.Add($d.Name, $checked)
}
$form.Controls.Add($listBox)

$lblSuffix = New-Object System.Windows.Forms.Label
$lblSuffix.Text = $L.SuffixLbl
$lblSuffix.Location = New-Object System.Drawing.Point(16, 274)
$lblSuffix.Size = New-Object System.Drawing.Size(115, 24)
$form.Controls.Add($lblSuffix)

$txtSuffix = New-Object System.Windows.Forms.TextBox
$txtSuffix.Text = $L.DefSuffix
$txtSuffix.Location = New-Object System.Drawing.Point(132, 271)
$txtSuffix.Size = New-Object System.Drawing.Size(160, 24)
$form.Controls.Add($txtSuffix)

$btnSelectAll = New-Object System.Windows.Forms.Button
$btnSelectAll.Text = $L.Toggle
$btnSelectAll.Location = New-Object System.Drawing.Point(348, 270)
$btnSelectAll.Size = New-Object System.Drawing.Size(100, 26)
$btnSelectAll.Add_Click({
    $allChecked = ($listBox.CheckedItems.Count -eq $listBox.Items.Count)
    for ($i = 0; $i -lt $listBox.Items.Count; $i++) { $listBox.SetItemChecked($i, -not $allChecked) }
})
$form.Controls.Add($btnSelectAll)

$btnRun = New-Object System.Windows.Forms.Button
$btnRun.Text = $L.Start
$btnRun.Location = New-Object System.Drawing.Point(258, 315)
$btnRun.Size = New-Object System.Drawing.Size(90, 32)
$form.AcceptButton = $btnRun
$form.Controls.Add($btnRun)

$btnCancel = New-Object System.Windows.Forms.Button
$btnCancel.Text = $L.Cancel
$btnCancel.Location = New-Object System.Drawing.Point(358, 315)
$btnCancel.Size = New-Object System.Drawing.Size(90, 32)
$btnCancel.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
$form.CancelButton = $btnCancel
$form.Controls.Add($btnCancel)

$btnRun.Add_Click({
    $suffix = $txtSuffix.Text.Trim()
    if ([string]::IsNullOrEmpty($suffix)) {
        [System.Windows.Forms.MessageBox]::Show($L.EmptySuf, $L.Notice, 'OK', 'Warning') | Out-Null
        return
    }
    if ($suffix.IndexOfAny([System.IO.Path]::GetInvalidFileNameChars()) -ge 0) {
        [System.Windows.Forms.MessageBox]::Show($L.BadSuf, $L.Notice, 'OK', 'Warning') | Out-Null
        return
    }
    if ($listBox.CheckedItems.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show($L.NoneSel, $L.Notice, 'OK', 'Warning') | Out-Null
        return
    }

    $btnRun.Enabled = $false
    $btnRun.Text = $L.Copying
    $form.Refresh()

    $ok = 0
    $skipped = New-Object System.Collections.Generic.List[string]
    $failed = New-Object System.Collections.Generic.List[string]

    foreach ($name in $listBox.CheckedItems) {
        $src = Join-Path -Path $workDir -ChildPath $name
        $dstName = "$name$suffix"
        $dst = Join-Path -Path $workDir -ChildPath $dstName

        if (Test-Path -LiteralPath $dst) {
            $skipped.Add(($L.Exists -f $dstName))
            continue
        }

        & robocopy $src $dst /E /XF * /R:1 /W:1 /NFL /NDL /NJH /NJS /NC /NS /NP | Out-Null
        if ($LASTEXITCODE -lt 8) { $ok++ } else { $failed.Add(($L.Failed -f $name, $LASTEXITCODE)) }
    }

    $msg = $L.Res -f $ok
    if ($skipped.Count -gt 0) { $msg += $L.SkipHdr + ($skipped -join "`n- ") }
    if ($failed.Count -gt 0) { $msg += $L.FailHdr + ($failed -join "`n- ") }

    [System.Windows.Forms.MessageBox]::Show($msg, $L.Done, 'OK', 'Information') | Out-Null
    $form.Close()
})

$form.Add_Shown({ $form.Activate() })
[void]$form.ShowDialog()
