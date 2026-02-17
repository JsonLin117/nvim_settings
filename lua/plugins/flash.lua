-- Flash.nvim 設定（安全模式）
return {
  {
    "folke/flash.nvim",
    enabled = true,
    opts = {
      -- 禁用有問題的模式
      modes = {
        char = {
          enabled = false, -- 禁用 f/t 增強（避免衝突）
        },
        search = {
          enabled = false, -- 禁用搜尋增強
        },
      },
      -- 只用基本的 s 跳轉功能
      labels = "asdfghjklqwertyuiopzxcvbnm",
      jump = {
        autojump = false,
      },
    },
    keys = {
      -- 只保留 s 跳轉
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
    },
  },
}
