local mini_available, clue = pcall(require, "mini.clue")
if not mini_available then
  return
end

local sl = require("mini.statusline")

require("mini.diff").setup({})
require("mini.surround").setup({})
if not vim.g.vscode then
  require("mini.bufremove").setup({})
  require("mini.cursorword").setup({})
  require("mini.extra").setup({})
  require("mini.icons").setup({})
  require("mini.indentscope").setup({})
  require("mini.notify").setup({
    window = { max_width_share = 0.5 },
  })
  sl.setup({
    content = {
      -- Default with a macro recording indicator
      active = function()
        local mode, mode_hl = sl.section_mode({ trunc_width = 120 })
        local git = sl.section_git({ trunc_width = 40 })
        local diff = sl.section_diff({ trunc_width = 75 })
        local diagnostics = sl.section_diagnostics({ trunc_width = 75 })
        local lsp = sl.section_lsp({ trunc_width = 75 })
        local filename = sl.section_filename({ trunc_width = 140 })
        local fileinfo = sl.section_fileinfo({ trunc_width = 120 })
        local location = sl.section_location({ trunc_width = 75 })
        local search = sl.section_searchcount({ trunc_width = 75 })

        local reg = vim.fn.reg_recording()
        local macro = reg ~= "" and ("REC @" .. reg) or ""

        return sl.combine_groups({
          { hl = mode_hl, strings = { mode } },
          { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics, lsp } },
          "%<", -- Mark the general truncation point
          { hl = "MiniStatuslineFilename", strings = { filename } },
          "%=", -- End left alignment
          { hl = "DiagnosticWarn", strings = { macro } },
          { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
          { hl = mode_hl, strings = { search, location } },
        })
      end,
    },
  })
  require("mini.surround").setup({})
  require("mini.trailspace").setup({})

  clue.setup({
    window = {
      delay = 250,
      config = { anchor = "SE", width = 48, row = "auto", col = "auto" },
    },
    triggers = {
      { mode = "n", keys = "\\" },
      { mode = "x", keys = "\\" },
      { mode = "n", keys = "<Space>" },
      { mode = "x", keys = "<Space>" },
      { mode = "i", keys = "<C-x>" },
      { mode = "x", keys = "g" },
      { mode = "n", keys = "'" },
      { mode = "n", keys = "`" },
      { mode = "x", keys = "'" },
      { mode = "x", keys = "`" },
      { mode = "n", keys = '"' },
      { mode = "x", keys = '"' },
      { mode = "i", keys = "<C-r>" },
      { mode = "c", keys = "<C-r>" },
      { mode = "n", keys = "<C-w>" },
      { mode = "n", keys = "z" },
      { mode = "x", keys = "z" },
      { mode = "n", keys = "[" },
      { mode = "n", keys = "]" },
      -- gitsigns
      { mode = "n", keys = "<C-g>" },
      -- mini.surround
      { mode = "n", keys = "s" },
      { mode = "x", keys = "s" },
      -- Buffer annotations and special rendering modes
      { mode = "n", keys = "," },
    },
    clues = {
      clue.gen_clues.builtin_completion(),
      clue.gen_clues.g(),
      clue.gen_clues.marks(),
      clue.gen_clues.registers(),
      clue.gen_clues.windows(),
      clue.gen_clues.z(),
      -- mini.surround
      { mode = "n", keys = "sa", desc = "Add surrounding" },
      { mode = "n", keys = "sd", desc = "Delete surrounding" },
      { mode = "n", keys = "sr", desc = "Replace surrounding" },
      { mode = "n", keys = "sf", desc = "Find surrounding (right)" },
      { mode = "n", keys = "sF", desc = "Find surrounding (left)" },
      { mode = "n", keys = "sh", desc = "Highlight surrounding" },
      { mode = "n", keys = "sn", desc = "Update n_lines" },
      { mode = "x", keys = "sa", desc = "Add surrounding" },
    },
  })

  vim.notify = require("mini.notify").make_notify()
end
