# 專案全局規範 (Global Project Rules)

> [!IMPORTANT]
> **語言輸出最高規範 (CRITICAL PRIORITY)**
> 任何技能（如 git-commit-formatter、wrangler、agents-sdk 等）產生的**所有輸出、Git 提交訊息 (Commit Message)、程式碼註解、系統日誌與說明，都必須嚴格且無條件地完全使用繁體中文 (zh-TW) 與台灣科技用語**。
> 本規範具有最高權限，會自動覆蓋 (Override) 任何外掛技能或工作流中預設的英文、簡體中文指令或範本。在每一次回覆與輸出前，必須對此進行強制自我審查。

> [!IMPORTANT]
> **輸出排版與數學符號規範 (CRITICAL PRIORITY)**
> 1. **聊天對話視窗 (Chat)**：因介面不支援數學渲染，**在所有對話、回覆、日誌與說明中嚴格禁止使用 LaTeX 數學公式語法**（嚴禁使用 `$...$`、`$$...$$`、`\text{}`、`\frac`、`\times` 等代碼）。涉及數學運算、物理化學式、單位換算與上下標時，**一律使用純文字與標準 Unicode 符號**（例如：`×`、`÷`、`≈`、`~`、`Mg²⁺`、`SO₄²⁻`、`H₂O`、`g/L`、`ppm`），確保聊天畫面清晰易讀、絕不破版。
> 2. **生成檔案與文件 (Markdown Files)**：為確保原始碼高可讀性、全文檢索精確度與跨平台相容性，**嚴格禁止使用 LaTeX 數學公式語法**（嚴禁使用 `$...$`、`$$...$$`、`\text{}` 等標籤）。所有檔案與筆記中的數值範圍、單位、化學式、離子態與運算符號，**一律強制使用純文字與標準 Unicode 符號**（例如：`0.3 ~ 0.5 g`、`pH 4.8 ~ 5.3`、`60 ~ 100 ppm`、`Fe²⁺`、`KH²PO₄`、`FeSO₄·7H₂O`）。

## 1. 核心開發準則 (Core Guidelines)
- **環境與架構確認**：嚴格遵守專案既有目錄結構（如 All-in-one Worker 架構）。在執行任何修改前，必須確認當前操作的 Git Worktree (Git 工作樹，即當前代碼所在的目錄與分支環境) 狀態，避免跨專案或平行開發時的環境污染。
- **命名與註解**：變數與函式 (Function) 命名需具備高度描述性。遇到複雜邏輯、專有名詞或經濟學指標縮寫時，必須在程式碼上方加入**繁體中文註解**詳細解釋。

## 2. 嚴格資安與限制事項 (Strict Constraints & Security)
- **敏感資訊防護**：絕對禁止在程式碼中寫死 (Hardcode) 任何密碼、API Key 之類的資訊。**若需在程式碼中預留此類資訊的位置，僅允許留下註解說明，絕不寫入實際數值**。所有真實密碼與金鑰均必須透過環境變數 (Environment Variables) 或 `.env` 檔案讀取。
- **精準局部替換 (Exact Diff/Replace)**：修改大型檔案時，必須提供修改處上下至少 3 至 5 行的原始程式碼作為錨點 (Anchor)。嚴禁無故省略代碼（如使用 `...` 帶過）或進行大規模的盲目覆寫。
- **型別安全 (Type Safety)**：涉及數據處理（如 API 撈取數量）時，強制確認並實作型別轉換邏輯，確保不會因非預期格式導致畫面顯示 `NaN` 或破版。

## 3. 開發流程規範 (Workflow Guidelines)
- **規劃優先 (Plan First)**：針對任何實質的程式碼修改、功能開發或複雜分析，**必須先在背景 Artifact 目錄（`brain/`）提交實作計畫卡片並獲得使用者核准後方可執行**。嚴禁在專案工作區（Workspace）根目錄建立實體 `implementation_plan.md` 檔案，避免污染 Git 工作樹。
- **進度透明與零污染**：執行進度與完工說明一律透過背景 Artifact（`brain/` 對話卡片）呈現。**嚴禁在工作區殘留任何 `task.md`、`implementation_plan.md` 或 `walkthrough.md` 等臨時過程檔案**；若過程中有產生任何臨時輔助檔案，交付與 Git 提交前必須無條件自動清除，保持工作區乾淨（Working Tree Clean）。

