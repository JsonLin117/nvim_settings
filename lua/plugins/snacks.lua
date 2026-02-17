return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.dashboard = opts.dashboard or {}
      opts.dashboard.enabled = true

      -- 自訂 header
      opts.dashboard.preset = opts.dashboard.preset or {}
      opts.dashboard.preset.header = [[
     ██╗ ███████╗  ██████╗  ███╗   ██╗ ██╗   ██╗ ██╗ ███╗   ███╗
     ██║ ██╔════╝ ██╔═══██╗ ████╗  ██║ ██║   ██║ ██║ ████╗ ████║
     ██║ ███████╗ ██║   ██║ ██╔██╗ ██║ ██║   ██║ ██║ ██╔████╔██║
██   ██║ ╚════██║ ██║   ██║ ██║╚██╗██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║
╚█████╔╝ ███████║ ╚██████╔╝ ██║ ╚████║  ╚████╔╝  ██║ ██║ ╚═╝ ██║
 ╚════╝  ╚══════╝  ╚═════╝  ╚═╝  ╚═══╝   ╚═══╝   ╚═╝ ╚═╝     ╚═╝

  JSON everywhere • Vim brain • Ship data pipelines 🚀
]]

      -- 快捷鍵
      opts.dashboard.preset.keys = {
        { icon = " ", key = "f", desc = "Find File", action = ":Telescope find_files" },
        { icon = " ", key = "g", desc = "Find Text", action = ":Telescope live_grep" },
        { icon = " ", key = "r", desc = "Recent Files", action = ":Telescope oldfiles" },
        { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
        { icon = " ", key = "c", desc = "Config", action = ":Telescope find_files cwd=" .. vim.fn.stdpath("config") },
        { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
      }

      -- 兼容式 sections：有該 section 才加入，避免 nil 被 call
      local ok, dash = pcall(require, "snacks.dashboard")
      local available = (ok and dash and dash.sections) or {}

      local function has(name)
        return type(available[name]) == "function"
      end

      local sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
      }

      -- 下面這幾個 section 名稱在不同版本可能不一樣
      -- 我們用「存在才加」的方式，永遠不會炸
      if has("recent_files") then
        table.insert(sections, { section = "recent_files", title = "Recent Files", icon = " ", indent = 2, padding = 1 })
      end
      if has("projects") then
        table.insert(sections, { section = "projects", title = "Projects", icon = " ", indent = 2, padding = 1 })
      end
      if has("git_status") then
        table.insert(sections, { section = "git_status", title = "Git Status", icon = " ", indent = 2, padding = 1 })
      end
      if has("startup") then
        table.insert(sections, { section = "startup", padding = 1 })
      end

      opts.dashboard.sections = sections
    end,
  },
}
