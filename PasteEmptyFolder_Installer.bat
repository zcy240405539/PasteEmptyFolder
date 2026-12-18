@echo off
set "BAT_PATH=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$b=[System.IO.File]::ReadAllBytes($env:BAT_PATH);$u=New-Object System.Text.UTF8Encoding($false,$true);try{$s=$u.GetString($b)}catch{$s=[System.Text.Encoding]::Default.GetString($b)};$c=($s -split '\r?\n'|Select-Object -Skip 4)-join [Environment]::NewLine;Invoke-Expression $c"
exit /b
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$I18n = @{
    'en' = @{
        MenuName        = 'Paste Empty Folder'
        WinTitle        = 'Paste Empty Folder - Context Menu Installer'
        Header          = 'Add "Paste Empty Folder" to Explorer Context Menu'
        Desc            = 'Copy (Ctrl+C) one or more folders, then right-click and choose "Paste Empty Folder" to paste only the directory tree without files.'
        OptGroup        = 'Installation Options'
        ChkBg           = 'Folder background menu (paste inside open folder)'
        ChkDir          = 'Folder icon menu (paste into selected folder)'
        ChkDesk         = 'Desktop background menu'
        ChkPopup        = 'Show completion popup after pasting'
        LangLabel       = 'Language:'
        BtnInstall      = 'Install / Update'
        BtnUninstall    = 'Uninstall'
        BtnClose        = 'Close'
        StatusInstalled = 'Status: Installed ({0})'
        StatusNotInst   = 'Status: Not installed'
        SelectOneLoc    = 'Please select at least one context menu location.'
        InstalledMsg    = "Installation succeeded!`n`nHow to use:`n1. Select folder(s) and press Ctrl+C;`n2. Right-click inside a target folder (or on a folder icon) and click [{0}].`n`nNote: On Windows 11, hold Shift + Right-Click or click [Show more options]."
        ConfirmUninst   = 'Remove the context menu entry and delete installed files?'
        UninstalledMsg  = 'Uninstalled successfully!'
        InstallFail     = 'Installation failed: {0}'
        UninstallFail   = 'Uninstall failed: {0}'
        Notice          = 'Notice'
        Error           = 'Error'
        Done            = 'Completed'
        NoTarget        = 'Target folder path was not provided.'
        InvalidTarget   = 'Invalid target path: {0}'
        TargetMissing   = 'Target folder does not exist: {0}'
        NoClipDrop      = "No copied folders found in the clipboard.`nPlease select folder(s) and press Ctrl+C first."
        NoClipFolders   = 'No folders found in the clipboard (only files appear to be copied).'
        CopySuffix      = ' - Copy'
        ErrDriveRoot    = '{0} (copying an entire drive root is not supported)'
        ErrSubfolder    = '{0} (cannot paste a folder into its own subfolder)'
        ErrRobocopy     = '{0} (robocopy exit code {1})'
        PastePartial    = "Created {0} empty folder structure(s):`n{1}`n`nSome folders failed:`n{2}"
        PasteFail       = "Some folders failed to paste:`n{0}"
        PasteSuccess    = "Successfully pasted {0} empty folder structure(s):`n{1}"
        ToastOkFmt      = 'Pasted {0} folder structure(s)'
        ToastFailFmt    = 'Failed to paste {0} folder(s)'
        ToastPartialFmt = 'Pasted {0}, failed {1}'
    }
    'zh-Hans' = @{
        MenuName        = '粘贴空文件夹'
        WinTitle        = '粘贴空文件夹 - 右键菜单安装程序'
        Header          = '为资源管理器添加【粘贴空文件夹】右键菜单'
        Desc            = '先选中文件夹并复制(Ctrl+C)，再右键点击【粘贴空文件夹】，即可只粘贴目录结构（不复制内部文件）。'
        OptGroup        = '安装选项'
        ChkBg           = '文件夹空白处右键菜单（进入目标文件夹后粘贴）'
        ChkDir          = '文件夹图标上右键菜单（直接粘贴到选中的文件夹内）'
        ChkDesk         = '桌面空白处右键菜单'
        ChkPopup        = '粘贴完成后弹出结果提示框'
        LangLabel       = '界面语言：'
        BtnInstall      = '安装 / 更新'
        BtnUninstall    = '卸载'
        BtnClose        = '关闭'
        StatusInstalled = '当前状态：已安装（{0}）'
        StatusNotInst   = '当前状态：未安装'
        SelectOneLoc    = '请至少勾选一个右键菜单位置。'
        InstalledMsg    = "安装成功！`n`n使用方法：`n1. 选中一个或多个文件夹并按 Ctrl+C；`n2. 在目标文件夹空白处（或文件夹图标上）右键点击【{0}】。`n`n提示：Windows 11 可按 Shift + 右键，或点击 [显示更多选项] 查看。"
        ConfirmUninst   = '确定要卸载右键菜单并清理安装目录吗？'
        UninstalledMsg  = '已成功卸载！'
        InstallFail     = '安装失败：{0}'
        UninstallFail   = '卸载失败：{0}'
        Notice          = '提示'
        Error           = '错误'
        Done            = '完成'
        NoTarget        = '未获取到目标文件夹路径。'
        InvalidTarget   = '目标路径无效：{0}'
        TargetMissing   = '目标文件夹不存在：{0}'
        NoClipDrop      = "剪贴板中没有复制的文件夹。`n请先选中文件夹并按 Ctrl+C 复制。"
        NoClipFolders   = '剪贴板中没有文件夹（当前复制的可能是文件而非文件夹）。'
        CopySuffix      = ' - 副本'
        ErrDriveRoot    = '{0}（不支持直接复制整个磁盘根目录）'
        ErrSubfolder    = '{0}（不能粘贴到其自身子文件夹内）'
        ErrRobocopy     = '{0}（robocopy 退出码 {1}）'
        PastePartial    = "已成功创建 {0} 个空目录结构：`n{1}`n`n部分文件夹粘贴失败：`n{2}"
        PasteFail       = "部分文件夹粘贴失败：`n{0}"
        PasteSuccess    = "已成功粘贴 {0} 个文件夹的目录结构：`n{1}"
        ToastOkFmt      = '已粘贴 {0} 个空文件夹结构'
        ToastFailFmt    = '有 {0} 个文件夹粘贴失败'
        ToastPartialFmt = '成功 {0} 个，失败 {1} 个'
    }
    'zh-Hant' = @{
        MenuName        = '貼上空資料夾'
        WinTitle        = '貼上空資料夾 - 右鍵選單安裝程式'
        Header          = '為檔案總管新增【貼上空資料夾】右鍵選單'
        Desc            = '先選取資料夾並複製(Ctrl+C)，再按右鍵選擇【貼上空資料夾】，即可只貼上目錄結構（不複製檔案）。'
        OptGroup        = '安裝選項'
        ChkBg           = '資料夾空白處右鍵選單（進入目標資料夾後貼上）'
        ChkDir          = '資料夾圖示上右鍵選單（直接貼到選取的資料夾內）'
        ChkDesk         = '桌面空白處右鍵選單'
        ChkPopup        = '貼上完成後顯示提示視窗'
        LangLabel       = '介面語言：'
        BtnInstall      = '安裝 / 更新'
        BtnUninstall    = '解除安裝'
        BtnClose        = '關閉'
        StatusInstalled = '目前狀態：已安裝（{0}）'
        StatusNotInst   = '目前狀態：尚未安裝'
        SelectOneLoc    = '請至少勾選一個右鍵選單位置。'
        InstalledMsg    = "安裝成功！`n`n使用方式：`n1. 選取一個或多個資料夾並按 Ctrl+C；`n2. 在目標資料夾空白處（或資料夾圖示上）按右鍵選擇【{0}】。`n`n提示：Windows 11 可按 Shift + 右鍵，或點選 [顯示更多選項]。"
        ConfirmUninst   = '確定要移除右鍵選單並刪除安裝目錄嗎？'
        UninstalledMsg  = '已成功解除安裝！'
        InstallFail     = '安裝失敗：{0}'
        UninstallFail   = '解除安裝失敗：{0}'
        Notice          = '提示'
        Error           = '錯誤'
        Done            = '完成'
        NoTarget        = '未取得目標資料夾路徑。'
        InvalidTarget   = '目標路徑無效：{0}'
        TargetMissing   = '目標資料夾不存在：{0}'
        NoClipDrop      = "剪貼簿中沒有複製的資料夾。`n請先選取資料夾並按 Ctrl+C 複製。"
        NoClipFolders   = '剪貼簿中沒有資料夾（目前複製的可能是檔案而非資料夾）。'
        CopySuffix      = ' - 複本'
        ErrDriveRoot    = '{0}（不支援直接複製整個磁碟機根目錄）'
        ErrSubfolder    = '{0}（無法貼到其自身的子資料夾內）'
        ErrRobocopy     = '{0}（robocopy 結束代碼 {1}）'
        PastePartial    = "已建立 {0} 個空目錄結構：`n{1}`n`n部分資料夾貼上失敗：`n{2}"
        PasteFail       = "部分資料夾貼上失敗：`n{0}"
        PasteSuccess    = "已成功貼上 {0} 個資料夾的目錄結構：`n{1}"
        ToastOkFmt      = '已貼上 {0} 個空資料夾結構'
        ToastFailFmt    = '有 {0} 個資料夾貼上失敗'
        ToastPartialFmt = '成功 {0} 個，失敗 {1} 個'
    }
    'ja' = @{
        MenuName        = '空のフォルダを貼り付け'
        WinTitle        = '空のフォルダを貼り付け - インストーラー'
        Header          = 'エクスプローラーの右クリックメニューに追加'
        Desc            = 'フォルダをコピー(Ctrl+C)してから右クリックし、「空のフォルダを貼り付け」を選ぶとファイルなしでフォルダ構造のみを貼り付けます。'
        OptGroup        = 'インストール設定'
        ChkBg           = 'フォルダの背景メニュー（開いたフォルダ内に貼り付け）'
        ChkDir          = 'フォルダアイコンのメニュー（選択フォルダ内に貼り付け）'
        ChkDesk         = 'デスクトップの背景メニュー'
        ChkPopup        = '貼り付け完了後に通知を表示する'
        LangLabel       = '言語：'
        BtnInstall      = 'インストール / 更新'
        BtnUninstall    = 'アンインストール'
        BtnClose        = '閉じる'
        StatusInstalled = '状態：インストール済み（{0}）'
        StatusNotInst   = '状態：未インストール'
        SelectOneLoc    = '少なくとも1つのメニュー位置を選択してください。'
        InstalledMsg    = "インストールが完了しました！`n`n使い方：`n1. フォルダを選択して Ctrl+C でコピーします。`n2. 貼り付け先で右クリックし [{0}] を選択します。`n`n※ Windows 11 では Shift + 右クリック、または [その他のオプションを表示] を開いてください。"
        ConfirmUninst   = '右クリックメニューとインストール済みファイルを削除しますか？'
        UninstalledMsg  = 'アンインストールが完了しました。'
        InstallFail     = 'インストール失敗：{0}'
        UninstallFail   = 'アンインストール失敗：{0}'
        Notice          = '通知'
        Error           = 'エラー'
        Done            = '完了'
        NoTarget        = '貼り付け先のフォルダパスが取得できませんでした。'
        InvalidTarget   = '無効なパスです：{0}'
        TargetMissing   = 'フォルダが存在しません：{0}'
        NoClipDrop      = "クリップボードにコピーされたフォルダがありません。`n先にフォルダを選択して Ctrl+C でコピーしてください。"
        NoClipFolders   = 'クリップボードにフォルダがありません（ファイルのみコピーされています）。'
        CopySuffix      = ' - コピー'
        ErrDriveRoot    = '{0}（ドライブのルート全体のコピーはサポートされていません）'
        ErrSubfolder    = '{0}（自身のサブフォルダ内には貼り付けできません）'
        ErrRobocopy     = '{0}（robocopy 終了コード {1}）'
        PastePartial    = "{0} 個のフォルダ構造を作成しました：`n{1}`n`n失敗：`n{2}"
        PasteFail       = "一部のフォルダの貼り付けに失敗しました：`n{0}"
        PasteSuccess    = "{0} 個の空のフォルダ構造を貼り付けました：`n{1}"
        ToastOkFmt      = '{0} 個のフォルダ構造を貼り付けました'
        ToastFailFmt    = '{0} 個のフォルダの貼り付けに失敗しました'
        ToastPartialFmt = '成功 {0} 個、失敗 {1} 個'
    }
    'ko' = @{
        MenuName        = '빈 폴더 붙여넣기'
        WinTitle        = '빈 폴더 붙여넣기 - 컨텍스트 메뉴 설치 관리자'
        Header          = '탐색기 마우스 오른쪽 메뉴에 추가'
        Desc            = '폴더를 복사(Ctrl+C)한 후 마우스 오른쪽 버튼으로 [빈 폴더 붙여넣기]를 클릭하면 파일 없이 폴더 구조만 붙여넣습니다.'
        OptGroup        = '설치 옵션'
        ChkBg           = '폴더 배경 메뉴 (열린 폴더 내부에 붙여넣기)'
        ChkDir          = '폴더 아이콘 메뉴 (선택한 폴더 내부에 붙여넣기)'
        ChkDesk         = '바탕 화면 배경 메뉴'
        ChkPopup        = '붙여넣기 완료 후 알림 창 표시'
        LangLabel       = '언어:'
        BtnInstall      = '설치 / 업데이트'
        BtnUninstall    = '제거'
        BtnClose        = '닫기'
        StatusInstalled = '상태: 설치됨 ({0})'
        StatusNotInst   = '상태: 설치되지 않음'
        SelectOneLoc    = '최소 한 개의 메뉴 위치를 선택하세요.'
        InstalledMsg    = "설치가 완료되었습니다!`n`n사용 방법:`n1. 폴더를 선택하고 Ctrl+C를 누르세요.`n2. 대상 폴더에서 마우스 오른쪽 버튼을 클릭해 [{0}]을 선택하세요.`n`n참고: Windows 11에서는 Shift + 우클릭 또는 [더 많은 옵션 표시]를 누르세요."
        ConfirmUninst   = '컨텍스트 메뉴 항목과 설치된 파일을 제거하시겠습니까?'
        UninstalledMsg  = '제거가 완료되었습니다!'
        InstallFail     = '설치 실패: {0}'
        UninstallFail   = '제거 실패: {0}'
        Notice          = '알림'
        Error           = '오류'
        Done            = '완료'
        NoTarget        = '대상 폴더 경로가 전달되지 않았습니다.'
        InvalidTarget   = '잘못된 대상 경로: {0}'
        TargetMissing   = '대상 폴더가 존재하지 않습니다: {0}'
        NoClipDrop      = "클립보드에 복사된 폴더가 없습니다.`n먼저 폴더를 선택하고 Ctrl+C를 누르세요."
        NoClipFolders   = '클립보드에 폴더가 없습니다(파일만 복사된 것 같습니다).'
        CopySuffix      = ' - 복사본'
        ErrDriveRoot    = '{0} (드라이브 루트 전체 복사는 지원되지 않습니다)'
        ErrSubfolder    = '{0} (자기 자신의 하위 폴더에는 붙여넣을 수 없습니다)'
        ErrRobocopy     = '{0} (robocopy 종료 코드 {1})'
        PastePartial    = "{0}개의 빈 폴더 구조를 생성했습니다:`n{1}`n`n실패:`n{2}"
        PasteFail       = "일부 폴더 붙여넣기 실패:`n{0}"
        PasteSuccess    = "{0}개의 빈 폴더 구조를 붙여넣었습니다:`n{1}"
        ToastOkFmt      = '{0}개의 폴더 구조를 붙여넣었습니다'
        ToastFailFmt    = '{0}개 폴더 붙여넣기 실패'
        ToastPartialFmt = '성공 {0}개, 실패 {1}개'
    }
    'es' = @{
        MenuName        = 'Pegar carpeta vacía'
        WinTitle        = 'Pegar carpeta vacía - Instalador'
        Header          = 'Añadir [Pegar carpeta vacía] al menú contextual'
        Desc            = 'Copia (Ctrl+C) una o más carpetas y haz clic derecho en [Pegar carpeta vacía] para pegar solo la estructura de directorios sin archivos.'
        OptGroup        = 'Opciones de instalación'
        ChkBg           = 'Menú de fondo de carpeta (pegar dentro de la carpeta abierta)'
        ChkDir          = 'Menú de icono de carpeta (pegar en la carpeta seleccionada)'
        ChkDesk         = 'Menú de fondo de escritorio'
        ChkPopup        = 'Mostrar aviso al finalizar'
        LangLabel       = 'Idioma:'
        BtnInstall      = 'Instalar / Actualizar'
        BtnUninstall    = 'Desinstalar'
        BtnClose        = 'Cerrar'
        StatusInstalled = 'Estado: Instalado ({0})'
        StatusNotInst   = 'Estado: No instalado'
        SelectOneLoc    = 'Selecciona al menos una ubicación del menú.'
        InstalledMsg    = "¡Instalación completada!`n`nUso:`n1. Selecciona carpeta(s) y pulsa Ctrl+C;`n2. Haz clic derecho en el destino y elige [{0}].`n`nNota: En Windows 11 usa Shift + Clic derecho o [Mostrar más opciones]."
        ConfirmUninst   = '¿Deseas eliminar el menú contextual y los archivos instalados?'
        UninstalledMsg  = '¡Desinstalado correctamente!'
        InstallFail     = 'Error de instalación: {0}'
        UninstallFail   = 'Error al desinstalar: {0}'
        Notice          = 'Aviso'
        Error           = 'Error'
        Done            = 'Completado'
        NoTarget        = 'No se recibió la ruta de destino.'
        InvalidTarget   = 'Ruta de destino no válida: {0}'
        TargetMissing   = 'La carpeta de destino no existe: {0}'
        NoClipDrop      = "No hay carpetas copiadas en el portapapeles.`nSelecciona una carpeta y pulsa Ctrl+C primero."
        NoClipFolders   = 'No hay carpetas en el portapapeles (solo archivos).'
        CopySuffix      = ' - Copia'
        ErrDriveRoot    = '{0} (no se admite copiar la raíz completa de la unidad)'
        ErrSubfolder    = '{0} (no se puede pegar dentro de su propia subcarpeta)'
        ErrRobocopy     = '{0} (código de salida robocopy {1})'
        PastePartial    = "Se crearon {0} estructura(s) vacía(s):`n{1}`n`nErrores:`n{2}"
        PasteFail       = "Error al pegar algunas carpetas:`n{0}"
        PasteSuccess    = "Se pegaron {0} estructura(s) de carpetas vacías:`n{1}"
        ToastOkFmt      = '{0} estructura(s) de carpetas pegadas'
        ToastFailFmt    = 'Error al pegar {0} carpeta(s)'
        ToastPartialFmt = 'Pegadas {0}, fallidas {1}'
    }
    'fr' = @{
        MenuName        = 'Coller le dossier vide'
        WinTitle        = 'Coller le dossier vide - Installateur'
        Header          = 'Ajouter [Coller le dossier vide] au menu contextuel'
        Desc            = 'Copiez (Ctrl+C) un ou plusieurs dossiers, puis faites un clic droit et choisissez [Coller le dossier vide] pour coller uniquement les sous-dossiers.'
        OptGroup        = 'Options d''installation'
        ChkBg           = 'Menu d''arrière-plan du dossier'
        ChkDir          = 'Menu sur l''icône du dossier'
        ChkDesk         = 'Menu d''arrière-plan du Bureau'
        ChkPopup        = 'Afficher un message après le collage'
        LangLabel       = 'Langue :'
        BtnInstall      = 'Installer / Mettre à jour'
        BtnUninstall    = 'Désinstaller'
        BtnClose        = 'Fermer'
        StatusInstalled = 'État : Installé ({0})'
        StatusNotInst   = 'État : Non installé'
        SelectOneLoc    = 'Veuillez sélectionner au moins un emplacement.'
        InstalledMsg    = "Installation réussie !`n`nUtilisation :`n1. Copiez un ou plusieurs dossiers (Ctrl+C) ;`n2. Clic droit dans la cible puis cliquez sur [{0}].`n`nNote : Sous Windows 11, utilisez Maj + Clic droit ou [Afficher plus d'options]."
        ConfirmUninst   = 'Supprimer l''entrée du menu contextuel et les fichiers installés ?'
        UninstalledMsg  = 'Désinstallation réussie !'
        InstallFail     = 'Échec de l''installation : {0}'
        UninstallFail   = 'Échec de la désinstallation : {0}'
        Notice          = 'Avis'
        Error           = 'Erreur'
        Done            = 'Terminé'
        NoTarget        = 'Chemin cible manquant.'
        InvalidTarget   = 'Chemin cible invalide : {0}'
        TargetMissing   = 'Le dossier cible n''existe pas : {0}'
        NoClipDrop      = "Aucun dossier copié dans le presse-papiers.`nCopiez d'abord un dossier avec Ctrl+C."
        NoClipFolders   = 'Aucun dossier dans le presse-papiers (fichiers uniquement).'
        CopySuffix      = ' - Copie'
        ErrDriveRoot    = '{0} (copie de la racine d''un lecteur non prise en charge)'
        ErrSubfolder    = '{0} (impossible de coller dans un sous-dossier du dossier source)'
        ErrRobocopy     = '{0} (code de sortie robocopy {1})'
        PastePartial    = "{0} structure(s) créée(s) :`n{1}`n`nÉchecs :`n{2}"
        PasteFail       = "Échec du collage de certains dossiers :`n{0}"
        PasteSuccess    = "{0} structure(s) de dossiers vides collée(s) :`n{1}"
        ToastOkFmt      = '{0} structure(s) de dossier collée(s)'
        ToastFailFmt    = 'Échec du collage de {0} dossier(s)'
        ToastPartialFmt = 'Réussis : {0}, échecs : {1}'
    }
    'de' = @{
        MenuName        = 'Leeren Ordner einfügen'
        WinTitle        = 'Leeren Ordner einfügen - Installer'
        Header          = '[Leeren Ordner einfügen] zum Kontextmenü hinzufügen'
        Desc            = 'Kopieren Sie Ordner (Strg+C) und klicken Sie mit der rechten Maustaste auf [Leeren Ordner einfügen], um nur die Ordnerstruktur ohne Dateien einzufügen.'
        OptGroup        = 'Installationsoptionen'
        ChkBg           = 'Ordnerhintergrund-Menü (in geöffneten Ordner einfügen)'
        ChkDir          = 'Ordnersymbol-Menü (in ausgewählten Ordner einfügen)'
        ChkDesk         = 'Desktop-Hintergrundmenü'
        ChkPopup        = 'Bestätigung nach dem Einfügen anzeigen'
        LangLabel       = 'Sprache:'
        BtnInstall      = 'Installieren / Aktualisieren'
        BtnUninstall    = 'Deinstallieren'
        BtnClose        = 'Schließen'
        StatusInstalled = 'Status: Installiert ({0})'
        StatusNotInst   = 'Status: Nicht installiert'
        SelectOneLoc    = 'Bitte mindestens einen Menü-Ort auswählen.'
        InstalledMsg    = "Installation erfolgreich!`n`nVerwendung:`n1. Ordner markieren und Strg+C drücken;`n2. Rechtsklick am Zielort und [{0}] wählen.`n`nHinweis: Unter Windows 11 Umschalt + Rechtsklick oder [Weitere Optionen anzeigen] nutzen."
        ConfirmUninst   = 'Kontextmenü-Eintrag und installierte Dateien wirklich entfernen?'
        UninstalledMsg  = 'Erfolgreich deinstalliert!'
        InstallFail     = 'Installation fehlgeschlagen: {0}'
        UninstallFail   = 'Deinstallation fehlgeschlagen: {0}'
        Notice          = 'Hinweis'
        Error           = 'Fehler'
        Done            = 'Fertig'
        NoTarget        = 'Zielordnerpfad wurde nicht übergeben.'
        InvalidTarget   = 'Ungültiger Zielpfad: {0}'
        TargetMissing   = 'Zielordner existiert nicht: {0}'
        NoClipDrop      = "Keine kopierten Ordner in der Zwischenablage.`nBitte zuerst Ordner mit Strg+C kopieren."
        NoClipFolders   = 'Keine Ordner in der Zwischenablage (nur Dateien kopiert).'
        CopySuffix      = ' - Kopie'
        ErrDriveRoot    = '{0} (Laufwerksstamm kann nicht direkt kopiert werden)'
        ErrSubfolder    = '{0} (kann nicht in eigenen Unterordner eingefügt werden)'
        ErrRobocopy     = '{0} (robocopy Exitcode {1})'
        PastePartial    = "{0} leere Ordnerstruktur(en) erstellt:`n{1}`n`nFehlgeschlagen:`n{2}"
        PasteFail       = "Einfügen einiger Ordner fehlgeschlagen:`n{0}"
        PasteSuccess    = "{0} leere Ordnerstruktur(en) eingefügt:`n{1}"
        ToastOkFmt      = '{0} Ordnerstruktur(en) eingefügt'
        ToastFailFmt    = 'Einfügen von {0} Ordner(n) fehlgeschlagen'
        ToastPartialFmt = 'Erfolgreich: {0}, fehlgeschlagen: {1}'
    }
    'pt' = @{
        MenuName        = 'Colar pasta vazia'
        WinTitle        = 'Colar pasta vazia - Instalador'
        Header          = 'Adicionar [Colar pasta vazia] ao menu de contexto'
        Desc            = 'Copie (Ctrl+C) uma ou mais pastas e clique com o botão direito em [Colar pasta vazia] para colar apenas a estrutura de diretórios sem arquivos.'
        OptGroup        = 'Opções de instalação'
        ChkBg           = 'Menu de fundo da pasta (colar na pasta aberta)'
        ChkDir          = 'Menu no ícone da pasta (colar na pasta selecionada)'
        ChkDesk         = 'Menu da Área de Trabalho'
        ChkPopup        = 'Mostrar aviso ao concluir'
        LangLabel       = 'Idioma:'
        BtnInstall      = 'Instalar / Atualizar'
        BtnUninstall    = 'Desinstalar'
        BtnClose        = 'Fechar'
        StatusInstalled = 'Status: Instalado ({0})'
        StatusNotInst   = 'Status: Não instalado'
        SelectOneLoc    = 'Selecione pelo menos um local do menu.'
        InstalledMsg    = "Instalação concluída!`n`nComo usar:`n1. Selecione pasta(s) e pressione Ctrl+C;`n2. Clique com o botão direito no destino e escolha [{0}].`n`nObs.: No Windows 11, use Shift + Clique direito ou [Mostrar mais opções]."
        ConfirmUninst   = 'Remover o menu de contexto e excluir os arquivos instalados?'
        UninstalledMsg  = 'Desinstalado com sucesso!'
        InstallFail     = 'Falha na instalação: {0}'
        UninstallFail   = 'Falha ao desinstalar: {0}'
        Notice          = 'Aviso'
        Error           = 'Erro'
        Done            = 'Concluído'
        NoTarget        = 'Caminho de destino não fornecido.'
        InvalidTarget   = 'Caminho inválido: {0}'
        TargetMissing   = 'Pasta de destino não existe: {0}'
        NoClipDrop      = "Nenhuma pasta copiada na área de transferência.`nCopie uma pasta com Ctrl+C primeiro."
        NoClipFolders   = 'Nenhuma pasta na área de transferência (apenas arquivos).'
        CopySuffix      = ' - Cópia'
        ErrDriveRoot    = '{0} (não é possível copiar a raiz da unidade)'
        ErrSubfolder    = '{0} (não é possível colar dentro da própria subpasta)'
        ErrRobocopy     = '{0} (código robocopy {1})'
        PastePartial    = "{0} estrutura(s) criada(s):`n{1}`n`nFalhas:`n{2}"
        PasteFail       = "Falha ao colar algumas pastas:`n{0}"
        PasteSuccess    = "{0} estrutura(s) de pasta vazia colada(s):`n{1}"
        ToastOkFmt      = '{0} estrutura(s) de pasta colada(s)'
        ToastFailFmt    = 'Falha ao colar {0} pasta(s)'
        ToastPartialFmt = 'Coladas: {0}, falhas: {1}'
    }
    'ru' = @{
        MenuName        = 'Вставить пустую папку'
        WinTitle        = 'Вставить пустую папку - Установщик'
        Header          = 'Добавить [Вставить пустую папку] в контекстное меню'
        Desc            = 'Скопируйте папки (Ctrl+C), затем нажмите ПКМ и выберите [Вставить пустую папку], чтобы вставить только структуру каталогов без файлов.'
        OptGroup        = 'Параметры установки'
        ChkBg           = 'Меню фона папки (вставить в открытую папку)'
        ChkDir          = 'Меню значка папки (вставить в выбранную папку)'
        ChkDesk         = 'Меню рабочего стола'
        ChkPopup        = 'Показывать уведомление после вставки'
        LangLabel       = 'Язык:'
        BtnInstall      = 'Установить / Обновить'
        BtnUninstall    = 'Удалить'
        BtnClose        = 'Закрыть'
        StatusInstalled = 'Статус: Установлено ({0})'
        StatusNotInst   = 'Статус: Не установлено'
        SelectOneLoc    = 'Выберите хотя бы один пункт меню.'
        InstalledMsg    = "Установка завершена!`n`nИспользование:`n1. Выберите папку и нажмите Ctrl+C;`n2. Нажмите ПКМ в месте назначения и выберите [{0}].`n`nПримечание: в Windows 11 используйте Shift + ПКМ или [Показать дополнительные параметры]."
        ConfirmUninst   = 'Удалить пункт меню и установленные файлы?'
        UninstalledMsg  = 'Успешно удалено!'
        InstallFail     = 'Ошибка установки: {0}'
        UninstallFail   = 'Ошибка удаления: {0}'
        Notice          = 'Уведомление'
        Error           = 'Ошибка'
        Done            = 'Готово'
        NoTarget        = 'Путь назначения не указан.'
        InvalidTarget   = 'Неверный путь: {0}'
        TargetMissing   = 'Целевая папка не существует: {0}'
        NoClipDrop      = "В буфере обмена нет скопированных папок.`nСначала скопируйте папку через Ctrl+C."
        NoClipFolders   = 'В буфере обмена нет папок (скопированы только файлы).'
        CopySuffix      = ' - копия'
        ErrDriveRoot    = '{0} (копирование корня диска не поддерживается)'
        ErrSubfolder    = '{0} (нельзя вставить папку в собственную подпапку)'
        ErrRobocopy     = '{0} (код выхода robocopy {1})'
        PastePartial    = "Создано структур: {0}`n{1}`n`nОшибки:`n{2}"
        PasteFail       = "Не удалось вставить некоторые папки:`n{0}"
        PasteSuccess    = "Вставлена структура пустых папок ({0}):`n{1}"
        ToastOkFmt      = 'Вставлено структур папок: {0}'
        ToastFailFmt    = 'Ошибка вставки папок: {0}'
        ToastPartialFmt = 'Готово: {0}, ошибок: {1}'
    }
    'it' = @{
        MenuName        = 'Incolla cartella vuota'
        WinTitle        = 'Incolla cartella vuota - Programma di installazione'
        Header          = 'Aggiungi [Incolla cartella vuota] al menu contestuale'
        Desc            = 'Copia (Ctrl+C) una o più cartelle, poi fai clic destro e scegli [Incolla cartella vuota] per incollare solo la struttura senza file.'
        OptGroup        = 'Opzioni di installazione'
        ChkBg           = 'Menu sfondo cartella'
        ChkDir          = 'Menu icona cartella'
        ChkDesk         = 'Menu sfondo Desktop'
        ChkPopup        = 'Mostra avviso al completamento'
        LangLabel       = 'Lingua:'
        BtnInstall      = 'Installa / Aggiorna'
        BtnUninstall    = 'Disinstalla'
        BtnClose        = 'Chiudi'
        StatusInstalled = 'Stato: Installato ({0})'
        StatusNotInst   = 'Stato: Non installato'
        SelectOneLoc    = 'Seleziona almeno una posizione del menu.'
        InstalledMsg    = "Installazione riuscita!`n`nUso:`n1. Seleziona una cartella e premi Ctrl+C;`n2. Clic destro nella destinazione e scegli [{0}].`n`nNota: Su Windows 11 premi Maiusc + Clic destro o [Mostra altre opzioni]."
        ConfirmUninst   = 'Rimuovere la voce dal menu e i file installati?'
        UninstalledMsg  = 'Disinstallazione completata!'
        InstallFail     = 'Installazione non riuscita: {0}'
        UninstallFail   = 'Disinstallazione non riuscita: {0}'
        Notice          = 'Avviso'
        Error           = 'Errore'
        Done            = 'Completato'
        NoTarget        = 'Percorso di destinazione mancante.'
        InvalidTarget   = 'Percorso non valido: {0}'
        TargetMissing   = 'La cartella di destinazione non esiste: {0}'
        NoClipDrop      = "Nessuna cartella negli appunti.`nCopia prima una cartella con Ctrl+C."
        NoClipFolders   = 'Nessuna cartella negli appunti (solo file).'
        CopySuffix      = ' - Copia'
        ErrDriveRoot    = '{0} (copia della radice unità non supportata)'
        ErrSubfolder    = '{0} (impossibile incollare nella propria sottocartella)'
        ErrRobocopy     = '{0} (codice uscita robocopy {1})'
        PastePartial    = "Create {0} strutture:`n{1}`n`nErrori:`n{2}"
        PasteFail       = "Errore durante l'incolla:`n{0}"
        PasteSuccess    = "Incollate {0} strutture di cartelle vuote:`n{1}"
        ToastOkFmt      = '{0} struttura/e di cartelle incollata/e'
        ToastFailFmt    = 'Impossibile incollare {0} cartella/e'
        ToastPartialFmt = 'Incollate: {0}, errori: {1}'
    }
    'nl' = @{
        MenuName        = 'Lege map plakken'
        WinTitle        = 'Lege map plakken - Installatie'
        Header          = '[Lege map plakken] toevoegen aan contextmenu'
        Desc            = 'Kopieer (Ctrl+C) een of meer mappen en klik rechts op [Lege map plakken] om alleen de mappenstructuur zonder bestanden te plakken.'
        OptGroup        = 'Installatieopties'
        ChkBg           = 'Achtergrondmenu van map'
        ChkDir          = 'Mappictogram-menu'
        ChkDesk         = 'Bureaublad-achtergrondmenu'
        ChkPopup        = 'Melding tonen na voltooien'
        LangLabel       = 'Taal:'
        BtnInstall      = 'Installeren / Bijwerken'
        BtnUninstall    = 'Verwijderen'
        BtnClose        = 'Sluiten'
        StatusInstalled = 'Status: Geïnstalleerd ({0})'
        StatusNotInst   = 'Status: Niet geïnstalleerd'
        SelectOneLoc    = 'Selecteer ten minste één menulocatie.'
        InstalledMsg    = "Installatie geslaagd!`n`nGebruik:`n1. Kopieer map(pen) met Ctrl+C;`n2. Klik rechts op de bestemming en kies [{0}].`n`nTip: Gebruik Shift + Rechtsklik in Windows 11."
        ConfirmUninst   = 'Contextmenu-item en geïnstalleerde bestanden verwijderen?'
        UninstalledMsg  = 'Succesvol verwijderd!'
        InstallFail     = 'Installatie mislukt: {0}'
        UninstallFail   = 'Verwijderen mislukt: {0}'
        Notice          = 'Melding'
        Error           = 'Fout'
        Done            = 'Voltooid'
        NoTarget        = 'Doelpad ontbreekt.'
        InvalidTarget   = 'Ongeldig doelpad: {0}'
        TargetMissing   = 'Doelmap bestaat niet: {0}'
        NoClipDrop      = "Geen gekopieerde mappen op het klembord.`nKopieer eerst een map met Ctrl+C."
        NoClipFolders   = 'Geen mappen op het klembord (alleen bestanden).'
        CopySuffix      = ' - Kopie'
        ErrDriveRoot    = '{0} (hoofdmap van station kopiëren wordt niet ondersteund)'
        ErrSubfolder    = '{0} (kan niet in eigen submap worden geplakt)'
        ErrRobocopy     = '{0} (robocopy exitcode {1})'
        PastePartial    = "{0} mappenstructuur(en) gemaakt:`n{1}`n`nMislukt:`n{2}"
        PasteFail       = "Plakken van sommige mappen mislukt:`n{0}"
        PasteSuccess    = "{0} lege mappenstructuur(en) geplakt:`n{1}"
        ToastOkFmt      = '{0} mappenstructuur(en) geplakt'
        ToastFailFmt    = 'Plakken mislukt voor {0} map(pen)'
        ToastPartialFmt = 'Geslaagd: {0}, mislukt: {1}'
    }
    'pl' = @{
        MenuName        = 'Wklej pusty folder'
        WinTitle        = 'Wklej pusty folder - Instalator'
        Header          = 'Dodaj [Wklej pusty folder] do menu kontekstowego'
        Desc            = 'Skopiuj foldery (Ctrl+C), kliknij prawym przyciskiem i wybierz [Wklej pusty folder], aby wkleić samą strukturę katalogów bez plików.'
        OptGroup        = 'Opcje instalacji'
        ChkBg           = 'Menu tła folderu'
        ChkDir          = 'Menu ikony folderu'
        ChkDesk         = 'Menu tła pulpitu'
        ChkPopup        = 'Pokaż powiadomienie po zakończeniu'
        LangLabel       = 'Język:'
        BtnInstall      = 'Zainstaluj / Aktualizuj'
        BtnUninstall    = 'Odinstaluj'
        BtnClose        = 'Zamknij'
        StatusInstalled = 'Status: Zainstalowano ({0})'
        StatusNotInst   = 'Status: Niezainstalowano'
        SelectOneLoc    = 'Wybierz co najmniej jedną lokalizację menu.'
        InstalledMsg    = "Instalacja zakończona!`n`nUżycie:`n1. Skopiuj folder(y) przez Ctrl+C;`n2. Kliknij PPM w miejscu docelowym i wybierz [{0}].`n`nUwaga: W Windows 11 użyj Shift + PPM lub [Pokaż więcej opcji]."
        ConfirmUninst   = 'Usunąć wpis menu kontekstowego i zainstalowane pliki?'
        UninstalledMsg  = 'Odinstalowano pomyślnie!'
        InstallFail     = 'Błąd instalacji: {0}'
        UninstallFail   = 'Błąd odinstalowania: {0}'
        Notice          = 'Informacja'
        Error           = 'Błąd'
        Done            = 'Gotowe'
        NoTarget        = 'Nie podano ścieżki docelowej.'
        InvalidTarget   = 'Nieprawidłowa ścieżka: {0}'
        TargetMissing   = 'Folder docelowy nie istnieje: {0}'
        NoClipDrop      = "Brak skopiowanych folderów w schowku.`nNajpierw skopiuj folder za pomocą Ctrl+C."
        NoClipFolders   = 'Brak folderów w schowku (skopiowano tylko pliki).'
        CopySuffix      = ' - Kopia'
        ErrDriveRoot    = '{0} (kopiowanie całego dysku nie jest obsługiwane)'
        ErrSubfolder    = '{0} (nie można wkleić do własnego podfolderu)'
        ErrRobocopy     = '{0} (kod wyjścia robocopy {1})'
        PastePartial    = "Utworzono {0} struktur(y):`n{1}`n`nBłędy:`n{2}"
        PasteFail       = "Wklejanie nie powiodło się:`n{0}"
        PasteSuccess    = "Wklejono {0} pustych struktur folderów:`n{1}"
        ToastOkFmt      = 'Wklejono struktur folderów: {0}'
        ToastFailFmt    = 'Nie udało się wkleić folderów: {0}'
        ToastPartialFmt = 'Wklejono: {0}, błędy: {1}'
    }
    'tr' = @{
        MenuName        = 'Boş Klasör Yapıştır'
        WinTitle        = 'Boş Klasör Yapıştır - Kurulum'
        Header          = 'Sağ Tık Menüsüne [Boş Klasör Yapıştır] Ekle'
        Desc            = 'Klasörleri kopyalayın (Ctrl+C), ardından sağ tıklayıp [Boş Klasör Yapıştır] seçeneğini seçerek yalnızca klasör yapısını yapıştırın.'
        OptGroup        = 'Kurulum Seçenekleri'
        ChkBg           = 'Klasör arka plan menüsü'
        ChkDir          = 'Klasör simgesi menüsü'
        ChkDesk         = 'Masaüstü arka plan menüsü'
        ChkPopup        = 'İşlem bitince bildirim göster'
        LangLabel       = 'Dil:'
        BtnInstall      = 'Kur / Güncelle'
        BtnUninstall    = 'Kaldır'
        BtnClose        = 'Kapat'
        StatusInstalled = 'Durum: Kurulu ({0})'
        StatusNotInst   = 'Durum: Kurulu değil'
        SelectOneLoc    = 'Lütfen en az bir menü konumu seçin.'
        InstalledMsg    = "Kurulum başarılı!`n`nKullanım:`n1. Klasör seçip Ctrl+C ile kopyalayın;`n2. Hedefe sağ tıklayıp [{0}] seçeneğine tıklayın.`n`nNot: Windows 11 için Shift + Sağ Tık veya [Diğer seçenekleri göster] kullanın."
        ConfirmUninst   = 'Sağ tık menüsü ve kurulu dosyalar kaldırılsın mı?'
        UninstalledMsg  = 'Başarıyla kaldırıldı!'
        InstallFail     = 'Kurulum hatası: {0}'
        UninstallFail   = 'Kaldırma hatası: {0}'
        Notice          = 'Bilgi'
        Error           = 'Hata'
        Done            = 'Tamamlandı'
        NoTarget        = 'Hedef klasör yolu alınamadı.'
        InvalidTarget   = 'Geçersiz hedef yolu: {0}'
        TargetMissing   = 'Hedef klasör bulunamadı: {0}'
        NoClipDrop      = "Panoda kopyalanmış klasör yok.`nÖnce klasör seçip Ctrl+C yapın."
        NoClipFolders   = 'Panoda klasör yok (yalnızca dosya kopyalanmış).'
        CopySuffix      = ' - Kopya'
        ErrDriveRoot    = '{0} (sürücü kökünü kopyalama desteklenmiyor)'
        ErrSubfolder    = '{0} (kendi alt klasörünün içine yapıştırılamaz)'
        ErrRobocopy     = '{0} (robocopy çıkış kodu {1})'
        PastePartial    = "{0} boş klasör yapısı oluşturuldu:`n{1}`n`nHatalar:`n{2}"
        PasteFail       = "Bazı klasörler yapıştırılamadı:`n{0}"
        PasteSuccess    = "{0} boş klasör yapısı yapıştırıldı:`n{1}"
        ToastOkFmt      = '{0} klasör yapısı yapıştırıldı'
        ToastFailFmt    = '{0} klasör yapıştırılamadı'
        ToastPartialFmt = 'Başarılı: {0}, başarısız: {1}'
    }
    'ar' = @{
        MenuName        = 'لصق مجلد فارغ'
        WinTitle        = 'لصق مجلد فارغ - برنامج التثبيت'
        Header          = 'إضافة [لصق مجلد فارغ] إلى قائمة النقر بزر الماوس الأيمن'
        Desc            = 'انسخ المجلدات (Ctrl+C) ثم انقر بزر الماوس الأيمن واختر [لصق مجلد فارغ] للصق بنية المجلدات فقط بدون ملفات.'
        OptGroup        = 'خيارات التثبيت'
        ChkBg           = 'قائمة خلفية المجلد'
        ChkDir          = 'قائمة أيقونة المجلد'
        ChkDesk         = 'قائمة خلفية سطح المكتب'
        ChkPopup        = 'إظهار إشعار عند الاكتمال'
        LangLabel       = 'اللغة:'
        BtnInstall      = 'تثبيت / تحديث'
        BtnUninstall    = 'إلغاء التثبيت'
        BtnClose        = 'إغلاق'
        StatusInstalled = 'الحالة: مثبت ({0})'
        StatusNotInst   = 'الحالة: غير مثبت'
        SelectOneLoc    = 'يرجى تحديد موقع واحد على الأقل.'
        InstalledMsg    = "تم التثبيت بنجاح!`n`nطريقة الاستخدام:`n1. حدد مجلداً واضغط Ctrl+C؛`n2. انقر بزر الماوس الأيمن في الوجهة واختر [{0}].`n`nملاحظة: في Windows 11 استخدم Shift + النقر الأيمن."
        ConfirmUninst   = 'هل تريد إزالة خيار القائمة وحذف الملفات المثبتة؟'
        UninstalledMsg  = 'تم إلغاء التثبيت بنجاح!'
        InstallFail     = 'فشل التثبيت: {0}'
        UninstallFail   = 'فشل إلغاء التثبيت: {0}'
        Notice          = 'تنبيه'
        Error           = 'خطأ'
        Done            = 'تم'
        NoTarget        = 'لم يتم توفير مسار المجلد الهدف.'
        InvalidTarget   = 'مسار غير صالح: {0}'
        TargetMissing   = 'المجلد الهدف غير موجود: {0}'
        NoClipDrop      = "لا توجد مجلدات منسوخة في الحافظة.`nيرجى نسخ مجلد أولاً باستخدام Ctrl+C."
        NoClipFolders   = 'لا توجد مجلدات في الحافظة (ملفات فقط).'
        CopySuffix      = ' - نسخة'
        ErrDriveRoot    = '{0} (لا يمكن نسخ جذر القرص بالكامل)'
        ErrSubfolder    = '{0} (لا يمكن اللصق داخل مجلد فرعي تابع له)'
        ErrRobocopy     = '{0} (رمز خروج robocopy {1})'
        PastePartial    = "تم إنشاء {0} بنية مجلد:`n{1}`n`nأخطاء:`n{2}"
        PasteFail       = "فشل لصق بعض المجلدات:`n{0}"
        PasteSuccess    = "تم لصق بنية {0} مجلد فارغ بنجاح:`n{1}"
        ToastOkFmt      = 'تم لصق {0} بنية مجلد'
        ToastFailFmt    = 'فشل لصق {0} مجلد'
        ToastPartialFmt = 'نجح {0}، فشل {1}'
    }
    'vi' = @{
        MenuName        = 'Dán thư mục rỗng'
        WinTitle        = 'Dán thư mục rỗng - Trình cài đặt'
        Header          = 'Thêm [Dán thư mục rỗng] vào menu chuột phải'
        Desc            = 'Sao chép thư mục (Ctrl+C), sau đó nhấp chuột phải chọn [Dán thư mục rỗng] để chỉ dán cấu trúc thư mục mà không chép tệp.'
        OptGroup        = 'Tùy chọn cài đặt'
        ChkBg           = 'Menu nền thư mục'
        ChkDir          = 'Menu biểu tượng thư mục'
        ChkDesk         = 'Menu nền Desktop'
        ChkPopup        = 'Hiện thông báo khi hoàn tất'
        LangLabel       = 'Ngôn ngữ:'
        BtnInstall      = 'Cài đặt / Cập nhật'
        BtnUninstall    = 'Gỡ cài đặt'
        BtnClose        = 'Đóng'
        StatusInstalled = 'Trạng thái: Đã cài đặt ({0})'
        StatusNotInst   = 'Trạng thái: Chưa cài đặt'
        SelectOneLoc    = 'Vui lòng chọn ít nhất một vị trí menu.'
        InstalledMsg    = "Cài đặt thành công!`n`nCách dùng:`n1. Chọn thư mục và nhấn Ctrl+C;`n2. Nhấp chuột phải tại nơi cần dán và chọn [{0}].`n`nLưu ý: Trên Windows 11 nhấn Shift + Chuột phải hoặc [Show more options]."
        ConfirmUninst   = 'Xóa mục menu chuột phải và các tệp đã cài đặt?'
        UninstalledMsg  = 'Đã gỡ cài đặt thành công!'
        InstallFail     = 'Cài đặt thất bại: {0}'
        UninstallFail   = 'Gỡ cài đặt thất bại: {0}'
        Notice          = 'Thông báo'
        Error           = 'Lỗi'
        Done            = 'Hoàn tất'
        NoTarget        = 'Không có đường dẫn thư mục đích.'
        InvalidTarget   = 'Đường dẫn không hợp lệ: {0}'
        TargetMissing   = 'Thư mục đích không tồn tại: {0}'
        NoClipDrop      = "Không có thư mục nào trong bộ nhớ tạm.`nHãy sao chép thư mục bằng Ctrl+C trước."
        NoClipFolders   = 'Không có thư mục trong bộ nhớ tạm (chỉ có tệp).'
        CopySuffix      = ' - Bản sao'
        ErrDriveRoot    = '{0} (không hỗ trợ sao chép toàn bộ thư mục gốc ổ đĩa)'
        ErrSubfolder    = '{0} (không thể dán vào thư mục con của chính nó)'
        ErrRobocopy     = '{0} (mã thoát robocopy {1})'
        PastePartial    = "Đã tạo {0} cấu trúc thư mục:`n{1}`n`nLỗi:`n{2}"
        PasteFail       = "Không thể dán một số thư mục:`n{0}"
        PasteSuccess    = "Đã dán thành công {0} cấu trúc thư mục rỗng:`n{1}"
        ToastOkFmt      = 'Đã dán {0} cấu trúc thư mục'
        ToastFailFmt    = 'Không thể dán {0} thư mục'
        ToastPartialFmt = 'Thành công: {0}, lỗi: {1}'
    }
    'th' = @{
        MenuName        = 'วางโฟลเดอร์ว่าง'
        WinTitle        = 'วางโฟลเดอร์ว่าง - ตัวติดตั้ง'
        Header          = 'เพิ่ม [วางโฟลเดอร์ว่าง] ในเมนูคลิกขวา'
        Desc            = 'คัดลอกโฟลเดอร์ (Ctrl+C) แล้วคลิกขวาเลือก [วางโฟลเดอร์ว่าง] เพื่อวางเฉพาะโครงสร้างโฟลเดอร์โดยไม่คัดลอกไฟล์'
        OptGroup        = 'ตัวเลือกการติดตั้ง'
        ChkBg           = 'เมนูพื้นหลังโฟลเดอร์'
        ChkDir          = 'เมนูไอคอนโฟลเดอร์'
        ChkDesk         = 'เมนูพื้นหลังเดสก์ท็อป'
        ChkPopup        = 'แสดงข้อความแจ้งเตือนเมื่อเสร็จสิ้น'
        LangLabel       = 'ภาษา:'
        BtnInstall      = 'ติดตั้ง / อัปเดต'
        BtnUninstall    = 'ถอนการติดตั้ง'
        BtnClose        = 'ปิด'
        StatusInstalled = 'สถานะ: ติดตั้งแล้ว ({0})'
        StatusNotInst   = 'สถานะ: ยังไม่ได้ติดตั้ง'
        SelectOneLoc    = 'โปรดเลือกตำแหน่งเมนูอย่างน้อย 1 รายการ'
        InstalledMsg    = "ติดตั้งสำเร็จ!`n`nวิธีใช้:`n1. เลือกโฟลเดอร์แล้วกด Ctrl+C;`n2. คลิกขวาที่ปลายทางแล้วเลือก [{0}]`n`nหมายเหตุ: บน Windows 11 กด Shift + คลิกขวา"
        ConfirmUninst   = 'ต้องการลบเมนูคลิกขวาและไฟล์ที่ติดตั้งหรือไม่?'
        UninstalledMsg  = 'ถอนการติดตั้งสำเร็จ!'
        InstallFail     = 'ติดตั้งไม่สำเร็จ: {0}'
        UninstallFail   = 'ถอนการติดตั้งไม่สำเร็จ: {0}'
        Notice          = 'แจ้งเตือน'
        Error           = 'ข้อผิดพลาด'
        Done            = 'เสร็จสิ้น'
        NoTarget        = 'ไม่พบเส้นทางโฟลเดอร์ปลายทาง'
        InvalidTarget   = 'เส้นทางไม่ถูกต้อง: {0}'
        TargetMissing   = 'ไม่พบโฟลเดอร์ปลายทาง: {0}'
        NoClipDrop      = "ไม่มีโฟลเดอร์ในคลิปบอร์ด`nโปรดคัดลอกโฟลเดอร์ด้วย Ctrl+C ก่อน"
        NoClipFolders   = 'ไม่มีโฟลเดอร์ในคลิปบอร์ด (คัดลอกไว้เฉพาะไฟล์)'
        CopySuffix      = ' - สำเนา'
        ErrDriveRoot    = '{0} (ไม่รองรับการคัดลอกรากไดรฟ์ทั้งหมด)'
        ErrSubfolder    = '{0} (ไม่สามารถวางลงในโฟลเดอร์ย่อยของตัวเองได้)'
        ErrRobocopy     = '{0} (รหัสข้อผิดพลาด robocopy {1})'
        PastePartial    = "สร้างโครงสร้างโฟลเดอร์แล้ว {0} รายการ:`n{1}`n`nล้มเหลว:`n{2}"
        PasteFail       = "วางบางโฟลเดอร์ไม่สำเร็จ:`n{0}"
        PasteSuccess    = "วางโครงสร้างโฟลเดอร์ว่างสำเร็จ {0} รายการ:`n{1}"
        ToastOkFmt      = 'วางโครงสร้างโฟลเดอร์แล้ว {0} รายการ'
        ToastFailFmt    = 'วางไม่สำเร็จ {0} รายการ'
        ToastPartialFmt = 'สำเร็จ {0}, ล้มเหลว {1}'
    }
    'id' = @{
        MenuName        = 'Tempel Folder Kosong'
        WinTitle        = 'Tempel Folder Kosong - Pemasang'
        Header          = 'Tambahkan [Tempel Folder Kosong] ke Menu Klik Kanan'
        Desc            = 'Salin folder (Ctrl+C), lalu klik kanan dan pilih [Tempel Folder Kosong] untuk menempelkan struktur folder saja tanpa file.'
        OptGroup        = 'Opsi Pemasangan'
        ChkBg           = 'Menu latar belakang folder'
        ChkDir          = 'Menu ikon folder'
        ChkDesk         = 'Menu latar belakang Desktop'
        ChkPopup        = 'Tampilkan notifikasi setelah selesai'
        LangLabel       = 'Bahasa:'
        BtnInstall      = 'Pasang / Perbarui'
        BtnUninstall    = 'Copot'
        BtnClose        = 'Tutup'
        StatusInstalled = 'Status: Terpasang ({0})'
        StatusNotInst   = 'Status: Belum terpasang'
        SelectOneLoc    = 'Pilih minimal satu lokasi menu.'
        InstalledMsg    = "Berhasil dipasang!`n`nCara pakai:`n1. Pilih folder lalu tekan Ctrl+C;`n2. Klik kanan di tujuan dan pilih [{0}].`n`nCatatan: Di Windows 11 gunakan Shift + Klik Kanan."
        ConfirmUninst   = 'Hapus menu klik kanan dan file yang terpasang?'
        UninstalledMsg  = 'Berhasil dicopot!'
        InstallFail     = 'Pemasangan gagal: {0}'
        UninstallFail   = 'Pencopotan gagal: {0}'
        Notice          = 'Pemberitahuan'
        Error           = 'Kesalahan'
        Done            = 'Selesai'
        NoTarget        = 'Path folder tujuan tidak ditemukan.'
        InvalidTarget   = 'Path tidak valid: {0}'
        TargetMissing   = 'Folder tujuan tidak ada: {0}'
        NoClipDrop      = "Tidak ada folder di papan klip.`nSalin folder dengan Ctrl+C terlebih dahulu."
        NoClipFolders   = 'Tidak ada folder di papan klip (hanya file).'
        CopySuffix      = ' - Salinan'
        ErrDriveRoot    = '{0} (menyalin root drive tidak didukung)'
        ErrSubfolder    = '{0} (tidak dapat menempel ke dalam subfolder sendiri)'
        ErrRobocopy     = '{0} (kode keluar robocopy {1})'
        PastePartial    = "Membuat {0} struktur folder:`n{1}`n`nGagal:`n{2}"
        PasteFail       = "Beberapa folder gagal ditempel:`n{0}"
        PasteSuccess    = "Berhasil menempel {0} struktur folder kosong:`n{1}"
        ToastOkFmt      = '{0} struktur folder ditempel'
        ToastFailFmt    = 'Gagal menempel {0} folder'
        ToastPartialFmt = 'Berhasil: {0}, gagal: {1}'
    }
    'uk' = @{
        MenuName        = 'Вставити порожню теку'
        WinTitle        = 'Вставити порожню теку - Інсталятор'
        Header          = 'Додати [Вставити порожню теку] до контекстного меню'
        Desc            = 'Скопіюйте теки (Ctrl+C), натисніть ПКМ і виберіть [Вставити порожню теку], щоб вставити лише структуру каталогів без файлів.'
        OptGroup        = 'Параметри встановлення'
        ChkBg           = 'Меню тла теки'
        ChkDir          = 'Меню значка теки'
        ChkDesk         = 'Меню тла робочого столу'
        ChkPopup        = 'Показувати сповіщення після завершення'
        LangLabel       = 'Мова:'
        BtnInstall      = 'Встановити / Оновити'
        BtnUninstall    = 'Видалити'
        BtnClose        = 'Закрити'
        StatusInstalled = 'Стан: Встановлено ({0})'
        StatusNotInst   = 'Стан: Не встановлено'
        SelectOneLoc    = 'Виберіть принаймні одне розташування меню.'
        InstalledMsg    = "Встановлено успішно!`n`nВикористання:`n1. Скопіюйте теку (Ctrl+C);`n2. Натисніть ПКМ у місці призначення та виберіть [{0}].`n`nПримітка: у Windows 11 використовуйте Shift + ПКМ."
        ConfirmUninst   = 'Видалити пункт меню та встановлені файли?'
        UninstalledMsg  = 'Успішно видалено!'
        InstallFail     = 'Помилка встановлення: {0}'
        UninstallFail   = 'Помилка видалення: {0}'
        Notice          = 'Сповіщення'
        Error           = 'Помилка'
        Done            = 'Готово'
        NoTarget        = 'Шлях призначення не вказано.'
        InvalidTarget   = 'Недійсний шлях: {0}'
        TargetMissing   = 'Цільова тека не існує: {0}'
        NoClipDrop      = "У буфері обміну немає скопійованих тек.`nСпочатку скопіюйте теку через Ctrl+C."
        NoClipFolders   = 'У буфері обміну немає тек (лише файли).'
        CopySuffix      = ' - копія'
        ErrDriveRoot    = '{0} (копіювання кореня диска не підтримується)'
        ErrSubfolder    = '{0} (не можна вставити у власну підтеку)'
        ErrRobocopy     = '{0} (код виходу robocopy {1})'
        PastePartial    = "Створено {0} структур(и):`n{1}`n`nПомилки:`n{2}"
        PasteFail       = "Не вдалося вставити деякі теки:`n{0}"
        PasteSuccess    = "Успішно вставлено {0} порожніх структур тек:`n{1}"
        ToastOkFmt      = 'Вставлено структур тек: {0}'
        ToastFailFmt    = 'Не вдалося вставити тек: {0}'
        ToastPartialFmt = 'Готово: {0}, помилок: {1}'
    }
    'hi' = @{
        MenuName        = 'खाली फ़ोल्डर पेस्ट करें'
        WinTitle        = 'खाली फ़ोल्डर पेस्ट करें - इंस्टॉलर'
        Header          = 'राइट-क्लिक मेनू में [खाली फ़ोल्डर पेस्ट करें] जोड़ें'
        Desc            = 'फ़ोल्डर कॉपी करें (Ctrl+C), फिर राइट-क्लिक करके [खाली फ़ोल्डर पेस्ट करें] चुनें ताकि बिना फ़ाइलों के केवल फ़ोल्डर संरचना पेस्ट हो।'
        OptGroup        = 'इंस्टॉलेशन विकल्प'
        ChkBg           = 'फ़ोल्डर बैकग्राउंड मेनू'
        ChkDir          = 'फ़ोल्डर आइकन मेनू'
        ChkDesk         = 'डेस्कटॉप बैकग्राउंड मेनू'
        ChkPopup        = 'पूर्ण होने पर सूचना दिखाएं'
        LangLabel       = 'भाषा:'
        BtnInstall      = 'इंस्टॉल / अपडेट'
        BtnUninstall    = 'अनइंस्टॉल'
        BtnClose        = 'बंद करें'
        StatusInstalled = 'स्थिति: इंस्टॉल है ({0})'
        StatusNotInst   = 'स्थिति: इंस्टॉल नहीं है'
        SelectOneLoc    = 'कृपया कम से कम एक मेनू स्थान चुनें।'
        InstalledMsg    = "इंस्टॉल सफल रहा!`n`nउपयोग:`n1. फ़ोल्डर चुनें और Ctrl+C दबाएं;`n2. गंतव्य पर राइट-क्लिक करके [{0}] चुनें।`n`nनोट: Windows 11 में Shift + राइट-क्लिक का उपयोग करें।"
        ConfirmUninst   = 'क्या आप मेनू विकल्प और इंस्टॉल फ़ाइलें हटाना चाहते हैं?'
        UninstalledMsg  = 'सफलतापूर्वक अनइंस्टॉल हो गया!'
        InstallFail     = 'इंस्टॉल विफल: {0}'
        UninstallFail   = 'अनइंस्टॉल विफल: {0}'
        Notice          = 'सूचना'
        Error           = 'त्रुटि'
        Done            = 'पूर्ण'
        NoTarget        = 'लक्ष्य फ़ोल्डर पथ प्राप्त नहीं हुआ।'
        InvalidTarget   = 'अमान्य पथ: {0}'
        TargetMissing   = 'लक्ष्य फ़ोल्डर मौजूद नहीं है: {0}'
        NoClipDrop      = "क्लिपबोर्ड में कोई फ़ोल्डर कॉपी नहीं है।`nपहले Ctrl+C से फ़ोल्डर कॉपी करें।"
        NoClipFolders   = 'क्लिपबोर्ड में कोई फ़ोल्डर नहीं है (केवल फ़ाइलें हैं)।'
        CopySuffix      = ' - प्रतिलिपि'
        ErrDriveRoot    = '{0} (ड्राइव रूट की प्रतिलिपि समर्थित नहीं है)'
        ErrSubfolder    = '{0} (अपने ही सबफ़ोल्डर में पेस्ट नहीं किया जा सकता)'
        ErrRobocopy     = '{0} (robocopy कोड {1})'
        PastePartial    = "{0} फ़ोल्डर संरचनाएं बनाई गईं:`n{1}`n`nत्रुटियां:`n{2}"
        PasteFail       = "कुछ फ़ोल्डर पेस्ट नहीं हो सके:`n{0}"
        PasteSuccess    = "{0} खाली फ़ोल्डर संरचनाएं पेस्ट की गईं:`n{1}"
        ToastOkFmt      = '{0} फ़ोल्डर संरचनाएं पेस्ट की गईं'
        ToastFailFmt    = '{0} फ़ोल्डर पेस्ट करने में विफल'
        ToastPartialFmt = 'सफल: {0}, विफल: {1}'
    }
}

