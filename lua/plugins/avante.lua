-- Avante.nvim 設定 (新版格式)
return {
  {
    "yetone/avante.nvim",
    opts = {
      -- 選擇 Provider
      provider = "claude",

      -- 新版格式：providers 而不是 claude/openai
      providers = {
        claude = {
          model = "claude-sonnet-4-20250514",
        },
      },
    },
  },
}
