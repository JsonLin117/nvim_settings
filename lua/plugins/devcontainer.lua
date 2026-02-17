return {
  {
    "esensar/nvim-dev-container",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      -- 這裡可以放自訂設定
      generate_commands = true, -- 自動生成 :DevcontainerStart 等指令
      autocommands = {
        -- 當偵測到 devcontainer.json 時自動啟動（可選）
        enable = true,
      },
    },
  },
}
