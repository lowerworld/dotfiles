return {
  -- ╭─────────────────────────────────────────────────────────╮
  -- │                         Extras                          │
  -- ╰─────────────────────────────────────────────────────────╯
  -- coding.blink
  {
    "saghen/blink.cmp",
    dependencies = { "saghen/blink.lib" },
    version = false,
    build = function()
      require("blink-cmp").build():pwait()
    end,
    opts = function(_, opts)
      local function filter_by_language_for_range()
        local exclude = { "graphql" }

        local ok, parser = pcall(vim.treesitter.get_parser)

        if ok and parser then
          local row, col = unpack(vim.api.nvim_win_get_cursor(0))
          return not vim.list_contains(exclude, parser:language_for_range({ row - 1, col, row - 1, col }):lang())
        end

        return true
      end

      return vim.tbl_deep_extend("force", opts, {
        completion = {
          documentation = {
            window = {
              border = "rounded",
            },
          },
          ghost_text = {
            enabled = filter_by_language_for_range,
          },
          list = {
            selection = {
              auto_insert = false,
              preselect = filter_by_language_for_range,
            },
          },
          menu = {
            border = "rounded",
            max_height = 14,
          },
        },
      })
    end,
  },
  {
    "rafamadriz/friendly-snippets",
    enabled = false,
  },
  -- lang.docker
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      if LazyVim.has_extra("lang.docker") then
        return vim.tbl_deep_extend("force", opts, {
          servers = {
            docker_compose_language_service = {
              enabled = false,
            },
          },
        })
      end
    end,
  },
  -- lang.markdown
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      if LazyVim.has_extra("lang.markdown") then
        opts.linters_by_ft.markdown = {}
      end
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    optional = true,
    opts = {
      latex = { enabled = false },
    },
  },
  -- lang.json
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      if LazyVim.has_extra("lang.json") then
        return vim.tbl_deep_extend("force", opts, {
          servers = {
            jsonls = {
              init_options = {
                provideFormatter = false,
              },
            },
          },
        })
      end
    end,
  },
  -- lang.tailwind
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      if LazyVim.has_extra("lang.tailwind") then
        return vim.tbl_deep_extend("force", opts, {
          servers = {
            tailwindcss = {
              filetypes_exclude = {
                "javascript",
                "markdown",
                "typescript",
              },
            },
          },
        })
      end
    end,
  },
  -- lang.typescript.oxc
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      if LazyVim.has_extra("lang.typescript.oxc") then
        vim
          .iter({
            "css",
            "html",
            "markdown",
            "toml",
            "yaml",
          })
          :each(function(ft)
            opts.formatters_by_ft[ft] = opts.formatters_by_ft[ft] or {}
            table.insert(opts.formatters_by_ft[ft], 1, "oxfmt")
          end)
      end
    end,
  },
  {
    "nvim-mini/mini.icons",
    opts = {
      file = vim
        .iter({
          ".oxfmtrc.json",
          ".oxfmtrc.jsonc",
          ".oxlintrc.json",
          ".oxlintrc.jsonc",
          "oxfmt.config.ts",
          "oxlint.config.ts",
        })
        :fold({}, function(acc, k)
          acc[k] = { glyph = "", hl = "MiniIconsAzure" }
          return acc
        end),
    },
  },
  -- lang.typescript.tsc
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      if LazyVim.has_extra("lang.typescript.tsc") then
        return vim.tbl_deep_extend("force", opts, {
          servers = {
            tsc = {
              settings = {
                typescript = {
                  inlayHints = {
                    variableTypes = { enabled = true },
                  },
                  preferences = {
                    importModuleSpecifier = "non-relative",
                  },
                },
              },
              on_attach = function(client)
                client.server_capabilities.documentFormattingProvider = false
                client.server_capabilities.documentRangeFormattingProvider = false
              end,
            },
          },
        })
      end
    end,
  },
}