$LangNames = [ordered]@{
    'auto'    = 'Auto (System)'
    'en'      = 'English'
    'zh-Hans' = '简体中文'
    'zh-Hant' = '繁體中文'
    'ja'      = '日本語'
    'ko'      = '한국어'
    'es'      = 'Español'
    'fr'      = 'Français'
    'de'      = 'Deutsch'
    'pt'      = 'Português'
    'ru'      = 'Русский'
    'it'      = 'Italiano'
    'nl'      = 'Nederlands'
    'pl'      = 'Polski'
    'tr'      = 'Türkçe'
    'ar'      = 'العربية'
    'vi'      = 'Tiếng Việt'
    'th'      = 'ไทย'
    'id'      = 'Bahasa Indonesia'
    'uk'      = 'Українська'
    'hi'      = 'हिन्दी'
}

function Get-SystemLangKey {
    $c = [System.Globalization.CultureInfo]::CurrentUICulture
    if ($c.Name -match '^zh-(TW|HK|MO|Hant)') { return 'zh-Hant' }
    if ($c.Name -match '^zh') { return 'zh-Hans' }
    $two = $c.TwoLetterISOLanguageName.ToLowerInvariant()
    if ($I18n.ContainsKey($two)) { return $two }
    return 'en'
}

$script:CurrentLangChoice = 'auto'
function Get-ActiveLangKey {
    if ($script:CurrentLangChoice -eq 'auto') { return Get-SystemLangKey }
    return $script:CurrentLangChoice
}
function T([string]$key) {
    $lk = Get-ActiveLangKey
    return $I18n[$lk][$key]
}

