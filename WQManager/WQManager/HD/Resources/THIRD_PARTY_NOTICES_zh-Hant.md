# 第三方聲明

HDmanager 本身的程式碼以 GNU GPL v3 或以上版本發佈，完整的 GPL v3 內容隨 App 提供於 `LICENSE`，不提供任何形式的保證。

## 包含或改編的 GPL 程式碼

### WQFiles

- 計畫：Worse Query Files
- 作者：kolbicz
- 來源：https://github.com/kolbicz/WQFiles
- 許可：GPL-3.0-or-later
- 包含或改編：容器取用、容器列舉、Launch Services 顯示名稱查詢、檔案系統安全檢查與相關支援程式碼，涉及 `WQAccess`、`WQLaunchServices`、`WQAppsSupport` 與 `WQCacheSafety`；當機記錄（`WQMCrashRecorder`）改編自 `WQCrash`。
- 原計畫在原始檔中保留的版權與許可聲明均繼續保留。

### worse_query

- 計畫：worse_query
- 作者／發佈者：Taj C（forcequit / forcequitOS）
- 來源：https://github.com/forcequitOS/worse_query
- 許可：依上游原始檔的聲明，GPL-3.0-or-later
- 使用方式：WQFiles 與原 WQManager 容器取用層採用的沙盒延伸授權技術。HDmanager 的容器取用改用 hotd0g。

### hotd0g

- 計畫：hotd0g
- 作者：Simon Münch（lostfnm）
- 來源：https://github.com/lostfnm/hotd0g
- 許可：GPL-3.0
- 包含或改編：`Hotd0gShim.h` 與 `Hotd0gShim.m` 改編自上游用戶端，用於 `siriactionsd` XPC 連線與 PhotosFileProvider 書籤途徑。
- 原始檔中保留上游的版權聲明；上游完整副本與許可存放在未發佈的 `research/hotd0g-probe/` 目錄。

### blobswap

- 計畫：blobswap
- 作者：YangJiiii、rooootdev
- 來源：https://github.com/YangJiiii/blobswap
- 許可：GPL-3.0
- 包含或改編：由啟用輔助程式簽發 Token，並由另一個已簽署的程序使用，以取得跨 Bundle ID 沙盒取用權限的流程。HDmanager 的 Token 儲存、剪貼板輸入與啟用頁面是針對該介面的獨立 Objective-C 實作。
- Token 輸入的互動方式參考 Facet：https://github.com/huami1314/Facet，未拷貝其實作。

## 設計與流程參考

### KAMUI

- 計畫：KAMUI
- 作者：murk-sus
- 來源：https://github.com/murk-sus/kamui-escape
- 使用方式：使用 `fsgetpath` 列舉容器的參考。
- 狀態：HDmanager 未另外包含 KAMUI 原始碼套件。

### GestaltX

- 計畫：GestaltX
- 作者：huamidev
- 來源：https://github.com/huamidev/GestaltX
- 許可：GPL-3.0
- 使用方式：關於頁面、許可呈現方式、雙語文件與安全須知編排方式的參考。
- 狀態：HDmanager 未包含 GestaltX 的原始碼或資源。

## 介面與維護

### JoiHouse

- 作者：JoiHouse
- 個人檔案：https://github.com/JoiHouse
- 貢獻：WQManager 的介面重新設計與日常維護；HDmanager 沿用該介面。

上述計畫各自保留其版權與許可。列出計畫名稱不代表其為本計畫背書，也不代表雙方有所關聯。

## Apple 框架

HDmanager 僅連結 Apple 平台框架。Apple SDK、二進位檔與文件不隨本儲存庫發佈。

Apple、iOS 與相關名稱是 Apple Inc. 的商標。HDmanager 與 Apple 及所管理 App 的開發者均無關聯。
