return {
  -- ╭─────────────────────────────────────────────────────────╮
  -- │                           UI                            │
  -- ╰─────────────────────────────────────────────────────────╯
  {
    "akinsho/bufferline.nvim",
    enabled = false,
    keys = {
      { "<C-PageUp>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev Buffer" },
      { "<C-PageDown>", "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
      { "<C-M-PageUp>", "<Cmd>BufferLineMovePrev<CR>", desc = "Move buffer prev" },
      { "<C-M-PageDown>", "<Cmd>BufferLineMoveNext<CR>", desc = "Move buffer next" },

      { "<S-Left>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev Buffer" },
      { "<S-Right>", "<Cmd>BufferLineCycleNext<CR>", desc = "Next Buffer" },
      { "<M-S-Left>", "<Cmd>BufferLineMovePrev<CR>", desc = "Move buffer prev" },
      { "<M-S-Right>", "<Cmd>BufferLineMoveNext<CR>", desc = "Move buffer next" },
    },
    opts = function(_, opts)
      local bufferline = require("bufferline")

      return vim.tbl_deep_extend("force", opts, {
        options = {
          always_show_bufferline = not vim.env.NVIM,
          groups = {
            items = {
              bufferline.groups.builtin.pinned:with({ icon = "" }),
            },
          },
          hover = {
            enabled = true,
            delay = 0,
            reveal = { "close" },
          },
          style_preset = {
            bufferline.style_preset.no_italic,
          },
        },
      })
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "gisketch/triforce.nvim" },
    opts_extend = { "sections.lualine_x" },
    opts = {
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(mode)
              return mode:sub(1, 1):lower()
            end,
          },
        },
        lualine_b = {
          { "branch", icon = "" },
        },
        lualine_x = {
          {
            "formatters",
            icon = {
              "󱐌",
              color = function()
                return LazyVim.format.enabled() and "MiniIconsCyan" or nil
              end,
            },
            color = function()
              return LazyVim.format.enabled() and "lualine_c_normal" or "lualine_c_inactive"
            end,
            on_click = function()
              LazyVim.format.info()
            end,
          },
          LazyVim.has_extra("editor.overseer") and {
            "overseer",
            on_click = function()
              require("overseer.window").toggle()
            end,
          } or nil,
          {
            function()
              return require("triforce.lualine").level({
                bar = {
                  chars = {
                    empty = "%#lualine_c_inactive#󱘹%#lualine_c_normal#",
                    filled = "󱘹",
                  },
                  length = 10,
                },
                show = { percent = true },
              }) .. "%"
            end,
            icon = { "󰯙", color = "MiniIconsYellow" },
            cond = function()
              return require("triforce.config").get().enabled
            end,
            on_click = function()
              require("triforce").show_profile()
            end,
          },
        },
        lualine_y = {
          { "location", icon = "󱝴" },
        },
        lualine_z = {
          {
            function()
              return vim.tbl_count(vim
                .iter(vim.api.nvim_list_bufs())
                :filter(function(id)
                  return vim.bo[id].buflisted and vim.bo[id].buftype ~= "nofile"
                end)
                :totable())
            end,
          },
        },
      },
      options = {
        section_separators = "",
        component_separators = "%#lualine_c_inactive#󰇝%#lualine_c_normal#",
      },
    },
  },
  {
    "nvim-mini/mini.icons",
    opts = function(_, opts)
      vim.filetype.add({
        filename = {
          [".env"] = "sh.dotenv",
          ["compose.yaml"] = "yaml.docker-compose",
        },
        pattern = {
          ["[%w_.-]*zsh[%w_.-]*%.tmpl"] = "zsh.chezmoitmpl",
          ["%.env%.[%w_.-]+"] = "sh.dotenv",
          ["compose%.[%w_.-]+%.yaml"] = "yaml.docker-compose",
        },
      })

      return vim.tbl_deep_extend("force", opts, {
        directory = {
          [".vscode"] = { glyph = "", hl = "MiniIconsBlue" },
        },
        extension = {
          hpp = { glyph = "󰽭", hl = "MiniIconsPurple" },
        },
        file = vim.tbl_extend(
          "force",
          vim
            .iter({
              -- .chezmoi.$FORMAT.tmpl
              ".chezmoi.json.tmpl",
              ".chezmoi.jsonc.tmpl",
              ".chezmoi.toml.tmpl",
              ".chezmoi.yaml.tmpl",
              -- .chezmoidata.$FORMAT
              ".chezmoidata.json",
              ".chezmoidata.jsonc",
              ".chezmoidata.toml",
              ".chezmoidata.yaml",
              -- .chezmoiexternal.$FORMAT{,.tmpl}
              ".chezmoiexternal.json",
              ".chezmoiexternal.json.tmpl",
              ".chezmoiexternal.jsonc",
              ".chezmoiexternal.jsonc.tmpl",
              ".chezmoiexternal.toml",
              ".chezmoiexternal.toml.tmpl",
              ".chezmoiexternal.yaml",
              ".chezmoiexternal.yaml.tmpl",
              -- .chezmoiignore{,.tmpl}
              ".chezmoiignore",
              ".chezmoiignore.tmpl",
              -- .chezmoiremove{,.tmpl}
              ".chezmoiremove",
              ".chezmoiremove.tmpl",
              -- .chezmoiroot
              ".chezmoiroot",
              -- .chezmoiversion
              ".chezmoiversion",
            })
            :fold({}, function(acc, k)
              acc[k] = { glyph = "", hl = "MiniIconsBlue" }
              return acc
            end),
          {
            [".node-version"] = { glyph = "", hl = "MiniIconsGreen" },
            [".prettierrc.js"] = { glyph = "", hl = "MiniIconsPurple" },
            ["init.lua"] = { glyph = "", hl = "MiniIconsGreen" },
            ["mise.toml"] = { glyph = "󰭼", hl = "MiniIconsGrey" },
            ["next.config.ts"] = { glyph = "", hl = "MiniIconsGrey" },
            ["package.json"] = { glyph = "", hl = "MiniIconsGreen" },
            ["package-lock.json"] = { glyph = "", hl = "MiniIconsRed" },
            ["pnpm-lock.yaml"] = { glyph = "", hl = "MiniIconsOrange" },
            ["pnpm-workspace.yaml"] = { glyph = "", hl = "MiniIconsOrange" },
            ["postcss.config.js"] = { glyph = "", hl = "MiniIconsRed" },
            ["starship.toml"] = { glyph = "", hl = "MiniIconsPurple" },
            ["tsconfig.json"] = { glyph = "󱁼", hl = "MiniIconsAzure" },
            ["tsconfig.build.json"] = { glyph = "󱁼", hl = "MiniIconsAzure" },
            ["turbo.json"] = { glyph = "", hl = "MiniIconsGrey" },
            README = { glyph = "󰈙", hl = "MiniIconsYellow" },
            ["README.md"] = { glyph = "󰈙", hl = "MiniIconsYellow" },
            ["README.txt"] = { glyph = "󰈙", hl = "MiniIconsYellow" },
          }
        ),
        filetype = {
          cmake = { glyph = "", hl = "MiniIconsBlue" },
          cpp = { glyph = "", hl = "MiniIconsAzure" },
          json = { glyph = "", hl = "MiniIconsAzure" },
          ["markdown.mdx"] = { glyph = "󰍔", hl = "MiniIconsBlue" },
          sh = { glyph = "", hl = "MiniIconsGreen" },
          ["sh.dotenv"] = { glyph = "", hl = "MiniIconsYellow" },
          template = { glyph = "", hl = "MiniIconsGrey" },
          toml = { glyph = "󰅪", hl = "MiniIconsOrange" },
          yaml = { glyph = "", hl = "MiniIconsRed" },
          zsh = { glyph = "", hl = "MiniIconsGreen" },
          ["zsh.chezmoitmpl"] = { glyph = "", hl = "MiniIconsGreen" },
        },
        --- @param ext string
        use_file_extension = function(ext)
          return not vim.iter({ "tmpl", "yaml" }):any(function(v)
            return ext == v or ext:match(string.format("%%.%s$", v))
          end)
        end,
      })
    end,
  },
  {
    "folke/noice.nvim",
    opts = {
      cmdline = {
        view = "cmdline",
      },
      lsp = {
        documentation = {
          opts = {
            border = { padding = { 0, 1 } },
          },
        },
      },
      presets = {
        lsp_doc_border = true,
      },
      status = {
        command = {
          cond = function()
            return false
          end,
        },
      },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      indent = {
        chunk = {
          enabled = true,
          char = {
            corner_top = "╭",
            corner_bottom = "╰",
            arrow = "",
          },
        },
      },
      lazygit = {
        config = {
          disableStartupPopups = true,
          ---@see https://github.com/folke/snacks.nvim/issues/2582
          -- git = {
          --   pagers = {
          --     { pager = "delta --dark --paging=never" },
          --   },
          -- },
          gui = {
            language = "en",
            showCommandLog = false,
          },
        },
      },
      picker = {
        layout = {
          preset = function()
            return vim.o.columns >= 145 and "default" or "vertical"
          end,
        },
        layouts = {
          default = {
            layout = {
              height = 0.9,
            },
          },
          vertical = {
            layout = {
              backdrop = true,
              width = 0.9,
            },
          },
        },
        sources = {
          explorer = { hidden = true },
          files = { hidden = true },
          grep = { hidden = true },
          projects = {
            win = {
              input = {
                keys = {
                  ["<Enter>"] = { { "tcd", "picker_explorer" }, mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
      terminal = {
        win = { style = "float" },
      },
    },
  },
}
