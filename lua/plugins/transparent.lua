return {
  {
    "folke/tokyonight.nvim", -- 你目前看起來是類似的深色系；就算不是也沒關係
    opts = function(_, opts)
      -- 讓 tokyonight 支援透明（若你用的是其他 theme，也不會壞）
      opts.transparent = true
      return opts
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = function()
      -- 每次顏色方案載入後，把背景清掉（保證有效）
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          local groups = {
            "Normal",
            "NormalNC",
            "NormalFloat",
            "FloatBorder",
            "SignColumn",
            "FoldColumn",
            "EndOfBuffer",
            "MsgArea",
            "StatusLine",
            "StatusLineNC",
            "WinSeparator",
          }
          for _, g in ipairs(groups) do
            vim.api.nvim_set_hl(0, g, { bg = "none" })
          end
        end,
      })

      -- 立即套用一次（不用等你手動換色）
      vim.schedule(function()
        local groups = {
          "Normal",
          "NormalNC",
          "NormalFloat",
          "FloatBorder",
          "SignColumn",
          "FoldColumn",
          "EndOfBuffer",
          "MsgArea",
          "StatusLine",
          "StatusLineNC",
          "WinSeparator",
        }
        for _, g in ipairs(groups) do
          vim.api.nvim_set_hl(0, g, { bg = "none" })
        end
      end)
    end,
  },
}
