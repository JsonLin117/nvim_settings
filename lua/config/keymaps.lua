-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local keymap = vim.keymap
keymap.set("i", "<C-v>", "<C-r>+", { desc = "Paste from system clipboard" })

-- HHKB 核心意識：用 jk 代替 Esc 進入 Normal Mode
-- 這樣你的手連 Ctrl-[ 都不用按，手感極速提升
keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- DE 實戰：快速切換 Buffer (檔案)
-- 對於同時看 SQL 和 Python 的你很有幫助
keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
-- 清除搜尋高亮 (按完 / 搜尋後，按 Esc 讓黃色高亮消失)
keymap.set({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and clear hlsearch" })
-- 用 Ctrl-h 代替 Backspace (這在 HHKB 上極度舒適)
vim.keymap.set("i", "<C-h>", "<BS>", { desc = "Backspace in insert mode" })

-- 快速跳轉到行首與行尾 (不離開主鍵區)
vim.keymap.set({ "n", "v" }, "H", "^", { desc = "Go to start of line" })
vim.keymap.set({ "n", "v" }, "L", "$", { desc = "Go to end of line" })

-- 快速回到 Dashboard 首頁
vim.keymap.set("n", "<leader>h", function()
  Snacks.dashboard()
end, { desc = "Go to Dashboard (Home)" })

-- 一鍵執行當前 Python 檔案 (類似 VS Code 的三角形按鈕)
vim.keymap.set("n", "<leader>rr", function()
  local file = vim.fn.expand("%:p") -- 取得當前檔案的完整路徑
  if file:match("%.py$") then
    -- 開啟水平 terminal 並執行 python
    vim.cmd("ToggleTerm direction=horizontal")
    vim.defer_fn(function()
      local term = require("toggleterm.terminal").get(1)
      if term then
        term:send("python '" .. file .. "'")
      end
    end, 300)
  else
    vim.notify("Not a Python file!", vim.log.levels.WARN)
  end
end, { desc = "Run Python file" })