$installDir = Join-Path $env:LOCALAPPDATA 'PasteEmptyFolder'
$vbsPath = Join-Path $installDir 'RunHidden.vbs'
$psPath = Join-Path $installDir 'PasteEmptyFolder.ps1'

$regBg = 'HKCU:\Software\Classes\Directory\Background\shell\PasteEmptyFolder'
$regDir = 'HKCU:\Software\Classes\Directory\shell\PasteEmptyFolder'
$regDesk = 'HKCU:\Software\Classes\DesktopBackground\shell\PasteEmptyFolder'
$regUninstall = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\PasteEmptyFolder'
$uninstallBatPath = Join-Path $installDir 'Uninstall.bat'

function Get-WorkerScript([bool]$showSuccessPopup, [string]$langChoice) {
    $popupFlag = if ($showSuccessPopup) { '$true' } else { '$false' }
    # Embed all 20 languages if Auto so worker also follows system language dynamically
    $workerBody = @'
param([string]$TargetPath)

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$showSuccess = __SHOW_SUCCESS__
$forcedLang = '__FORCED_LANG__'

$I18n = __I18N_LITERAL__

function Get-SystemLangKey {
    $c = [System.Globalization.CultureInfo]::CurrentUICulture
    if ($c.Name -match '^zh-(TW|HK|MO|Hant)') { return 'zh-Hant' }
    if ($c.Name -match '^zh') { return 'zh-Hans' }
    $two = $c.TwoLetterISOLanguageName.ToLowerInvariant()
    if ($I18n.ContainsKey($two)) { return $two }
    return 'en'
}

function Show-FluentToast([string]$kind, [string]$title, [string]$body, [int]$durationMs = 2800) {
    $light = $true
    try {
        $v = (Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' -Name 'AppsUseLightTheme' -ErrorAction Stop).AppsUseLightTheme
        $light = ($v -ne 0)
    } catch {}

    $bgColor     = if ($light) { [System.Drawing.Color]::FromArgb(249, 249, 249) } else { [System.Drawing.Color]::FromArgb(44, 44, 44) }
    $borderColor = if ($light) { [System.Drawing.Color]::FromArgb(220, 220, 220) } else { [System.Drawing.Color]::FromArgb(68, 68, 68) }
    $titleColor  = if ($light) { [System.Drawing.Color]::FromArgb(24, 24, 24) }    else { [System.Drawing.Color]::FromArgb(255, 255, 255) }
    $bodyColor   = if ($light) { [System.Drawing.Color]::FromArgb(92, 92, 92) }    else { [System.Drawing.Color]::FromArgb(200, 200, 200) }
    $accentColor = switch ($kind) {
        'Success' { [System.Drawing.Color]::FromArgb(15, 123, 15) }
        'Warning' { [System.Drawing.Color]::FromArgb(196, 43, 28) }
        default   { [System.Drawing.Color]::FromArgb(0, 120, 212) }
    }

    $bodyTrim = ($body -replace '\r?\n', "`n").Trim()
    $lineCount = ($bodyTrim -split "`n").Count
    $w = 356
    $h = if ($lineCount -ge 2) { 88 } else { 72 }

    $work = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
    $margin = 16
    $x = $work.Right - $w - $margin
    $targetY = $work.Bottom - $h - $margin
    $startY = $targetY + 18

    $form = New-Object System.Windows.Forms.Form
    $form.FormBorderStyle = 'None'
    $form.ShowInTaskbar = $false
    $form.TopMost = $true
    $form.StartPosition = 'Manual'
    $form.Location = New-Object System.Drawing.Point($x, $startY)
    $form.Size = New-Object System.Drawing.Size($w, $h)
    $form.BackColor = $bgColor
    $form.Opacity = 0.0

    # Enable native Windows 11 rounded corners + drop shadow when available
    try {
        if (-not ('Win11Dwm' -as [type])) {
            Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public static class Win11Dwm { [DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int val, int size); }'
        }
        $round = 2
        [void][Win11Dwm]::DwmSetWindowAttribute($form.Handle, 33, [ref]$round, 4)
        $borderCol = if ($light) { 0x00DCDCDC } else { 0x00444444 }
        [void][Win11Dwm]::DwmSetWindowAttribute($form.Handle, 34, [ref]$borderCol, 4)
    } catch {}

    $script:toastProgress = 0.0
    $form.GetType().GetProperty('DoubleBuffered', [System.Reflection.BindingFlags]'Instance,NonPublic').SetValue($form, $true, $null)
    $form.Add_Paint({
        param($sender, $e)
        $g = $e.Graphics
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit

        # Accent badge
        $bs = 28
        $bx = 16
        $by = [int](($h - $bs) / 2)
        $brush = New-Object System.Drawing.SolidBrush($accentColor)
        $g.FillEllipse($brush, $bx, $by, $bs, $bs)
        $brush.Dispose()

        $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 2.2)
        $pen.StartCap = 'Round'
        $pen.EndCap = 'Round'
        $pen.LineJoin = 'Round'
        $cx = $bx + 14.0
        $cy = $by + 14.0
        if ($kind -eq 'Success') {
            $pts = [System.Drawing.PointF[]]@(
                (New-Object System.Drawing.PointF(($cx - 5.5), ($cy + 0.5))),
                (New-Object System.Drawing.PointF(($cx - 1.5), ($cy + 4.5))),
                (New-Object System.Drawing.PointF(($cx + 6.0), ($cy - 4.5)))
            )
            $g.DrawLines($pen, $pts)
        } elseif ($kind -eq 'Warning') {
            $g.DrawLine($pen, $cx, ($cy - 6.0), $cx, ($cy + 1.5))
            $wb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
            $g.FillEllipse($wb, ($cx - 1.4), ($cy + 4.2), 2.8, 2.8)
            $wb.Dispose()
        } else {
            $wb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
            $g.FillEllipse($wb, ($cx - 1.4), ($cy - 6.2), 2.8, 2.8)
            $wb.Dispose()
            $g.DrawLine($pen, $cx, ($cy - 1.2), $cx, ($cy + 5.6))
        }
        $pen.Dispose()

        # Subtle bottom progress bar
        $pw = [int]($w * (1.0 - $script:toastProgress))
        if ($pw -gt 0) {
            $pb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(190, $accentColor.R, $accentColor.G, $accentColor.B))
            $g.FillRectangle($pb, 0, $h - 3, $pw, 3)
            $pb.Dispose()
        }

        # Fallback subtle border
        $bp = New-Object System.Drawing.Pen($borderColor, 1)
        $g.DrawRectangle($bp, 0, 0, $w - 1, $h - 1)
        $bp.Dispose()
    })

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = $title
    $lblTitle.ForeColor = $titleColor
    $lblTitle.BackColor = [System.Drawing.Color]::Transparent
    $lblTitle.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.8, [System.Drawing.FontStyle]::Bold)
    $lblTitle.Location = New-Object System.Drawing.Point(58, 12)
    $lblTitle.Size = New-Object System.Drawing.Size(($w - 72), 22)
    $lblTitle.AutoEllipsis = $true
    $form.Controls.Add($lblTitle)

    $lblBody = New-Object System.Windows.Forms.Label
    $lblBody.Text = $bodyTrim
    $lblBody.ForeColor = $bodyColor
    $lblBody.BackColor = [System.Drawing.Color]::Transparent
    $lblBody.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 8.8)
    $lblBody.Location = New-Object System.Drawing.Point(58, 34)
    $lblBody.Size = New-Object System.Drawing.Size(($w - 72), ($h - 44))
    $lblBody.AutoEllipsis = $true
    $form.Controls.Add($lblBody)

    $script:closing = $false
    $script:startAt = [Environment]::TickCount
    $script:closeAt = 0
    $dismiss = {
        if (-not $script:closing) {
            $script:closing = $true
            $script:closeAt = [Environment]::TickCount
        }
    }
    $form.Add_Click($dismiss)
    $lblTitle.Add_Click($dismiss)
    $lblBody.Add_Click($dismiss)

    $timer = New-Object System.Windows.Forms.Timer
    $timer.Interval = 16
    $timer.Add_Tick({
        $now = [Environment]::TickCount
        $elapsed = $now - $script:startAt
        if ($script:closing) {
            $ce = $now - $script:closeAt
            if ($ce -ge 240) {
                $timer.Stop()
                $form.Close()
                return
            }
            $a = 1.0 - ($ce / 240.0)
            $form.Opacity = [Math]::Max(0.0, [Math]::Min(0.96, $a * 0.96))
            $form.Top = $targetY + [int](10 * (1.0 - $a))
        } elseif ($elapsed -lt 180) {
            $t = $elapsed / 180.0
            $ease = 1.0 - [Math]::Pow((1.0 - $t), 3)
            $form.Opacity = $ease * 0.96
            $form.Top = $startY + [int](($targetY - $startY) * $ease)
        } elseif ($elapsed -lt (180 + $durationMs)) {
            $form.Opacity = 0.96
            $form.Top = $targetY
            $script:toastProgress = ($elapsed - 180) / [double]$durationMs
            $form.Invalidate((New-Object System.Drawing.Rectangle(0, $h - 4, $w, 4)))
        } else {
            & $dismiss
        }
    })

    $form.Add_Shown({ $timer.Start() })
    [void]$form.ShowDialog()
    $timer.Dispose()
    $form.Dispose()
}

