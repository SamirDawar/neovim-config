local function file_bar()
  return {
    lualine_a = { { "filename", path = 1 } },
    lualine_z = {
      {
        "diff",
        source = function() return vim.b.gitsigns_status_dict end,
        symbols = { added = "+", modified = "~", removed = "-" },
      },
    },
  }
end

return {
  { "akinsho/bufferline.nvim", enabled = false },
  {
    "LazyVim/LazyVim",
    init = function()
      vim.opt.number = true
      vim.opt.relativenumber = false

      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "midnight",
        callback = function()
          vim.api.nvim_set_hl(0, "SnacksPickerGitStatusUntracked", { link = "Normal" })
        end,
      })

      vim.api.nvim_create_user_command("MidnightPanes", function(args)
        if #args.fargs ~= 4 then
          vim.notify("Give MidnightPanes four filenames", vim.log.levels.WARN)
          return
        end
        local files = vim.tbl_map(vim.fn.fnameescape, args.fargs)
        vim.cmd("tabedit " .. files[1])
        vim.cmd("belowright vsplit " .. files[2])
        vim.cmd("belowright split " .. files[4])
        vim.cmd("wincmd h")
        vim.cmd("belowright split " .. files[3])
        vim.cmd("wincmd =")
      end, { nargs = "+", complete = "file" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      if not vim.tbl_contains(opts.ensure_installed, "cpp") then
        table.insert(opts.ensure_installed, "cpp")
      end
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options.globalstatus = true
      opts.options.section_separators = { left = "", right = "" }
      opts.options.component_separators = { left = "", right = "" }
      opts.options.disabled_filetypes = {
        winbar = { "snacks_dashboard", "snacks_picker_input", "snacks_picker_list" },
      }
      opts.tabline = {
        lualine_a = { function() return "NVIM" end },
        lualine_b = { { "buffers", mode = 0, buffers_color = { active = { fg = "#080C10", bg = "#A8C7FA", gui = "bold" }, inactive = { fg = "#8B98A4", bg = "#080C10" } } } },
        lualine_z = { function() return os.date("%H:%M %a %d %b") end },
      }
      opts.winbar = file_bar()
      opts.inactive_winbar = file_bar()
    end,
  },
}
