# WezTerm + LazyVim 熱鍵完整指南

> 📅 建立日期：2026-01-06
> ⌨️ Leader 鍵 = `空白鍵 (Space)`

---

## 目錄

1. [Vim 基礎動作](#vim-基礎動作)
2. [自訂快捷鍵](#自訂快捷鍵)
3. [LazyVim 核心功能](#lazyvim-核心功能)
4. [Telescope 搜尋](#telescope-搜尋)
5. [Neo-tree 檔案管理](#neo-tree-檔案管理)
6. [LSP 程式碼智能](#lsp-程式碼智能)
7. [Git 相關](#git-相關)
8. [Terminal 終端機](#terminal-終端機)
9. [Flash 跳轉](#flash-跳轉)
10. [Avante AI](#avante-ai)
11. [Text Objects](#text-objects)
12. [WezTerm 終端機](#wezterm-終端機)

---

## Vim 基礎動作

### 模式切換

| 按鍵 | 功能 | 說明 |
|------|------|------|
| `i` | Insert mode | 在游標前插入 |
| `a` | Insert mode | 在游標後插入 |
| `I` | Insert mode | 在行首插入 |
| `A` | Insert mode | 在行尾插入 |
| `o` | Insert mode | 在下方新增一行 |
| `O` | Insert mode | 在上方新增一行 |
| `jk` | Normal mode | **自訂** 退出 Insert mode |
| `Esc` | Normal mode | 退出任何模式 |
| `v` | Visual mode | 字元選取 |
| `V` | Visual line | 整行選取 |
| `Ctrl+v` | Visual block | 區塊選取 |

### 游標移動

| 按鍵 | 功能 |
|------|------|
| `h` / `j` / `k` / `l` | 左 / 下 / 上 / 右 |
| `w` | 下一個單字開頭 |
| `b` | 上一個單字開頭 |
| `e` | 單字結尾 |
| `0` | 行首 |
| `$` | 行尾 |
| `H` | **自訂** 行首（非空白） |
| `L` | **自訂** 行尾 |
| `gg` | 檔案開頭 |
| `G` | 檔案結尾 |
| `{數字}G` | 跳到第 N 行 |
| `%` | 跳到匹配的括號 |
| `Ctrl+d` | 向下半頁 |
| `Ctrl+u` | 向上半頁 |
| `Ctrl+f` | 向下一頁 |
| `Ctrl+b` | 向上一頁 |
| `zz` | 將當前行置中 |
| `zt` | 將當前行置頂 |
| `zb` | 將當前行置底 |

### 行內搜尋

| 按鍵 | 功能 |
|------|------|
| `f{char}` | 向右跳到字元 |
| `F{char}` | 向左跳到字元 |
| `t{char}` | 向右跳到字元前 |
| `T{char}` | 向左跳到字元後 |
| `;` | 重複上次 f/t |
| `,` | 反向重複 f/t |

### 編輯操作

| 按鍵 | 功能 |
|------|------|
| `x` | 刪除字元 |
| `dd` | 刪除整行 |
| `D` | 刪除到行尾 |
| `yy` | 複製整行 |
| `Y` | 複製整行 |
| `p` | 貼上（游標後） |
| `P` | 貼上（游標前） |
| `u` | 復原 |
| `Ctrl+r` | 重做 |
| `.` | 重複上次操作 |
| `>>` | 增加縮排 |
| `<<` | 減少縮排 |
| `~` | 切換大小寫 |
| `J` | 合併下一行 |

### 搜尋與取代

| 按鍵 | 功能 |
|------|------|
| `/pattern` | 向下搜尋 |
| `?pattern` | 向上搜尋 |
| `n` | 下一個結果 |
| `N` | 上一個結果 |
| `*` | 搜尋游標下的單字 |
| `#` | 反向搜尋游標下的單字 |
| `:s/old/new/g` | 當前行取代 |
| `:%s/old/new/g` | 全檔取代 |
| `:%s/old/new/gc` | 全檔取代（確認） |

---

## 自訂快捷鍵

> 這些是你的 `keymaps.lua` 中定義的

| 按鍵 | 功能 |
|------|------|
| `jk` | 退出 Insert mode |
| `H` | 跳到行首（非空白） |
| `L` | 跳到行尾 |
| `<S-h>` | 上一個 Buffer |
| `<S-l>` | 下一個 Buffer |
| `<leader>h` | 回到 Dashboard 首頁 |
| `<leader>rr` | 執行當前 Python 檔案 |

---

## LazyVim 核心功能

### 儲存與退出

| 按鍵 | 功能 |
|------|------|
| `:w` | 儲存 |
| `:q` | 退出 |
| `:wq` | 儲存並退出 |
| `:q!` | 強制退出 |
| `<leader>qq` | 退出全部 |

### Buffer 管理

| 按鍵 | 功能 |
|------|------|
| `<S-h>` | 上一個 Buffer |
| `<S-l>` | 下一個 Buffer |
| `<leader>bd` | 關閉 Buffer |
| `<leader>bD` | 關閉其他 Buffer |
| `<leader>bb` | 切換 Buffer |

### 視窗分割

| 按鍵 | 功能 |
|------|------|
| `<leader>-` | 水平分割 |
| `<leader>\|` | 垂直分割 |
| `<Ctrl+h>` | 移到左視窗 |
| `<Ctrl+j>` | 移到下視窗 |
| `<Ctrl+k>` | 移到上視窗 |
| `<Ctrl+l>` | 移到右視窗 |
| `<leader>wd` | 關閉視窗 |

### 其他

| 按鍵 | 功能 |
|------|------|
| `<leader>` | 顯示 Which-key 提示 |
| `<leader>l` | Lazy 插件管理 |
| `<leader>e` | 開啟 Neo-tree |

---

## Telescope 搜尋

> 🔍 強大的模糊搜尋

| 按鍵 | 功能 |
|------|------|
| `<leader>ff` | 搜尋檔案 |
| `<leader>fg` | 全文搜尋 (Live Grep) |
| `<leader>fb` | 搜尋 Buffer |
| `<leader>fh` | 搜尋說明文件 |
| `<leader>fr` | 最近開啟的檔案 |
| `<leader>fc` | 搜尋設定檔 |
| `<leader>sk` | 搜尋快捷鍵 |
| `<leader>ss` | 搜尋符號 |

### Telescope 內操作

| 按鍵 | 功能 |
|------|------|
| `<Ctrl+j>` | 下一項 |
| `<Ctrl+k>` | 上一項 |
| `<Enter>` | 開啟 |
| `<Ctrl+x>` | 水平分割開啟 |
| `<Ctrl+v>` | 垂直分割開啟 |
| `<Esc>` | 關閉 |

---

## Neo-tree 檔案管理

> 📁 檔案總管

| 按鍵 | 功能 |
|------|------|
| `<leader>e` | 開啟/關閉 Neo-tree |
| `Enter` | 開啟檔案 |
| `a` | 新增檔案/資料夾（資料夾結尾加 `/`） |
| `d` | 刪除 |
| `r` | 重新命名 |
| `c` | 複製 |
| `m` | 移動/剪下 |
| `p` | 貼上 |
| `y` | 複製檔名 |
| `R` | 重新整理 |
| `H` | 顯示/隱藏隱藏檔 |
| `?` | 顯示快捷鍵說明 |

---

## LSP 程式碼智能

> 🧠 程式碼分析與補全

### 診斷

| 按鍵 | 功能 |
|------|------|
| `]d` | 下一個診斷 |
| `[d` | 上一個診斷 |
| `<leader>cd` | 顯示診斷詳情 |
| `<leader>xx` | 開啟診斷列表 |

### 跳轉

| 按鍵 | 功能 |
|------|------|
| `gd` | 跳到定義 |
| `gD` | 跳到宣告 |
| `gr` | 查看引用 |
| `gI` | 跳到實作 |
| `K` | 顯示文件說明 |

### 重構

| 按鍵 | 功能 |
|------|------|
| `<leader>cr` | 重新命名 |
| `<leader>ca` | 程式碼動作 |
| `<leader>cf` | 格式化檔案 |

### 自動補全 (nvim-cmp)

| 按鍵 | 功能 |
|------|------|
| `<Tab>` | 選擇下一項 / 展開 snippet |
| `<S-Tab>` | 選擇上一項 |
| `<Enter>` | 確認選擇 |
| `<Ctrl+Space>` | 手動觸發補全 |
| `<Ctrl+e>` | 取消補全 |

---

## Git 相關

> 🔀 gitsigns.nvim

| 按鍵 | 功能 |
|------|------|
| `]h` | 下一個 hunk（修改區塊） |
| `[h` | 上一個 hunk |
| `<leader>ghs` | Stage hunk |
| `<leader>ghr` | Reset hunk |
| `<leader>ghp` | Preview hunk |
| `<leader>ghb` | Blame 當前行 |
| `<leader>ghd` | Diff 當前檔案 |

---

## Terminal 終端機

> 💻 ToggleTerm

| 按鍵 | 功能 |
|------|------|
| `<Ctrl+\>` | 開啟/關閉終端機 |
| `<leader>th` | 水平終端機 |
| `<leader>tv` | 垂直終端機 |
| `<leader>tf` | 浮動終端機 |
| `<leader>rr` | **自訂** 執行 Python 檔案 |

### 終端機內操作

| 按鍵 | 功能 |
|------|------|
| `jk` | 退出 Terminal mode |
| `<Ctrl+\>` | 關閉終端機 |

---

## Flash 跳轉

> ⚡ 快速跳到任何位置

| 按鍵 | 功能 |
|------|------|
| `s` | 開始 Flash 跳轉 |

### 使用方式
1. 按 `s`
2. 輸入目標字元
3. 按顯示的標籤跳轉

---

## Avante AI

> 🤖 AI 程式碼助手

| 按鍵 | 功能 |
|------|------|
| `<leader>aa` | 開啟 Avante 側邊欄 |
| `<leader>at` | 切換 Avante |
| `<leader>ar` | 刷新 |
| `<leader>ae` | 編輯選取的程式碼 |
| `<leader>af` | 聚焦到 Avante |

### 使用流程
1. `<leader>aa` 開啟
2. 輸入需求，例如「幫我加上錯誤處理」
3. 按 Enter 送出
4. 接受或拒絕建議

---

## Text Objects

> 📝 操作文字物件

### 格式：`{operator}{a/i}{object}`

**Operators（操作符）：**
- `c` = change（修改）
- `d` = delete（刪除）
- `y` = yank（複製）
- `v` = visual（選取）

**a vs i：**
- `a` = around（包含邊界）
- `i` = inside（不含邊界）

### 常用 Text Objects

| 按鍵 | 功能 |
|------|------|
| `ciw` | 修改單字 |
| `ci"` | 修改雙引號內容 |
| `ci'` | 修改單引號內容 |
| `ciq` | 修改任何引號內容 |
| `ci(` / `cib` | 修改小括號內容 |
| `ci{` / `ciB` | 修改大括號內容 |
| `ci[` | 修改中括號內容 |
| `cit` | 修改 HTML tag 內容 |
| `cif` | 修改函數內容 |
| `cic` | 修改 class 內容 |
| `daw` | 刪除單字（含空格） |
| `yap` | 複製段落 |

### mini.ai 擴展 Text Objects

| 按鍵 | 功能 |
|------|------|
| `a` | argument（參數） |
| `b` | )] block |
| `c` | class |
| `d` | digit(s) |
| `e` | CamelCase / snake_case |
| `f` | function |
| `g` | entire file |
| `i` | indent |
| `o` | block, conditional, loop |
| `q` | quote `""'` |
| `s` | sentence |
| `t` | tag |
| `u` | use/call |
| `w` | inner word |
| `W` | inner WORD |

---

## WezTerm 終端機

> 🖥️ 終端機模擬器快捷鍵

| 按鍵 | 功能 |
|------|------|
| `Ctrl+Shift+n` | 新視窗 |
| `Ctrl+Shift+t` | 新分頁 |
| `Ctrl+Tab` | 下一個分頁 |
| `Ctrl+Shift+Tab` | 上一個分頁 |
| `Ctrl+Shift+c` | 複製 |
| `Ctrl+Shift+v` | 貼上 |
| `Ctrl++` | 放大字體 |
| `Ctrl+-` | 縮小字體 |
| `Ctrl+0` | 重設字體大小 |
| `Alt+Enter` | 全螢幕切換 |

---

## 快速記憶口訣

### Vim 動作公式
```
[數字] + [動作] + [物件]
```
例如：`d2w` = 刪除 2 個單字

### Leader 分類
- `<leader>f` = Find（搜尋）
- `<leader>g` = Git
- `<leader>c` = Code
- `<leader>b` = Buffer
- `<leader>t` = Terminal
- `<leader>a` = Avante AI

---

## 學習建議

1. **第一週**：熟記 `hjkl`、`i`/`a`/`o`、`dd`/`yy`/`p`
2. **第二週**：學會 `w`/`b`/`e`、`f`/`t`、`ci"`/`diw`
3. **第三週**：使用 Telescope 搜尋、Neo-tree 管理
4. **第四週**：LSP 功能、Git 整合
5. **持續**：每天用 `:Tutor` 練習 5 分鐘

---

> 💡 **小技巧**：在 Normal mode 按 `<leader>` 等待一秒，會顯示 Which-key 提示所有可用快捷鍵！