$langKey = if ($forcedLang -ne 'auto' -and $I18n.ContainsKey($forcedLang)) { $forcedLang } else { Get-SystemLangKey }
$L = $I18n[$langKey]

if ([string]::IsNullOrWhiteSpace($TargetPath)) {
    Show-FluentToast 'Warning' $L.MenuName $L.NoTarget 3200
    exit 1
}

try {
    $destRoot = [System.IO.Path]::GetFullPath($TargetPath)
} catch {
    Show-FluentToast 'Warning' $L.MenuName ($L.InvalidTarget -f $TargetPath) 3200
    exit 1
}

if (-not (Test-Path -LiteralPath $destRoot -PathType Container)) {
    Show-FluentToast 'Warning' $L.MenuName ($L.TargetMissing -f $destRoot) 3200
    exit 1
}

if (-not [System.Windows.Forms.Clipboard]::ContainsFileDropList()) {
    Show-FluentToast 'Info' $L.MenuName $L.NoClipDrop 2800
    exit 0
}

$dropList = [System.Windows.Forms.Clipboard]::GetFileDropList()
$folders = @($dropList | Where-Object { $_ -and (Test-Path -LiteralPath $_ -PathType Container) })

if ($folders.Count -eq 0) {
    Show-FluentToast 'Info' $L.MenuName $L.NoClipFolders 2800
    exit 0
}

