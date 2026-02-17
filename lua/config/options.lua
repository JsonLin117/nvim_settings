-- Options are automatically loaded before lazy.nvim startup
-- LazyVim Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- 針對 Python 開發的縮排設定
vim.opt.shiftwidth = 4 -- 縮排寬度為 4 個空格
vim.opt.tabstop = 4 -- Tab 鍵等於 4 個空格
vim.opt.expandtab = true -- 將 Tab 自動轉為空格 (Python 強制要求)

-- HHKB 跳轉必備：相對行號
vim.opt.relativenumber = true

-- 搜尋優化
vim.opt.ignorecase = true -- 搜尋時忽略大小寫
vim.opt.smartcase = true -- 如果搜尋詞包含大寫，則轉為精確匹配
vim.opt.clipboard = "unnamedplus"

-- Windows Shell 設定：優先 pwsh，fallback 到 powershell
if vim.fn.executable("pwsh") == 1 then
  vim.opt.shell = "pwsh"
elseif vim.fn.executable("powershell") == 1 then
  vim.opt.shell = "powershell"
end
vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""

-- Python venv 自動偵測
-- 開啟專案時自動找到 venv 並設定給 LSP
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local cwd = vim.fn.getcwd()
    local venv_paths = {
      cwd .. "/.venv",
      cwd .. "/venv",
      cwd .. "/.env",
      cwd .. "/env",
    }

    for _, venv in ipairs(venv_paths) do
      local python_path = venv .. "/Scripts/python.exe" -- Windows
      if vim.fn.executable(python_path) == 1 then
        vim.env.VIRTUAL_ENV = venv
        vim.env.PATH = venv .. "/Scripts;" .. vim.env.PATH
        vim.g.python3_host_prog = python_path
        break
      end
    end
  end,
})