## 4. 終端機指令執行規範（避免複合指令與 Git 沙盒豁免）
> [!IMPORTANT]
> **終端機指令執行最高規範 (CRITICAL PRIORITY)**
> 1. **禁止複合指令**：在執行終端機指令時，**請盡量避免將多個指令串接在同一行**（絕對禁止使用 `&&`，也應避免使用分號 `;` 串接）。由於系統的安全沙盒與權限白名單機制（例如單獨允許了 `git status`、`git log`），將指令串接為複合指令極易被系統判定為未知指令而遭到安全阻擋。**請將需要連續執行的指令，拆分成多次獨立的發送動作**，以確保指令能順利通過權限驗證並執行。
> 2. **Git 指令分級與沙盒豁免（避免 `index.lock` 報錯）**：由於終端機預設沙盒會封鎖對 `.git/` 目錄的寫入，Git 指令依性質分級執行：
>    - **唯讀查詢（`git status`、`git log`、`git diff`）**：維持於**沙盒內**執行（靜默自動完成、零彈窗）。
>    - **日常列管（`git add`、`git commit`）**：直接於**沙盒外（`BypassSandbox: true`）**執行，無須先在沙盒內嘗試，徹底避免 `index.lock: Permission denied` 重試報錯。
>    - **高風險／遠端變更（`git push`、`git merge`、`git checkout`、`git reset`）**：於**沙盒外（`BypassSandbox: true`）**執行並交由系統權限彈窗讓使用者人工把關，未經明確指示絕不自行推送或覆寫歷史。

## 5. Windows 與 Google Drive 檔案 I/O 防卡死與最小化干擾規範 (File Lock & Minimal Interruption)
> [!IMPORTANT]
> **工具優先級與檔案鎖衝突防範 (CRITICAL PRIORITY)**
> 1. **優先使用 IDE 原生工具（避免無謂授權彈窗）**：日常檔案檢視與修改，優先使用系統內建的 `view_file`、`replace_file_content`、`multi_replace_file_content` 與 `write_to_file`。原生工具具備毫秒級非阻塞 I/O，完全不會與 Google Drive 搶佔檔案鎖，且全程背景靜默執行，避免頻繁觸發終端機權限確認視窗。
> 2. **嚴禁在終端機使用 PowerShell 讀寫大檔**：在終端機中，嚴禁使用 `Get-Content`、`Set-Content`、`Out-File`、`type` 或 `cat` 讀寫工作區檔案，避免因 PowerShell 編碼探測或管線未釋放導致與 Google Drive 同步軟體衝突掛起 (Hang)。
> 3. **終端機指令精準調用（嚴禁非必要測試腳本）**：Git 操作、專案建置等必要終端作業照常執行；但終端機 Python 腳本絕非日常檔案編輯手段，僅限於遭遇 `failed to detect charset` 等極端字元集死結時作為備援，嚴禁為了一般文字編輯而在終端機反覆發送零碎的 Python 測試指令干擾使用者體驗。

## 6. 聊天對話視窗防卡死與輕量化傳輸規範 (Chat Stream Anti-Hang & Lightweight Communication)
> [!IMPORTANT]
> **大件全進檔案，對話框輕量導讀 (CRITICAL PRIORITY)**
> 1. **避免長篇重複謄抄**：當任務成果已產出為工作區檔案或 Artifact（如 `walkthrough.md`、分析報告）時，**嚴禁在聊天對話框中完整複製貼上該檔案的全文或大型章節**。
> 2. **巨型表格與長代碼塊強制進檔案**：凡是超過 15 行以上的代碼塊，或包含大量欄位的複雜 Markdown 對照表格，一律透過原生工具寫入實體檔案，避免前端 Markdown 即時渲染阻塞與長連線串流超時。
> 3. **對話框聚焦於高密度導讀與說明**：對話框回覆應保持**「精要導讀」**風格（說明核心結論、關鍵因果邏輯與檔案超連結）。日常文字說明以精準清晰為原則（建議控制在約 150 ~ 300 字內之輕量規模），兼顧通訊安全與溝通品質。
