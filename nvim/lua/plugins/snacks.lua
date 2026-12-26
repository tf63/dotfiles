local excludes = {
  -- common
  ".git",
  ".DS_Store",
  "*.log",
  "tmp",
  ".cache",
  "coverage",
  "*.min.js",
  "*.map",
  -- mise
  ".mise",
  "mise.lock",
  -- python
  "venv",
  ".venv",
  "__pycache__",
  "*.pyc",
  ".pytest_cache",
  ".mypy_cache",
  ".ruff_cache",
  ".tox",
  "*.egg-info",
  ".ipynb_checkpoints",
  -- ruby
  ".bundle",
  "vendor/bundle",
  -- go
  "vendor",
  "bin",
  -- ts/js
  "node_modules",
  "dist",
  "build",
  ".next",
  ".nuxt",
  ".turbo",
  "*.tsbuildinfo",
  "package-lock.json",
  "yarn.lock",
  "pnpm-lock.yaml",
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        win = {
          input = { keys = { ["<c-q>"] = false } },
          list = { keys = { ["<c-q>"] = false } },
        },
        layout = {
          layout = {
            width = 25,
          },
        },
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
            follow_file = true,
            exclude = { ".git", ".mise", ".DS_Store", ".cc-writes" },
            win = { list = { keys = { ["<c-g>"] = false } } },
          },
          grep = {
            hidden = true,
            ignored = true,
            exclude = excludes,
          },
          files = {
            hidden = true,
            ignored = true,
            exclude = excludes,
          },
        },
      },
      image = {
        enable = true,
      },
    },
    init = function()
      vim.api.nvim_set_hl(0, "SnacksPickerGitStatusUntracked", {
        fg = "#a6e3a1",
      })

      vim.api.nvim_set_hl(0, "SnacksPickerPathHidden", {
        fg = "#9999bb",
      })

      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          if vim.fn.argc() == 0 then
            require("snacks").explorer()
          end
        end,
      })
    end,
  },
}