function Get-UniqueTargetPath([string]$parentDir, [string]$folderName) {
    $candidate = Join-Path -Path $parentDir -ChildPath $folderName
    if (-not (Test-Path -LiteralPath $candidate)) { return $candidate }
    $copyCandidate = Join-Path -Path $parentDir -ChildPath ($folderName + $L.CopySuffix)
    if (-not (Test-Path -LiteralPath $copyCandidate)) { return $copyCandidate }
    $i = 2
    while ($true) {
        $numbered = Join-Path -Path $parentDir -ChildPath ($folderName + $L.CopySuffix + " ($i)")
        if (-not (Test-Path -LiteralPath $numbered)) { return $numbered }
        $i++
    }
}

$okList = New-Object System.Collections.Generic.List[string]
$failList = New-Object System.Collections.Generic.List[string]

foreach ($src in $folders) {
    $srcAbs = [System.IO.Path]::GetFullPath($src)
    if ($srcAbs.Length -gt 3) { $srcAbs = $srcAbs.TrimEnd('\', '/') }
    $baseName = Split-Path -Path $srcAbs -Leaf
    if ([string]::IsNullOrEmpty($baseName)) {
        $failList.Add(($L.ErrDriveRoot -f $srcAbs))
        continue
    }

    $dstPath = Get-UniqueTargetPath $destRoot $baseName
    $dstAbs = [System.IO.Path]::GetFullPath($dstPath)
    $srcPrefix = $srcAbs.TrimEnd('\', '/') + '\'

    if ($dstAbs.Equals($srcAbs, [System.StringComparison]::OrdinalIgnoreCase) -or
        $dstAbs.StartsWith($srcPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        $failList.Add(($L.ErrSubfolder -f $baseName))
        continue
    }

    & robocopy $srcAbs $dstAbs /E /XF * /R:1 /W:1 /NFL /NDL /NJH /NJS /NC /NS /NP | Out-Null
    if ($LASTEXITCODE -lt 8) {
        $createdName = Split-Path -Path $dstAbs -Leaf
        $okList.Add($createdName)
    } else {
        $failList.Add(($L.ErrRobocopy -f $baseName, $LASTEXITCODE))
    }
}

if ($failList.Count -gt 0) {
    $toastTitle = if ($okList.Count -gt 0) { $L.ToastPartialFmt -f $okList.Count, $failList.Count } else { $L.ToastFailFmt -f $failList.Count }
    $bodyText = if ($failList.Count -le 2) { $failList -join "`n" } else { ($failList[0..1] -join "`n") + " (+" + ($failList.Count - 2) + ")" }
    Show-FluentToast 'Warning' $toastTitle $bodyText 3600
} elseif ($showSuccess) {
    $toastTitle = $L.ToastOkFmt -f $okList.Count
    $bodyText = if ($okList.Count -le 2) { $okList -join "`n" } else { ($okList[0..1] -join "`n") + " (+" + ($okList.Count - 2) + ")" }
    Show-FluentToast 'Success' $toastTitle $bodyText 2800
}
'@

    # Serialize $I18n hashtable safely into PowerShell code
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine('@{')
    foreach ($lk in $I18n.Keys) {
        [void]$sb.AppendLine("    '$lk' = @{")
        foreach ($tk in $I18n[$lk].Keys) {
            $val = $I18n[$lk][$tk].Replace("'", "''")
            [void]$sb.AppendLine("        $tk = '$val'")
        }
        [void]$sb.AppendLine('    }')
    }
    [void]$sb.Append('}')

    return $workerBody.Replace('__SHOW_SUCCESS__', $popupFlag).Replace('__FORCED_LANG__', $langChoice).Replace('__I18N_LITERAL__', $sb.ToString())
}

function Get-VbsScript {
    return @'
Dim args, targetPath, shell, psPath, cmd
Set args = WScript.Arguments
If args.Count = 0 Then WScript.Quit 1
targetPath = args(0)
Set shell = CreateObject("WScript.Shell")
psPath = Replace(WScript.ScriptFullName, "RunHidden.vbs", "PasteEmptyFolder.ps1")
cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -STA -File """ & psPath & """ """ & targetPath & """"
shell.Run cmd, 0, False
'@
}

function Get-UninstallBatScript {
    return @'
@echo off
reg delete "HKCU\Software\Classes\Directory\Background\shell\PasteEmptyFolder" /f >nul 2>&1
reg delete "HKCU\Software\Classes\Directory\shell\PasteEmptyFolder" /f >nul 2>&1
reg delete "HKCU\Software\Classes\DesktopBackground\shell\PasteEmptyFolder" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\PasteEmptyFolder" /f >nul 2>&1
powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('Paste Empty Folder has been uninstalled.', 'Paste Empty Folder', 'OK', 'Information') | Out-Null"
start "" /b cmd /c "ping 127.0.0.1 -n 2 >nul & rmdir /s /q ""%LOCALAPPDATA%\PasteEmptyFolder"""
exit /b 0
'@
}

function Set-UninstallEntry([string]$menuLabel) {
    New-Item -Path $regUninstall -Force | Out-Null
    Set-ItemProperty -Path $regUninstall -Name 'DisplayName' -Value "Paste Empty Folder ($menuLabel)"
    Set-ItemProperty -Path $regUninstall -Name 'DisplayVersion' -Value '1.1.0'
    Set-ItemProperty -Path $regUninstall -Name 'Publisher' -Value 'PasteEmptyFolder'
    Set-ItemProperty -Path $regUninstall -Name 'DisplayIcon' -Value 'shell32.dll,4'
    Set-ItemProperty -Path $regUninstall -Name 'InstallLocation' -Value $installDir
    Set-ItemProperty -Path $regUninstall -Name 'UninstallString' -Value "`"$uninstallBatPath`""
    Set-ItemProperty -Path $regUninstall -Name 'NoModify' -Value 1 -Type DWord
    Set-ItemProperty -Path $regUninstall -Name 'NoRepair' -Value 1 -Type DWord
}

function Set-ContextMenuKey([string]$regPath, [string]$argToken, [string]$menuLabel) {
    New-Item -Path $regPath -Force | Out-Null
    Set-ItemProperty -Path $regPath -Name '(Default)' -Value $menuLabel
    Set-ItemProperty -Path $regPath -Name 'Icon' -Value 'shell32.dll,4'
    $cmdKey = Join-Path $regPath 'command'
    New-Item -Path $cmdKey -Force | Out-Null
    $cmdValue = "wscript.exe //B `"$vbsPath`" `"$argToken`""
    Set-ItemProperty -Path $cmdKey -Name '(Default)' -Value $cmdValue
}

function Remove-ContextMenuKey([string]$regPath) {
    if (Test-Path -LiteralPath $regPath) {
        Remove-Item -Path $regPath -Recurse -Force
    }
}

function Test-IsInstalled {
    return (Test-Path -LiteralPath $regBg) -or (Test-Path -LiteralPath $regDir) -or (Test-Path -LiteralPath $regDesk)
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

$isLight = Get-IsLightTheme
$bgWin      = if ($isLight) { [System.Drawing.Color]::FromArgb(243, 243, 243) } else { [System.Drawing.Color]::FromArgb(32, 32, 32) }
$bgCard     = if ($isLight) { [System.Drawing.Color]::FromArgb(255, 255, 255) } else { [System.Drawing.Color]::FromArgb(43, 43, 43) }
$cardBorder = if ($isLight) { [System.Drawing.Color]::FromArgb(229, 229, 229) } else { [System.Drawing.Color]::FromArgb(58, 58, 58) }
$fgText     = if ($isLight) { [System.Drawing.Color]::FromArgb(27, 27, 27) }    else { [System.Drawing.Color]::FromArgb(255, 255, 255) }
$fgMuted    = if ($isLight) { [System.Drawing.Color]::FromArgb(96, 96, 96) }    else { [System.Drawing.Color]::FromArgb(192, 192, 192) }
$accentBg   = if ($isLight) { [System.Drawing.Color]::FromArgb(0, 103, 192) }   else { [System.Drawing.Color]::FromArgb(76, 194, 255) }
$accentFg   = if ($isLight) { [System.Drawing.Color]::White }                   else { [System.Drawing.Color]::FromArgb(20, 20, 20) }
$secBg      = if ($isLight) { [System.Drawing.Color]::FromArgb(251, 251, 251) } else { [System.Drawing.Color]::FromArgb(52, 52, 52) }
$okColor    = if ($isLight) { [System.Drawing.Color]::FromArgb(15, 123, 15) }   else { [System.Drawing.Color]::FromArgb(108, 203, 95) }

$form = New-Object System.Windows.Forms.Form
$form.Size = New-Object System.Drawing.Size(520, 424)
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
$lblTitle.Location = New-Object System.Drawing.Point(22, 18)
$lblTitle.Size = New-Object System.Drawing.Size(462, 26)
$form.Controls.Add($lblTitle)

$lblDesc = New-Object System.Windows.Forms.Label
$lblDesc.ForeColor = $fgMuted
$lblDesc.Location = New-Object System.Drawing.Point(22, 48)
$lblDesc.Size = New-Object System.Drawing.Size(462, 40)
$form.Controls.Add($lblDesc)

$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Location = New-Object System.Drawing.Point(22, 92)
$lblStatus.Size = New-Object System.Drawing.Size(462, 22)
$lblStatus.AutoEllipsis = $true
$form.Controls.Add($lblStatus)

# Modern Fluent card container (replaces legacy GroupBox wireframe)
$cardPanel = New-Object System.Windows.Forms.Panel
$cardPanel.Location = New-Object System.Drawing.Point(22, 120)
$cardPanel.Size = New-Object System.Drawing.Size(460, 152)
$cardPanel.BackColor = $bgCard
$cardPanel.Add_Paint({
    param($s, $e)
    $pen = New-Object System.Drawing.Pen($cardBorder, 1)
    $e.Graphics.DrawRectangle($pen, 0, 0, $s.Width - 1, $s.Height - 1)
    $pen.Dispose()
})
$form.Controls.Add($cardPanel)

$grpScope = New-Object System.Windows.Forms.Label
$grpScope.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.0, [System.Drawing.FontStyle]::Bold)
$grpScope.ForeColor = $fgText
$grpScope.Location = New-Object System.Drawing.Point(16, 12)
$grpScope.Size = New-Object System.Drawing.Size(428, 20)
$cardPanel.Controls.Add($grpScope)

$chkBg = New-Object System.Windows.Forms.CheckBox
$chkBg.Checked = $true
$chkBg.ForeColor = $fgText
$chkBg.Location = New-Object System.Drawing.Point(18, 38)
$chkBg.Size = New-Object System.Drawing.Size(424, 24)
$cardPanel.Controls.Add($chkBg)

$chkDir = New-Object System.Windows.Forms.CheckBox
$chkDir.Checked = $true
$chkDir.ForeColor = $fgText
$chkDir.Location = New-Object System.Drawing.Point(18, 65)
$chkDir.Size = New-Object System.Drawing.Size(424, 24)
$cardPanel.Controls.Add($chkDir)

$chkDesk = New-Object System.Windows.Forms.CheckBox
$chkDesk.Checked = $true
$chkDesk.ForeColor = $fgText
$chkDesk.Location = New-Object System.Drawing.Point(18, 92)
$chkDesk.Size = New-Object System.Drawing.Size(424, 24)
$cardPanel.Controls.Add($chkDesk)

$chkPopup = New-Object System.Windows.Forms.CheckBox
$chkPopup.Checked = $true
$chkPopup.ForeColor = $fgText
$chkPopup.Location = New-Object System.Drawing.Point(18, 119)
$chkPopup.Size = New-Object System.Drawing.Size(424, 24)
$cardPanel.Controls.Add($chkPopup)

$lblLang = New-Object System.Windows.Forms.Label
$lblLang.ForeColor = $fgMuted
$lblLang.Location = New-Object System.Drawing.Point(22, 290)
$lblLang.Size = New-Object System.Drawing.Size(92, 24)
$form.Controls.Add($lblLang)

$cmbLang = New-Object System.Windows.Forms.ComboBox
$cmbLang.DropDownStyle = 'DropDownList'
$cmbLang.FlatStyle = 'Flat'
$cmbLang.BackColor = $bgCard
$cmbLang.ForeColor = $fgText
$cmbLang.Location = New-Object System.Drawing.Point(116, 286)
$cmbLang.Size = New-Object System.Drawing.Size(190, 26)
$langKeysList = @($LangNames.Keys)
foreach ($k in $langKeysList) { [void]$cmbLang.Items.Add($LangNames[$k]) }
$cmbLang.SelectedIndex = 0
$form.Controls.Add($cmbLang)

$btnInstall = New-Object System.Windows.Forms.Button
$btnInstall.FlatStyle = 'Flat'
$btnInstall.FlatAppearance.BorderSize = 0
$btnInstall.BackColor = $accentBg
$btnInstall.ForeColor = $accentFg
$btnInstall.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9.2, [System.Drawing.FontStyle]::Bold)
$btnInstall.Cursor = 'Hand'
$btnInstall.Location = New-Object System.Drawing.Point(150, 334)
$btnInstall.Size = New-Object System.Drawing.Size(138, 36)
$form.AcceptButton = $btnInstall
$form.Controls.Add($btnInstall)

$btnUninstall = New-Object System.Windows.Forms.Button
$btnUninstall.FlatStyle = 'Flat'
$btnUninstall.FlatAppearance.BorderSize = 1
$btnUninstall.FlatAppearance.BorderColor = $cardBorder
$btnUninstall.BackColor = $secBg
$btnUninstall.ForeColor = $fgText
$btnUninstall.Cursor = 'Hand'
$btnUninstall.Location = New-Object System.Drawing.Point(296, 334)
$btnUninstall.Size = New-Object System.Drawing.Size(94, 36)
$form.Controls.Add($btnUninstall)

$btnClose = New-Object System.Windows.Forms.Button
$btnClose.FlatStyle = 'Flat'
$btnClose.FlatAppearance.BorderSize = 1
$btnClose.FlatAppearance.BorderColor = $cardBorder
$btnClose.BackColor = $secBg
$btnClose.ForeColor = $fgText
$btnClose.Cursor = 'Hand'
$btnClose.Location = New-Object System.Drawing.Point(398, 334)
$btnClose.Size = New-Object System.Drawing.Size(84, 36)
$btnClose.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
$form.CancelButton = $btnClose
$form.Controls.Add($btnClose)

$applyUiLanguage = {
    $form.Text = T 'WinTitle'
    $lblTitle.Text = T 'Header'
    $lblDesc.Text = T 'Desc'
    $grpScope.Text = T 'OptGroup'
    $chkBg.Text = T 'ChkBg'
    $chkDir.Text = T 'ChkDir'
    $chkDesk.Text = T 'ChkDesk'
    $chkPopup.Text = T 'ChkPopup'
    $lblLang.Text = T 'LangLabel'
    $btnInstall.Text = T 'BtnInstall'
    $btnUninstall.Text = T 'BtnUninstall'
    $btnClose.Text = T 'BtnClose'

    if (Test-IsInstalled) {
        $lblStatus.Text = (T 'StatusInstalled') -f $installDir
        $lblStatus.ForeColor = $okColor
        $btnUninstall.Enabled = $true
    } else {
        $lblStatus.Text = T 'StatusNotInst'
        $lblStatus.ForeColor = $fgMuted
        $btnUninstall.Enabled = $false
    }
}

$cmbLang.Add_SelectedIndexChanged({
    $script:CurrentLangChoice = $langKeysList[$cmbLang.SelectedIndex]
    & $applyUiLanguage
})

& $applyUiLanguage

$btnInstall.Add_Click({
    if (-not ($chkBg.Checked -or $chkDir.Checked -or $chkDesk.Checked)) {
        [System.Windows.Forms.MessageBox]::Show((T 'SelectOneLoc'), (T 'Notice'), 'OK', 'Warning') | Out-Null
        return
    }

    try {
        New-Item -Path $installDir -ItemType Directory -Force | Out-Null
        [System.IO.File]::WriteAllText($psPath, (Get-WorkerScript $chkPopup.Checked $script:CurrentLangChoice), (New-Object System.Text.UTF8Encoding($true)))
        [System.IO.File]::WriteAllText($vbsPath, (Get-VbsScript), [System.Text.Encoding]::ASCII)
        [System.IO.File]::WriteAllText($uninstallBatPath, (Get-UninstallBatScript), [System.Text.Encoding]::ASCII)

        $menuLabel = T 'MenuName'
        if ($chkBg.Checked) { Set-ContextMenuKey $regBg '%V.' $menuLabel } else { Remove-ContextMenuKey $regBg }
        if ($chkDir.Checked) { Set-ContextMenuKey $regDir '%1.' $menuLabel } else { Remove-ContextMenuKey $regDir }
        if ($chkDesk.Checked) { Set-ContextMenuKey $regDesk '%V.' $menuLabel } else { Remove-ContextMenuKey $regDesk }
        Set-UninstallEntry $menuLabel

        & $applyUiLanguage
        [System.Windows.Forms.MessageBox]::Show(((T 'InstalledMsg') -f $menuLabel), (T 'Done'), 'OK', 'Information') | Out-Null
    } catch {
        [System.Windows.Forms.MessageBox]::Show(((T 'InstallFail') -f $_.Exception.Message), (T 'Error'), 'OK', 'Error') | Out-Null
    }
})

$btnUninstall.Add_Click({
    $confirm = [System.Windows.Forms.MessageBox]::Show((T 'ConfirmUninst'), (T 'BtnUninstall'), 'YesNo', 'Question')
    if ($confirm -ne [System.Windows.Forms.DialogResult]::Yes) { return }

    try {
        Remove-ContextMenuKey $regBg
        Remove-ContextMenuKey $regDir
        Remove-ContextMenuKey $regDesk
        Remove-ContextMenuKey $regUninstall
        if (Test-Path -LiteralPath $installDir) {
            Remove-Item -LiteralPath $installDir -Recurse -Force
        }
        & $applyUiLanguage
        [System.Windows.Forms.MessageBox]::Show((T 'UninstalledMsg'), (T 'Done'), 'OK', 'Information') | Out-Null
    } catch {
        [System.Windows.Forms.MessageBox]::Show(((T 'UninstallFail') -f $_.Exception.Message), (T 'Error'), 'OK', 'Error') | Out-Null
    }
})

$form.Add_Shown({ Enable-FluentWindow $form $isLight; $form.Activate() })
[void]$form.ShowDialog()
